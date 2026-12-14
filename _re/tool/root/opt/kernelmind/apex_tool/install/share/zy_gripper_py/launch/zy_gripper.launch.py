import os
#!/usr/bin/env python3

from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import EnvironmentVariable, LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    defaults = {
        "vel_cmd": "100.0",
        "acc_cmd": "100.0",
        "dec_cmd": "100.0",
        "current_limit": "10000.0",
        "control_rate_hz": EnvironmentVariable(
            "APEX_GRIPPER_CONTROL_RATE_HZ", default_value="1000.0"
        ),
        "feedback_rate_hz": EnvironmentVariable(
            "APEX_GRIPPER_FEEDBACK_RATE_HZ", default_value="200.0"
        ),
        "rx_frames_per_cycle": "32",
        "left_can_interface": "vcan0",
        "right_can_interface": "vcan1",
        "auto_calibrate": "false",
        "auto_flip": "false",
        "flip_interval": "2.0",
        "Motor1_min_pos": "0.0",
        "Motor1_max_pos": "1.0",
        "Motor2_min_pos": "0.0",
        "Motor2_max_pos": "1.0",
        "left_motor_id": "8",
        "right_motor_id": "9",
    }
    arguments = [DeclareLaunchArgument(name, default_value=value) for name, value in defaults.items()]
    node = Node(
        package="zy_gripper_py",
        executable="zy_gripper_node",
        name="omni_gripper_motor_node",
        namespace=os.environ.get("APEX_ROS_NAMESPACE", "tj"),
        output="screen",
        parameters=[os.path.join(os.environ["APEX_TOOL_PARAMS_DIR"], "zy_gripper.yaml")]
            if os.environ.get("APEX_TOOL_PARAMS_DIR") else [{name: LaunchConfiguration(name) for name in defaults}],
    )
    return LaunchDescription(arguments + [node])
