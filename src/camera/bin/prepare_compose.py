#!/usr/bin/env python3
"""Render Camera Compose with resolved identities and the public Core storage root."""
import argparse
import grp
import json
import os
from pathlib import Path
import pwd
import re
import stat
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent))
from environment_contract import verify_environment

APPLICATION_ROOT = Path('/opt/kernelmind/apex_camera')

from importlib.machinery import SourceFileLoader
from importlib.util import spec_from_loader, module_from_spec
loader = SourceFileLoader('camera_container_env', str(Path(__file__).with_name('container-entrypoint')))
module = module_from_spec(spec_from_loader(loader.name, loader))
loader.exec_module(module)
read_env = module.read_env


def capture_vi_device_rules(device_dir=Path('/dev')):
    """Allow existing Jetson VI channels, whose major number is BSP-dependent.

    The V4L2 driver opens these channels internally on STREAMON. Binding /dev
    and allowing video4linux alone leaves that open blocked by the device cgroup.
    Only the actual character devices get read/write access; no mknod access.
    """
    devices = set()
    for path in device_dir.glob('capture-vi-channel*'):
        if not re.fullmatch(r'capture-vi-channel[0-9]+', path.name):
            continue
        info = path.lstat()
        if not stat.S_ISCHR(info.st_mode):
            raise ValueError('VI capture channel must be a character device: '+str(path))
        devices.add((os.major(info.st_rdev), os.minor(info.st_rdev)))
    return [f'c {major}:{minor} rw' for major, minor in sorted(devices)]


def compose(platform, image, config, storage, uid, gid, groups, name='apex-camera',
            device_dir=Path('/dev')):
    if uid <= 0 or gid <= 0 or not groups:
        raise ValueError('Camera requires its non-root deployed UID/GID and groups')
    from storage_context import storage_path
    config = Path(config).resolve()
    storage = dict(storage)
    root = None
    if storage.get('ready'):
        try:
            root = storage_path(storage['root'])
            resolved = root.resolve()
            protected = (config, APPLICATION_ROOT, Path('/etc/apex'),
                         Path('/var/lib/apex'), Path('/var/lib/apex-camera'),
                         Path('/var/log/apex-camera'), Path('/var/cache/apex-camera'))
            if config.parent.name == '.tj_config':
                protected += (config.parent,)
            if any(resolved == item or resolved in item.parents or item in resolved.parents
                   for item in protected):
                raise ValueError('Recording root overlaps protected Camera/Core paths: '+str(root))
        except ValueError as exc:
            storage.update(ready=False, code='storage_root_invalid', reason=str(exc))
            root = None
    def bind(src, dst=None, ro=False, propagation=None):
        item = dict(type='bind', source=str(src), target=str(dst or src), read_only=ro,
                    bind={'create_host_path': False})
        if propagation:
            item['bind']['propagation'] = propagation
        return item
    service = dict(image=image, container_name=name, runtime='nvidia',
                   working_dir='/var/lib/apex-camera', user=f'{uid}:{gid}', group_add=[str(g) for g in sorted(set(groups))],
                   network_mode='host', ipc='host', shm_size='1gb', restart='no',
                   cap_drop=['ALL'], security_opt=['no-new-privileges:true'],
                   stop_signal='SIGINT', stop_grace_period='20s',
                   environment=dict(APEX_COMPUTE_PLATFORM={'orin':'orin','n1100':'thor'}[platform],
                                    APEX_WS_SETUP='/dev/null',
                                    BAG_STORAGE_ROOT=storage.get('root', ''),
                                    APEX_CAMERA_STORAGE_BIND_ROOT=str(root) if storage.get('ready') else '',
                                    APEX_CAMERA_STORAGE_DEVICE=str(storage.get('device', '')) if storage.get('ready') else '',
                                    APEX_CAMERA_STORAGE_INODE=str(storage.get('inode', '')) if storage.get('ready') else '',
                                    APEX_CAMERA_RECORDING_READY='1' if storage.get('ready') else '0',
                                    APEX_CAMERA_RECORDING_ERROR=storage.get('reason', ''),
                                    APEX_CAMERA_CONFIG_DIR='/config',
                                    APEX_CAMERA_PUBLIC_CONTEXT='/run/apex-camera-common.env',
                                    NVIDIA_VISIBLE_DEVICES='all', NVIDIA_DRIVER_CAPABILITIES='compute,video,utility'),
                   device_cgroup_rules=['c 81:* rmw','c 189:* rmw'] + capture_vi_device_rules(device_dir),
                   volumes=[bind(APPLICATION_ROOT, ro=True),bind(config,'/config',True),
                            bind(config, config, True),bind('/tmp/argus_socket'),bind('/run/udev',ro=True),
                            bind('/dev/bus/usb',propagation='rslave'),bind('/dev'),
                            bind('/var/lib/apex-camera'),bind('/var/log/apex-camera'),
                            bind('/var/cache/apex-camera')],
                   tmpfs=[f'/run/apex-camera:uid={uid},gid={gid},mode=0750'],
                   entrypoint=['/opt/kernelmind/apex_camera/bin/container-entrypoint'],
                   command=['/opt/kernelmind/apex_camera/bin/camera-launch'])
    if storage.get('ready'):
        service['volumes'].append(bind(root))
    service['volumes']=list({item['target']:item for item in service['volumes']}.values())
    return {'name':'apex-camera-runtime', 'services':{'camera':service}}


def assert_idle():
    state = subprocess.check_output(['systemctl','show','apex-camera.service','-p','ActiveState','--value'],text=True).strip()
    if state not in ('inactive','failed'):
        raise RuntimeError('Host Camera is not stopped: ' + state)
    result = subprocess.run(['docker','inspect','apex-camera','--format','{{.State.Running}}'],text=True,capture_output=True)
    if result.returncode == 0 and result.stdout.strip() == 'true':
        raise RuntimeError('Docker Camera is still running')
    if result.returncode and not any(message in result.stderr.lower() for message in ('no such object: apex-camera', 'no such container: apex-camera')):
        raise RuntimeError('Cannot establish Docker Camera state: ' + result.stderr.strip())



config_loader = SourceFileLoader('camera_config', str(Path(__file__).with_name('camera-config')))
config_module = module_from_spec(spec_from_loader(config_loader.name, config_loader))
config_loader.exec_module(config_module)
prepare_config_access = config_module.prepare_config_access



def check_application(platform, root):
    """Check the mounted package identity; capture/recording are verified live."""
    manifest = json.loads((root/'application-manifest.json').read_text())
    if manifest.get('application_delivery') != 'deb-mounted' or manifest.get('platform') != platform:
        raise ValueError('Installed Camera Deb application identity does not match the executor')
    for helper in ('container-entrypoint','camera-launch','camera-app-env'):
        if not (root/'bin'/helper).is_file():
            raise ValueError('Installed Camera Deb helper missing: '+helper)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--settings',default='/etc/apex/camera-runtime.json')
    parser.add_argument('--output',default='/run/apex-camera-docker/compose.json')
    args = parser.parse_args()
    if os.geteuid() != 0:
        raise SystemExit('Host Camera preparation requires root')
    assert_idle()
    settings=json.loads(Path(args.settings).read_text())
    info=json.loads(subprocess.check_output(['docker','image','inspect',settings['image']],text=True))[0]
    verify_environment(info, settings['platform'])
    account=pwd.getpwnam('apex-camera')
    required=[grp.getgrnam(n).gr_gid for n in ('apex-recording','video','render')]
    groups=os.getgrouplist(account.pw_name,account.pw_gid)
    if not set(required).issubset(groups):
        raise RuntimeError('Camera recording/video/render memberships are missing')
    config=config_module.config_root().resolve()
    if 'config_dir' in settings and Path(settings['config_dir']).resolve() != config:
        raise RuntimeError('Docker config_dir must reference the independent Camera configuration')
    prepare_config_access(config,account.pw_uid)
    config_module.check(config)
    from runtime_context import prepare_common_context, CONTEXT_ROOT
    public=prepare_common_context(account.pw_gid)
    # Probe DAC/ACL using the actual non-root Camera identity, not root's
    # ability to bypass permissions. This helper does not create directories.
    storage=json.loads(subprocess.check_output([
        '/usr/sbin/runuser','-u',account.pw_name,'--','/usr/bin/python3',
        str(APPLICATION_ROOT/'module_config/storage_context.py'),
        '--probe',public.get('BAG_STORAGE_ROOT','')],text=True))
    document=compose(settings['platform'],settings['image'],config,storage,
                     account.pw_uid,account.pw_gid,groups)
    check_application(settings['platform'], APPLICATION_ROOT)
    service=document['services']['camera']
    if not service['environment']['APEX_CAMERA_STORAGE_BIND_ROOT']:
        print('Camera preview preparation continues; recording is unavailable: '+
              service['environment']['APEX_CAMERA_RECORDING_ERROR'])
    service['volumes'].append(dict(type='bind', source=str(CONTEXT_ROOT/'ros.env'),
        target='/run/apex-camera-common.env', read_only=True, bind={'create_host_path': False}))
    uri=public.get('CYCLONEDDS_URI', '')
    if uri.startswith('file://'):
        service['volumes'].append(dict(type='bind', source=uri[7:], target=uri[7:],
            read_only=True, bind={'create_host_path': False}))
    output=Path(args.output)
    output.parent.mkdir(parents=True,exist_ok=True)
    # Output is host orchestration data; Camera must not edit its mounts/commands.
    if output.parent.stat().st_uid != 0 or output.parent.stat().st_mode & 0o022:
        raise RuntimeError('Compose output directory must be root-owned and not group/world writable')
    fd,tmp=tempfile.mkstemp(dir=output.parent,prefix='.compose-')
    try:
        with os.fdopen(fd,'w') as stream:
            json.dump(document,stream,indent=2);stream.write('\n')
        subprocess.run(['docker','compose','-f',tmp,'config','--quiet'],check=True)
        os.replace(tmp,output)
    finally:
        if os.path.exists(tmp):os.unlink(tmp)
    print('Camera Compose prepared; no container was started')


if __name__ == '__main__':
    main()
