#!/usr/bin/python3
"""Tool-owned Common Runtime adapter. Core files are read-only inputs."""
from __future__ import annotations

import argparse
import grp
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import shlex
import signal
import socket
import stat
import subprocess
import sys
import threading
import time

import yaml


ROOT = Path('/opt/kernelmind/apex_tool')
STATE = Path('/run/apex-tool-module')
LOG_DIR = Path('/var/log/apex/ros/tool')
SELECTION = Path('/etc/apex/tool-selection.yaml')
STACK = Path('/etc/apex/apex-stack.env')
CORE_ENV = Path('/etc/apex/apex.env')
NAME = 'apex-tool-module'
LABEL = 'ai.kernelmind.owner=apex-tool-module-v1'
EXTRA = {'xhand', 'wuji2', 'zy_rs485'}
RUNTIME_KEYS = {
    'APEX_CONFIG_REVISION', 'APEX_CONFIG_SCHEMA_VERSION', 'APEX_DDS',
    'APEX_ROBOT_PLATFORM', 'APEX_ROBOT_MODEL', 'APEX_BASE_MODEL',
    'APEX_ROS_NAMESPACE', 'APEX_CYCLONEDDS_INTERFACE', 'APEX_TOOL_TYPE',
    'ROS_DOMAIN_ID', 'ROS_LOCALHOST_ONLY', 'APEX_TELEOP_MODE', 'APEX_TOOL_CONFIG_REVISION', 'APEX_TOOL_PARAMS_DIR',
}


def read_env(path: Path, *, optional=False) -> dict[str, str]:
    if optional and not path.exists():
        return {}
    result = {}
    for number, raw in enumerate(path.read_text().splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        if line.startswith('export '):
            line = line[7:].lstrip()
        fields = shlex.split(line, comments=True)
        if len(fields) != 1 or '=' not in fields[0]:
            raise ValueError(f'Invalid env assignment: {path}:{number}')
        key, value = fields[0].split('=', 1)
        if not re.fullmatch(r'[A-Z][A-Z0-9_]*', key) or '\x00' in value or '\n' in value:
            raise ValueError(f'Invalid env value: {path}:{number}')
        result[key] = value
    return result


def read_selection(path=SELECTION):
    """Read the previous package conffile for one-time migration only."""
    data = yaml.safe_load(path.read_text()) if path.exists() else {
        'schema_version': 1, 'tool_type': 'core', 'transport': 'bridge'}
    if not isinstance(data, dict) or set(data) != {'schema_version', 'tool_type', 'transport'}:
        raise ValueError('Tool selection must contain schema_version/tool_type/transport only')
    if type(data['schema_version']) is not int or data['schema_version'] != 1:
        raise ValueError('Unsupported Tool selection schema')
    if data['tool_type'] not in {'core'} | EXTRA:
        raise ValueError('Use core for legacy DM/ZY/Wuji/none, or xhand/wuji2/zy_rs485')
    if data['transport'] not in {'bridge', 'direct'}:
        raise ValueError('transport must be bridge or direct')
    if data['tool_type'] in EXTRA and data['transport'] != 'direct':
        raise ValueError('New end effectors require direct transport')
    return data


def absolute(value, label):
    path = Path(value)
    if not path.is_absolute() or str(path) == '/' or any(c in str(path) for c in ',:\n\x00'):
        raise ValueError(f'Invalid {label} path')
    return path


def core_sdk_directory(release, manifest):
    """Check Core-owned SDK files without loading a library on the host."""
    owner = manifest.get('gento_sdk_owner')
    payload = manifest.get('gento_sdk_payload')
    if owner in (None, 'runtime') and payload in (None, 'absent'):
        return None
    if owner != 'core' or payload != 'present':
        raise ValueError('Unsupported Core SDK ownership/payload metadata')
    root = release / 'sdk'
    if root.is_symlink() or not root.is_dir():
        raise ValueError('Core release-owned SDK directory is missing or a symlink')
    expected = {'sdk-manifest.json', 'lib/libGentoSDK.so'}
    files = set()
    for path in root.rglob('*'):
        if path.is_symlink():
            raise ValueError('Core SDK paths must not contain symlinks')
        if path.is_file():
            files.add(str(path.relative_to(root)))
        elif not path.is_dir():
            raise ValueError('Core SDK paths must be regular files/directories')
    if files != expected:
        raise ValueError('Core SDK payload files are missing or unexpected')
    sdk = json.loads((root / 'sdk-manifest.json').read_text())
    version = manifest.get('gento_sdk_built_with') or manifest.get('gento_sdk_version')
    abi = manifest.get('gento_sdk_abi')
    if not version or not abi or not isinstance(sdk, dict):
        raise ValueError('Missing Core SDK version/ABI metadata')
    required = dict(owner='core', version=version, abi=abi,
                    collision_models='unverified_not_shipped', library='lib/libGentoSDK.so')
    if any(sdk.get(key) != value for key, value in required.items()):
        raise ValueError('Core SDK manifest disagrees with selected Core release')
    checksum = sdk.get('sha256')
    if not isinstance(checksum, str) or not re.fullmatch(r'[0-9a-f]{64}', checksum):
        raise ValueError('Invalid Core SDK checksum')
    library = root / required['library']
    with library.open('rb') as stream:
        header = stream.read(64)
        if (len(header) != 64 or header[:6] != b'\x7fELF\x02\x01'
                or int.from_bytes(header[18:20], 'little') != 183):
            raise ValueError('Core SDK must be an ARM64 little-endian ELF library')
        digest = hashlib.sha256(header)
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
    if digest.hexdigest() != checksum:
        raise ValueError('Core SDK library checksum mismatch')
    return str(root)


def contract(stack_file=STACK, env_file=CORE_ENV, tool_root=None):
    stack = read_env(stack_file)
    base = read_env(env_file)
    if stack.get('APEX_ROS_DISTRO') != 'humble':
        raise ValueError('Common Humble deployment required; host-native Core is not supported')
    image = stack.get('APEX_RUNTIME_IMAGE', '')
    if not re.fullmatch(r'sha256:[0-9a-f]{64}', image):
        raise ValueError('Core must supply its validated immutable Common image ID')
    uid, gid = int(stack['APEX_RUN_UID']), int(stack['APEX_RUN_GID'])
    if uid <= 0 or gid <= 0:
        raise ValueError('Common Tool must run as a non-root deployment user')
    release = absolute(stack['APEX_RELEASE_DIR'], 'Core release').resolve(strict=True)
    config = absolute(stack.get('APEX_CONFIG_DIR') or base.get('APEX_CONFIG_DIR') or
                      (stack['APEX_RUN_HOME'] + '/.tj_config/apex-core'), 'Core config')
    active = (config / 'generated/current').resolve(strict=True)
    if not active.is_relative_to(config.resolve()) or active == config.resolve():
        raise ValueError('Active Core revision must stay inside the config directory')
    runtime = read_env(active / 'runtime.env')
    required = {'APEX_CONFIG_REVISION', 'ROS_DOMAIN_ID', 'APEX_DDS',
                'APEX_ROBOT_PLATFORM', 'APEX_ROBOT_MODEL'}
    if not required <= runtime.keys():
        raise ValueError('Incomplete active Core runtime.env; apply Core configuration first')
    if int(runtime.get('APEX_CONFIG_SCHEMA_VERSION', 0)) < 3:
        raise ValueError('Upgrade Core to independent Tool configuration schema v3 first')
    namespace = runtime.get('APEX_ROS_NAMESPACE', 'tj')
    if not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]*', namespace):
        raise ValueError('Invalid Core ROS namespace')
    domain = int(runtime['ROS_DOMAIN_ID'])
    if not 0 <= domain <= 232:
        raise ValueError('Invalid ROS domain')
    manifest = json.loads((release / 'release-manifest.json').read_text())
    if (manifest.get('runtime_abi'), manifest.get('ros_distro'), manifest.get('architecture'),
        manifest.get('python_version')) != ('humble-r2', 'humble', 'arm64', '3.10'):
        raise ValueError('Unsupported Core ABI; expected ARM64/Humble/r2/Python3.10')
    if not (release / 'install/setup.bash').is_file():
        raise ValueError('Missing installed Core overlay')
    tool_root = Path(tool_root or os.environ.get('APEX_TOOL_CONFIG_DIR') or
                     Path(stack['APEX_RUN_HOME'])/'.tj_config/apex-tool')
    from tool_config_contract import load_factory, validate
    tool_active = (tool_root/'generated/current').resolve(strict=True)
    if not tool_active.is_relative_to(tool_root.resolve()/'generated/revisions'):
        raise ValueError('Active Tool revision must stay inside the Tool configuration directory')
    # A restart initiated by apply uses the selected candidate while the provider
    # owns config.lock. An independent start repairs an interrupted apply first.
    with (tool_root/'config.lock').open('a+') as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            pass
        else:
            applied = json.loads((tool_root/'state.json').read_text())['applied_revision']
            from tool_config_provider import ToolConfig
            if tool_active.name != f'{applied:06d}':
                ToolConfig(tool_root).activate(applied)
                tool_active = (tool_root/'generated/current').resolve(strict=True)
    snapshot = yaml.safe_load((tool_active/'snapshot.yaml').read_text())
    selected = validate(snapshot['config'], load_factory())
    kind, transport = selected['tool_type'], selected['transport']
    sdk_dir = core_sdk_directory(release, manifest) if kind != 'none' else None
    env = {k: v for k, v in {**base, **runtime}.items() if k in RUNTIME_KEYS}
    env.update(APEX_ROS_NAMESPACE=namespace, APEX_TOOL_TYPE=kind, APEX_TOOL_CONFIG_REVISION=str(snapshot['revision']),
               APEX_TOOL_PARAMS_DIR='/tool-config')
    env.update(HOME='/home/apex', ROS_DISTRO='humble', APEX_CONTAINER_ENV_LOADED='1',
               APEX_SERVICE_NAME='tool', ROS_LOG_DIR='/var/log/apex/ros/tool')
    prefix = stack.get('APEX_CONTAINER_PREFIX', 'apex')
    if not re.fullmatch(r'[a-zA-Z0-9][a-zA-Z0-9_.-]{0,60}', prefix):
        raise ValueError('Invalid Core container prefix')
    return dict(image=image, uid=uid, gid=gid, release=str(release), config=str(config),
                sdk_dir=sdk_dir,
                active=str(active), env=env, tool_type=kind, transport=transport,
                selection_source='tool', tool_active=str(tool_active), tool_revision=snapshot['revision'], legacy_container=prefix + '-tool')


def bind(source, target, readonly=True):
    source = absolute(str(source), 'mount')
    if not source.exists():
        raise ValueError(f'Missing mount source: {source}')
    return ['--mount', f'type=bind,src={source},dst={target}' + (',readonly' if readonly else '')]


def device_args(kind, dev=Path('/dev'), root=ROOT, params=None):
    args = []
    if kind == 'xhand':
        devices = sorted(set(dev.glob('ttyUSB*')) | set(dev.glob('ttyACM*')))
        if not devices:
            raise ValueError('No serial adapter found for XHAND')
        for device in devices:
            if not stat.S_ISCHR(device.stat().st_mode):
                raise ValueError(f'Not a character device: {device}')
            args += ['--device', f'{device}:{device}:rw']
        if (dev / 'serial').exists():
            args += bind(dev / 'serial', '/dev/serial')
        if Path('/run/udev/data').exists():
            args += bind('/run/udev/data', '/run/udev/data')
    elif kind in {'wuji', 'wujihand'}:
        args += bind(dev / 'bus/usb', '/dev/bus/usb', False)
        args += ['--device-cgroup-rule', 'c 189:* rw']
    elif kind == 'zy_rs485':
        data = yaml.safe_load(((Path(params) if params else root / 'install/share/apex_tool/config') / 'zy_gripper_rs485.yaml').read_text())
        params = next(iter(data.values()))['ros__parameters']
        for side in ('left', 'right'):
            if type(params[side + '_enabled']) is not bool:
                raise ValueError('RS485 enabled fields must be boolean')
            if not params[side + '_enabled']:
                continue
            device = Path(params[side + '_serial_port']).resolve(strict=True)
            if not re.fullmatch(r'/dev/(ttysWK[13]|ttyUSB[0-9]+|ttyACM[0-9]+)', str(device)):
                raise ValueError('Unsupported RS485 serial device')
            if not stat.S_ISCHR(device.stat().st_mode):
                raise ValueError('RS485 port is not a character device')
            args += ['--device', f'{device}:{device}:rw']
            if str(device) != params[side + '_serial_port']:
                args += ['--device', f'{device}:{params[side + "_serial_port"]}:rw']
    return args


def launch_command(plan, devices, root=ROOT):
    uid, gid = plan['uid'], plan['gid']
    command = ['/usr/bin/docker', 'run', '--rm', '--pull', 'never', '--name', NAME,
               '--label', LABEL, '--init', '--network', 'host', '--ipc', 'host',
               '--read-only', '--user', f'{uid}:{gid}', '--cap-drop', 'ALL',
               '--security-opt', 'no-new-privileges:true', '--stop-signal', 'SIGINT',
               '--tmpfs', '/tmp:size=128m,mode=1777',
               '--tmpfs', f'/home/apex/.ros:size=32m,uid={uid},gid={gid}']
    try:
        dialout = grp.getgrnam('dialout').gr_gid
    except KeyError:
        dialout = 20
    command += ['--group-add', str(dialout)]
    mounts = [
        (Path(plan['release']) / 'install', '/opt/kernelmind/apex/install', True),
        (Path(plan['release']) / 'release-manifest.json', '/opt/kernelmind/apex/release-manifest.json', True),
        (root, '/opt/kernelmind/apex_tool', True),
        (root / 'install', '/opt/kernelmind/apex/tool-install', True),
        (root / 'tool-manifest.json', '/opt/kernelmind/apex/tool-manifest.json', True),
        ('/etc/apex', '/etc/apex', True),
        (plan['active'], '/config/generated/current', True),
        (plan['tool_active'], '/tool-config', True),
        ('/var/log/apex/ros/tool', '/var/log/apex/ros/tool', False),
    ]
    if plan['sdk_dir'] is not None:
        mounts.append((plan['sdk_dir'], '/opt/kernelmind/apex/sdk', True))
    for source, target, readonly in mounts:
        command += bind(source, target, readonly)
    for key, value in sorted(plan['env'].items()):
        command += ['--env', f'{key}={value}']
    command += devices + [plan['image'], 'ros2', 'launch', 'apex_tool', 'tool.launch.py',
                          f'tool_type:={plan["tool_type"]}', f'transport:={plan["transport"]}']
    return command


def inspect(name):
    result = subprocess.run(['/usr/bin/docker', 'container', 'inspect', name],
                            text=True, capture_output=True, timeout=10)
    if result.returncode:
        if 'No such' in result.stderr:
            return None
        raise RuntimeError('Cannot inspect Docker container: ' + result.stderr.strip())
    return json.loads(result.stdout)[0]


def owned(item):
    return item and item.get('Config', {}).get('Labels', {}).get('ai.kernelmind.owner') == LABEL.split('=', 1)[1]


def stop():
    item = inspect(NAME)
    if item and not owned(item):
        raise RuntimeError('Refusing to stop an unowned container with the Tool name')
    if item and item['State']['Running']:
        STATE.mkdir(mode=0o700, exist_ok=True)
        (STATE / 'stopping').touch(mode=0o600)
        subprocess.run(['/usr/bin/docker', 'stop', '--time', '15', item['Id']], check=True, timeout=25)


def cleanup():
    item = inspect(NAME)
    if item and item['State']['Running']:
        raise RuntimeError('Tool container still running; CAN cleanup refused')
    if item:
        if not owned(item):
            raise RuntimeError('Refusing to remove an unowned Tool-name container')
        subprocess.run(['/usr/bin/docker', 'rm', item['Id']], check=True, timeout=10)
    marker = STATE / 'can-interfaces'
    if marker.exists():
        subprocess.run(['/usr/bin/python3', str(ROOT / 'libexec/prepare-direct-can.py'), '--stop'],
                       check=True, timeout=10)


def notify(message):
    address = os.environ.get('NOTIFY_SOCKET')
    if address:
        if address.startswith('@'):
            address = '\0' + address[1:]
        with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as channel:
            channel.connect(address)
            channel.sendall(message.encode())


def save_selection(plan):
    STATE.mkdir(mode=0o700, exist_ok=True)
    (STATE / 'stopping').unlink(missing_ok=True)
    selected = {k: plan[k] for k in ('tool_type', 'transport', 'selection_source', 'active', 'tool_revision')}
    selected['supervisor_pid'] = os.getpid()
    (STATE / 'selection.json').write_text(json.dumps(selected) + '\n')


def run_disabled():
    # Core treats a failed restart as a failed configuration apply and rolls
    # back. "None" must succeed without starting a driver or opening devices.
    stopping = threading.Event()
    signal.signal(signal.SIGTERM, lambda *_: stopping.set())
    signal.signal(signal.SIGINT, lambda *_: stopping.set())
    print('Tool standby: Tool tool_type=none; no driver/container/device started', flush=True)
    notify('READY=1\nSTATUS=Tool standby (Tool None); no end-effector driver')
    stopping.wait()
    return 0


def run():
    plan = contract()
    legacy = inspect(plan['legacy_container'])
    if legacy and legacy['State']['Running']:
        raise RuntimeError('Legacy Core Tool container is running; stop Tool before migration')
    if inspect(NAME):
        raise RuntimeError('Existing Tool container found; stop/clean it before starting')
    if (STATE / 'can-interfaces').exists():
        raise RuntimeError('Previous CAN ownership remains; stop Tool first')
    if plan['tool_type'] == 'none':
        save_selection(plan)
        return run_disabled()
    devices = device_args(plan['tool_type'], params=plan['tool_active'])
    image = subprocess.run(['/usr/bin/docker', 'image', 'inspect', plan['image']],
                           check=True, capture_output=True, text=True, timeout=10)
    image_data = json.loads(image.stdout)[0]
    if image_data.get('Architecture') != 'arm64' or image_data.get('Os') != 'linux':
        raise ValueError('Common Runtime architecture mismatch')
    log_dir = LOG_DIR
    log_dir.mkdir(parents=True, exist_ok=True, mode=0o750)
    if log_dir.is_symlink():
        raise ValueError('Tool log directory must not be a symlink')
    os.chown(log_dir, plan['uid'], plan['gid'])
    command = launch_command(plan, devices)
    # No Core configuration is written. The resolved active revision is pinned
    # for this start, including the Common entrypoint's runtime.env read.
    save_selection(plan)
    print(f'Tool {plan["tool_type"]}/{plan["transport"]}; config={plan["selection_source"]}; '
          f'Core revision={plan["env"]["APEX_CONFIG_REVISION"]}', flush=True)
    if plan['transport'] == 'direct' and plan['tool_type'] in {'dm', 'zy'}:
        subprocess.run(['/usr/bin/python3', str(ROOT / 'libexec/prepare-direct-can.py')],
                       env={**os.environ, 'APEX_TOOL_TYPE': plan['tool_type'],
                            'APEX_TOOL_TRANSPORT': 'direct', 'APEX_TOOL_PARAMS_DIR': plan['tool_active']}, check=True, timeout=15)
    child = subprocess.Popen(command)
    stopping = False

    def terminate(_sig, _frame):
        nonlocal stopping
        stopping = True
        stop()

    signal.signal(signal.SIGTERM, terminate)
    signal.signal(signal.SIGINT, terminate)
    deadline = time.monotonic() + 35
    while child.poll() is None and time.monotonic() < deadline and not stopping:
        item = inspect(NAME)
        if owned(item) and item['State']['Running']:
            notify('READY=1\nSTATUS=Tool container running; hardware feedback requires separate verification')
            break
        time.sleep(0.2)
    else:
        stop()
        child.wait(timeout=25)
        raise RuntimeError('Tool container did not reach running state')
    code = child.wait()
    if not stopping and not (STATE / 'stopping').exists():
        raise RuntimeError(f'Tool container exited unexpectedly (exit={code})')
    return 0


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('action', choices=['check', 'run', 'stop', 'cleanup', 'health'])
    args = parser.parse_args()
    if args.action == 'check':
        plan = contract()
        print(json.dumps({k: plan[k] for k in ('tool_type', 'transport', 'selection_source', 'active', 'image', 'sdk_dir')}))
        return 0
    if args.action == 'health':
        selection = STATE / 'selection.json'
        if selection.is_file():
            status = json.loads(selection.read_text())
            pid = status.get('supervisor_pid')
            if status.get('tool_type') == 'none' and type(pid) is int and pid > 1:
                command = Path(f'/proc/{pid}/cmdline')
                if command.is_file() and command.read_bytes().endswith(b'tool_runtime.py\x00run\x00'):
                    print(json.dumps({'container_running': False, 'disabled_by_core': True,
                                      'scope': 'standby_supervisor', 'hardware_feedback': 'not_checked'}))
                    return 0
        item = inspect(NAME)
        running = bool(owned(item) and item['State']['Running'])
        print(json.dumps({'container_running': running, 'scope': 'container_process',
                          'hardware_feedback': 'not_checked'}))
        return 0 if running else 1
    if os.geteuid() != 0:
        raise PermissionError('Tool lifecycle adapter requires root')
    if args.action == 'run':
        return run()
    if args.action == 'stop':
        stop()
    else:
        stop()
        cleanup()
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except (OSError, ValueError, KeyError, RuntimeError, subprocess.SubprocessError) as exc:
        print(f'Tool: {exc}', file=sys.stderr)
        sys.exit(1)
