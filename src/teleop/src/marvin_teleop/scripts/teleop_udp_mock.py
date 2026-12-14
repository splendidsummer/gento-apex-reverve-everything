#!/usr/bin/env python3
import json
import math
import socket
import struct
import threading
import time

import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy
from std_msgs.msg import Bool


TRACKED_KEYPOINTS = [
    'pelvis',
    'torso',
    'left_hip',
    'right_hip',
    'left_shoulder',
    'right_shoulder',
    'head',
    'left_knee',
    'right_knee',
    'left_elbow',
    'right_elbow',
    'left_hand',
    'right_hand',
    'left_foot',
    'right_foot',
]


def control_qos_profile():
    return QoSProfile(
        # controller_udp's footkey subscription requests reliable delivery.
        reliability=ReliabilityPolicy.RELIABLE,
        durability=DurabilityPolicy.VOLATILE,
        history=HistoryPolicy.KEEP_LAST,
        depth=1,
    )


def pose_dict(px, py, pz, qx=0.0, qy=0.0, qz=0.0, qw=1.0, **extra):
    msg = {
        'px': float(px),
        'py': float(py),
        'pz': float(pz),
        'qx': float(qx),
        'qy': float(qy),
        'qz': float(qz),
        'qw': float(qw),
    }
    msg.update(extra)
    return msg


class TeleopUdpMockNode(Node):
    def __init__(self):
        super().__init__('teleop_udp_mock')

        self.declare_parameter('udp_host', '127.0.0.1')
        self.declare_parameter('tcp_host', '127.0.0.1')
        self.declare_parameter('left_udp_port', 9000)
        self.declare_parameter('right_udp_port', 9001)
        self.declare_parameter('body_udp_port', 9004)
        self.declare_parameter('tcp_port', 9010)
        self.declare_parameter('send_rate_hz', 60.0)
        self.declare_parameter('tcp_heartbeat_hz', 2.0)
        self.declare_parameter('publish_footkey', True)
        self.declare_parameter('footkey_value', True)
        self.declare_parameter('footkey_rate_hz', 10.0)
        self.declare_parameter('enable_motion', True)
        self.declare_parameter('motion_amplitude', 0.2)
        self.declare_parameter('motion_frequency_hz', 0.1)
        self.declare_parameter('body_motion_amplitude', 0.03)
        self.declare_parameter('left_base', [0.45, 0.35, 1.05])
        self.declare_parameter('right_base', [0.45, -0.35, 1.05])
        self.declare_parameter('trigger_value', 0.0)
        self.declare_parameter('grip', True)
        self.declare_parameter('button_x', False)
        self.declare_parameter('body_user_height', 1.65)

        self.udp_host = str(self.get_parameter('udp_host').value)
        self.tcp_host = str(self.get_parameter('tcp_host').value)
        self.left_udp_port = int(self.get_parameter('left_udp_port').value)
        self.right_udp_port = int(self.get_parameter('right_udp_port').value)
        self.body_udp_port = int(self.get_parameter('body_udp_port').value)
        self.tcp_port = int(self.get_parameter('tcp_port').value)
        self.send_rate_hz = max(1.0, float(self.get_parameter('send_rate_hz').value))
        self.tcp_heartbeat_hz = max(0.1, float(self.get_parameter('tcp_heartbeat_hz').value))
        self.publish_footkey = bool(self.get_parameter('publish_footkey').value)
        self.footkey_value = bool(self.get_parameter('footkey_value').value)
        self.footkey_rate_hz = max(1.0, float(self.get_parameter('footkey_rate_hz').value))
        self.enable_motion = bool(self.get_parameter('enable_motion').value)
        self.motion_amplitude = float(self.get_parameter('motion_amplitude').value)
        self.motion_frequency_hz = float(self.get_parameter('motion_frequency_hz').value)
        self.body_motion_amplitude = float(self.get_parameter('body_motion_amplitude').value)
        self.left_base = [float(v) for v in self.get_parameter('left_base').value]
        self.right_base = [float(v) for v in self.get_parameter('right_base').value]
        self.trigger_value = float(self.get_parameter('trigger_value').value)
        self.grip = bool(self.get_parameter('grip').value)
        self.button_x = bool(self.get_parameter('button_x').value)
        self.body_user_height = float(self.get_parameter('body_user_height').value)

        self.udp_sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.tcp_sock = None
        self.tcp_lock = threading.Lock()
        self.running = True
        self.start_time = time.monotonic()

        self.footkey_pub = self.create_publisher(
            Bool, 'control/footkey', control_qos_profile())
        self.send_timer = self.create_timer(1.0 / self.send_rate_hz, self.send_udp_messages)
        self.footkey_timer = self.create_timer(1.0 / self.footkey_rate_hz, self.publish_footkey_msg)
        self.tcp_thread = threading.Thread(target=self.tcp_heartbeat_loop, daemon=True)
        self.tcp_thread.start()

        self.get_logger().info(
            'Teleop UDP mock started: '
            f'UDP {self.udp_host}:{self.left_udp_port}/{self.right_udp_port}/{self.body_udp_port}, '
            f'TCP {self.tcp_host}:{self.tcp_port}'
        )

    def elapsed(self):
        return time.monotonic() - self.start_time

    def tcp_heartbeat_loop(self):
        period = 1.0 / self.tcp_heartbeat_hz
        while self.running and rclpy.ok():
            try:
                with socket.create_connection((self.tcp_host, self.tcp_port), timeout=2.0) as sock:
                    sock.settimeout(2.0)
                    with self.tcp_lock:
                        self.tcp_sock = sock
                    self.get_logger().info('Connected to controller_udp TCP heartbeat gate')
                    while self.running and rclpy.ok():
                        try:
                            # Current controller_udp uses the framed headset
                            # protocol: head, command, little-endian body size,
                            # body, end. An empty heartbeat requests a reply.
                            sock.sendall(b'\x3f\x23' + struct.pack('<I', 0) + b'\xa5')
                            response = sock.recv(64)
                            if not response:
                                break
                        except OSError:
                            break
                        time.sleep(period)
            except OSError as exc:
                self.get_logger().warn(
                    f'Waiting for controller_udp TCP server {self.tcp_host}:{self.tcp_port}: {exc}',
                    throttle_duration_sec=2.0,
                )
                time.sleep(1.0)
            finally:
                with self.tcp_lock:
                    self.tcp_sock = None

    def publish_footkey_msg(self):
        if not self.publish_footkey:
            return
        self.footkey_pub.publish(Bool(data=self.footkey_value))

    def send_udp_messages(self):
        left_msg, right_msg = self.hand_messages()
        body_msg = self.body_message()
        self.send_json(left_msg, self.left_udp_port)
        self.send_json(right_msg, self.right_udp_port)
        self.send_json(body_msg, self.body_udp_port)

    def send_json(self, payload, port):
        data = json.dumps(payload, separators=(',', ':')).encode('utf-8')
        self.udp_sock.sendto(data, (self.udp_host, int(port)))

    def hand_messages(self):
        left_pos, right_pos = self.hand_positions()
        left = pose_dict(
            left_pos[0],
            left_pos[1],
            left_pos[2],
            grip=self.grip,
            triggerValue=self.trigger_value,
            buttonX=self.button_x,
        )
        right = pose_dict(
            right_pos[0],
            right_pos[1],
            right_pos[2],
            grip=self.grip,
            triggerValue=self.trigger_value,
            buttonX=False,
        )
        return left, right

    def hand_positions(self):
        t = self.elapsed()
        phase = 2.0 * math.pi * self.motion_frequency_hz * t
        if not self.enable_motion:
            return tuple(self.left_base), tuple(self.right_base)

        dx = 0.5+ 0.5 * self.motion_amplitude * math.sin(phase)
        dz = 0.0 * self.motion_amplitude * math.sin(phase + math.pi / 2.0)
        dy = 0.0 * self.motion_amplitude * math.sin(phase + math.pi / 3.0)
        left = (
            self.left_base[0] + dx,
            self.left_base[1] + dy,
            self.left_base[2] + dz,
        )
        right = (
            self.right_base[0] + dx,
            self.right_base[1] - dy,
            self.right_base[2] + dz,
        )
        return left, right

    def body_message(self):
        t = self.elapsed()
        phase = 2.0 * math.pi * self.motion_frequency_hz * t
        left_hand, right_hand = self.hand_positions()
        amp = self.body_motion_amplitude if self.enable_motion else 0.0
        sway_x = amp * math.sin(phase)
        sway_y = 0.4 * amp * math.sin(phase + math.pi / 2.0)
        breathe_z = 0.35 * amp * math.sin(phase * 1.7)
        knee_phase = math.sin(phase + math.pi / 4.0)
        foot_phase = math.sin(phase + math.pi)
        points = {
            'pelvis': (0.0 + sway_x, 0.0 + sway_y, 0.90),
            'torso': (0.03 + sway_x, 0.0 + 0.8 * sway_y, 1.20 + breathe_z),
            'head': (0.06 + 1.1 * sway_x, 0.0 + 0.7 * sway_y, 1.55 + 1.2 * breathe_z),
            'left_hip': (0.0 + sway_x, 0.12 + sway_y, 0.88),
            'right_hip': (0.0 + sway_x, -0.12 + sway_y, 0.88),
            'left_shoulder': (0.05 + 1.1 * sway_x, 0.28 + 0.6 * sway_y, 1.32 + breathe_z),
            'right_shoulder': (0.05 + 1.1 * sway_x, -0.28 + 0.6 * sway_y, 1.32 + breathe_z),
            'left_elbow': (0.25 + 0.8 * sway_x, 0.38 + 0.6 * sway_y, 1.12 + 0.5 * breathe_z),
            'right_elbow': (0.25 + 0.8 * sway_x, -0.38 + 0.6 * sway_y, 1.12 + 0.5 * breathe_z),
            'left_hand': left_hand,
            'right_hand': right_hand,
            'left_knee': (-0.02 + 0.6 * sway_x, 0.10 + sway_y, 0.48 + 0.3 * amp * knee_phase),
            'right_knee': (-0.02 + 0.6 * sway_x, -0.10 + sway_y, 0.48 - 0.3 * amp * knee_phase),
            'left_foot': (0.05 + 0.3 * sway_x, 0.11 + 0.5 * sway_y, 0.05 + 0.15 * amp * foot_phase),
            'right_foot': (0.05 + 0.3 * sway_x, -0.11 + 0.5 * sway_y, 0.05 - 0.15 * amp * foot_phase),
        }
        msg = {'user_height': self.body_user_height}
        for name in TRACKED_KEYPOINTS:
            px, py, pz = points[name]
            msg[name] = pose_dict(px, py, pz)
        return msg

    def destroy_node(self):
        self.running = False
        try:
            self.udp_sock.close()
        except OSError:
            pass
        with self.tcp_lock:
            sock = self.tcp_sock
        if sock is not None:
            try:
                sock.close()
            except OSError:
                pass
        self.tcp_thread.join(timeout=0.5)
        super().destroy_node()


def main(args=None):
    rclpy.init(args=args)
    node = TeleopUdpMockNode()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
