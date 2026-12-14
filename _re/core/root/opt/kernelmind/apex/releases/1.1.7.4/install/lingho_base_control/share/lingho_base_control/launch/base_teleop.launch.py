from launch import LaunchDescription
from launch_ros.actions import Node
from ament_index_python.packages import get_package_share_directory
import os


def generate_launch_description():
    pkg_share = get_package_share_directory('lingho_base_control')
    controller_params = os.path.join(pkg_share, 'config', 'controller_params.yaml')
    teleop_params = os.path.join(pkg_share, 'config', 'base_teleop_params.yaml')

    return LaunchDescription([
        Node(
            package='lingho_base_control',
            executable='base_controller',
            name='base_controller',
            output='screen',
            parameters=[controller_params, {
                'cmd_vel_topic': 'control/base_controller/cmd_vel',
            }],
        ),
        Node(
            package='lingho_base_control',
            executable='base_teleop',
            name='base_teleop',
            output='screen',
            parameters=[teleop_params],
        ),
    ])
