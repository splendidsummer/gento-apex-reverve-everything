"""Tool-owned factory parameters, schema, validation and generated ROS files."""
from __future__ import annotations
import copy
import math
import os
from pathlib import Path
import re
import yaml
import jsonschema

FACTORY = Path('/opt/kernelmind/apex_tool/install/share/apex_tool/config')
PROFILES = {
    'dm_bridge': ('dm_gripper.yaml', 'dm_gripper_motor_node'),
    'dm_direct': ('dm_gripper_direct.yaml', '/tj/dm_gripper_motor_node'),
    'zy_direct': ('zy_gripper_direct.yaml', '/tj/omni_gripper_motor_node'),
    'zy_rs485': ('zy_gripper_rs485.yaml', '/tj/omni_gripper_motor_node'),
    'wuji': ('wuji.yaml', '/**'),
    'wuji2': ('wuji2.yaml', None),
    'can_direct': ('can_direct.yaml', None),
    'can_zy_direct': ('can_zy_direct.yaml', None),
}
TYPES = ['none', 'dm', 'zy', 'wuji', 'wujihand', 'wuji2', 'xhand', 'zy_rs485']


def merge(base, patch):
    result = copy.deepcopy(base)
    for key, value in patch.items():
        if isinstance(value, dict) and isinstance(result.get(key), dict):
            result[key] = merge(result[key], value)
        else:
            result[key] = copy.deepcopy(value)
    return result


def load_factory(directory=None):
    directory = Path(directory or os.environ.get('APEX_TOOL_FACTORY_DIR') or FACTORY)
    profiles = {}
    for key, (filename, node) in PROFILES.items():
        value = yaml.safe_load((directory / filename).read_text())
        profiles[key] = value[node]['ros__parameters'] if node else value
    # The legacy ZY launch encoded its bridge defaults in Python. Tool now owns
    # the equivalent ROS YAML alongside every other profile.
    profiles['zy_bridge'] = {
        'vel_cmd': 100.0, 'acc_cmd': 100.0, 'dec_cmd': 100.0, 'current_limit': 10000.0,
        'control_rate_hz': 1000.0, 'feedback_rate_hz': 200.0, 'rx_frames_per_cycle': 32,
        'left_can_interface': 'vcan0', 'right_can_interface': 'vcan1',
        'auto_calibrate': False, 'auto_flip': False, 'flip_interval': 2.0,
        'Motor1_min_pos': 0.0, 'Motor1_max_pos': 1.0,
        'Motor2_min_pos': 0.0, 'Motor2_max_pos': 1.0, 'left_motor_id': 8, 'right_motor_id': 9,
    }
    xhand = yaml.safe_load((directory/'xhand.yaml').read_text())
    profiles['xhand'] = {key: xhand[node]['ros__parameters'] for key, node in (
        ('common', '/**'), ('left', '/tj/xhand_left'), ('right', '/tj/xhand_right'))}
    return {'tool_type': 'none', 'transport': 'bridge', 'profiles': profiles}


# Tool owns this behavior contract; Core consumes its fields, never driver names.
REQUIRES_GLOVE = {
    'none': False, 'dm': False, 'zy': False, 'wuji': True, 'wujihand': True,
    'wuji2': False, 'xhand': False, 'zy_rs485': False,
}


def capabilities(config):
    return {'teleop': {'requires_glove': REQUIRES_GLOVE[config['tool_type']]}}


def public_context(snapshot):
    requires_glove = capabilities(snapshot['config'])['teleop']['requires_glove']
    return (f"APEX_TOOL_CONTEXT_VERSION=1\nAPEX_TOOL_TYPE={snapshot['config']['tool_type']}\n"
            f"APEX_TOOL_CONFIG_REVISION={snapshot['revision']}\n"
            f"APEX_TOOL_REQUIRES_GLOVE={int(requires_glove)}\n")


def schema(factory):
    def node(value, key=''):
        result = {'title': key.replace('_', ' '), 'default': value}
        if isinstance(value, dict):
            result.update(type='object', additionalProperties=False,
                          required=list(value), properties={k: node(v, k) for k, v in value.items()})
        elif isinstance(value, bool):
            result['type'] = 'boolean'
        elif isinstance(value, list):
            result.update(type='array', minItems=len(value), maxItems=len(value),
                          items=node(value[0]) if value else {'type': 'string'})
            if key == 'usb_adapter_serials':
                result.update(minItems=1, maxItems=16, uniqueItems=True)
        elif isinstance(value, (float, int)):
            result['type'] = 'number' if isinstance(value, float) else 'integer'
            if key.endswith('_motor_id') or key == 'hand_id': result.update(minimum=0, maximum=255)
            elif key.endswith('_rate_hz') or key.endswith('_timeout_sec') or key in {'control_rate_hz', 'feedback_rate_hz', 'publish_rate', 'diagnostics_rate', 'response_timeout_ms', 'command_timeout_s'}:
                result.update(exclusiveMinimum=0, maximum=10000)
            elif key in {'kp', 'ki', 'kd', 'current_limit', 'effort_limit', 'tor_max', 'max_speed_deg_s', 'home_duration_sec', 'filter_cutoff_freq'}:
                result['minimum'] = 0
            elif key == 'rx_frames_per_cycle': result.update(minimum=1, maximum=4096)
            elif key.endswith('_byte'): result.update(minimum=0, maximum=255)
            elif key == 'position_ema': result.update(minimum=0, maximum=1)
        else:
            result['type'] = 'string'
            if key.endswith('_can_interface'): result['pattern'] = r'^[A-Za-z0-9_.:-]+$'
            if key.endswith('serial_port'): result['pattern'] = r'^$|^/dev/(ttyUSB[0-9]+|ttyACM[0-9]+|ttysWK[13]|serial/by-id/[^/\s,:]+)$'
        return result
    result = node(factory, 'Tool')
    result['properties']['tool_type']['enum'] = TYPES
    result['properties']['transport']['enum'] = ['bridge', 'direct']
    p = result['properties']['profiles']['properties']
    # UI conditions belong to the provider. Consumers evaluate these field
    # values generically and do not know driver names or profile conventions.
    visibility = {
        'dm_bridge': {'tool_type': ['dm'], 'transport': ['bridge']},
        'dm_direct': {'tool_type': ['dm'], 'transport': ['direct']},
        'zy_bridge': {'tool_type': ['zy'], 'transport': ['bridge']},
        'zy_direct': {'tool_type': ['zy'], 'transport': ['direct']},
        'can_direct': {'tool_type': ['dm'], 'transport': ['direct']},
        'can_zy_direct': {'tool_type': ['zy'], 'transport': ['direct']},
        'wuji': {'tool_type': ['wuji', 'wujihand'], 'transport': ['direct']},
        'wuji2': {'tool_type': ['wuji2'], 'transport': ['direct']},
        'xhand': {'tool_type': ['xhand'], 'transport': ['direct']},
        'zy_rs485': {'tool_type': ['zy_rs485'], 'transport': ['direct']},
    }
    for profile, conditions in visibility.items():
        p[profile]['x-visible-when'] = conditions
    p['wuji2']['properties']['side']['enum'] = ['left', 'right', 'both']
    # These limits match the Wuji2 driver's load_config contract.
    for key, (low, high) in {
        'state_rate_hz': (1, 200), 'kp': (0, 5), 'kd': (0, .15),
        'effort_limit': (.01, 1.5), 'position_ema': (.01, 1),
        'command_timeout_sec': (.1, 5), 'feedback_timeout_sec': (.1, 5),
    }.items():
        p['wuji2']['properties'][key].update(minimum=low, maximum=high)
    # This is a package resource consumed by the driver, never an arbitrary path.
    p['wuji2']['properties']['home_pose_file']['enum'] = [factory['profiles']['wuji2']['home_pose_file']]
    for name in ('can_direct', 'can_zy_direct'):
        p[name]['properties']['bitrate']['enum'] = [500000, 1000000]
    p['can_direct']['properties']['dbitrate']['enum'] = [2000000, 5000000]
    return result


def validate(config, factory):
    jsonschema.validate(config, schema(factory))
    def finite(value):
        if isinstance(value, dict):
            for item in value.values(): finite(item)
        elif isinstance(value, list):
            for item in value: finite(item)
        elif isinstance(value, float) and not math.isfinite(value):
            raise ValueError('Tool parameters must be finite numbers')
    finite(config)
    kind, mode = config['tool_type'], config['transport']
    if kind not in {'none', 'dm', 'zy'} and mode != 'direct':
        raise ValueError('Wuji/Wuji2/XHAND/ZY RS485 require direct transport')
    for name, params in config['profiles'].items():
        for motor in (1, 2):
            low, high = f'Motor{motor}_min_pos', f'Motor{motor}_max_pos'
            if low in params and params[low] >= params[high]:
                raise ValueError(f'{name}: {high} must exceed {low}')
        if name in {'dm_direct', 'zy_direct'} and (params['left_can_interface'], params['right_can_interface']) != ('can0', 'can1'):
            raise ValueError('Direct CAN grippers require left can0/right can1')
    wuji2 = config['profiles']['wuji2']
    if wuji2['left_serial_number'] and wuji2['left_serial_number'] == wuji2['right_serial_number']:
        raise ValueError('Wuji2 left and right serial numbers must differ')
    rs = config['profiles']['zy_rs485']
    if rs['left_enabled'] and rs['right_enabled'] and rs['left_serial_port'] == rs['right_serial_port']:
        raise ValueError('Enabled RS485 sides must use distinct ports')
    x = config['profiles']['xhand']
    for side in ('left', 'right'):
        if x[side]['side'] != side: raise ValueError('XHAND side must match the selected hand')
    common = x['common']
    if common['release_threshold'] >= common['grasp_threshold']:
        raise ValueError('XHAND release_threshold must be below grasp_threshold')
    for index, (low, high, opened, grasped) in enumerate(zip(common['lower_deg'], common['upper_deg'], common['open_deg'], common['grasp_deg'])):
        if low >= high or not low <= opened <= high or not low <= grasped <= high:
            raise ValueError(f'XHAND joint {index}: open/grasp must remain within lower/upper limits')
    if kind == 'xhand' and not common['auto_detect']:
        enabled = [x[s] for s in ('left', 'right') if x[s]['device_enabled']]
        if not enabled or any(not p['serial_port'] or not p['expected_serial'] for p in enabled):
            raise ValueError('Manual XHAND requires an enabled hand with port and expected serial')
        if len({p['serial_port'] for p in enabled}) != len(enabled) or len({p['expected_serial'] for p in enabled}) != len(enabled):
            raise ValueError('XHAND hands require distinct ports and serials')
    # ROS floating parameters retain their declared type after JSON integer input.
    def normalize(value, defaults):
        if isinstance(defaults, dict):
            return {k: normalize(value[k], v) for k, v in defaults.items()}
        if isinstance(defaults, list):
            return [normalize(v, defaults[0]) for v in value] if defaults else value
        return float(value) if isinstance(defaults, float) else value
    return normalize(config, factory)


def check_patch(patch, contract):
    if not isinstance(patch, dict) or not patch: raise ValueError('patch must be a non-empty object')
    for key, value in patch.items():
        child = contract.get('properties', {}).get(key)
        if child is None: raise ValueError(f'Unknown Tool field: {key}')
        if isinstance(value, dict) and child.get('type') == 'object':
            check_patch(value, child)


def generated(config):
    files = {}
    for key, (filename, node) in PROFILES.items():
        params = config['profiles'][key]
        # Wildcards retain node identity while following the shared namespace.
        selector = '/**/' + node.rsplit('/', 1)[-1] if node and node != '/**' else node
        files[filename] = {selector: {'ros__parameters': params}} if node else params
    files['zy_gripper.yaml'] = {'/**/omni_gripper_motor_node': {'ros__parameters': config['profiles']['zy_bridge']}}
    x = config['profiles']['xhand']
    files['xhand.yaml'] = {node: {'ros__parameters': x[key]} for key, node in (
        ('common', '/**'), ('left', '/tj/xhand_left'), ('right', '/tj/xhand_right'))}
    return files
