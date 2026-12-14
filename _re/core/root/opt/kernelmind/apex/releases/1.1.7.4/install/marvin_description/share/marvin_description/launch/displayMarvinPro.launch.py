from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription, OpaqueFunction
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.substitutions import FindPackageShare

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
        name='gui', default_value='true', choices=['true', 'false'],
        description='Flag to enable joint_state_publisher_gui'
    ))

    ld.add_action(DeclareLaunchArgument(
        name='rvizconfig', default_value=default_rviz_config_path,
        description='Absolute path to rviz config file'
    ))

    def launch_with_variant(context):
        variant = LaunchConfiguration('variant').perform(context)
        ver, urdf_file = VARIANT_MAP.get(variant, VARIANT_MAP['v1.0'])
        model_path = ['urdf', ver, urdf_file]

        return [
            IncludeLaunchDescription(
                PathJoinSubstitution([FindPackageShare('urdf_launch'), 'launch', 'display.launch.py']),
                launch_arguments={
                    'urdf_package': 'marvin_description',
                    'urdf_package_path': PathJoinSubstitution(model_path),
                    'rviz_config': LaunchConfiguration('rvizconfig'),
                    'jsp_gui': LaunchConfiguration('gui'),
                }.items()
            )
        ]

    ld.add_action(OpaqueFunction(function=launch_with_variant))

    return ld


generate_launch_description = make_launch_description
