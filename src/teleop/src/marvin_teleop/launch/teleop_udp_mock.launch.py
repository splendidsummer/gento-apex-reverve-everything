from launch import LaunchDescription
import os

from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    udp_host = LaunchConfiguration('udp_host')
    tcp_host = LaunchConfiguration('tcp_host')
    send_rate_hz = LaunchConfiguration('send_rate_hz')
    footkey_value = LaunchConfiguration('footkey_value')
    enable_motion = LaunchConfiguration('enable_motion')
    body_motion_amplitude = LaunchConfiguration('body_motion_amplitude')
    ros_namespace = LaunchConfiguration('apex_ros_namespace')

    return LaunchDescription([
        DeclareLaunchArgument(
            'apex_ros_namespace',
            default_value=os.environ.get('APEX_ROS_NAMESPACE', 'tj').strip().strip('/'),
            description='ROS namespace for mock footkey/status topics',
        ),
        DeclareLaunchArgument('udp_host', default_value='127.0.0.1'),
        DeclareLaunchArgument('tcp_host', default_value='127.0.0.1'),
        DeclareLaunchArgument('send_rate_hz', default_value='60.0'),
        DeclareLaunchArgument('footkey_value', default_value='true'),
        DeclareLaunchArgument('enable_motion', default_value='true'),
        DeclareLaunchArgument('body_motion_amplitude', default_value='0.1'),
        GroupAction(actions=[
            PushRosNamespace(ros_namespace),
            Node(
                package='marvin_teleop',
                executable='teleop_udp_mock.py',
                name='teleop_udp_mock',
                parameters=[{
                    'udp_host': udp_host,
                    'tcp_host': tcp_host,
                    'send_rate_hz': ParameterValue(send_rate_hz, value_type=float),
                    'footkey_value': ParameterValue(footkey_value, value_type=bool),
                    'enable_motion': ParameterValue(enable_motion, value_type=bool),
                    'body_motion_amplitude': ParameterValue(body_motion_amplitude, value_type=float),
                }],
                output='screen',
            ),
        ]),
    ])
