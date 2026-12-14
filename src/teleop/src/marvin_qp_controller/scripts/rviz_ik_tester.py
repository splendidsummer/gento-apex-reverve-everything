#!/usr/bin/env python3
"""RViz interactive-marker tester for the QP controller.

Shows one draggable 6-DOF marker per IK task (left_hand / right_hand / torso /
head / pelvis, per the robot's ik_tasks.yaml). Once the first joint_feedback
arrives, every target starts active at the robot's current pose (FK), so the
streamed marvin_msgs/IKRequest has available=true for all targets from the
first frame; dragging a marker moves that target. A right-click menu releases
a target back to following the robot (available=false, dragging re-activates)
or calls control/go_home.

Poses are expressed in marker_frame_id and written to IKRequest.header.frame_id;
qp_controller_ros2_wrapper converts them into the solver world frame and
re-expresses relative_frame tasks against their root itself.

The QP joint command outputs (control/joint_cmd_A/B/body/head) are also
republished as a sensor_msgs/JointState on joint_states_cmd (URDF joint
names), which drives a second robot_state_publisher (frame_prefix cmd/) to
show the commanded state as a semi-transparent robot model in RViz.
"""

import os

import numpy as np
import pinocchio as pin
import rclpy
import yaml
from ament_index_python.packages import get_package_share_directory
from geometry_msgs.msg import Pose
from interactive_markers.interactive_marker_server import InteractiveMarkerServer
from interactive_markers.menu_handler import MenuHandler
from marvin_msgs.msg import (
    IKRequest,
    JointcmdArm,
    JointcmdBody,
    JointcmdHead,
    Jointfeedback,
)
from sensor_msgs.msg import JointState
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, HistoryPolicy, QoSProfile, ReliabilityPolicy
from std_srvs.srv import Trigger
from visualization_msgs.msg import (
    InteractiveMarker,
    InteractiveMarkerControl,
    InteractiveMarkerFeedback,
    Marker,
)

# IKRequest slot per task name: (pose field, available[] index), mirroring
# qp_controller_ros2_wrapper.cpp ik_request_callback.
TASK_SLOTS = {
    'left_hand': ('left_hand_pose', 0),
    'right_hand': ('right_hand_pose', 1),
    'left_elbow': ('left_elbow_pose', 2),
    'right_elbow': ('right_elbow_pose', 3),
    'torso': ('torso_pose', 4),
    'head': ('head_pose', 5),
    'pelvis': ('pelvis_pose', 6),
}

# URDF joint names (Gento_Luna_v2_URDF.urdf) in the qp joint-vector order
# body(6) + head + left_arm(7) + right_arm(7); override via parameters for
# other robots.
DEFAULT_BODY_JOINTS = [
    'Leg_J1_Joint', 'Leg_J2_Joint', 'Leg_J3_Joint',
    'Leg_J4_Joint', 'Leg_J5_Joint', 'Leg_J6_Joint',
]
DEFAULT_HEAD_JOINTS = ['Head_J1_joint', 'Head_J2_joint']
DEFAULT_LEFT_ARM_JOINTS = [
    'Arm_L1_Joint', 'Arm_L2_Joint', 'Arm_L3_Joint', 'Arm_L4_Joint',
    'Arm_L5_Joint', 'Arm_L6_Joint', 'Arm_L7_Joint',
]
DEFAULT_RIGHT_ARM_JOINTS = [
    'Arm_R1_Joint', 'Arm_R2_Joint', 'Arm_R3_Joint', 'Arm_R4_Joint',
    'Arm_R5_Joint', 'Arm_R6_Joint', 'Arm_R7_Joint',
]

TASK_COLORS = {
    'left_hand': (0.1, 0.8, 0.2),
    'right_hand': (0.9, 0.2, 0.2),
    'left_elbow': (0.4, 0.9, 0.6),
    'right_elbow': (0.9, 0.6, 0.4),
    'torso': (0.2, 0.4, 0.9),
    'head': (0.9, 0.8, 0.1),
    'pelvis': (0.7, 0.3, 0.9),
}


def resolve_mjcf_include(scene_file):
    """Mirror resolve_pinocchio_mjcf_model_file in qp_controller_core.cpp:
    if the scene xml has an <include file=...>, load that file instead."""
    try:
        with open(scene_file) as handle:
            text = handle.read()
    except OSError:
        return scene_file
    include_pos = text.find('<include')
    if include_pos < 0:
        return scene_file
    file_pos = text.find('file=', include_pos)
    if file_pos < 0:
        return scene_file
    quote = text[file_pos + 5]
    if quote not in '"\'':
        return scene_file
    end = text.find(quote, file_pos + 6)
    if end < 0:
        return scene_file
    include_file = text[file_pos + 6:end]
    if os.path.isabs(include_file):
        return include_file
    return os.path.normpath(os.path.join(os.path.dirname(scene_file), include_file))


def pose_moved(previous, current, lin_tol=1e-3, ang_tol=1e-3):
    """True when current differs from previous by more than the tolerances
    (meters / quaternion distance)."""
    if previous is None:
        return True
    if (abs(previous.position.x - current.position.x) > lin_tol or
            abs(previous.position.y - current.position.y) > lin_tol or
            abs(previous.position.z - current.position.z) > lin_tol):
        return True
    dot = (previous.orientation.x * current.orientation.x +
           previous.orientation.y * current.orientation.y +
           previous.orientation.z * current.orientation.z +
           previous.orientation.w * current.orientation.w)
    return 1.0 - abs(dot) > ang_tol


def se3_to_pose(m):
    xyzquat = pin.SE3ToXYZQUAT(m)
    pose = Pose()
    pose.position.x, pose.position.y, pose.position.z = xyzquat[:3]
    (pose.orientation.x, pose.orientation.y,
     pose.orientation.z, pose.orientation.w) = xyzquat[3:]
    return pose


class RvizIkTester(Node):
    def __init__(self):
        super().__init__('rviz_ik_tester')
        self.declare_parameter('robot', 'luna_v2')
        self.declare_parameter('ik_request_topic', 'control/ik_request')
        self.declare_parameter('publish_rate_hz', 50.0)
        # Marker "follow robot" sync is throttled well below the ik_request
        # rate: pushing setPose every tick floods RViz's interactive-marker
        # sync (dropped update -> "Update sequence number is out of order"
        # -> full re-init loop).
        self.declare_parameter('marker_update_rate_hz', 10.0)
        self.declare_parameter('marker_frame_id', 'base_link')
        self.declare_parameter('joint_feedback_topic', 'info/joint_feedback')
        # QP joint command outputs -> republished as sensor_msgs/JointState on
        # joint_states_cmd_topic for the semi-transparent "cmd" robot model.
        self.declare_parameter('joint_cmd_prefix', 'control')
        self.declare_parameter('joint_states_cmd_topic', 'joint_states_cmd')
        self.declare_parameter('body_joint_names', DEFAULT_BODY_JOINTS)
        self.declare_parameter('head_joint_names', DEFAULT_HEAD_JOINTS)
        self.declare_parameter('left_arm_joint_names', DEFAULT_LEFT_ARM_JOINTS)
        self.declare_parameter('right_arm_joint_names', DEFAULT_RIGHT_ARM_JOINTS)

        robot = self.get_parameter('robot').value
        self.frame_id = self.get_parameter('marker_frame_id').value
        rate = max(1.0, self.get_parameter('publish_rate_hz').value)

        self.model, self.tasks = self.load_model(robot)
        self.data = self.model.createData()
        if self.model.nq < 20:
            raise RuntimeError(
                f'model nq={self.model.nq} < 20; joint_feedback mapping '
                '(body 6 + head + arms 14) does not fit')
        self.head_count = min(3, self.model.nq - 20)

        self.q = pin.neutral(self.model)
        self.have_feedback = False
        self.targets_initialized = False
        # task name -> latest target world pose; presence means "active"
        self.active_targets = {}
        self.fk_poses = {}
        self.pushed_poses = {}
        self.next_marker_sync_time = 0.0
        self.marker_sync_period = 1.0 / max(
            1.0, self.get_parameter('marker_update_rate_hz').value)
        self.update_fk()

        ik_request_qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            durability=DurabilityPolicy.VOLATILE,
            history=HistoryPolicy.KEEP_LAST, depth=1)
        feedback_qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            durability=DurabilityPolicy.VOLATILE,
            history=HistoryPolicy.KEEP_LAST, depth=1)

        self.ik_request_pub = self.create_publisher(
            IKRequest, self.get_parameter('ik_request_topic').value, ik_request_qos)
        self.create_subscription(
            Jointfeedback, self.get_parameter('joint_feedback_topic').value,
            self.joint_feedback_callback, feedback_qos)
        self.go_home_client = self.create_client(Trigger, 'control/go_home')

        # Ghost model: mirror the QP joint command outputs as a JointState so a
        # second robot_state_publisher (frame_prefix cmd/) can display them.
        self.cmd_part_names = {
            'body': list(self.get_parameter('body_joint_names').value),
            'head': list(self.get_parameter('head_joint_names').value),
            'left': list(self.get_parameter('left_arm_joint_names').value),
            'right': list(self.get_parameter('right_arm_joint_names').value),
        }
        self.cmd_joint_names = [
            name for part in ('body', 'head', 'left', 'right')
            for name in self.cmd_part_names[part]]
        # part -> latest commanded positions; None until first message
        self.cmd_positions = {'body': None, 'head': None, 'left': None, 'right': None}
        self.joint_states_cmd_pub = self.create_publisher(
            JointState, self.get_parameter('joint_states_cmd_topic').value, 10)
        cmd_prefix = self.get_parameter('joint_cmd_prefix').value.rstrip('/')
        for topic, msg_type, part in (
            ('joint_cmd_A', JointcmdArm, 'left'),
            ('joint_cmd_B', JointcmdArm, 'right'),
            ('joint_cmd_body', JointcmdBody, 'body'),
            ('joint_cmd_head', JointcmdHead, 'head'),
        ):
            self.create_subscription(
                msg_type, f'{cmd_prefix}/{topic}',
                lambda msg, part=part: self.cmd_positions.__setitem__(
                    part, list(msg.positions)),
                feedback_qos)

        self.server = InteractiveMarkerServer(self, 'qp_ik_tester')
        self.menu = MenuHandler()
        self.menu.insert('Release (follow robot)', callback=self.on_release)
        self.menu.insert('Release all', callback=self.on_release_all)
        self.menu.insert('Call go_home', callback=self.on_go_home)
        for name in self.tasks:
            self.make_marker(name)
        self.server.applyChanges()

        self.create_timer(1.0 / rate, self.tick)
        self.get_logger().info(
            f'rviz_ik_tester ready: robot={robot}, targets={list(self.tasks)}, '
            f'publishing {self.get_parameter("ik_request_topic").value} at {rate:.0f} Hz '
            '(waiting for joint_feedback before first publish)')

    def load_model(self, robot):
        package_path = get_package_share_directory('marvin_qp_controller')
        description_path = get_package_share_directory('marvin_description')
        with open(os.path.join(package_path, 'config', robot, 'robot_param.yaml')) as handle:
            params = yaml.safe_load(handle)['/**']['ros__parameters']
        scene = params.get('mink_scene_file', 'scene_teleop_ultra.xml')
        if not os.path.isabs(scene):
            scene = os.path.join(description_path, 'mjcf', scene)
        model = pin.buildModelFromMJCF(resolve_mjcf_include(scene))

        ik_tasks_file = params.get('ik_tasks_file', 'ik_tasks.yaml')
        if '/' not in ik_tasks_file:
            ik_tasks_file = os.path.join(robot, ik_tasks_file)
        with open(os.path.join(package_path, 'config', ik_tasks_file)) as handle:
            entries = yaml.safe_load(handle).get('tasks', [])

        tasks = {}
        for entry in entries:
            name = entry.get('name', '')
            frame = entry.get('frame_name', '')
            if name not in TASK_SLOTS or not frame:
                continue
            if not model.existFrame(frame):
                self.get_logger().warning(f'task {name}: frame {frame} not in model, skipped')
                continue
            tasks[name] = model.getFrameId(frame)
        if not tasks:
            raise RuntimeError('no usable IK tasks found in ' + ik_tasks_file)
        return model, tasks

    def joint_feedback_callback(self, msg):
        q = self.q.copy()
        q[0:6] = msg.body_positions[:6]
        q[6:6 + self.head_count] = msg.head_positions[:self.head_count]
        offset = 6 + self.head_count
        q[offset:offset + 7] = msg.arm_positions[0:7]
        q[offset + 7:offset + 14] = msg.arm_positions[7:14]
        self.q = q
        if not self.have_feedback:
            self.have_feedback = True
            self.get_logger().info('first joint_feedback received; streaming ik_request')

    def update_fk(self):
        pin.framesForwardKinematics(self.model, self.data, self.q)
        for name, fid in self.tasks.items():
            self.fk_poses[name] = se3_to_pose(self.data.oMf[fid])

    def make_marker(self, name):
        marker = InteractiveMarker()
        marker.header.frame_id = self.frame_id
        marker.name = name
        marker.description = name
        marker.scale = 0.18
        marker.pose = self.fk_poses[name]

        sphere = Marker()
        sphere.type = Marker.SPHERE
        sphere.scale.x = sphere.scale.y = sphere.scale.z = 0.05
        r, g, b = TASK_COLORS.get(name, (0.0, 0.5, 1.0))
        sphere.color.r, sphere.color.g, sphere.color.b = r, g, b
        sphere.color.a = 0.9

        center = InteractiveMarkerControl()
        center.always_visible = True
        center.interaction_mode = InteractiveMarkerControl.BUTTON
        center.markers.append(sphere)
        marker.controls.append(center)

        for orientation, axis in (
            ((1.0, 1.0, 0.0, 0.0), 'x'),
            ((1.0, 0.0, 1.0, 0.0), 'y'),
            ((1.0, 0.0, 0.0, 1.0), 'z'),
        ):
            for mode, prefix in (
                (InteractiveMarkerControl.ROTATE_AXIS, 'rotate'),
                (InteractiveMarkerControl.MOVE_AXIS, 'move'),
            ):
                control = InteractiveMarkerControl()
                (control.orientation.w, control.orientation.x,
                 control.orientation.y, control.orientation.z) = orientation
                control.name = f'{prefix}_{axis}'
                control.interaction_mode = mode
                marker.controls.append(control)

        self.server.insert(marker, feedback_callback=self.on_feedback)
        self.menu.apply(self.server, name)

    def on_feedback(self, feedback):
        if feedback.event_type == InteractiveMarkerFeedback.POSE_UPDATE:
            if feedback.marker_name not in self.active_targets:
                self.get_logger().info(f'{feedback.marker_name} activated by drag')
            self.active_targets[feedback.marker_name] = feedback.pose

    def on_release(self, feedback):
        if self.active_targets.pop(feedback.marker_name, None) is not None:
            self.get_logger().info(f'{feedback.marker_name} released (follows robot)')

    def on_release_all(self, feedback):
        if self.active_targets:
            self.get_logger().info('all targets released')
        self.active_targets.clear()

    def on_go_home(self, feedback):
        if not self.go_home_client.service_is_ready():
            self.get_logger().warning('control/go_home service not available')
            return
        self.get_logger().info('calling control/go_home ...')
        future = self.go_home_client.call_async(Trigger.Request())
        future.add_done_callback(
            lambda f: self.get_logger().info(f'go_home: {f.result().message}'))

    def sync_markers_to_fk(self):
        now = self.get_clock().now().nanoseconds * 1e-9
        if now < self.next_marker_sync_time:
            return
        self.next_marker_sync_time = now + self.marker_sync_period
        changed = False
        for name in self.tasks:
            if name in self.active_targets:
                self.pushed_poses.pop(name, None)
                continue
            pose = self.fk_poses[name]
            if not pose_moved(self.pushed_poses.get(name), pose):
                continue
            self.server.setPose(name, pose)
            self.pushed_poses[name] = pose
            changed = True
        if changed:
            self.server.applyChanges()

    def activate_all_at_fk(self):
        # All targets start active at the robot's current pose so the streamed
        # ik_request holds position with available=true from the first frame.
        for name in self.tasks:
            self.active_targets[name] = self.fk_poses[name]
            self.server.setPose(name, self.fk_poses[name])
        self.server.applyChanges()
        self.targets_initialized = True
        self.get_logger().info('all targets active at current robot pose')

    def publish_joint_states_cmd(self):
        # Fall back to the measured configuration until the QP has published a
        # command for a part, so the ghost model starts on the real robot.
        offset = 6 + self.head_count
        fallback = {
            'body': self.q[0:6],
            'head': self.q[6:6 + self.head_count],
            'left': self.q[offset:offset + 7],
            'right': self.q[offset + 7:offset + 14],
        }
        positions = []
        for part in ('body', 'head', 'left', 'right'):
            values = self.cmd_positions[part]
            if values is None:
                values = fallback[part]
            # Truncate per part: e.g. JointcmdHead always carries 3 values but
            # luna_v2 only has 2 head joints.
            count = len(self.cmd_part_names[part])
            positions.extend(float(v) for v in values[:count])
        msg = JointState()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.name = self.cmd_joint_names
        msg.position = positions
        self.joint_states_cmd_pub.publish(msg)

    def tick(self):
        if not self.have_feedback:
            return
        self.update_fk()
        if not self.targets_initialized:
            self.activate_all_at_fk()
        self.sync_markers_to_fk()
        self.publish_joint_states_cmd()

        msg = IKRequest()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = self.frame_id
        for name in self.tasks:
            field, index = TASK_SLOTS[name]
            active_pose = self.active_targets.get(name)
            setattr(msg, field, active_pose if active_pose else self.fk_poses[name])
            msg.available[index] = active_pose is not None
        msg.joint_state.position = [float(v) for v in self.q]
        self.ik_request_pub.publish(msg)


def main():
    rclpy.init()
    node = RvizIkTester()
    try:
        rclpy.spin(node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    finally:
        # A second Ctrl-C (terminal sends SIGINT to the whole process group in
        # addition to ros2 launch forwarding one) may land during cleanup.
        try:
            rclpy.try_shutdown()
        except (KeyboardInterrupt, ExternalShutdownException):
            pass


if __name__ == '__main__':
    main()
