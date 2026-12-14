from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, OpaqueFunction
from launch.conditions import IfCondition
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution, Command
from launch_ros.actions import Node
from launch_ros.substitutions import FindPackageShare
from launch_ros.parameter_descriptions import ParameterValue

VARIANT_MAP = {
    'v1.0':     ('marvin_pro_v1.0', 'marvin_robot.urdf'),
    'v2.0m6':   ('marvin_pro_v2.0', 'marvin_pro_mink_with_gripper.urdf'),
    'v2.0m6l1': ('marvin_pro_v2.0', 'marvin_robot.urdf'),
    'v2.0m6l2': ('marvin_pro_v2.0', 'marvin_pro_mink_with_45gripper.urdf'),
}

def make_launch_description():
    ld = LaunchDescription()

    package_path = FindPackageShare('marvin_description')
    default_rviz_config_path = PathJoinSubstitution([package_path, 'launch', 'urdf.rviz'])

    ld.add_action(DeclareLaunchArgument(
        name='variant',
        default_value='v1.0',
        choices=list(VARIANT_MAP.keys()),
        description='Marvin Pro variant: ' + ', '.join(VARIANT_MAP.keys())
    ))

    ld.add_action(DeclareLaunchArgument(
        name='rvizconfig',
        default_value=default_rviz_config_path,
        description='Path to RViz config'
    ))

    ld.add_action(DeclareLaunchArgument(
        name='use_rviz',
        default_value='true',
        description='Whether to start RViz'
    ))

    def launch_with_variant(context):
        variant = LaunchConfiguration('variant').perform(context)
        ver, urdf_file = VARIANT_MAP.get(variant, VARIANT_MAP['v1.0'])
        model_path = PathJoinSubstitution([package_path, 'urdf', ver, urdf_file])
        rviz_config = LaunchConfiguration('rvizconfig')
        use_rviz = LaunchConfiguration('use_rviz')

        return [
            Node(
                package='robot_state_publisher',
                executable='robot_state_publisher',
                name='robot_state_publisher',
                output='log',
                parameters=[{
                    'robot_description': ParameterValue(
                        Command(['xacro ', model_path]),
                        value_type=str
                    )
                }]
            ),
            Node(
                condition=IfCondition(use_rviz),
                package='rviz2',
                executable='rviz2',
                name='rviz2',
                output='screen',
                arguments=['-d', rviz_config]
            ),
        ]

    ld.add_action(OpaqueFunction(function=launch_with_variant))

    return ld


generate_launch_description = make_launch_description
