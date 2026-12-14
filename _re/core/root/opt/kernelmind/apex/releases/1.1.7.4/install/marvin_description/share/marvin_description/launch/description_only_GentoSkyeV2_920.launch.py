from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import Command, LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    package_path = FindPackageShare('marvin_description')
    model_path = PathJoinSubstitution([
        package_path, 'urdf', 'Gento_Skye_v2_920', 'Gento_Skye_v2_920.urdf'])
    rviz_path = PathJoinSubstitution([package_path, 'launch', 'urdf.rviz'])

    return LaunchDescription([
        DeclareLaunchArgument('model', default_value=model_path),
        DeclareLaunchArgument('rvizconfig', default_value=rviz_path),
        DeclareLaunchArgument('use_rviz', default_value='false'),
        Node(
            package='robot_state_publisher',
            executable='robot_state_publisher',
            name='robot_state_publisher',
            output='screen',
            parameters=[{
                'robot_description': ParameterValue(
                    Command(['xacro ', LaunchConfiguration('model')]),
                    value_type=str),
            }],
        ),
        Node(
            condition=IfCondition(LaunchConfiguration('use_rviz')),
            package='rviz2',
            executable='rviz2',
            name='rviz2',
            output='screen',
            arguments=['-d', LaunchConfiguration('rvizconfig')],
        ),
    ])
