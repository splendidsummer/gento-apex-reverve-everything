from launch import LaunchDescription
from launch_ros.actions import Node, PushRosNamespace
from launch.actions import IncludeLaunchDescription, DeclareLaunchArgument, GroupAction
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from ament_index_python.packages import get_package_share_directory
import os

def generate_launch_description():
    config = os.path.join(
        get_package_share_directory('marvin_ros_control'),
        'config',
        'robot_param_m6.yaml'
    )

    ros_namespace = LaunchConfiguration('apex_ros_namespace')

    declare_ros_namespace = DeclareLaunchArgument(
        'apex_ros_namespace',
        default_value=os.environ.get('APEX_ROS_NAMESPACE', 'tj').strip().strip('/'),
        description='ROS namespace for the Apex robot graph'
    )

    return LaunchDescription([
        declare_ros_namespace,
        GroupAction(actions=[
            PushRosNamespace(ros_namespace),
            Node(
                package='marvin_ros_control',
                executable='marvin_robot_node',
                name='marvin_robot_node',
                parameters=[config],
                output='screen',
                arguments=['--ros-args', '--log-level', 'INFO']
            ),
            IncludeLaunchDescription(
                PythonLaunchDescriptionSource(
                    os.path.join(
                        get_package_share_directory('marvin_description'),
                        'launch',
                        'description_only_MarvinPro.launch.py'
                    )
                ),
                launch_arguments={
                    'variant': 'v1.0',
                    'use_rviz': 'false',
                }.items(),
            ),
        ]),
    ])
