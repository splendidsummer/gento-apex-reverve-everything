import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace


def generate_launch_description():
    # marvin_robot_node only, without marvin_description / RViz.
    # Use this when marvin_description is not available (it is not part of ros/).
    config = LaunchConfiguration('config')
    ros_namespace = LaunchConfiguration('apex_ros_namespace')
    default_config = os.path.join(
        get_package_share_directory('marvin_ros_control'),
        'config',
        'robot_param_skye_v2_920.yaml',
    )

    return LaunchDescription([
        DeclareLaunchArgument(
            'config',
            default_value=default_config,
            description='Parameter file for marvin_robot_node',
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
        ]),
    ])
