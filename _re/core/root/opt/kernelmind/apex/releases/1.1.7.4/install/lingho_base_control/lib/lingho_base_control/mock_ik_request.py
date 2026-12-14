#!/usr/bin/env python3
"""
Publish IKRequest messages with moving pelvis and feet.

This supports wholebody-mode base tests without a VR setup.

The midpoint starts at (start_x, start_y), holds for hold_sec, then ramps along
+x at ramp_speed until ramp_distance is covered, then holds.
"""

import math

import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy

from marvin_msgs.msg import IKRequest


class MockIkRequest(Node):

    def __init__(self):
        super().__init__('mock_ik_request')
        self.declare_parameter('topic', '/tj/control/ik_request/vr')
        self.declare_parameter('rate_hz', 30.0)
        self.declare_parameter('start_x', 0.1)
        self.declare_parameter('start_y', 0.0)
        self.declare_parameter('foot_half_gap', 0.1)
        self.declare_parameter('hold_sec', 3.0)
        self.declare_parameter('ramp_speed', 0.2)
        self.declare_parameter('ramp_distance', 0.5)
        self.declare_parameter('yaw_ramp_speed', 0.0)
        self.declare_parameter('yaw_ramp_angle', 0.0)

        self.topic = self.get_parameter('topic').value
        self.rate_hz = float(self.get_parameter('rate_hz').value)
        self.start_x = float(self.get_parameter('start_x').value)
        self.start_y = float(self.get_parameter('start_y').value)
        self.foot_half_gap = float(self.get_parameter('foot_half_gap').value)
        self.hold_sec = float(self.get_parameter('hold_sec').value)
        self.ramp_speed = float(self.get_parameter('ramp_speed').value)
        self.ramp_distance = float(self.get_parameter('ramp_distance').value)
        self.yaw_ramp_speed = float(self.get_parameter('yaw_ramp_speed').value)
        self.yaw_ramp_angle = float(self.get_parameter('yaw_ramp_angle').value)

        qos = QoSProfile(
            reliability=ReliabilityPolicy.RELIABLE,
            history=HistoryPolicy.KEEP_LAST,
            depth=10,
        )
        self.pub = self.create_publisher(IKRequest, self.topic, qos)
        self.t0 = self.get_clock().now()
        self.timer = self.create_timer(1.0 / self.rate_hz, self.tick)
        self.get_logger().info(
            f'mock ik request on {self.topic}: hold {self.hold_sec}s, '
            f'ramp +x {self.ramp_distance}m @ {self.ramp_speed}m/s')

    def midpoint_x(self, elapsed):
        if elapsed <= self.hold_sec:
            return self.start_x
        ramp = (elapsed - self.hold_sec) * self.ramp_speed
        return self.start_x + min(ramp, self.ramp_distance)

    def tick(self):
        elapsed = (self.get_clock().now() - self.t0).nanoseconds * 1e-9
        mx = self.midpoint_x(elapsed)
        yaw_progress = max(0.0, elapsed - self.hold_sec) * abs(self.yaw_ramp_speed)
        yaw_magnitude = min(yaw_progress, abs(self.yaw_ramp_angle))
        yaw = math.copysign(yaw_magnitude, self.yaw_ramp_angle)

        msg = IKRequest()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = 'tracking_base_link'
        msg.left_foot_pose.position.x = mx
        msg.left_foot_pose.position.y = self.start_y + self.foot_half_gap
        msg.left_foot_pose.orientation.z = math.sin(yaw / 2.0)
        msg.left_foot_pose.orientation.w = math.cos(yaw / 2.0)
        msg.right_foot_pose.position.x = mx
        msg.right_foot_pose.position.y = self.start_y - self.foot_half_gap
        msg.right_foot_pose.orientation.z = math.sin(yaw / 2.0)
        msg.right_foot_pose.orientation.w = math.cos(yaw / 2.0)
        msg.pelvis_pose.position.x = mx
        msg.pelvis_pose.position.y = self.start_y
        msg.pelvis_pose.position.z = 0.9
        msg.pelvis_pose.orientation.z = math.sin(yaw / 2.0)
        msg.pelvis_pose.orientation.w = math.cos(yaw / 2.0)
        available = [False] * 11
        available[6] = True   # pelvis
        available[7] = True   # left foot
        available[8] = True   # right foot
        msg.available = available
        self.pub.publish(msg)


def main():
    rclpy.init()
    node = MockIkRequest()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
