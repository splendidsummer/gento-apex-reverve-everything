# NOTE: this launches joint_state_publisher_gui remapped to /control/jog_cmd.
# It does NOT drive marvin_robot_node (whose jog GUI is robot_jog_gui.launch.py).
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='joint_state_publisher_gui',
            executable='joint_state_publisher_gui',
            name='joint_state_publisher_gui',
            output='screen',
            remappings=[
                ('/joint_states', '/control/jog_cmd')
            ]
        )
    ])
