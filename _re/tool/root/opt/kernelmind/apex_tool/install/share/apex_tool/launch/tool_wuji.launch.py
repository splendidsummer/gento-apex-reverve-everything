import glob
import os
from pathlib import Path
import re

import yaml
from apex_tool.ros_names import ros_namespace, wuji_control_parameters

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import OpaqueFunction, RegisterEventHandler, EmitEvent
from launch.event_handlers import OnProcessExit
from launch.events import Shutdown
from launch_ros.actions import Node


USB_VENDOR_ID = "0483"
USB_PRODUCT_ID = "2000"


def _read(path):
    try:
        with open(path, "r", encoding="ascii") as stream:
            return stream.read().strip()
    except OSError:
        return ""


def _discover_serial_numbers():
    serials = []
    for device_path in glob.glob("/sys/bus/usb/devices/*"):
        if _read(os.path.join(device_path, "idVendor")).lower() != USB_VENDOR_ID:
            continue
        if _read(os.path.join(device_path, "idProduct")).lower() != USB_PRODUCT_ID:
            continue
        serial = _read(os.path.join(device_path, "serial"))
        if not serial:
            raise RuntimeError(f"WujiHand at {device_path} has no USB serial number")
        serials.append(serial)

    if len(set(serials)) != len(serials):
        raise RuntimeError("Duplicate Wuji USB serial numbers; cannot bind hands uniquely")
    serials = sorted(serials)
    if not serials:
        raise RuntimeError(
            "No WujiHand USB device found (expected 0483:2000). "
            "Check hand power, USB data cable, and lsusb."
        )
    if len(serials) > 2:
        raise RuntimeError(f"Expected at most two WujiHand devices, found {len(serials)}")
    return serials


def _launch_detected_hands(_context):
    config_path = os.path.join(
        os.environ.get("APEX_TOOL_PARAMS_DIR") or os.path.join(get_package_share_directory("apex_tool"), "config"), "wuji.yaml"
    )
    document = yaml.safe_load(Path(config_path).read_text())
    topics = wuji_control_parameters(document['/**']['ros__parameters'])
    nodes = []
    for serial in _discover_serial_numbers():
        safe_serial = re.sub(r"[^A-Za-z0-9_]", "_", serial)
        nodes.append(
            Node(
                package="wujihand_driver",
                executable="wujihand_driver_node",
                name=f"wujihand_driver_{safe_serial}",
                namespace=ros_namespace(),
                parameters=[config_path, {**topics, "serial_number": serial}],
                output="screen",
                emulate_tty=True,
            )
        )
    return [RegisterEventHandler(OnProcessExit(
        on_exit=[EmitEvent(event=Shutdown(reason="Wuji driver exited"))]
    ))] + nodes


def generate_launch_description():
    return LaunchDescription([OpaqueFunction(function=_launch_detected_hands)])
