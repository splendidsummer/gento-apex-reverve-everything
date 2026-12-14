#!/usr/bin/env python3
"""
Tkinter GUI for testing the Move module soft-manual interface.

Interfaces from "通用机器人软件接口文档+V2.pdf":
  - move/SetControlMode, move/srv/SetControlMode, mode: 0 auto, 1 manual
  - move/ManualMoveCmd, geometry_msgs/msg/TwistStamped
  - move/State, move/msg/State

Parking service:
  - move/SetParkingMode, move/srv/SetParkingMode, enable: true park, false release
"""

import importlib
import math
import queue
import threading
import tkinter as tk
from tkinter import messagebox, ttk

import rclpy
from geometry_msgs.msg import TwistStamped
from rclpy.node import Node


DEFAULT_MANUAL_CMD_TOPIC = 'move/ManualMoveCmd'
DEFAULT_STATE_TOPIC = 'move/State'
DEFAULT_CONTROL_MODE_SERVICE = 'move/SetControlMode'
DEFAULT_CONTROL_MODE_TYPE = 'move/srv/SetControlMode'
DEFAULT_PARKING_SERVICE = 'move/SetParkingMode'
DEFAULT_PARKING_TYPE = 'move/srv/SetParkingMode'
DEFAULT_FRAME_ID = 'base_link'


def import_ros_type(type_name: str):
    """Import a ROS 2 msg/srv/action class from 'pkg/kind/Name'."""
    cleaned = type_name.strip().replace('.', '/')
    parts = [p for p in cleaned.split('/') if p]
    if len(parts) != 3 or parts[1] not in ('msg', 'srv', 'action'):
        raise ValueError(
            f"ROS type must look like 'pkg/msg/Name' or 'pkg/srv/Name': {type_name}")

    package, kind, class_name = parts
    module = importlib.import_module(f'{package}.{kind}')
    return getattr(module, class_name)


def response_text(response) -> tuple[bool, str]:
    """Normalize common response styles into (ok, message)."""
    if response is None:
        return False, 'service call returned no response'

    if hasattr(response, 'error_code'):
        code = getattr(response, 'error_code')
        msg = getattr(response, 'error_msg', '')
        return code == 0, f'error_code={code} {msg}'.strip()

    if hasattr(response, 'success'):
        success = bool(getattr(response, 'success'))
        msg = getattr(response, 'message', '')
        return success, msg or f'success={success}'

    return True, str(response)


class SoftHandGuiNode(Node):
    def __init__(self, ui_events: queue.Queue):
        super().__init__('soft_hand_gui_tester')
        self._ui_events = ui_events
        self._cmd_lock = threading.Lock()
        self._streaming = False
        self._last_cmd = (0.0, 0.0, 0.0)
        self._publish_period_sec = 0.05
        self._manual_cmd_topic = DEFAULT_MANUAL_CMD_TOPIC
        self._frame_id = DEFAULT_FRAME_ID
        self._mode_client = None
        self._mode_client_key = None
        self._mode_srv_type = None
        self._parking_clients = {}

        self.manual_pub = self.create_publisher(
            TwistStamped, self._manual_cmd_topic, 10)
        self.stream_timer = self.create_timer(
            self._publish_period_sec, self._stream_timer_cb)

        self._try_create_state_subscription(DEFAULT_STATE_TOPIC)

    def _try_create_state_subscription(self, topic_name: str):
        try:
            state_type = import_ros_type('move/msg/State')
        except Exception as exc:
            self.post_log(f'move/msg/State not available: {exc}')
            self.post_state({'interface': 'move/msg/State unavailable'})
            return

        self.state_sub = self.create_subscription(
            state_type, topic_name, self._state_cb, 10)
        self.post_log(f'subscribed: {topic_name}')

    def post_log(self, text: str):
        self._ui_events.put(('log', text))

    def post_state(self, state: dict):
        self._ui_events.put(('state', state))

    def _state_cb(self, msg):
        speed = getattr(msg, 'speed', None)
        odom = getattr(msg, 'odometry', None)

        state = {
            'interface': 'move/State active',
            'soft_auto': self._fmt_bool(getattr(msg, 'is_soft_auto', None)),
            'hard_auto': self._fmt_bool(getattr(msg, 'is_hard_auto', None)),
            'parking': self._fmt_bool(getattr(msg, 'is_parking_mode', None)),
            'avoid': self._fmt_bool(getattr(msg, 'is_avoid', None)),
            'joystick': self._fmt_bool(getattr(msg, 'is_joystick_on', None)),
            'handle': self._fmt_bool(getattr(msg, 'is_handle_on', None)),
        }

        if speed is not None:
            state['vx'] = f'{speed.linear.x:.3f}'
            state['vy'] = f'{speed.linear.y:.3f}'
            state['wz'] = f'{speed.angular.z:.3f}'

        if odom is not None:
            state['x'] = f'{odom.position.x:.3f}'
            state['y'] = f'{odom.position.y:.3f}'
            state['yaw'] = f'{odom.orientation.w:.3f}'

        self.post_state(state)

    @staticmethod
    def _fmt_bool(value):
        if value is None:
            return '-'
        return 'Y' if bool(value) else 'N'

    def _stream_timer_cb(self):
        with self._cmd_lock:
            if not self._streaming:
                return
            vx, vy, wz = self._last_cmd
        self.publish_manual_cmd(vx, vy, wz)

    def set_stream_period(self, hz: float):
        hz = max(1.0, min(100.0, hz))
        self._publish_period_sec = 1.0 / hz
        self.stream_timer.timer_period_ns = int(self._publish_period_sec * 1e9)

    def set_streaming(self, enabled: bool, vx: float, vy: float, wz: float):
        with self._cmd_lock:
            self._last_cmd = (vx, vy, wz)
            self._streaming = enabled
        if enabled:
            self.publish_manual_cmd(vx, vy, wz)
            self.post_log(
                f'start manual stream: vx={vx:.3f}, vy={vy:.3f}, wz={wz:.3f}')
        else:
            self.publish_manual_cmd(0.0, 0.0, 0.0)
            self.post_log('stop manual stream and publish zero cmd')

    def update_stream_cmd(self, vx: float, vy: float, wz: float):
        with self._cmd_lock:
            self._last_cmd = (vx, vy, wz)

    def publish_manual_cmd(self, vx: float, vy: float, wz: float):
        msg = TwistStamped()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = self._frame_id
        msg.twist.linear.x = vx
        msg.twist.linear.y = vy
        msg.twist.linear.z = 0.0
        msg.twist.angular.x = 0.0
        msg.twist.angular.y = 0.0
        msg.twist.angular.z = wz
        self.manual_pub.publish(msg)

    def send_mode(self, mode: int, service_name: str, service_type: str):
        try:
            key = (service_name, service_type)
            if self._mode_client is None or self._mode_client_key != key:
                self._mode_srv_type = import_ros_type(service_type)
                self._mode_client = self.create_client(
                    self._mode_srv_type, service_name)
                self._mode_client_key = key

            if not self._mode_client.service_is_ready():
                self.post_log(f'service not ready: {service_name}')
                return

            req = self._mode_srv_type.Request()
            req.mode = int(mode)
            future = self._mode_client.call_async(req)
            future.add_done_callback(
                lambda done: self._service_done(done, f'SetControlMode({mode})'))
            self.post_log(f'call {service_name}: mode={mode}')
        except Exception as exc:
            self.post_log(f'SetControlMode failed: {exc}')

    def send_parking(self, enable: bool, service_name: str, service_type: str):
        try:
            srv_type = self._resolve_parking_type(service_name, service_type)
            key = (service_name, f'{srv_type.__module__}.{srv_type.__name__}')
            client = self._parking_clients.get(key)
            if client is None:
                client = self.create_client(srv_type, service_name)
                self._parking_clients[key] = client

            if not client.service_is_ready():
                self.post_log(f'service not ready: {service_name}')
                return

            req = srv_type.Request()
            self._fill_bool_like_request(req, enable)
            future = client.call_async(req)
            future.add_done_callback(
                lambda done: self._service_done(done, f'Parking({enable})'))
            self.post_log(f'call {service_name}: parking={enable}')
        except Exception as exc:
            self.post_log(f'parking call failed: {exc}')

    def _resolve_parking_type(self, service_name: str, service_type: str):
        if service_type.strip().lower() != 'auto':
            return import_ros_type(service_type)

        for name, types in self.get_service_names_and_types():
            if name == service_name or name.lstrip('/') == service_name.lstrip('/'):
                if not types:
                    break
                return import_ros_type(types[0])

        raise RuntimeError(
            f'cannot auto-detect service type for {service_name}; enter it manually')

    @staticmethod
    def _fill_bool_like_request(req, enable: bool):
        for field_name in ('data', 'enable', 'enabled', 'parking',
                           'is_parking', 'is_parking_mode'):
            if hasattr(req, field_name):
                setattr(req, field_name, bool(enable))
                return

        if hasattr(req, 'mode'):
            setattr(req, 'mode', 1 if enable else 0)
            return

        raise AttributeError(
            'parking request has no supported bool field '
            '(tried data/enable/enabled/parking/is_parking/is_parking_mode/mode)')

    def _service_done(self, future, label: str):
        try:
            response = future.result()
            ok, text = response_text(response)
            level = 'OK' if ok else 'FAIL'
            self.post_log(f'{label}: {level} {text}')
        except Exception as exc:
            self.post_log(f'{label}: exception {exc}')


class JoystickPad(tk.Canvas):
    def __init__(self, parent, size=220, mode='xy', command=None, **kwargs):
        super().__init__(
            parent, width=size, height=size, highlightthickness=0, **kwargs)
        self.size = size
        self.mode = mode
        self.command = command
        self.center = size / 2.0
        self.radius = size * 0.40
        self.knob_radius = size * 0.085
        self.value_x = 0.0
        self.value_y = 0.0

        self._draw_static()
        self.knob = self.create_oval(0, 0, 0, 0, fill='#2f6fed', outline='#1f4fb8', width=2)
        self._move_knob(0.0, 0.0)

        self.bind('<ButtonPress-1>', self._on_pointer)
        self.bind('<B1-Motion>', self._on_pointer)
        self.bind('<ButtonRelease-1>', self._on_release)

    def _draw_static(self):
        c = self.center
        r = self.radius
        self.create_oval(c - r, c - r, c + r, c + r,
                         fill='#f5f7fb', outline='#b7c0d1', width=2)
        self.create_line(c - r, c, c + r, c, fill='#c8ceda', width=1)
        self.create_line(c, c - r, c, c + r, fill='#c8ceda', width=1)
        self.create_oval(c - 4, c - 4, c + 4, c + 4, fill='#8a93a6', outline='')
        if self.mode == 'x':
            self.create_rectangle(c - r, c - 12, c + r, c + 12,
                                  outline='#c8ceda', fill='#eef2f8')

    def _on_pointer(self, event):
        dx = event.x - self.center
        dy = event.y - self.center
        if self.mode == 'x':
            dy = 0.0

        length = math.hypot(dx, dy)
        if length > self.radius:
            scale = self.radius / length
            dx *= scale
            dy *= scale

        x = dx / self.radius
        y = -dy / self.radius
        if self.mode == 'x':
            y = 0.0

        self.set_value(x, y)

    def _on_release(self, _event):
        self.set_value(0.0, 0.0)

    def set_value(self, x: float, y: float):
        self.value_x = max(-1.0, min(1.0, x))
        self.value_y = max(-1.0, min(1.0, y))
        self._move_knob(self.value_x, self.value_y)
        if self.command:
            self.command(self.value_x, self.value_y)

    def _move_knob(self, x: float, y: float):
        cx = self.center + x * self.radius
        cy = self.center - y * self.radius
        kr = self.knob_radius
        self.coords(self.knob, cx - kr, cy - kr, cx + kr, cy + kr)


class SoftHandGui(tk.Tk):
    def __init__(self, node: SoftHandGuiNode, ui_events: queue.Queue):
        super().__init__()
        self.node = node
        self.ui_events = ui_events
        self.title('Soft Hand Joy Tester')
        self.geometry('860x650')
        self.minsize(780, 600)
        self.linear_x = 0.0
        self.linear_y = 0.0
        self.angular_z = 0.0

        self._build_vars()
        self._build_widgets()
        self._bind_keys()
        self.after(100, self._process_ui_events)
        self.protocol('WM_DELETE_WINDOW', self._on_close)

    def _build_vars(self):
        self.var_mode_service = tk.StringVar(value=DEFAULT_CONTROL_MODE_SERVICE)
        self.var_mode_type = tk.StringVar(value=DEFAULT_CONTROL_MODE_TYPE)
        self.var_parking_service = tk.StringVar(value=DEFAULT_PARKING_SERVICE)
        self.var_parking_type = tk.StringVar(value=DEFAULT_PARKING_TYPE)
        self.var_cmd_vx = tk.StringVar(value='0.000')
        self.var_cmd_vy = tk.StringVar(value='0.000')
        self.var_cmd_wz = tk.StringVar(value='0.000')
        self.var_limit_v = tk.StringVar(value='0.50')
        self.var_limit_w = tk.StringVar(value='1.00')
        self.var_rate = tk.StringVar(value='20.0')
        self.var_enabled = tk.BooleanVar(value=False)

        self.state_vars = {
            'soft_auto': tk.StringVar(value='-'),
            'hard_auto': tk.StringVar(value='-'),
            'parking': tk.StringVar(value='-'),
            'avoid': tk.StringVar(value='-'),
            'joystick': tk.StringVar(value='-'),
            'handle': tk.StringVar(value='-'),
            'vx': tk.StringVar(value='-'),
            'vy': tk.StringVar(value='-'),
            'wz': tk.StringVar(value='-'),
            'x': tk.StringVar(value='-'),
            'y': tk.StringVar(value='-'),
            'yaw': tk.StringVar(value='-'),
            'interface': tk.StringVar(value='waiting for move/State ...'),
        }

    def _build_widgets(self):
        root = ttk.Frame(self, padding=10)
        root.pack(fill='both', expand=True)
        root.columnconfigure(0, weight=1)
        root.columnconfigure(1, weight=1)
        root.rowconfigure(3, weight=1)

        self._build_state_panel(root)
        self._build_mode_panel(root)
        self._build_cmd_panel(root)
        self._build_log_panel(root)

    def _build_state_panel(self, parent):
        frame = ttk.LabelFrame(parent, text='move/State')
        frame.grid(row=0, column=0, columnspan=2, sticky='ew', pady=(0, 8))

        labels = [
            ('SoftAuto', 'soft_auto'), ('HardAuto', 'hard_auto'),
            ('Parking', 'parking'), ('Avoid', 'avoid'),
            ('Joy', 'joystick'), ('Handle', 'handle'),
            ('vx', 'vx'), ('vy', 'vy'), ('wz', 'wz'),
            ('x', 'x'), ('y', 'y'), ('yaw', 'yaw'),
        ]
        for i, (label, key) in enumerate(labels):
            ttk.Label(frame, text=label).grid(row=i // 6, column=(i % 6) * 2,
                                             sticky='e', padx=(8, 2), pady=4)
            ttk.Label(frame, textvariable=self.state_vars[key], width=8).grid(
                row=i // 6, column=(i % 6) * 2 + 1, sticky='w', padx=(0, 8), pady=4)

        ttk.Label(frame, textvariable=self.state_vars['interface'],
                  foreground='gray').grid(row=2, column=0, columnspan=12,
                                          sticky='w', padx=8, pady=(0, 6))

    def _build_mode_panel(self, parent):
        frame = ttk.LabelFrame(parent, text='Mode / Parking')
        frame.grid(row=1, column=0, columnspan=2, sticky='ew', pady=(0, 8))
        frame.columnconfigure(1, weight=1)
        frame.columnconfigure(3, weight=1)

        ttk.Label(frame, text='Mode service').grid(row=0, column=0, sticky='e', padx=6, pady=4)
        ttk.Entry(frame, textvariable=self.var_mode_service).grid(
            row=0, column=1, sticky='ew', padx=6, pady=4)
        ttk.Label(frame, text='Type').grid(row=0, column=2, sticky='e', padx=6, pady=4)
        ttk.Entry(frame, textvariable=self.var_mode_type).grid(
            row=0, column=3, sticky='ew', padx=6, pady=4)

        ttk.Button(frame, text='Auto mode=0',
                   command=lambda: self._send_mode(0)).grid(
                       row=0, column=4, padx=4, pady=4)
        ttk.Button(frame, text='Manual mode=1',
                   command=lambda: self._send_mode(1)).grid(
                       row=0, column=5, padx=4, pady=4)

        ttk.Label(frame, text='Parking service').grid(row=1, column=0, sticky='e', padx=6, pady=4)
        ttk.Entry(frame, textvariable=self.var_parking_service).grid(
            row=1, column=1, sticky='ew', padx=6, pady=4)
        ttk.Label(frame, text='Type').grid(row=1, column=2, sticky='e', padx=6, pady=4)
        ttk.Entry(frame, textvariable=self.var_parking_type).grid(
            row=1, column=3, sticky='ew', padx=6, pady=4)

        ttk.Button(frame, text='Park ON',
                   command=lambda: self._send_parking(True)).grid(
                       row=1, column=4, padx=4, pady=4)
        ttk.Button(frame, text='Park OFF',
                   command=lambda: self._send_parking(False)).grid(
                       row=1, column=5, padx=4, pady=4)

    def _build_cmd_panel(self, parent):
        frame = ttk.LabelFrame(parent, text='Joy / move/ManualMoveCmd')
        frame.grid(row=2, column=0, columnspan=2, sticky='ew', pady=(0, 8))
        frame.columnconfigure(0, weight=1)
        frame.columnconfigure(1, weight=1)

        linear_frame = ttk.Frame(frame)
        linear_frame.grid(row=0, column=0, rowspan=3, sticky='n', padx=10, pady=8)
        ttk.Label(linear_frame, text='Linear').pack(anchor='center')
        self.linear_pad = JoystickPad(linear_frame, size=240, mode='xy',
                                      command=self._on_linear_joy)
        self.linear_pad.pack(pady=4)

        angular_frame = ttk.Frame(frame)
        angular_frame.grid(row=0, column=1, rowspan=3, sticky='n', padx=10, pady=8)
        ttk.Label(angular_frame, text='Angular').pack(anchor='center')
        self.angular_pad = JoystickPad(angular_frame, size=240, mode='x',
                                       command=self._on_angular_joy)
        self.angular_pad.pack(pady=4)

        settings = ttk.Frame(frame)
        settings.grid(row=3, column=0, columnspan=2, sticky='ew', padx=8, pady=(4, 8))
        for i in range(10):
            settings.columnconfigure(i, weight=1)

        fields = [
            ('max v', self.var_limit_v),
            ('max w', self.var_limit_w),
            ('Hz', self.var_rate),
            ('vx', self.var_cmd_vx),
            ('vy', self.var_cmd_vy),
            ('wz', self.var_cmd_wz),
        ]
        for i, (label, var) in enumerate(fields):
            ttk.Label(settings, text=label).grid(row=0, column=i, sticky='s', padx=4)
            state = 'normal' if i < 3 else 'readonly'
            ttk.Entry(settings, textvariable=var, width=9, state=state).grid(
                row=1, column=i, sticky='ew', padx=4, pady=(2, 0))

        ttk.Checkbutton(settings, text='Enable Joy', variable=self.var_enabled,
                        command=self._apply_enable_state).grid(
                            row=1, column=6, sticky='ew', padx=6)
        ttk.Button(settings, text='Zero', command=self._zero_cmd).grid(
            row=1, column=7, sticky='ew', padx=4)
        ttk.Button(settings, text='Send Once', command=self._send_once).grid(
            row=1, column=8, sticky='ew', padx=4)

    def _build_log_panel(self, parent):
        frame = ttk.LabelFrame(parent, text='Log')
        frame.grid(row=3, column=0, columnspan=2, sticky='nsew')
        frame.rowconfigure(0, weight=1)
        frame.columnconfigure(0, weight=1)

        self.log_text = tk.Text(frame, height=10, wrap='word')
        self.log_text.grid(row=0, column=0, sticky='nsew')
        scroll = ttk.Scrollbar(frame, orient='vertical', command=self.log_text.yview)
        scroll.grid(row=0, column=1, sticky='ns')
        self.log_text.configure(yscrollcommand=scroll.set)

    def _send_mode(self, mode: int):
        self.node.send_mode(mode, self.var_mode_service.get(), self.var_mode_type.get())

    def _send_parking(self, enable: bool):
        self.node.send_parking(
            enable, self.var_parking_service.get(), self.var_parking_type.get())

    def _on_linear_joy(self, stick_x: float, stick_y: float):
        try:
            max_v = abs(self._parse_float(self.var_limit_v, 'max v'))
        except ValueError as exc:
            messagebox.showerror('Input error', str(exc))
            return
        self.linear_x = stick_y * max_v
        self.linear_y = -stick_x * max_v
        self._apply_current_cmd()

    def _on_angular_joy(self, joy_w: float, _unused: float):
        try:
            max_w = abs(self._parse_float(self.var_limit_w, 'max w'))
        except ValueError as exc:
            messagebox.showerror('Input error', str(exc))
            return
        self.angular_z = -joy_w * max_w
        self._apply_current_cmd()

    def _apply_current_cmd(self):
        vx, vy, wz = self._current_cmd()
        self._set_cmd_values(vx, vy, wz)
        if self.var_enabled.get():
            self.node.update_stream_cmd(vx, vy, wz)

    def _apply_enable_state(self):
        try:
            rate = self._parse_float(self.var_rate, 'Hz')
        except ValueError as exc:
            self.var_enabled.set(False)
            messagebox.showerror('Input error', str(exc))
            return

        enabled = self.var_enabled.get()
        vx, vy, wz = self._current_cmd()
        self.node.set_stream_period(rate)
        self.node.set_streaming(enabled, vx, vy, wz)

    def _zero_cmd(self):
        self.linear_x = 0.0
        self.linear_y = 0.0
        self.angular_z = 0.0
        self.linear_pad.set_value(0.0, 0.0)
        self.angular_pad.set_value(0.0, 0.0)
        self._set_cmd_values(0.0, 0.0, 0.0)
        if self.var_enabled.get():
            self.node.update_stream_cmd(0.0, 0.0, 0.0)
        self.node.publish_manual_cmd(0.0, 0.0, 0.0)
        self._log('publish zero cmd')

    def _send_once(self):
        vx, vy, wz = self._current_cmd()
        self.node.publish_manual_cmd(vx, vy, wz)
        self._log(f'publish once: vx={vx:.3f}, vy={vy:.3f}, wz={wz:.3f}')

    def _current_cmd(self):
        return self.linear_x, self.linear_y, self.angular_z

    @staticmethod
    def _parse_float(var: tk.StringVar, name: str) -> float:
        try:
            return float(var.get())
        except ValueError as exc:
            raise ValueError(f'{name} must be a number') from exc

    def _set_cmd_values(self, vx: float, vy: float, wz: float):
        self.var_cmd_vx.set(f'{vx:.3f}')
        self.var_cmd_vy.set(f'{vy:.3f}')
        self.var_cmd_wz.set(f'{wz:.3f}')

    def _bind_keys(self):
        self.bind('<KeyPress-w>', lambda _event: self._key_linear(0.0, 1.0))
        self.bind('<KeyPress-s>', lambda _event: self._key_linear(0.0, -1.0))
        self.bind('<KeyPress-a>', lambda _event: self._key_linear(-1.0, 0.0))
        self.bind('<KeyPress-d>', lambda _event: self._key_linear(1.0, 0.0))
        self.bind('<KeyPress-q>', lambda _event: self._key_angular(-1.0))
        self.bind('<KeyPress-e>', lambda _event: self._key_angular(1.0))
        self.bind('<KeyPress-space>', lambda _event: self._zero_cmd())
        for key in ('w', 's', 'a', 'd'):
            self.bind(f'<KeyRelease-{key}>', lambda _event: self.linear_pad.set_value(0.0, 0.0))
        for key in ('q', 'e'):
            self.bind(f'<KeyRelease-{key}>', lambda _event: self.angular_pad.set_value(0.0, 0.0))

    def _key_linear(self, x: float, y: float):
        self.linear_pad.set_value(x, y)

    def _key_angular(self, value: float):
        self.angular_pad.set_value(value, 0.0)

    def _process_ui_events(self):
        while True:
            try:
                event, payload = self.ui_events.get_nowait()
            except queue.Empty:
                break

            if event == 'log':
                self._log(payload)
            elif event == 'state':
                for key, value in payload.items():
                    if key in self.state_vars:
                        self.state_vars[key].set(value)
                if payload and payload.get('interface') is None:
                    self.state_vars['interface'].set('')

        self.after(100, self._process_ui_events)

    def _log(self, text: str):
        self.log_text.insert('end', f'{text}\n')
        self.log_text.see('end')

    def _on_close(self):
        try:
            self.var_enabled.set(False)
            self.node.set_streaming(False, 0.0, 0.0, 0.0)
        finally:
            self.destroy()


def main():
    rclpy.init()
    ui_events = queue.Queue()
    node = SoftHandGuiNode(ui_events)

    spin_thread = threading.Thread(target=rclpy.spin, args=(node,), daemon=True)
    spin_thread.start()

    app = SoftHandGui(node, ui_events)
    try:
        app.mainloop()
    finally:
        node.destroy_node()
        rclpy.shutdown()
        spin_thread.join(timeout=1.0)


if __name__ == '__main__':
    main()
