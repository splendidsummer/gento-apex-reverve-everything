# Interactive-marker tester for the QP controller.
#
# Starts rviz_ik_tester.py (draggable IK target markers -> control/ik_request),
# the qp_controller itself (same config/overrides as teleop_luna_v2.launch.py;
# disable with use_qp_controller:=false when one is already running), and
# optionally RViz. Displaying the robot model additionally requires a
# running robot_state_publisher + joint_states source, e.g.:
#   ros2 launch marvin_description description_only_GentoLunaV2.launch.py
import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.conditions import IfCondition
from launch.substitutions import Command, LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    package_share = get_package_share_directory('marvin_qp_controller')
    rviz_config = os.path.join(package_share, 'config', 'rviz_ik_tester.rviz')
    default_urdf = os.path.join(
        get_package_share_directory('marvin_description'),
        'urdf', 'Gento_Luna_v2', 'Gento_Luna_v2_URDF.urdf')

    robot = LaunchConfiguration('robot')
    ik_request_topic = LaunchConfiguration('ik_request_topic')
    use_rviz = LaunchConfiguration('use_rviz')
    use_qp_controller = LaunchConfiguration('use_qp_controller')
    use_cmd_model = LaunchConfiguration('use_cmd_model')
    urdf_model = LaunchConfiguration('urdf_model')

    qp_config = PathJoinSubstitution(
        [package_share, 'config', robot, 'robot_param.yaml'])
    # Same overrides as teleop_luna_v2.launch.py, minus the mux (the tester
    # publishes directly to ik_request_topic).
    qp_controller_overrides = {
        'enable_viewer': False,
        'ik_request_topic': ik_request_topic,
        'joint_cmd_output_prefix': 'control',
        'publish_ik_result': False,
        'joint_cmd_output_ramp_duration': 2.0,
        'sync_from_latest_joint_cmd_on_startup': False,
        'sync_on_qp_mux_switch': False,
        'require_robot_movable_for_ik_request': True,
    }

    return LaunchDescription([
        DeclareLaunchArgument('robot', default_value='luna_v2'),
        DeclareLaunchArgument('ik_request_topic', default_value='control/ik_request'),
        DeclareLaunchArgument('use_rviz', default_value='true'),
        DeclareLaunchArgument('use_qp_controller', default_value='true'),
        DeclareLaunchArgument('use_cmd_model', default_value='true'),
        DeclareLaunchArgument('urdf_model', default_value=default_urdf),
        # Ghost "commanded state" model: the tester republishes the QP joint
        # commands on joint_states_cmd; this robot_state_publisher renders them
        # under the cmd/ TF prefix (semi-transparent RobotModel in the rviz
        # config), anchored to base_link by a static identity transform.
        Node(
            package='robot_state_publisher',
            executable='robot_state_publisher',
            name='cmd_state_publisher',
            output='log',
            parameters=[{
                'robot_description': ParameterValue(
                    Command(['xacro ', urdf_model]), value_type=str),
                'frame_prefix': 'cmd/',
            }],
            remappings=[
                ('joint_states', 'joint_states_cmd'),
                ('robot_description', 'robot_description_cmd'),
            ],
            condition=IfCondition(use_cmd_model),
        ),
        Node(
            package='tf2_ros',
            executable='static_transform_publisher',
            name='cmd_base_link_tf',
            arguments=[
                '--frame-id', 'base_link',
                '--child-frame-id', 'cmd/base_link',
            ],
            output='log',
            condition=IfCondition(use_cmd_model),
        ),
        Node(
            package='marvin_qp_controller',
            executable='qp_controller',
            name='qp_controller',
            parameters=[qp_config, qp_controller_overrides, {'qp_solver': 'daqp'}],
            output='screen',
            condition=IfCondition(use_qp_controller),
        ),
        Node(
            package='marvin_qp_controller',
            executable='rviz_ik_tester.py',
            name='rviz_ik_tester',
            output='screen',
            parameters=[{
                'robot': robot,
                'ik_request_topic': ik_request_topic,
            }],
        ),
        Node(
            package='rviz2',
            executable='rviz2',
            arguments=['-d', rviz_config],
            output='screen',
            condition=IfCondition(use_rviz),
        ),
    ])
