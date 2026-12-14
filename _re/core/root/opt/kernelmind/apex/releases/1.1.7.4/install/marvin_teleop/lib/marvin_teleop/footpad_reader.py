#!/usr/bin/env python3
from __future__ import annotations

from typing import Set

import rclpy
from rclpy.node import Node
from std_msgs.msg import Bool
try:
	from pynput import keyboard
except ImportError as exc:  # pragma: no cover - runtime dependency
	raise SystemExit(
		"pynput is required to run this script. Install with: pip install pynput"
	) from exc


SHIFT_KEY = "shift_l"
GRIP_KEY = "left"


class FootpadKeyNode(Node):
	def __init__(self) -> None:
		super().__init__("footpad_key_reader")
		self._publisher = self.create_publisher(Bool, "control/footkey", 10)
		self._pressed_keys: Set[str] = set()
		self._last_state: bool | None = None

	def publish_state(self, value: bool) -> None:
		if self._last_state is None or self._last_state != value:
			self._publisher.publish(Bool(data=value))
			self._last_state = value


def _normalize_key(key: keyboard.Key | keyboard.KeyCode) -> str | None:
	if isinstance(key, keyboard.KeyCode) and key.char:
		return key.char.lower()
	if isinstance(key, keyboard.Key):
		if key == keyboard.Key.shift_l:
			return "shift_l"
		if key == keyboard.Key.left:
			return "left"
		if key == keyboard.Key.up:
			return "middle"
		if key == keyboard.Key.right:
			return "right"
	return None


def _current_footpad_value(pressed_keys: Set[str]) -> bool:
	return SHIFT_KEY in pressed_keys and GRIP_KEY in pressed_keys


def on_press(key: keyboard.Key | keyboard.KeyCode, node: FootpadKeyNode) -> None:
	normalized = _normalize_key(key)
	if normalized is None:
		return
	node._pressed_keys.add(normalized)
	node.publish_state(_current_footpad_value(node._pressed_keys))


def on_release(key: keyboard.Key | keyboard.KeyCode, node: FootpadKeyNode) -> None:
	normalized = _normalize_key(key)
	if normalized is None:
		return
	node._pressed_keys.discard(normalized)
	node.publish_state(_current_footpad_value(node._pressed_keys))


def main() -> None:
	rclpy.init()
	node = FootpadKeyNode()
	node.publish_state(False)

	with keyboard.Listener(
		on_press=lambda key: on_press(key, node),
		on_release=lambda key: on_release(key, node),
		suppress=False,
	) as listener:
		try:
			while rclpy.ok():
				rclpy.spin_once(node, timeout_sec=0.1)
		finally:
			node.destroy_node()
			rclpy.shutdown()
			listener.stop()


if __name__ == "__main__":
	main()
