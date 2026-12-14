import os

from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    host_arg = DeclareLaunchArgument(
        'host',
        default_value='0.0.0.0',
        description='Bind address for the vlahost HTTP server',
    )
    port_arg = DeclareLaunchArgument(
        'port',
        default_value='8000',
        description='Bind port for the vlahost HTTP server',
    )
    ros_namespace_arg = DeclareLaunchArgument(
        'apex_ros_namespace',
        default_value=os.environ.get('APEX_ROS_NAMESPACE', 'tj').strip().strip('/'),
        description='ROS namespace for the Gento arm/control graph',
    )

    vlahost_server_node = Node(
        package='vlahost',
        executable='vlahost_server',
        name='vlahost_server',
        output='screen',
        arguments=[
            '--host', LaunchConfiguration('host'),
            '--port', LaunchConfiguration('port'),
        ],
        parameters=[{
            'joint_states_topic': 'info/joint_feedback',
            'eef_left_topic': 'info/eef_left',
            'eef_right_topic': 'info/eef_right',
            'joint_cmd_left_topic': 'control/user/joint_cmd_A',
            'joint_cmd_right_topic': 'control/user/joint_cmd_B',
            'joint_cmd_body_topic': 'control/user/joint_cmd_body',
            'joint_cmd_head_topic': 'control/user/joint_cmd_head',
            'eef_mode_enabled': ParameterValue(
                LaunchConfiguration('enable_eef_mode'), value_type=bool),
            'eef_ik_request_topic': 'control/ik_request/vla',
            'eef_request_rate_hz': ParameterValue(
                LaunchConfiguration('eef_request_rate_hz'), value_type=float),
            'eef_action_timeout_sec': ParameterValue(
                LaunchConfiguration('eef_action_timeout_sec'), value_type=float),
            'joint_feedback_timeout_sec': ParameterValue(
                LaunchConfiguration('joint_feedback_timeout_sec'), value_type=float),
            'body_joint_num': ParameterValue(
                LaunchConfiguration('body_joint_num'), value_type=int),
            'ik_head_joint_count': ParameterValue(
                LaunchConfiguration('ik_head_joint_count'), value_type=int),
            'quad_image_topic': '/quad_tile/jpeg/compressed',
            'image_passthrough': True,
            'image_stream_fps': 30.0,
            'gripper_left_topic': 'control/gripperValueL',
            'gripper_right_topic': 'control/gripperValueR',
            'gripper_left_feedback_topic': 'info/gripper_feedback_L',
            'gripper_right_feedback_topic': 'info/gripper_feedback_R',
            'gripper_left_error_topic': 'info/gripper_feedback_L_err',
            'gripper_right_error_topic': 'info/gripper_feedback_R_err',
        }],
    )

    return LaunchDescription([
        host_arg,
        port_arg,
        ros_namespace_arg,
        DeclareLaunchArgument('enable_eef_mode', default_value='true'),
        DeclareLaunchArgument('eef_request_rate_hz', default_value='50.0'),
        DeclareLaunchArgument('eef_action_timeout_sec', default_value='0.5'),
        DeclareLaunchArgument('joint_feedback_timeout_sec', default_value='0.5'),
        DeclareLaunchArgument(
            'body_joint_num',
            default_value='3' if 'skye' in os.environ.get('APEX_ROBOT_MODEL', '').lower() else '6',
            description='QP body joint count: Skye=3, Luna=6; must match the running QP',
        ),
        DeclareLaunchArgument('ik_head_joint_count', default_value='2'),
        GroupAction(actions=[
            PushRosNamespace(LaunchConfiguration('apex_ros_namespace')),
            vlahost_server_node,
        ]),
    ])
