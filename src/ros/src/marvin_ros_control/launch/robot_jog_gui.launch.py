import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace


def generate_launch_description():
    # The jog GUI reads the same parameter file as marvin_robot_node (joint names),
    # so start it alongside a running node, in the same namespace.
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
            description='Parameter file used by marvin_robot_node (for joint names)',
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
                executable='robot_jog_gui.py',
                name='marvin_robot_jog_gui',
                parameters=[config],
                output='screen',
            ),
        ]),
    ])
