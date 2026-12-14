#!/usr/bin/env python3
"""
GUI tester for lingho_base_control.
Pre-fills x/y/yaw from the first /controller/odom message.
User edits values and clicks Send to publish a target PoseStamped.
"""

import math
import threading
import tkinter as tk
from tkinter import ttk, messagebox

import rclpy
from rclpy.node import Node
from nav_msgs.msg import Odometry
from geometry_msgs.msg import PoseStamped


class BaseControllerTester(Node):
    def __init__(self):
        super().__init__('base_controller_tester')

        self.declare_parameter('odom_topic',   '/controller/odom')
        self.declare_parameter('target_topic', '/target_pose')

        odom_topic   = self.get_parameter('odom_topic').get_parameter_value().string_value
        target_topic = self.get_parameter('target_topic').get_parameter_value().string_value

        self.odom_sub = self.create_subscription(
            Odometry, odom_topic, self._odom_cb, 10)
        self.target_pub = self.create_publisher(PoseStamped, target_topic, 10)

        self._odom_topic   = odom_topic
        self._target_topic = target_topic
        self._first_odom_cb = None   # set by GUI after widgets are ready

    def _odom_cb(self, msg: Odometry):
        if self._first_odom_cb:
            cb = self._first_odom_cb
            self._first_odom_cb = None   # only once
            x   = msg.pose.pose.position.x
            y   = msg.pose.pose.position.y
            yaw = msg.pose.pose.orientation.w  # non-standard: w = raw yaw (rad)
            cb(x, y, yaw)

    def send_target(self, x: float, y: float, yaw: float):
        msg = PoseStamped()
        msg.header.stamp    = self.get_clock().now().to_msg()
        msg.header.frame_id = 'odom'
        msg.pose.position.x = x
        msg.pose.position.y = y
        msg.pose.position.z = 0.0
        msg.pose.orientation.x = 0.0
        msg.pose.orientation.y = 0.0
        msg.pose.orientation.z = math.sin(yaw / 2.0)
        msg.pose.orientation.w = math.cos(yaw / 2.0)
        self.target_pub.publish(msg)
        self.get_logger().info(
            f'Target sent: x={x:.4f}  y={y:.4f}  yaw={math.degrees(yaw):.2f} deg')


class App(tk.Tk):
    def __init__(self, node: BaseControllerTester):
        super().__init__()
        self.node = node
        self.title('Base Controller Tester')
        self.resizable(False, False)

        pad = {'padx': 8, 'pady': 4}

        # --- status bar ---
        self._status = tk.StringVar(value=f'Waiting for odom on {node._odom_topic} ...')
        ttk.Label(self, textvariable=self._status, foreground='gray').grid(
            row=0, column=0, columnspan=3, sticky='w', **pad)

        # --- input fields ---
        for row, (label, attr) in enumerate([('X (m)', '_var_x'),
                                             ('Y (m)', '_var_y'),
                                             ('Yaw (deg)', '_var_yaw')], start=1):
            var = tk.StringVar(value='0.0')
            setattr(self, attr, var)
            ttk.Label(self, text=label, width=10).grid(row=row, column=0, sticky='e', **pad)
            ttk.Entry(self, textvariable=var, width=14).grid(row=row, column=1, **pad)

        # --- buttons ---
        btn_frame = ttk.Frame(self)
        btn_frame.grid(row=4, column=0, columnspan=3, pady=8)

        self._send_btn = ttk.Button(btn_frame, text='Send Target', command=self._on_send)
        self._send_btn.pack(side='left', padx=4)

        ttk.Button(btn_frame, text='Read Current Odom',
                   command=self._request_odom).pack(side='left', padx=4)

        # register odom pre-fill callback
        self._request_odom()

    def _request_odom(self):
        self._status.set(f'Waiting for odom on {self.node._odom_topic} ...')
        self.node._first_odom_cb = self._prefill_from_odom

    def _prefill_from_odom(self, x: float, y: float, yaw: float):
        # called from ROS thread — schedule GUI update on main thread
        self.after(0, lambda: self._apply_odom(x, y, yaw))

    def _apply_odom(self, x: float, y: float, yaw: float):
        self._var_x.set(f'{x:.4f}')
        self._var_y.set(f'{y:.4f}')
        self._var_yaw.set(f'{math.degrees(yaw):.2f}')
        self._status.set(f'Odom read: x={x:.4f}  y={y:.4f}  yaw={math.degrees(yaw):.2f} deg')

    def _on_send(self):
        try:
            x   = float(self._var_x.get())
            y   = float(self._var_y.get())
            yaw = math.radians(float(self._var_yaw.get()))
        except ValueError:
            messagebox.showerror('Input error', 'X, Y, and Yaw must be numbers.')
            return
        self.node.send_target(x, y, yaw)
        self._status.set(f'Sent: x={x:.4f}  y={y:.4f}  yaw={math.degrees(yaw):.2f} deg')


def main():
    rclpy.init()
    node = BaseControllerTester()

    # spin ROS in background thread
    spin_thread = threading.Thread(target=rclpy.spin, args=(node,), daemon=True)
    spin_thread.start()

    app = App(node)
    app.mainloop()

    node.destroy_node()
    rclpy.shutdown()


if __name__ == '__main__':
    main()
