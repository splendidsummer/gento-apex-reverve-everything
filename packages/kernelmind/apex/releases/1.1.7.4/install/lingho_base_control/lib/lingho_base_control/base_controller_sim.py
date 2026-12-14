#!/usr/bin/env python3
"""
Closed-loop simulator for lingho_base_control.

Publishes /controller/odom, publishes one target PoseStamped from target_x/target_y,
subscribes to /cmd_vel, and integrates an omnidirectional base in 2D.
"""

import math
from collections import deque

import rclpy
from geometry_msgs.msg import PoseStamped, TwistStamped
from move.msg import State
from nav_msgs.msg import Odometry
from rclpy.node import Node


def wrap_angle(angle: float) -> float:
    while angle > math.pi:
        angle -= 2.0 * math.pi
    while angle < -math.pi:
        angle += 2.0 * math.pi
    return angle


class BaseControllerSim(Node):
    def __init__(self):
        super().__init__('base_controller_sim')

        self.declare_parameter('odom_topic', '/controller/odom')
        self.declare_parameter('state_topic', 'move/State')
        self.declare_parameter('local_state_topic', 'info/base_local_state')
        self.declare_parameter('target_topic', '/target_pose')
        self.declare_parameter('cmd_vel_topic', 'move/AutoMoveCmd')
        self.declare_parameter('manual_cmd_topic', 'move/ManualMoveCmd')
        # 'auto' | 'manual' | 'latest' — which command channel drives the sim
        self.declare_parameter('cmd_source', 'latest')
        # publish the sim's own /target_pose (classic point-to-point test);
        # disable for teleop tests where base_teleop owns the target
        self.declare_parameter('publish_target', True)
        self.declare_parameter('target_x', 1.0)
        self.declare_parameter('target_y', 0.0)
        self.declare_parameter('target_yaw', 0.0)
        self.declare_parameter('initial_x', 0.0)
        self.declare_parameter('initial_y', 0.0)
        self.declare_parameter('initial_yaw', 0.0)
        self.declare_parameter('sim_frequency', 100.0)
        self.declare_parameter('target_publish_delay', 0.25)
        self.declare_parameter('goal_tolerance_pos', 0.05)
        self.declare_parameter('goal_tolerance_yaw', 0.05)
        self.declare_parameter('timeout_sec', 20.0)
        self.declare_parameter('auto_shutdown', True)
        self.declare_parameter('log_frequency', 2.0)
        # Optional chassis non-idealities used by wholebody closure tests.
        self.declare_parameter('cmd_delay', 0.0)
        self.declare_parameter('steering_rate_limit', 0.0)
        self.declare_parameter('heading_settle_time', 0.0)

        self.odom_topic = self.get_parameter('odom_topic').value
        self.state_topic = self.get_parameter('state_topic').value
        self.local_state_topic = self.get_parameter('local_state_topic').value
        self.target_topic = self.get_parameter('target_topic').value
        self.cmd_vel_topic = self.get_parameter('cmd_vel_topic').value
        self.manual_cmd_topic = self.get_parameter('manual_cmd_topic').value
        self.cmd_source = str(self.get_parameter('cmd_source').value)
        self.publish_target = bool(self.get_parameter('publish_target').value)

        self.target_x = float(self.get_parameter('target_x').value)
        self.target_y = float(self.get_parameter('target_y').value)
        self.target_yaw = float(self.get_parameter('target_yaw').value)
        self.x = float(self.get_parameter('initial_x').value)
        self.y = float(self.get_parameter('initial_y').value)
        self.yaw = float(self.get_parameter('initial_yaw').value)

        sim_frequency = float(self.get_parameter('sim_frequency').value)
        target_publish_delay = float(self.get_parameter('target_publish_delay').value)
        self.goal_tolerance_pos = float(self.get_parameter('goal_tolerance_pos').value)
        self.goal_tolerance_yaw = float(self.get_parameter('goal_tolerance_yaw').value)
        self.timeout_sec = float(self.get_parameter('timeout_sec').value)
        self.auto_shutdown = bool(self.get_parameter('auto_shutdown').value)
        log_frequency = float(self.get_parameter('log_frequency').value)
        self.cmd_delay = max(0.0, float(self.get_parameter('cmd_delay').value))
        self.steering_rate_limit = max(
            0.0, float(self.get_parameter('steering_rate_limit').value))
        self.heading_settle_time = max(
            0.0, float(self.get_parameter('heading_settle_time').value))

        self.vx_body = 0.0
        self.vy_body = 0.0
        self.wz = 0.0
        self.auto_cmd = (0.0, 0.0, 0.0)
        self.manual_cmd = (0.0, 0.0, 0.0)
        self.auto_cmd_time = None
        self.manual_cmd_time = None
        self.commanded_cmd = (0.0, 0.0, 0.0)
        self.delayed_commands = deque()
        self.heading_hold_until = None
        self.local_x = None
        self.local_y = None
        self.local_yaw = None
        self.target_sent = False
        self.done = False
        self.start_time = self.get_clock().now()
        self.last_step_time = self.start_time
        self.last_log_time = self.start_time
        self.log_period = 1.0 / log_frequency if log_frequency > 0.0 else 0.0

        self.odom_pub = self.create_publisher(Odometry, self.odom_topic, 10)
        self.state_pub = self.create_publisher(State, self.state_topic, 10)
        self.target_pub = self.create_publisher(PoseStamped, self.target_topic, 10)
        self.cmd_sub = self.create_subscription(
            TwistStamped, self.cmd_vel_topic, self._auto_cmd_cb, 10)
        self.manual_cmd_sub = self.create_subscription(
            TwistStamped, self.manual_cmd_topic, self._manual_cmd_cb, 10)
        self.local_state_sub = self.create_subscription(
            State, self.local_state_topic, self._local_state_cb, 10)

        self.sim_timer = self.create_timer(1.0 / sim_frequency, self._sim_step)
        self.target_timer = None
        if self.publish_target:
            self.target_timer = self.create_timer(target_publish_delay, self._publish_target_once)

        self.get_logger().info(
            'Simulator started: target=(%.3f, %.3f, %.3f rad), state=%s, cmd=%s'
            % (self.target_x, self.target_y, self.target_yaw,
               self.state_topic, self.cmd_vel_topic))

    def _auto_cmd_cb(self, msg: TwistStamped):
        self.auto_cmd = (msg.twist.linear.x, msg.twist.linear.y, msg.twist.angular.z)
        self.auto_cmd_time = self.get_clock().now()
        self._select_cmd()

    def _manual_cmd_cb(self, msg: TwistStamped):
        self.manual_cmd = (msg.twist.linear.x, msg.twist.linear.y, msg.twist.angular.z)
        self.manual_cmd_time = self.get_clock().now()
        self._select_cmd()

    def _select_cmd(self):
        if self.cmd_source == 'auto':
            cmd = self.auto_cmd
        elif self.cmd_source == 'manual':
            cmd = self.manual_cmd
        else:  # 'latest': most recently received channel wins
            if self.manual_cmd_time is None:
                cmd = self.auto_cmd
            elif self.auto_cmd_time is None:
                cmd = self.manual_cmd
            elif self.manual_cmd_time >= self.auto_cmd_time:
                cmd = self.manual_cmd
            else:
                cmd = self.auto_cmd
        apply_time = self.get_clock().now().nanoseconds + int(self.cmd_delay * 1.0e9)
        self.delayed_commands.append((apply_time, cmd))

    def _update_applied_cmd(self, now, dt):
        now_ns = now.nanoseconds
        while self.delayed_commands and self.delayed_commands[0][0] <= now_ns:
            _, self.commanded_cmd = self.delayed_commands.popleft()

        desired_vx, desired_vy, desired_wz = self.commanded_cmd
        current_speed = math.hypot(self.vx_body, self.vy_body)
        desired_speed = math.hypot(desired_vx, desired_vy)
        if current_speed > 1.0e-4 and desired_speed > 1.0e-4:
            current_heading = math.atan2(self.vy_body, self.vx_body)
            desired_heading = math.atan2(desired_vy, desired_vx)
            heading_change = abs(wrap_angle(desired_heading - current_heading))
            if heading_change > 0.5 * math.pi and self.heading_hold_until is None:
                self.heading_hold_until = now_ns + int(self.heading_settle_time * 1.0e9)

        if self.heading_hold_until is not None:
            if now_ns < self.heading_hold_until:
                self.vx_body = 0.0
                self.vy_body = 0.0
                self.wz = 0.0
                return
            self.heading_hold_until = None

        if self.steering_rate_limit > 0.0 and current_speed > 1.0e-4 and desired_speed > 1.0e-4:
            current_heading = math.atan2(self.vy_body, self.vx_body)
            desired_heading = math.atan2(desired_vy, desired_vx)
            heading_error = wrap_angle(desired_heading - current_heading)
            max_heading_step = self.steering_rate_limit * max(0.0, dt)
            heading = current_heading + max(
                -max_heading_step, min(max_heading_step, heading_error))
            self.vx_body = desired_speed * math.cos(heading)
            self.vy_body = desired_speed * math.sin(heading)
        else:
            self.vx_body = desired_vx
            self.vy_body = desired_vy
        self.wz = desired_wz

    def _local_state_cb(self, msg: State):
        self.local_x = msg.odometry.position.x
        self.local_y = msg.odometry.position.y
        self.local_yaw = msg.odometry.orientation.w

    def _publish_target_once(self):
        if self.target_sent:
            return

        msg = PoseStamped()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = 'odom'
        msg.pose.position.x = self.target_x
        msg.pose.position.y = self.target_y
        msg.pose.position.z = 0.0
        msg.pose.orientation.z = math.sin(self.target_yaw / 2.0)
        msg.pose.orientation.w = math.cos(self.target_yaw / 2.0)
        self.target_pub.publish(msg)
        self.target_sent = True
        self.target_timer.cancel()
        self.get_logger().info(
            'Published target: x=%.3f y=%.3f yaw=%.3f rad'
            % (self.target_x, self.target_y, self.target_yaw))

    def _sim_step(self):
        if self.done:
            return

        now = self.get_clock().now()
        dt = (now - self.last_step_time).nanoseconds * 1.0e-9
        self.last_step_time = now

        self._update_applied_cmd(now, dt)

        if dt > 0.0:
            cos_yaw = math.cos(self.yaw)
            sin_yaw = math.sin(self.yaw)
            vx_world = cos_yaw * self.vx_body - sin_yaw * self.vy_body
            vy_world = sin_yaw * self.vx_body + cos_yaw * self.vy_body

            self.x += vx_world * dt
            self.y += vy_world * dt
            self.yaw = wrap_angle(self.yaw + self.wz * dt)

        self._publish_odom(now)
        self._publish_state(now)
        self._check_status(now)

    def _publish_odom(self, stamp):
        msg = Odometry()
        msg.header.stamp = stamp.to_msg()
        msg.header.frame_id = 'odom'
        msg.child_frame_id = 'base_link'
        msg.pose.pose.position.x = self.x
        msg.pose.pose.position.y = self.y
        msg.pose.pose.position.z = 0.0
        msg.pose.pose.orientation.w = self.yaw
        msg.twist.twist.linear.x = self.vx_body
        msg.twist.twist.linear.y = self.vy_body
        msg.twist.twist.angular.z = self.wz
        self.odom_pub.publish(msg)

    def _publish_state(self, stamp):
        msg = State()
        msg.header.stamp = stamp.to_msg()
        msg.header.frame_id = 'odom'
        msg.speed.linear.x = self.vx_body
        msg.speed.linear.y = self.vy_body
        msg.speed.angular.z = self.wz
        msg.odometry.position.x = self.x
        msg.odometry.position.y = self.y
        msg.odometry.position.z = 0.0
        msg.odometry.orientation.w = self.yaw
        msg.is_soft_auto = True
        msg.is_hard_auto = True
        msg.is_parking_mode = False
        self.state_pub.publish(msg)

    def _check_status(self, now):
        elapsed = (now - self.start_time).nanoseconds * 1.0e-9
        state_x = self.local_x if self.local_x is not None else self.x
        state_y = self.local_y if self.local_y is not None else self.y
        state_yaw = self.local_yaw if self.local_yaw is not None else self.yaw
        state_label = 'local' if self.local_x is not None else 'global'
        dx = self.target_x - state_x
        dy = self.target_y - state_y
        dist = math.hypot(dx, dy)
        yaw_error = abs(wrap_angle(self.target_yaw - state_yaw))

        if self.log_period > 0.0:
            since_log = (now - self.last_log_time).nanoseconds * 1.0e-9
            if since_log >= self.log_period:
                self.last_log_time = now
                self.get_logger().info(
                    '%s_pose=(%.3f, %.3f, %.3f) global_pose=(%.3f, %.3f, %.3f) '
                    'cmd=(%.3f, %.3f, %.3f) error=(%.3f m, %.3f rad)'
                    % (state_label, state_x, state_y, state_yaw, self.x, self.y, self.yaw,
                       self.vx_body, self.vy_body, self.wz, dist, yaw_error))

        if (self.target_sent and dist <= self.goal_tolerance_pos and
                yaw_error <= self.goal_tolerance_yaw):
            self.done = True
            self.get_logger().info(
                'Reached target in %.2f s: %s_pose=(%.3f, %.3f, %.3f), '
                'global_pose=(%.3f, %.3f, %.3f), error=(%.3f m, %.3f rad)'
                % (elapsed, state_label, state_x, state_y, state_yaw,
                   self.x, self.y, self.yaw, dist, yaw_error))
            return

        if elapsed >= self.timeout_sec:
            self.done = True
            self.get_logger().warn(
                'Timed out after %.2f s: %s_pose=(%.3f, %.3f, %.3f), '
                'global_pose=(%.3f, %.3f, %.3f), error=(%.3f m, %.3f rad)'
                % (elapsed, state_label, state_x, state_y, state_yaw,
                   self.x, self.y, self.yaw, dist, yaw_error))


def main():
    rclpy.init()
    node = BaseControllerSim()
    try:
        while rclpy.ok() and (not node.done or not node.auto_shutdown):
            rclpy.spin_once(node, timeout_sec=0.1)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
