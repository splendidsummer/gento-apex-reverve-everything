import gc
import importlib
import math
import os
import signal
import shutil
from datetime import datetime
from typing import Dict, Optional, Set

import rclpy
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from rclpy.qos import (
    QoSDurabilityPolicy,
    QoSHistoryPolicy,
    QoSLivelinessPolicy,
    QoSProfile,
    QoSReliabilityPolicy,
)
from rclpy.serialization import serialize_message
from rclpy.topic_or_service_is_hidden import topic_or_service_is_hidden

import rosbag2_py

DEFAULT_LOG_DIR = os.path.expanduser('~/.ros/log')
DEFAULT_BUFFER_DIR = os.path.expanduser('~/.ros/.topic_log_buffer')
DEFAULT_MAX_LOGS = 10
DEFAULT_STORAGE_ID = 'mcap'
DEFAULT_BUFFER_DURATION_SEC = 5.0 * 60.0
DEFAULT_SEGMENT_DURATION_SEC = 10
LOG_BAG_PREFIX = 'topic_log-'

# Robot topics may be global (simulation/manual launch) or live below
# APEX_ROS_NAMESPACE (the deployed pro system). Tool drivers stay global.
CORE_ALLOWED_TOPICS = {
    'joint_states',
    'info/eef_left',
    'info/eef_right',
    'move/State',
    'move/ManualMoveCmd',
    'control/eef_cmd_A',
    'control/eef_cmd_B',
    'control/enableL',
    'control/enableR',
    'control/ik_cmd_A',
    'control/ik_cmd_B',
    'control/ik_request',
    'control/ik_result',
    'control/joint_cmd_A',
    'control/joint_cmd_B',
    'control/joint_cmd_plan_A',
    'control/joint_cmd_plan_B',
    'control/qp_controller/joint_cmd_A',
    'control/qp_controller/joint_cmd_B',
    'control/playback_control',
    'control/target_poseL',
    'control/target_poseR',
}

GLOBAL_TOOL_TOPICS = {
    '/info/gripper_feedback_L',
    '/info/gripper_feedback_R',
    '/control/gripperValueL',
    '/control/gripperValueR',
    '/hand_left/joint_commands',
    '/hand_left/joint_states',
    '/hand_right/joint_commands',
    '/hand_right/joint_states',
}


def build_allowed_topics(ros_namespace: str) -> Set[str]:
    """Return global and deployed namespaced topics accepted by recorder."""
    namespace = ros_namespace.strip().strip('/')
    global_core_topics = {f'/{topic}' for topic in CORE_ALLOWED_TOPICS}
    if not namespace:
        return global_core_topics | GLOBAL_TOOL_TOPICS

    namespaced_core_topics = {
        f'/{namespace}/{topic}' for topic in CORE_ALLOWED_TOPICS
    }
    return global_core_topics | namespaced_core_topics | GLOBAL_TOOL_TOPICS


def list_mcap_segments(bag_path: str):
    """List MCAP segments oldest first, keeping the active segment last."""
    if not os.path.isdir(bag_path):
        return []

    return sorted(
        [
            entry
            for entry in os.scandir(bag_path)
            if entry.is_file() and entry.name.endswith('.mcap')
        ],
        key=lambda entry: (entry.stat().st_mtime_ns, entry.name),
    )


def prune_mcap_segments(bag_path: str, max_segments: int):
    """Delete closed MCAP segments outside the rolling window."""
    segments = list_mcap_segments(bag_path)
    removed = []

    # The newest segment is the one rosbag2 currently has open. Since removal
    # only happens when there are more than max_segments, it is never touched.
    while len(segments) > max(1, max_segments):
        oldest = segments.pop(0)
        os.remove(oldest.path)
        removed.append(oldest.name)

    return removed


def list_completed_log_bags(log_storage_dir: str):
    """List completed topic log directories oldest first."""
    if not os.path.isdir(log_storage_dir):
        return []

    return sorted(
        [
            entry
            for entry in os.scandir(log_storage_dir)
            if entry.is_dir() and entry.name.startswith(LOG_BAG_PREFIX)
        ],
        key=lambda entry: entry.stat().st_mtime_ns,
    )


def reserve_completed_log_slot(log_storage_dir: str, max_log_bags: int):
    """Delete oldest completed bags until one slot is available."""
    if max_log_bags <= 0:
        return []

    entries = list_completed_log_bags(log_storage_dir)
    removed = []
    while len(entries) >= max_log_bags:
        oldest_entry = entries.pop(0)
        shutil.rmtree(oldest_entry.path)
        removed.append(oldest_entry.name)
    return removed


class AllTopicLogRecorder(Node):
    """Keep a five-minute MCAP ring and persist it only during shutdown."""

    def __init__(self):
        super().__init__('all_topic_log_recorder')
        self.declare_parameter('log_storage_dir', DEFAULT_LOG_DIR)
        self.declare_parameter('buffer_storage_dir', DEFAULT_BUFFER_DIR)
        self.declare_parameter(
            'buffer_duration_sec', DEFAULT_BUFFER_DURATION_SEC
        )
        self.declare_parameter(
            'segment_duration_sec', DEFAULT_SEGMENT_DURATION_SEC
        )
        self.declare_parameter('max_log_bags', DEFAULT_MAX_LOGS)
        self.declare_parameter('scan_interval_sec', 2.0)
        self.declare_parameter('storage_id', DEFAULT_STORAGE_ID)

        ros_namespace = os.environ.get('APEX_ROS_NAMESPACE', 'tj')
        self._allowed_topics = build_allowed_topics(ros_namespace)

        self._writer: Optional[rosbag2_py.SequentialWriter] = None
        self._recorder_subs: Dict[str, object] = {}
        self._registered_topics: Set[str] = set()
        self._warned_failures: Set[str] = set()
        self._started = False
        self._shutdown_complete = False
        self._bag_path: Optional[str] = None
        self._bag_name: Optional[str] = None

        self._buffer_duration_sec = float(
            self.get_parameter('buffer_duration_sec').value
        )
        self._segment_duration_sec = int(
            self.get_parameter('segment_duration_sec').value
        )
        if self._buffer_duration_sec <= 0:
            raise ValueError('buffer_duration_sec must be greater than zero')
        if self._segment_duration_sec <= 0:
            raise ValueError('segment_duration_sec must be greater than zero')
        self._max_segments = max(
            1,
            math.ceil(
                self._buffer_duration_sec / self._segment_duration_sec
            ),
        )

        self._startup_timer = self.create_timer(
            1.0, self._start_recording_once
        )
        self._scan_timer = self.create_timer(
            float(self.get_parameter('scan_interval_sec').value),
            self._refresh_topics,
        )
        self._prune_timer = self.create_timer(
            max(1.0, min(5.0, float(self._segment_duration_sec))),
            self._prune_ring_buffer,
        )

        self.get_logger().info(
            'MCAP rolling recorder initialized '
            f'(window={self._buffer_duration_sec:.1f}s, '
            f'segment={self._segment_duration_sec}s, '
            f'max_segments={self._max_segments})'
        )

    def _start_recording_once(self):
        if self._started:
            return

        self._startup_timer.cancel()
        try:
            self._prepare_writer()
            self._started = True
            self._refresh_topics()
            self.get_logger().info(
                'MCAP rolling recording started; the bag will be persisted '
                'only when the recorder stops'
            )
        except Exception as error:
            self.get_logger().error(f'Failed to start log recorder: {error}')
            self.get_logger().error(
                'Confirm the MCAP plugin is installed: '
                'ros-${ROS_DISTRO}-rosbag2-storage-mcap'
            )

    def _prepare_writer(self):
        buffer_storage_dir = os.path.expanduser(
            str(self.get_parameter('buffer_storage_dir').value)
        )
        storage_id = str(self.get_parameter('storage_id').value)
        if storage_id != DEFAULT_STORAGE_ID:
            raise ValueError(
                f'rolling recorder requires storage_id={DEFAULT_STORAGE_ID}'
            )

        os.makedirs(buffer_storage_dir, exist_ok=True)
        self._recover_stale_buffers(buffer_storage_dir)

        bag_name = datetime.now().strftime(
            f'{LOG_BAG_PREFIX}%Y-%m-%d-%H-%M-%S-%f'
        )
        bag_path = os.path.join(buffer_storage_dir, bag_name)

        writer = rosbag2_py.SequentialWriter()
        storage_options = rosbag2_py.StorageOptions(
            uri=bag_path,
            storage_id=storage_id,
        )
        # Humble's rosbag2_py field is expressed in seconds.
        storage_options.max_bagfile_duration = self._segment_duration_sec
        converter_options = rosbag2_py.ConverterOptions('', '')
        writer.open(storage_options, converter_options)

        self._writer = writer
        self._bag_path = bag_path
        self._bag_name = bag_name
        self.get_logger().info(
            f'Writing temporary MCAP ring buffer to: {bag_path}'
        )

    def _prune_ring_buffer(self):
        if self._writer is None or self._bag_path is None:
            return

        try:
            removed = prune_mcap_segments(
                self._bag_path, self._max_segments
            )
        except OSError as error:
            self.get_logger().error(
                f'Failed to prune MCAP ring buffer: {error}'
            )
            return

        for segment_name in removed:
            self.get_logger().debug(
                f'Removed expired MCAP segment: {segment_name}'
            )

    def _rotate_old_logs(self, log_storage_dir: str, max_log_bags: int):
        for oldest_name in reserve_completed_log_slot(
            log_storage_dir, max_log_bags
        ):
            self.get_logger().info(
                f'Removed oldest completed log bag: {oldest_name}'
            )

    def _refresh_topics(self):
        if self._writer is None:
            return

        for topic_name, type_list in self.get_topic_names_and_types():
            if topic_or_service_is_hidden(topic_name):
                continue
            if topic_name not in self._allowed_topics:
                continue
            if not type_list or topic_name in self._registered_topics:
                continue

            topic_type = type_list[0]
            msg_type = self._import_msg_type(topic_type)
            if msg_type is None:
                continue

            try:
                topic_info = self._make_topic_metadata(topic_name, topic_type)
                self._writer.create_topic(topic_info)

                # BEST_EFFORT can receive from both BEST_EFFORT and RELIABLE
                # publishers. VOLATILE avoids transient-local mismatch.
                qos = QoSProfile(
                    reliability=QoSReliabilityPolicy.BEST_EFFORT,
                    durability=QoSDurabilityPolicy.VOLATILE,
                    history=QoSHistoryPolicy.KEEP_LAST,
                    depth=100,
                    liveliness=QoSLivelinessPolicy.AUTOMATIC,
                )
                subscription = self.create_subscription(
                    msg_type,
                    topic_name,
                    self._build_callback(topic_name),
                    qos,
                )
            except Exception as error:
                failure_key = (
                    f'{topic_name}:{topic_type}:'
                    f'{type(error).__name__}:{error}'
                )
                if failure_key not in self._warned_failures:
                    self._warned_failures.add(failure_key)
                    self.get_logger().warn(
                        f'Skipping topic {topic_name} '
                        f'({topic_type}): {error}'
                    )
                continue

            self._recorder_subs[topic_name] = subscription
            self._registered_topics.add(topic_name)
            self.get_logger().info(
                f'Logging topic: {topic_name} ({topic_type})'
            )

    @staticmethod
    def _make_topic_metadata(topic_name: str, topic_type: str):
        """Build TopicMetadata across ROS 2 rosbag2_py API versions."""
        try:
            return rosbag2_py.TopicMetadata(
                name=topic_name,
                type=topic_type,
                serialization_format='cdr',
                offered_qos_profiles='',
            )
        except TypeError:
            return rosbag2_py.TopicMetadata(
                id=0,
                name=topic_name,
                type=topic_type,
                serialization_format='cdr',
                offered_qos_profiles='',
            )

    def _import_msg_type(self, msg_type_str: str):
        try:
            module_path, separator, class_name = msg_type_str.rpartition('/')
            if not separator or not module_path or not class_name:
                raise ValueError(
                    f'invalid ROS message type: {msg_type_str}'
                )
            module = importlib.import_module(module_path.replace('/', '.'))
            return getattr(module, class_name)
        except (ImportError, AttributeError, ValueError) as error:
            failure_key = f'import:{msg_type_str}:{error}'
            if failure_key not in self._warned_failures:
                self._warned_failures.add(failure_key)
                self.get_logger().warn(
                    f'Failed to import message type {msg_type_str}: {error}'
                )
            return None

    def _build_callback(self, topic_name: str):
        def callback(message):
            writer = self._writer
            if writer is None:
                return

            try:
                writer.write(
                    topic_name,
                    serialize_message(message),
                    self.get_clock().now().nanoseconds,
                )
            except Exception as error:
                self.get_logger().error(
                    f'Failed to write topic {topic_name}: {error}'
                )

        return callback

    def _close_writer(self):
        writer = self._writer
        self._writer = None
        if writer is None:
            return

        close_writer = getattr(writer, 'close', None)
        if callable(close_writer):
            close_writer()
        del writer
        gc.collect()

    def _reindex_bag(self, bag_path: str):
        storage_id = str(self.get_parameter('storage_id').value)
        storage_options = rosbag2_py.StorageOptions(
            uri=bag_path,
            storage_id=storage_id,
        )
        rosbag2_py.Reindexer().reindex(storage_options)

    @staticmethod
    def _unique_destination(log_storage_dir: str, bag_name: str):
        candidate = os.path.join(log_storage_dir, bag_name)
        suffix = 1
        while os.path.exists(candidate):
            candidate = os.path.join(
                log_storage_dir, f'{bag_name}-{suffix}'
            )
            suffix += 1
        return candidate

    def _move_completed_bag(self, bag_path: str, bag_name: str):
        log_storage_dir = os.path.expanduser(
            str(self.get_parameter('log_storage_dir').value)
        )
        max_log_bags = int(self.get_parameter('max_log_bags').value)
        os.makedirs(log_storage_dir, exist_ok=True)
        self._rotate_old_logs(log_storage_dir, max_log_bags)

        destination = self._unique_destination(
            log_storage_dir, bag_name
        )
        try:
            os.replace(bag_path, destination)
        except OSError:
            # Keep compatibility if buffer_storage_dir and log_storage_dir are
            # configured on different filesystems.
            shutil.move(bag_path, destination)
        return destination

    def _recover_stale_buffers(self, buffer_storage_dir: str):
        """Recover bags left behind by an interrupted service shutdown."""
        for entry in sorted(
            os.scandir(buffer_storage_dir),
            key=lambda item: item.name,
        ):
            if (
                not entry.is_dir()
                or not entry.name.startswith(LOG_BAG_PREFIX)
            ):
                continue

            try:
                segments = list_mcap_segments(entry.path)
                if not segments:
                    shutil.rmtree(entry.path)
                    continue

                prune_mcap_segments(entry.path, self._max_segments)
                self._reindex_bag(entry.path)
                destination = self._move_completed_bag(
                    entry.path, entry.name
                )
                self.get_logger().warn(
                    'Recovered interrupted MCAP buffer to: '
                    f'{destination}'
                )
            except Exception as error:
                self.get_logger().error(
                    f'Failed to recover stale MCAP buffer '
                    f'{entry.path}; leaving it untouched: {error}'
                )

    def _persist_ring_buffer(self):
        if self._bag_path is None or self._bag_name is None:
            return
        if not list_mcap_segments(self._bag_path):
            self.get_logger().warn('No MCAP segment exists; nothing to save')
            return

        # The writer's metadata still references segments removed while the
        # service was running. Reindex reconstructs it from the retained MCAPs.
        self._reindex_bag(self._bag_path)
        destination = self._move_completed_bag(
            self._bag_path, self._bag_name
        )

        self.get_logger().info(
            f'Saved recent {self._buffer_duration_sec:.0f}s MCAP bag to: '
            f'{destination}'
        )

        buffer_storage_dir = os.path.dirname(self._bag_path)
        try:
            os.rmdir(buffer_storage_dir)
        except OSError:
            pass

    def shutdown_recorder(self):
        if self._shutdown_complete:
            return
        self._shutdown_complete = True

        for timer in (
            self._startup_timer,
            self._scan_timer,
            self._prune_timer,
        ):
            if timer is not None:
                try:
                    timer.cancel()
                except (Exception, KeyboardInterrupt):
                    pass

        try:
            # spin() has already unwound, so no callback can enter while the
            # writer is being closed. Persist before destroying DDS entities:
            # rclpy subscription teardown can fail after SIGINT and must never
            # prevent the bag from being saved.
            self._close_writer()
            if self._bag_path is not None:
                removed = prune_mcap_segments(
                    self._bag_path, self._max_segments
                )
                for segment_name in removed:
                    self.get_logger().debug(
                        f'Removed expired MCAP segment: {segment_name}'
                    )
                self._persist_ring_buffer()
        except Exception as error:
            self.get_logger().error(
                'Failed to finalize rolling MCAP bag; the temporary buffer '
                f'was left at {self._bag_path}: {error}'
            )
        finally:
            for subscription in list(self._recorder_subs.values()):
                try:
                    self.destroy_subscription(subscription)
                except (Exception, KeyboardInterrupt):
                    pass
            self._recorder_subs.clear()
            self._registered_topics.clear()


def main(args=None):
    rclpy.init(args=args)
    node = AllTopicLogRecorder()

    try:
        rclpy.spin(node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    except RuntimeError:
        # Humble can raise from take_message() when DDS is torn down at the
        # same instant as SIGINT. Preserve real runtime failures, but treat
        # this as normal only after the ROS context has shut down.
        if rclpy.ok():
            raise
    finally:
        # systemd signals the launch cgroup and launch may forward SIGINT too.
        # A duplicate SIGINT must not interrupt MCAP close/reindex/move.
        signal.signal(signal.SIGINT, signal.SIG_IGN)
        try:
            node.shutdown_recorder()
        finally:
            node.destroy_node()
            if rclpy.ok():
                rclpy.shutdown()


if __name__ == '__main__':
    main()
