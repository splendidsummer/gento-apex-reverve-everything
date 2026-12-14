#!/usr/bin/env python3
"""Initialize the Camera package account's independent config without starting devices."""
import copy
import hashlib
import json
import os
from pathlib import Path
import pwd
import shutil
import subprocess

import yaml

from contract import validate
from migration import prepare_import
from provider import CameraConfig, atomic
from runtime_context import read_env


def import_independent(manager, source):
    """Preserve applied/candidate revisions and history from the native prototype."""
    source = Path(source)
    def read(path):
        if path.is_symlink():
            raise ValueError('Configuration migration rejects symlink files: '+str(path))
        return manager.read_file(path)
    current = read(source/'config.yaml')
    state = read(source/'state.json')
    revisions = {}
    for path in (source/'generated/revisions').glob('*/snapshot.yaml'):
        if path.parent.is_symlink():
            raise ValueError('Configuration migration rejects symlink revisions')
        item = read(path)
        revisions[item['revision']] = item
    revisions[current['revision']] = current
    if state['applied_revision'] not in revisions:
        raise ValueError('The applied Camera snapshot is missing')
    factory = manager.factory['quad_csi_quickview']['ros__parameters']
    for revision, item in sorted(revisions.items()):
        if item.get('schema_version') != 1 or type(revision) is not int or revision < 1:
            raise ValueError('Unsupported independent Camera snapshot')
        item = copy.deepcopy(item)
        params = item['config']['quad_csi_quickview']['ros__parameters']
        # Package-managed profile paths change with the delivery prefix.
        params['camera_profiles'] = copy.deepcopy(factory['camera_profiles'])
        params['recovery']['argus_restart_command'] = copy.deepcopy(factory['recovery']['argus_restart_command'])
        validate(item['config'], manager.factory_path)
        manager.render(item)
        if revision != current['revision']:
            atomic(manager.root/f'history/{revision:06d}.yaml', item)
        else:
            current = item
    manager.activate(state['applied_revision'])
    atomic(manager.root/'state.json', state)
    atomic(manager.config_file, current)
    atomic(manager.root/'migration-receipt.json', {
        'source': str(source), 'kind': 'independent-camera',
        'source_hash': hashlib.sha256((source/'config.yaml').read_bytes()).hexdigest(),
        'revision': current['revision'], 'applied_revision': state['applied_revision'],
    })


def initialize(manager, home, legacy):
    if manager.config_file.exists():
        return
    independent = Path(home)/'.tj_config/apex-camera'
    if (independent/'config.yaml').exists():
        import_independent(manager, independent)
        return
    report, document = prepare_import(manager, legacy)
    if document is not None:
        snapshot = {'module': 'camera', 'schema_version': 1, 'revision': 1,
                    'config': document, 'migration_notes': [report]}
        manager.render(snapshot)
        manager.activate(1)
        atomic(manager.root/'state.json', {'applied_revision': 1})
        atomic(manager.config_file, snapshot)
        atomic(manager.root/'migration-receipt.json', report)
    else:
        manager.initialize()


def relocate_config(source, target):
    """Move the complete revision store; retain the old path as a compatibility link."""
    source, target = Path(source), Path(target)
    target.parent.mkdir(parents=True, exist_ok=True)
    if source.is_symlink():
        if source.resolve() != target.resolve():
            raise RuntimeError(f'Configuration link points elsewhere: {source}')
        return
    if source.exists():
        if target.exists():
            # Core may have provisioned an empty directory for its read-only mount.
            generated = target/'generated'
            if generated.is_dir() and not any(generated.iterdir()):
                generated.rmdir()
            if any(target.iterdir()):
                raise RuntimeError(f'Both configuration stores contain data: {source}, {target}')
            target.rmdir()
        shutil.move(str(source), str(target))
    target.mkdir(mode=0o750, exist_ok=True)
    source.parent.mkdir(parents=True, exist_ok=True)
    source.symlink_to(target, target_is_directory=True)


def select_install_default(destination=Path('/etc/apex/modules.d/camera.yaml'),
                           template=Path('/opt/kernelmind/apex_camera/config/camera.docker.yaml')):
    """Select Docker on installation/reinstallation without preparing or starting it.

    dpkg may preserve an administrator-modified conffile during upgrades. Change
    only the executor and standard health check, keeping other module metadata.
    Runtime image/storage checks belong to Docker preparation at manual start.
    """
    selected = yaml.safe_load(template.read_text())
    document = yaml.safe_load(destination.read_text()) if destination.exists() else copy.deepcopy(selected)
    if not isinstance(document, dict) or document.get('name') != 'camera':
        raise ValueError('Existing Camera manifest is invalid; preserved')
    document['execution'] = copy.deepcopy(selected['execution'])
    checks = [None] + [dict(type='command', command='/opt/kernelmind/apex_camera/bin/'+name)
                      for name in ('camera-health', 'camera-host-health', 'camera-docker-health')]
    if document.get('health') in checks:
        document['health'] = copy.deepcopy(selected['health'])
    atomic(destination, document)
    destination.chmod(0o644)


def main():
    account = pwd.getpwnam('apex-camera')
    bootstrap = Path('/etc/apex/apex.env')
    values = read_env(bootstrap) if bootstrap.exists() else {}
    selected = os.environ.get('APEX_RUN_USER') or values.get('APEX_RUN_USER') or os.environ.get('SUDO_USER')
    user = pwd.getpwnam(selected) if selected and selected != 'root' else pwd.getpwuid(1000)
    for unit in ('apex-camera.service', 'apex-camera-docker.service'):
        if subprocess.run(['systemctl', 'is-active', '--quiet', unit]).returncode == 0:
            raise RuntimeError('Stop Camera and recording before installing: '+unit)
    root = Path(user.pw_dir)/'.tj_config/apex-camera'
    relocate_config(Path('/var/lib/apex-camera/config'), root)
    manager = CameraConfig(root)
    legacy = Path(values.get('APEX_CONFIG_DIR', str(Path(user.pw_dir)/'.tj_config/apex-core')))
    initialize(manager, user.pw_dir, legacy)
    for path in (root, *root.rglob('*')):
        os.chown(path, account.pw_uid, account.pw_gid, follow_symlinks=False)
    for name in ('locks', 'runtime'):
        path = Path('/var/lib/apex-camera')/name
        path.mkdir(mode=0o750, exist_ok=True)
        os.chown(path, account.pw_uid, account.pw_gid)
    settings = Path('/etc/apex-camera/runtime.env')
    settings.parent.mkdir(mode=0o755, exist_ok=True)
    settings.write_text(
        f'APEX_CAMERA_CONFIG_DIR={root}\nAPEX_CAMERA_RUN_UID={account.pw_uid}\n'
        'APEX_COMMON_CONTEXT_FILE=/etc/apex/module-runtime.env\n'
        'APEX_CAMERA_RECORDING_LOCK=/var/lib/apex-camera/locks/recording.lock\n'
        'APEX_CAMERA_CAPTURE_LOCK=/var/lib/apex-camera/locks/capture.lock\n'
        'APEX_CAMERA_READY_FILE=/var/lib/apex-camera/runtime/ready\n')
    settings.chmod(0o644)
    # Remove only the account override written by the earlier native prototype.
    dropin = Path('/etc/systemd/system/apex-camera.service.d/20-camera-account.conf')
    if dropin.exists() and dropin.read_text().startswith('# Managed by Apex Camera\n'):
        dropin.unlink()
    for platform in ('n1100', 'orin'):
        image_env = Path('/opt/kernelmind/apex/camera')/platform/'image.env'
        if platform == 'orin' and not image_env.exists():
            image_env = Path('/opt/kernelmind/apex/camera/image.env')
        if image_env.exists():
            image = read_env(image_env)['CAMERA_IMAGE']
            break
    else:
        raise RuntimeError('Packaged Camera image identity is missing')
    runtime = Path('/etc/apex/camera-runtime.json')
    previous = json.loads(runtime.read_text()) if runtime.exists() else {}
    if previous.get('platform') != platform or not previous.get('image'):
        previous['image'] = image
    previous.update(platform=platform, config_dir=str(root))
    # Preserve old customer fields for history, but storage is now taken only
    # from Core's public BAG_STORAGE_ROOT at controlled executor preparation.
    atomic(runtime, previous)
    runtime.chmod(0o644)
    # Grant the Camera account traversal/read access through the deployment home.
    subprocess.run(['/opt/kernelmind/apex_camera/bin/camera-config', 'prepare'], check=True)
    select_install_default()
    print('Independent Camera configuration initialized; Docker selected; no executor was started')


if __name__ == '__main__':
    main()
