import os
from pathlib import Path

import yaml
from ament_index_python.packages import get_package_prefix
from apex_tool.xhand_discovery import discover_config, write_runtime_config
from apex_tool.ros_names import ros_namespace
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, EmitEvent, OpaqueFunction
from launch.events import Shutdown
from launch.logging import get_logger, launch_config
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.substitutions import FindPackageShare


def _nodes(context):
    path = (os.path.join(os.environ["APEX_TOOL_PARAMS_DIR"], "xhand.yaml")
            if os.environ.get("APEX_TOOL_PARAMS_DIR") else LaunchConfiguration("xhand_config").perform(context))
    config = yaml.safe_load(Path(path).read_text())
    common = config["/**"]["ros__parameters"]
    auto = common.get("auto_detect", False)
    if type(auto) is not bool:
        raise ValueError("auto_detect must be a YAML boolean")
    if auto:
        executable = Path(get_package_prefix("xhand_driver")) / "lib/xhand_driver/xhand_probe"
        config = discover_config(config, executable)
        path = str(Path(launch_config.log_dir) / "xhand_runtime.yaml")
        write_runtime_config(config, path)
        get_logger(__name__).info(f"XHAND automatic binding: {path}")
    namespace = ros_namespace()
    if namespace != 'tj':
        config = {k.replace('/tj/', '/'+namespace+'/'): v for k, v in config.items()}
        path = str(Path(launch_config.log_dir) / 'xhand_namespaced.yaml')
        write_runtime_config(config, path)
    nodes = []
    ports = set()
    serials = set()
    for side in ("left", "right"):
        params = config[f"/{namespace}/xhand_{side}"]["ros__parameters"]
        if type(params["device_enabled"]) is not bool:
            raise ValueError("device_enabled must be a YAML boolean")
        if not params["device_enabled"]:
            continue
        if params["side"] != side:
            raise ValueError("Hand side must match its node name")
        port = params["serial_port"]
        serial = params["expected_serial"]
        if not port or not serial or port in ports or serial in serials:
            raise ValueError("Each enabled hand needs a distinct stable port and serial")
        ports.add(port)
        serials.add(serial)
        get_logger(__name__).info(f"XHAND {side}: {port}, hand serial={serial}")
        nodes.append(Node(
            package="xhand_driver", executable="xhand_node", namespace=namespace,
            name=f"xhand_{side}", parameters=[path], output="screen",
            on_exit=[EmitEvent(event=Shutdown(reason="XHAND driver exited"))]))
    if not nodes:
        raise ValueError("No XHAND selected; enable at least one side")
    return nodes


def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument("xhand_config", default_value=PathJoinSubstitution([
            FindPackageShare("apex_tool"), "config", "xhand.yaml"])),
        OpaqueFunction(function=_nodes),
    ])
