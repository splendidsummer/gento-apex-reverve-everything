#!/usr/bin/env python3
"""Root-only service preflight; never sends CAN frames."""
import json
import os
from pathlib import Path
import subprocess
import sys
import yaml

CONFIG = Path(os.environ.get('APEX_TOOL_PARAMS_DIR', '/opt/kernelmind/apex_tool/install/share/apex_tool/config'))
OWNED = Path('/run/apex-tool-module/can-interfaces')


def cleanup():
    if OWNED.exists():
        names = OWNED.read_text().splitlines()
        if any(name not in ('can0', 'can1') for name in names):
            raise ValueError('Invalid owned interface record')
        for name in names:
            subprocess.run(['ip', 'link', 'set', name, 'down'], check=True)
        OWNED.unlink()


def settings():
    is_zy = os.environ.get('APEX_TOOL_TYPE', 'dm') == 'zy'
    bus_name = 'can_zy_direct.yaml' if is_zy else 'can_direct.yaml'
    motor_name = 'zy_gripper_direct.yaml' if is_zy else 'dm_gripper_direct.yaml'
    node_name = '/tj/omni_gripper_motor_node' if is_zy else '/tj/dm_gripper_motor_node'
    bus = yaml.safe_load((CONFIG / bus_name).read_text())
    motor = next(iter(yaml.safe_load((CONFIG / motor_name).read_text()).values()))['ros__parameters']
    if motor['left_can_interface'] != 'can0' or motor['right_can_interface'] != 'can1':
        raise ValueError('Direct grippers require left can0 and right can1')
    if type(bus['bitrate']) is not int or bus['bitrate'] not in (500000, 1000000):
        raise ValueError('Unsupported arbitration bitrate')
    if not is_zy and (type(bus['dbitrate']) is not int or bus['dbitrate'] not in (2000000, 5000000)):
        raise ValueError('Unsupported data bitrate')
    bus['fd'] = not is_zy
    return bus


def main():
    if sys.argv[1:] == ['--stop']:
        cleanup()
        return
    mode = os.environ.get('APEX_TOOL_TRANSPORT', 'bridge')
    if os.environ.get('APEX_TOOL_TYPE') == 'none':
        return
    if mode == 'bridge':
        return
    if mode == 'direct' and os.environ.get('APEX_TOOL_TYPE') == 'zy_rs485':
        return
    if mode == 'direct' and os.environ.get('APEX_TOOL_TYPE') in ('wuji', 'wujihand', 'wuji2', 'xhand'):
        return
    if mode != 'direct' or os.environ.get('APEX_TOOL_TYPE', 'dm') not in ('dm', 'zy'):
        raise ValueError('Direct CAN supports DM or ZY')
    bus = settings()
    if OWNED.exists():
        raise RuntimeError('Previous direct CAN ownership record exists; stop Tool first')
    # Validate both interfaces before modifying either one. Never reconfigure
    # an active interface owned by another process.
    pending = []
    for interface in ('can0', 'can1'):
        link = json.loads(subprocess.check_output(['ip', '-j', '-details', 'link', 'show', interface]))[0]
        if link['linkinfo']['info_kind'] != 'can':
            raise ValueError('Expected physical SocketCAN interface')
        if 'UP' in link['flags']:
            raise RuntimeError(interface + ' already UP; stop its owner and bring it down before starting direct Tool')
        pending.append(interface)
    raised = []
    try:
        for interface in pending:
            args = ['ip', 'link', 'set', interface, 'type', 'can', 'bitrate', str(bus['bitrate'])]
            if bus.get('fd', True):
                args += ['dbitrate', str(bus['dbitrate']), 'fd', 'on']
            else:
                args += ['fd', 'off']
            subprocess.run(args + ['listen-only', 'off', 'restart-ms', '0'], check=True)
        for interface in pending:
            subprocess.run(['ip', 'link', 'set', interface, 'up'], check=True)
            raised.append(interface)
            OWNED.write_text('\n'.join(raised) + '\n')
    except BaseException:
        for interface in raised:
            subprocess.run(['ip', 'link', 'set', interface, 'down'], check=False)
        if OWNED.exists():
            OWNED.unlink()
        raise


if __name__ == '__main__':
    main()
