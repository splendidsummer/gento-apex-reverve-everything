from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node
from ament_index_python.packages import get_package_share_directory
import os


def generate_launch_description():
    pkg_share = get_package_share_directory('lingho_base_control')
    params_file = os.path.join(pkg_share, 'config', 'controller_params.yaml')

    target_x = LaunchConfiguration('target_x')
    target_y = LaunchConfiguration('target_y')
    target_yaw = LaunchConfiguration('target_yaw')

    return LaunchDescription([
        DeclareLaunchArgument('target_x', default_value='1.0'),
        DeclareLaunchArgument('target_y', default_value='0.0'),
        DeclareLaunchArgument('target_yaw', default_value='0.0'),

        Node(
            package='lingho_base_control',
            executable='base_controller',
            name='base_controller',
            output='screen',
            parameters=[params_file],
        ),
        Node(
            package='lingho_base_control',
            executable='base_controller_sim.py',
            name='base_controller_sim',
            output='screen',
            parameters=[{
                'target_x': target_x,
                'target_y': target_y,
                'target_yaw': target_yaw,
            }],
        ),
    ])
