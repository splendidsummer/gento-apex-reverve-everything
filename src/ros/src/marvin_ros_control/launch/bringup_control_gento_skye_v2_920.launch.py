import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace


def generate_launch_description():
    config = os.path.join(
        get_package_share_directory('marvin_ros_control'),
        'config',
        'robot_param_skye_v2_920.yaml',
    )

    use_rviz = LaunchConfiguration('use_rviz')
    ros_namespace = LaunchConfiguration('apex_ros_namespace')

    return LaunchDescription([
        DeclareLaunchArgument(
            'use_rviz',
            default_value='true',
            description='Whether to start RViz',
        ),
        DeclareLaunchArgument(
            'apex_ros_namespace',
            default_value=os.environ.get('APEX_ROS_NAMESPACE', 'tj').strip().strip('/'),
            description='ROS namespace for the Apex robot graph',
        ),
        GroupAction(actions=[
            PushRosNamespace(ros_namespace),
            Node(
                package='marvin_ros_control',
                executable='marvin_robot_node',
                name='marvin_robot_node',
                parameters=[config],
                output='screen',
                arguments=['--ros-args', '--log-level', 'INFO'],
            ),
            IncludeLaunchDescription(
                PythonLaunchDescriptionSource(
                    os.path.join(
                        get_package_share_directory('marvin_description'),
                        'launch',
                        'description_only_GentoSkyeV2_920.launch.py',
                    )
                ),
                launch_arguments={'use_rviz': use_rviz}.items(),
            ),
        ]),
    ])
