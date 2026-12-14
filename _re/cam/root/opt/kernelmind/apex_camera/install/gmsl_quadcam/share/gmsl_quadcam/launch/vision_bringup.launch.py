"""Start the existing GMSL pipeline together with auxiliary RGB-D cameras."""

import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration


def generate_launch_description():
    share = get_package_share_directory("gmsl_quadcam")
    gmsl_launch = os.path.join(share, "launch", "quad_csi_quickview.launch.py")
    rgbd_launch = os.path.join(share, "launch", "rgbd_cameras.launch.py")
    gmsl_params = LaunchConfiguration("gmsl_params_file")
    rgbd_config = LaunchConfiguration("rgbd_config_file")
    return LaunchDescription([
        DeclareLaunchArgument(
            "gmsl_params_file",
            default_value=os.path.join(share, "config", "quad_quickview.yaml"),
        ),
        DeclareLaunchArgument(
            "rgbd_config_file",
            default_value=os.path.join(share, "config", "rgbd_cameras.yaml"),
        ),
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(gmsl_launch),
            launch_arguments={"params_file": gmsl_params}.items(),
        ),
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(rgbd_launch),
            launch_arguments={"config_file": rgbd_config}.items(),
        ),
    ])
