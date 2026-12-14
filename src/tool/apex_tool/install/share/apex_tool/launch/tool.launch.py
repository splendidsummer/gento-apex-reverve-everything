import os
from apex_tool.ros_names import ros_namespace
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription, LogInfo, OpaqueFunction
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.substitutions import FindPackageShare
from launch_ros.actions import Node
from launch.events import Shutdown
from launch.actions import EmitEvent


def _include_apex_tool_launch(launch_file):
    return IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            PathJoinSubstitution([FindPackageShare("apex_tool"), "launch", launch_file])
        )
    )


def _select_tool(context):
    tool_type = LaunchConfiguration("tool_type").perform(context).strip().lower()
    transport = LaunchConfiguration("transport").perform(context).strip().lower()
    if transport not in {"bridge", "direct"}:
        raise RuntimeError("transport must be bridge or direct")
    if tool_type == "none":
        return [LogInfo(msg="Apex tool disabled: tool_type=none")]
    if transport == "direct":
        if tool_type == "xhand":
            return [_include_apex_tool_launch("tool_xhand.launch.py")]
        if tool_type == "zy_rs485":
            return [Node(
                package="zy_gripper_py", executable="zy_rs485_node",
                name="omni_gripper_motor_node", namespace=ros_namespace(), output="screen",
                on_exit=[EmitEvent(event=Shutdown(reason="ZY RS485 driver exited"))],
                parameters=[os.path.join(os.environ["APEX_TOOL_PARAMS_DIR"], "zy_gripper_rs485.yaml")
                            if os.environ.get("APEX_TOOL_PARAMS_DIR") else PathJoinSubstitution([
                                FindPackageShare("apex_tool"), "config", "zy_gripper_rs485.yaml"])])]
        if tool_type == "wuji2":
            return [_include_apex_tool_launch("tool_wuji2.launch.py")]
        if tool_type in {"wuji", "wujihand"}:
            return [_include_apex_tool_launch("tool_wuji.launch.py")]
        if tool_type == "zy":
            return [Node(
                package="zy_gripper_py", executable="zy_gripper_node",
                name="omni_gripper_motor_node", namespace=ros_namespace(), output="screen",
                parameters=[os.path.join(os.environ["APEX_TOOL_PARAMS_DIR"], "zy_gripper_direct.yaml")
                            if os.environ.get("APEX_TOOL_PARAMS_DIR") else PathJoinSubstitution([
                                FindPackageShare("apex_tool"), "config", "zy_gripper_direct.yaml"])])]
        if tool_type != "dm":
            raise RuntimeError("Direct supports DM, ZY CAN/RS485, Wuji, Wuji2 or XHAND USB")
        return [IncludeLaunchDescription(
            PythonLaunchDescriptionSource(PathJoinSubstitution(
                [FindPackageShare("dm_gripper_py"), "launch", "dm_gripper.launch.py"])),
            launch_arguments={"config_file": os.path.join(os.environ["APEX_TOOL_PARAMS_DIR"], "dm_gripper_direct.yaml")
                if os.environ.get("APEX_TOOL_PARAMS_DIR") else PathJoinSubstitution(
                    [FindPackageShare("apex_tool"), "config", "dm_gripper_direct.yaml"])}.items())]
    if tool_type == "dm":
        return [_include_apex_tool_launch("tool_dm.launch.py")]
    if tool_type == "zy":
        return [_include_apex_tool_launch("tool_zy.launch.py")]
    if tool_type in {"wuji", "wujihand", "wuji2"}:
        raise RuntimeError("Wuji/Wuji2 requires transport=direct")
    if tool_type == "xhand":
        raise RuntimeError("XHAND requires transport=direct")
    if tool_type in {"none", ""}:
        return [LogInfo(msg="Apex tool disabled: tool_type=none")]
    raise RuntimeError(f"Unsupported tool_type={tool_type}. Expected dm, zy, wuji, wuji2, xhand or none.")


def generate_launch_description():
    return LaunchDescription(
        [
            DeclareLaunchArgument("transport", default_value="bridge"),
            DeclareLaunchArgument(
                "tool_type",
                default_value="dm",
                description="Apex tool type: dm, zy, wuji, wuji2, xhand or none.",
            ),
            OpaqueFunction(function=_select_tool),
        ]
    )
