"""Helpers shared by marvin_teleop launch files."""

from pathlib import Path

import yaml


def yaml_bool_launch_default(config_file, parameter_name):
    """Read a wildcard ROS boolean parameter as a launch default string."""
    with Path(config_file).open(encoding='utf-8') as stream:
        config = yaml.safe_load(stream)

    try:
        value = config['/**']['ros__parameters'][parameter_name]
    except (KeyError, TypeError) as error:
        raise ValueError(
            f'Missing ROS parameter {parameter_name!r} in {config_file}') from error

    if not isinstance(value, bool):
        raise ValueError(
            f'ROS parameter {parameter_name!r} in {config_file} must be true or false')
    return 'true' if value else 'false'


def absolute_hand_hook_parameters(qp_config_file):
    """Derive hook coordinates from the same task file the QP consumes."""
    config_file = Path(qp_config_file)
    with config_file.open(encoding='utf-8') as stream:
        params = yaml.safe_load(stream)['/**']['ros__parameters']
    config_directory = (config_file.parent if config_file.parent.name == 'config'
                        else config_file.parent.parent)
    tasks_file = config_directory / params['ik_tasks_file']
    with tasks_file.open(encoding='utf-8') as stream:
        tasks = {task['name']: task for task in yaml.safe_load(stream)['tasks']}
    torso_frame = tasks.get('torso', {}).get('frame_name')
    relative_to_torso = []
    for name in ('left_hand', 'right_hand'):
        task = tasks[name]
        relative_to_torso.append(bool(
            torso_frame and task['type'] == 'relative_frame' and
            task['root_name'] == torso_frame))
    parameters = {'absolute_hand_hook_relative_to_torso': relative_to_torso}
    if any(relative_to_torso):
        parameters['torso_frame_name'] = torso_frame
    return parameters


def robot_motion_gate_parameters(control_config, for_mux=False):
    """Use the driver's active body/lift groups and modes for the QP gate."""
    with Path(control_config).open(encoding='utf-8') as stream:
        params = yaml.safe_load(stream)['/**']['ros__parameters']
    gate = {
        'robot_body_active': bool(params.get('body_joints', [])),
        'robot_lift_active': bool(params.get('lift_joints', [])),
        'robot_body_movable_modes': params.get('body_supported_control_modes', [1, 2]),
        'robot_lift_movable_modes': params.get('lift_supported_control_modes', [1]),
    }
    if for_mux:
        gate.update({
            'require_robot_movable': True,
            'body_joint_count': (len(params.get('body_joints', [])) +
                                 len(params.get('lift_joints', []))),
            'head_joint_count': len(params.get('head_joints', [])),
        })
    else:
        gate['require_joint_cmd_mux'] = True
    return gate
