#!/usr/bin/env python3
"""End-to-end check of the rebuilt gripper nodes against a simulated motor on vcan0/vcan1.

Needs vcan0/vcan1 up and a sourced workspace. Without root:
  unshare -rn sh -c 'ip link set lo up; for i in 0 1; do ip link add vcan$i type vcan; ip link set vcan$i up; done; python3 test/vcan_check.py dm'
"""

import argparse
import math
import os
import signal
import socket
import struct
import subprocess
import sys
import threading
import time

import rclpy
from ament_index_python.packages import get_package_prefix
from rclpy.node import Node
from std_msgs.msg import Float32, Float32MultiArray, Int32MultiArray

CAN_FMT = "=IB3x8s"
IFACES = ("vcan0", "vcan1")
KINDS = {
    "dm": {"pkg": "dm_gripper_py", "exe": "dm_motor_test", "ids": (1, 2)},
    "zy": {"pkg": "zy_gripper_py", "exe": "zy_gripper_node", "ids": (8, 9)},
}


class Motor:
    """Records command frames per interface and optionally answers with feedback."""

    def __init__(self, kind):
        self.kind = kind
        self.respond = True
        self.frames = {i: [] for i in IFACES}
        self.lock = threading.Lock()
        self.socks = {}
        for iface in IFACES:
            s = socket.socket(socket.AF_CAN, socket.SOCK_RAW, socket.CAN_RAW)
            s.bind((iface,))
            s.settimeout(0.01)
            self.socks[iface] = s
        self.stop = False
        self.thread = threading.Thread(target=self.run, daemon=True)
        self.thread.start()

    def reply(self, iface, can_id, data):
        if self.kind == "dm":
            if data[:7] == b"\xff" * 7:
                return
            payload = bytes([0x10 | (can_id & 0xF), data[0], data[1], 0x7F, 0xF7, 0xFF, 30, 31])
            out_id = can_id + 0x10
        else:
            payload = bytes([0, 0, data[1], 0, 0])
            out_id = can_id
        self.socks[iface].send(struct.pack(CAN_FMT, out_id, len(payload), payload.ljust(8, b"\0")))

    def run(self):
        while not self.stop:
            for iface, s in self.socks.items():
                try:
                    raw = s.recv(16)
                except (socket.timeout, BlockingIOError):
                    continue
                can_id, dlc, data = struct.unpack(CAN_FMT, raw)
                data = data[:dlc]
                with self.lock:
                    self.frames[iface].append((time.monotonic(), can_id, data))
                if self.respond:
                    self.reply(iface, can_id, data)

    def snapshot(self, iface):
        with self.lock:
            return list(self.frames[iface])


class Probe(Node):
    def __init__(self):
        super().__init__("gripper_vcan_probe", namespace="tj")
        self.fb = []
        self.err = []
        self.create_subscription(Float32MultiArray, "info/gripper_feedback_L", lambda m: self.fb.append((time.monotonic(), list(m.data))), 10)
        self.create_subscription(Int32MultiArray, "info/gripper_feedback_L_err", lambda m: self.err.append((time.monotonic(), list(m.data))), 10)
        self.cmd = self.create_publisher(Float32, "control/gripperValueL", 10)

    def spin_for(self, seconds):
        end = time.monotonic() + seconds
        while time.monotonic() < end:
            rclpy.spin_once(self, timeout_sec=0.01)


def dm_position(data):
    return ((data[0] << 8) | data[1]) / 65535.0 * 25.0 - 12.5


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("kind", choices=sorted(KINDS))
    args = parser.parse_args()
    cfg = KINDS[args.kind]
    results = []

    def check(name, ok, detail=""):
        results.append(ok)
        print(f"[{'PASS' if ok else 'FAIL'}] {name} {detail}")

    motor = Motor(args.kind)
    rclpy.init()
    probe = Probe()
    params = ["-p", "control_rate_hz:=200.0", "-p", "feedback_rate_hz:=50.0"]
    if args.kind == "dm":
        params += ["-p", "Motor1_max_pos:=1.6"]
    exe = os.path.join(get_package_prefix(cfg["pkg"]), "lib", cfg["pkg"], cfg["exe"])
    proc = subprocess.Popen(
        [exe, "--ros-args", "-r", "__ns:=/tj", *params],
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    try:
        probe.spin_for(3.0)
        first = motor.snapshot("vcan0")[0][2] if motor.snapshot("vcan0") else b""
        if args.kind == "dm":
            check("startup: first frame is enable", first == b"\xff" * 7 + b"\xfc", first.hex())
        else:
            check("startup: first frame commands open (byte1=255)", len(first) == 8 and first[1] == 255, first.hex())

        check("feedback published while motor answers", len(probe.fb) > 0, f"n={len(probe.fb)}")
        # DM reply sets err nibble 1 (enabled); ZY reply fault byte 0
        want = [1] if args.kind == "dm" else [0]
        check(f"err is {want} while motor answers", bool(probe.err) and probe.err[-1][1] == want, str(probe.err[-1:]))

        probe.cmd.publish(Float32(data=0.5))
        probe.spin_for(0.5)
        probe.cmd.publish(Float32(data=math.nan))
        t_nan = time.monotonic()
        probe.spin_for(0.5)
        after = [d for t, _, d in motor.snapshot("vcan0") if t > t_nan + 0.05 and len(d) == 8 and d[:7] != b"\xff" * 7]
        if args.kind == "dm":
            vals = {round(dm_position(d), 2) for d in after}
            check("NaN ignored: target stays at 0.5*1.6=0.8 rad", vals == {0.8}, str(vals))
        else:
            vals = {d[1] for d in after}
            check("NaN ignored: position byte stays at 127", vals == {127}, str(vals))

        motor.respond = False
        t_stop = time.monotonic()
        probe.spin_for(1.5)
        late_fb = [t for t, _ in probe.fb if t > t_stop + 0.6]
        late_err = [e for t, e in probe.err if t > t_stop + 0.6]
        check("feedback suppressed after timeout", not late_fb, f"late={len(late_fb)}")
        check("err=[-1] after timeout", bool(late_err) and all(e == [-1] for e in late_err), str(late_err[-1:]))

        motor.respond = True
        t_back = time.monotonic()
        probe.spin_for(1.0)
        check("feedback resumes", any(t > t_back for t, _ in probe.fb))
    finally:
        proc.send_signal(signal.SIGINT)
        out, _ = proc.communicate(timeout=10)
        motor.stop = True
        probe.destroy_node()
        rclpy.shutdown()
        print("--- node log (tail) ---")
        print("\n".join(out.splitlines()[-8:]))
    sys.exit(0 if all(results) else 1)


if __name__ == "__main__":
    main()
