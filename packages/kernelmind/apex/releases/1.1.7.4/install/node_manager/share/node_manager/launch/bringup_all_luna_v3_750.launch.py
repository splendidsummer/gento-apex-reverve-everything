from launch import LaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.actions import IncludeLaunchDescription
import os

from ament_index_python.packages import get_package_share_directory


def generate_launch_description():

    ros_control_launch = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(
                get_package_share_directory('marvin_ros_control'),
                'launch',
                'bringup_control_gento_luna_v3_750.launch.py'
            )
        ),
        launch_arguments={'use_rviz': 'false'}.items()
    )

    teleop_launch = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(
                get_package_share_directory('marvin_teleop'),
                'launch',
                'teleop_luna_v3_750.launch.py'
            )
        )
    )

    ui_nodes_launch = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(
                get_package_share_directory('node_manager'),
                'launch',
                'ui_nodes.launch.py'
            )
        )
    )

    replay_launch = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            os.path.join(
                get_package_share_directory('gento_replay'),
                'launch',
                'gento_replay.launch.py'
            )
        )
    )

    return LaunchDescription([
        ros_control_launch,
        teleop_launch,
        ui_nodes_launch,
        replay_launch,
    ])
