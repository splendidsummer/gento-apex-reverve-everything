from launch import LaunchDescription
from launch_ros.actions import Node, PushRosNamespace
from launch_ros.parameter_descriptions import ParameterValue
from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import LaunchConfiguration
from ament_index_python.packages import get_package_share_directory
from marvin_teleop.launch_config import (
    absolute_hand_hook_parameters, robot_motion_gate_parameters, yaml_bool_launch_default)
import os


def generate_launch_description():
    # Keep the same launch topology as teleop_skye_v1.launch.py.  Only the robot
    # description/configuration is split out for the 920 mm V2 model.
    config = os.path.join(
        get_package_share_directory('marvin_teleop'),
        'config',
        'skye_v2_920',
        'robot_param.yaml'
    )

    use_rviz = LaunchConfiguration('use_rviz')
    glove_mode = LaunchConfiguration('glove_mode')
    teleop_mode = LaunchConfiguration('teleop_mode')
    body_height_only = LaunchConfiguration('body_height_only')
    use_incremental_hand_targets = LaunchConfiguration('use_incremental_hand_targets')

    declare_use_rviz = DeclareLaunchArgument(
        'use_rviz', default_value='true', description='Whether to start RViz')
    declare_glove_mode = DeclareLaunchArgument(
        'glove_mode',
        default_value='false',
        description='Dexhand/glove teleop: controller_udp takes its enable signal from control/footkey.'
    )
    declare_teleop_mode = DeclareLaunchArgument(
        'teleop_mode',
        default_value='0',
        choices=['0', '1', '2', '3'],
        description='Motion scope: 0=full_body, 1=arms_only, 2=arms_head, 3=arms_body.'
    )
    declare_body_height_only = DeclareLaunchArgument(
        'body_height_only',
        default_value=yaml_bool_launch_default(config, 'body_height_only'),
        choices=['true', 'false'],
        description='Hold Skye waist attitude at enable and follow height only when true.'
    )
    declare_use_incremental_hand_targets = DeclareLaunchArgument(
        'use_incremental_hand_targets',
        default_value=yaml_bool_launch_default(config, 'use_incremental_hand_targets'),
        choices=['true', 'false'],
        description='Use incremental hand targets instead of legacy absolute targets.'
    )

    ros_namespace = LaunchConfiguration('apex_ros_namespace')
    declare_ros_namespace = DeclareLaunchArgument(
        'apex_ros_namespace',
        default_value=os.environ.get('APEX_ROS_NAMESPACE', 'tj').strip().strip('/'),
        description='ROS namespace for the Apex robot graph'
    )

    qp_config = os.path.join(
        get_package_share_directory('marvin_qp_controller'),
        'config',
        'skye_v2_920',
        'robot_param.yaml'
    )
    control_config = os.path.join(
        get_package_share_directory('marvin_ros_control'),
        'config',
        'robot_param_skye_v2_920.yaml'
    )

    motion_node = Node(
        package='marvin_teleop',
        executable='teleop_manager_v2',
        name='motion_node',
        parameters=[
            config,
            absolute_hand_hook_parameters(qp_config),
            {'config_file': 'gento_skye_v2_920.MvKDCfg'},
            {'urdf_file': 'Gento_Skye_v2_920/Gento_Skye_v2_920.urdf'},
            {'srdf_file': 'marvin_robot.srdf'},
            {
                'ik_request_topic': 'control/ik_request/vr',
                'ik_result_topic': 'control/ik_result',
                'respect_ik_request_mux': False,
                'require_ik_request_mux': True,
                'teleop_ik_source_index': 1,
                'joint_cmd_mux_service': 'control/ik_request_mux/select',
                'teleop_joint_cmd_source': 0,
                'idle_joint_cmd_source': 0,
                'require_vr_connected_for_teleop': True,
                'vr_connected_topic': 'info/vr_connected',
                'teleop_mode': ParameterValue(teleop_mode, value_type=int),
                'use_incremental_hand_targets': ParameterValue(
                    use_incremental_hand_targets, value_type=bool),
            },
        ],
        output='screen',
    )

    ik_request_mux = Node(
        package='marvin_qp_controller',
        executable='ik_request_mux',
        name='ik_request_mux',
        parameters=[{
            'source_names': ['idle', 'teleop', 'vla', 'replay'],
            'source_topics': ['', 'control/ik_request/vr', 'control/ik_request/vla',
                              'control/ik_request/replay'],
            'output_topic': 'control/ik_request',
            'active_source': 1,
            'publish_disable_on_switch': True,
            'publish_cached_on_switch': False,
            'clear_target_cache_on_switch': True,
        }],
        output='screen',
    )

    qp_controller = Node(
        package='marvin_qp_controller',
        executable='qp_controller',
        name='qp_controller',
        parameters=[qp_config, robot_motion_gate_parameters(control_config), {
            'enable_viewer': False,
            'ik_request_topic': 'control/ik_request',
            'teleop_ik_source_index': 1,
            'body_height_only': ParameterValue(body_height_only, value_type=bool),
            'joint_cmd_output_prefix': 'control/qp_controller',
            'publish_ik_result': False,
            'joint_cmd_output_ramp_duration': 2.0,
            'teleop_full_body_transition_duration': 0.35,
            'require_robot_movable_for_ik_request': True,
            'require_vr_connected_for_teleop': True,
            'vr_connected_topic': 'info/vr_connected',
            'use_incremental_hand_targets': ParameterValue(
                use_incremental_hand_targets, value_type=bool),
            'qp_solver': 'daqp',
        }],
        output='screen',
    )

    joint_cmd_mux = Node(
        package='marvin_qp_controller',
        executable='joint_cmd_mux',
        name='joint_cmd_mux',
        parameters=[robot_motion_gate_parameters(control_config, for_mux=True), {
            'source_names': ['teleop', 'planner', 'user', 'replay'],
            'source_prefixes': ['control/qp_controller', 'control/plan',
                                'control/user', 'control/replay'],
            'output_prefix': 'control',
            'active_source': 0,
            'transition_duration': 2.0,
            'latest_joint_cmd_rate_hz': 50.0,
            'compat_set_input_service': 'control/set_input',
            'compat_input_mode_topic': 'control/input_mode',
        }],
        output='screen',
    )

    vr_reader = Node(
        package='marvin_teleop',
        executable='controller_udp',
        name='VR_reader',
        parameters=[config, control_config, {
            'glove_mode': ParameterValue(glove_mode, value_type=bool),
            'enable_tcp': True,
            'teleop_mux_source': 1,
            'eef_feedback_topic_left': 'info/teleop_eef_left',
            'eef_feedback_topic_right': 'info/teleop_eef_right',
        }],
        output='screen',
    )

    tracking_base_tf = Node(
        package='tf2_ros',
        executable='static_transform_publisher',
        name='tracking_base_tf',
        arguments=['--x', '0.0', '--y', '0.0', '--z', '0.0',
                   '--frame-id', 'base_link', '--child-frame-id', 'tracking_base_link'],
        output='screen',
    )

    # Hardware bringup remains deliberately outside this launch, matching the
    # V1 workflow.  For simulation, start gento_hardware_sim with
    # robot_model:=skye_v2_920 in a second terminal.
    return LaunchDescription([
        declare_use_rviz,
        declare_glove_mode,
        declare_teleop_mode,
        declare_body_height_only,
        declare_use_incremental_hand_targets,
        declare_ros_namespace,
        GroupAction(actions=[
            PushRosNamespace(ros_namespace),
            motion_node,
            ik_request_mux,
            qp_controller,
            joint_cmd_mux,
            vr_reader,
            tracking_base_tf,
        ]),
    ])
