from launch import LaunchDescription
from launch_ros.actions import Node
import os
import pwd
from ament_index_python.packages import get_package_share_directory


def generate_launch_description():
    # 动态获取当前用户名，并允许通过环境变量覆盖根目录
    username = os.environ.get('SUDO_USER') or os.environ.get('USER') or os.environ.get('LOGNAME') or pwd.getpwuid(os.getuid()).pw_name
    storage_root = os.environ.get('BAG_STORAGE_ROOT', os.path.join('/media', username, 'BAG_STORAGE'))
    record_storage_path = os.path.join(storage_root, 'recorded_bags')
    playback_path = os.path.join(storage_root, 'recorded_bags')
    recording_playback_config = os.path.join(
        get_package_share_directory('recording_playback_nodes_py'),
        'config',
        'recording_playback.yaml',
    )

    return LaunchDescription([
        # robot_mode_service - 机器人模式服务
        Node(
            package='robot_setting',
            executable='robot_mode_service.py',
            name='robot_mode_service',
            parameters=[recording_playback_config, {
                'bag_directory': playback_path,
            }]
        ),
        # Unified Backend owns HTTP and topic WebSocket services
        Node(
            package='apex_backend',
            executable='backend',
            name='apex_backend',
        ),
        # kernelmind_package_info_node - publish package info at fixed interval
        Node(
            package='robot_setting',
            executable='kernelmind_package_info_node.py',
            name='kernelmind_package_info_node',
        ),
        
        # simple_bag_recorder - 使用动态路径
        # playback_node,
        # Node(
        #     package='recording_playback_nodes_py',
        #     executable='rd_playback_node',
        #     name='playback_node',
        #     parameters=[recording_playback_config],
        # ),
        # # recorder_node,
        # Node(
        #     package='recording_playback_nodes_py',
        #     executable='data_bag_recorder',
        #     name='data_bag_recorder',
        #     parameters=[recording_playback_config, {
        #         'record_bags_storage_dir': record_storage_path,
        #     }],
        #     arguments=[
        #         "--headless"
        #     ]
        # ),
    ])
