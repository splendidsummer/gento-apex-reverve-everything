#!/usr/bin/env python3
"""Independent Camera configuration CLI and JSON provider protocol v1."""
from __future__ import annotations

import argparse
from contextlib import contextmanager
import copy
import fcntl
import hashlib
import json
import os
from pathlib import Path
import pwd
import subprocess
import sys
import tempfile
import time
from urllib.parse import urlsplit

import yaml

# contract loads the Deb-owned Python dependencies before jsonschema is imported.
from contract import check_patch, load_factory, merge, schema, validate
import jsonschema
from runtime_context import config_root

LIMIT = 2 * 1024 * 1024


class CameraError(Exception):
    def __init__(self, status, code, message, **context):
        super().__init__(message)
        self.status, self.code, self.context = status, code, context


def atomic(path, value):
    path.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
    fd, temporary = tempfile.mkstemp(prefix='.camera-', dir=path.parent)
    try:
        with os.fdopen(fd, 'w') as stream:
            if path.suffix == '.json':
                json.dump(value, stream)
            else:
                yaml.safe_dump(value, stream, sort_keys=False)
            stream.flush()
            os.fsync(stream.fileno())
        os.chmod(temporary, 0o640)
        os.replace(temporary, path)
        directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY)
        try:
            os.fsync(directory)
        finally:
            os.close(directory)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


class CameraConfig:
    def __init__(self, root=None, factory=None):
        self.root = Path(root) if root is not None else config_root()
        self.factory_path = Path(factory or os.environ.get('APEX_CAMERA_FACTORY_CONFIG',
            '/opt/kernelmind/apex_camera/install/gmsl_quadcam/share/gmsl_quadcam/config/quad_quickview.yaml'))
        self.factory = load_factory(self.factory_path)
        self.config_file = self.root/'config.yaml'
        self.current = self.root/'generated/current'

    @contextmanager
    def locked(self, blocking=False):
        self.root.mkdir(parents=True, exist_ok=True, mode=0o750)
        with (self.root/'config.lock').open('a+') as stream:
            try:
                fcntl.flock(stream, fcntl.LOCK_EX | (0 if blocking else fcntl.LOCK_NB))
            except BlockingIOError as exc:
                raise CameraError(409, 'config_operation_in_progress', 'Another Camera operation is in progress') from exc
            yield

    def read_file(self, path):
        if path.stat().st_size > LIMIT:
            raise CameraError(413, 'payload_too_large', 'Camera configuration exceeds 2 MiB')
        return yaml.safe_load(path.read_text())

    def normalize_config(self, config):
        """Refresh package defaults and read-only paths without changing user overrides."""
        updated = merge(self.factory, config)
        params = updated['quad_csi_quickview']['ros__parameters']
        factory_params = self.factory['quad_csi_quickview']['ros__parameters']
        params['camera_profiles'] = copy.deepcopy(factory_params['camera_profiles'])
        params['recovery']['argus_restart_command'] = copy.deepcopy(factory_params['recovery']['argus_restart_command'])
        params.get('recorder', {}).pop('directory', None)
        return updated

    def initialize(self):
        if self.config_file.exists():
            snapshot = self.read_file(self.config_file)
            if snapshot.get('schema_version') != 1:
                raise CameraError(409, 'schema_version_conflict', 'Unsupported stored Camera schema')
            updated = self.normalize_config(snapshot['config'])
            validate(updated, self.factory_path)
            if updated != snapshot['config']:
                atomic(self.root/f"history/{snapshot['revision']:06d}.yaml", snapshot)
                snapshot = {**snapshot, 'revision': snapshot['revision']+1, 'config': updated}
                self.render(snapshot)
                atomic(self.config_file, snapshot)
            return snapshot
        snapshot = {'module': 'camera', 'schema_version': 1, 'revision': 1,
                    'config': copy.deepcopy(self.factory), 'migration_notes': []}
        validate(snapshot['config'], self.factory_path)
        self.render(snapshot)
        self.activate(1)
        atomic(self.root/'state.json', {'applied_revision': 1})
        atomic(self.config_file, snapshot)
        return snapshot

    def state(self):
        return self.read_file(self.root/'state.json')

    def snapshot(self):
        value = copy.deepcopy(self.initialize())
        value.update(provider_version=os.environ.get('APEX_CAMERA_PACKAGE_VERSION', 'development'),
                     applied_revision=self.state()['applied_revision'])
        value['pending_restart'] = [] if value['revision'] == value['applied_revision'] else ['camera']
        return value

    def render(self, snapshot):
        revision = self.root/f"generated/revisions/{snapshot['revision']:06d}"
        atomic(revision/'params.yaml', snapshot['config'])
        atomic(revision/'snapshot.yaml', snapshot)

    def activate(self, revision):
        self.current.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
        temporary = self.current.with_name(f'.current-{os.getpid()}')
        temporary.unlink(missing_ok=True)
        temporary.symlink_to(f'revisions/{revision:06d}')
        os.replace(temporary, self.current)

    def candidate(self, payload):
        current = self.initialize()
        if payload.get('base_revision') != current['revision']:
            raise CameraError(409, 'revision_conflict', 'Camera revision changed', current_revision=current['revision'])
        if payload.get('schema_version', 1) != 1:
            raise CameraError(409, 'schema_version_conflict', 'Camera schema changed')
        patch = payload.get('patch')
        check_patch(patch, schema(self.factory))
        config = merge(current['config'], patch)
        validate(config, self.factory_path)
        return current, config

    def save(self, current, config, **extra):
        if current['config'] == config:
            return self.snapshot()
        atomic(self.root/f"history/{current['revision']:06d}.yaml", current)
        candidate = {**current, **extra, 'revision': current['revision']+1, 'config': config}
        self.render(candidate)
        atomic(self.config_file, candidate)
        return self.snapshot()

    def systemctl(self, *args):
        elevated = os.getuid() == 0 and os.geteuid() != 0
        user = os.geteuid()
        if elevated:
            os.seteuid(0)
        try:
            command = ['/usr/bin/systemctl', *args]
            if os.geteuid() != 0 and args[0] in {'start', 'stop', 'restart'}:
                command = ['/usr/bin/sudo', '-n', *command]
            return subprocess.run(command, capture_output=True, text=True, timeout=40, check=False)
        finally:
            if elevated:
                os.seteuid(user)

    def service_unit(self):
        manifest = Path(os.environ.get('APEX_CAMERA_MODULE_MANIFEST', '/etc/apex/modules.d/camera.yaml'))
        if not manifest.exists():
            return 'apex-camera.service'
        unit = yaml.safe_load(manifest.read_text()).get('execution', {}).get('unit')
        if unit not in {'apex-camera.service', 'apex-camera-docker.service'}:
            raise CameraError(409, 'executor_invalid', 'Unsupported Camera executor')
        return unit

    def ready_file(self):
        return Path(os.environ.get('APEX_CAMERA_READY_FILE', '/var/lib/apex-camera/runtime/ready'))

    def running(self):
        return self.systemctl('is-active', self.service_unit()).stdout.strip() == 'active'

    @contextmanager
    def recording_guard(self):
        with Path(os.environ.get('APEX_CAMERA_RECORDING_LOCK', str(self.root/'recording.lock'))).open('a+') as lock:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as exc:
                raise CameraError(423, 'recording_active', 'Stop Camera recording before applying configuration') from exc
            yield

    def readiness(self):
        blockers = []
        try:
            with self.recording_guard():
                pass
        except CameraError as exc:
            blockers.append({'code': exc.code, 'message': str(exc)})
        # A manually launched Camera must not be duplicated by a managed service.
        capture = Path(os.environ.get('APEX_CAMERA_CAPTURE_LOCK', str(self.root/'capture.lock')))
        if capture.exists() and not self.running():
            with capture.open('a+') as lock:
                try:
                    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                except BlockingIOError:
                    blockers.append({'code': 'capture_in_use', 'message': 'Camera is owned by another launcher'})
        return {'revision': self.initialize()['revision'], 'ready': not blockers, 'blockers': blockers}

    def apply(self, payload, *, allow_restart=True):
        current = self.initialize()
        if payload.get('confirm') is not True:
            raise CameraError(400, 'confirmation_required', 'confirm=true is required')
        if payload.get('revision') != current['revision']:
            raise CameraError(409, 'revision_conflict', 'Camera revision changed', current_revision=current['revision'])
        readiness = self.readiness()
        if not readiness['ready']:
            raise CameraError(423, readiness['blockers'][0]['code'], 'Camera is not ready for apply', blockers=readiness['blockers'])
        validate(current['config'], self.factory_path)
        previous = self.state()['applied_revision']
        running = self.running()
        if running and not allow_restart:
            raise CameraError(423, 'camera_active', 'Stop Camera before applying installer selections')
        if previous == current['revision']:
            return {'revision': previous, 'applied_revision': previous, 'pending_restart': [],
                    'runtime_state': 'running' if running else 'stopped', 'restarted': False,
                    'skipped': ['already_applied']}
        with self.recording_guard():
            self.activate(current['revision'])
            if running:
                self.ready_file().unlink(missing_ok=True)
                result = self.systemctl('restart', self.service_unit())
                if result.returncode or not self.wait_ready():
                    self.activate(previous)
                    recovery = self.systemctl('restart', self.service_unit())
                    raise CameraError(503, 'apply_failed', 'Previous Camera configuration restored',
                                      restored_revision=previous, recovery={'success': recovery.returncode == 0 and self.wait_ready()},
                                      error=result.stderr)
            atomic(self.root/'state.json', {'applied_revision': current['revision']})
        return {'revision': current['revision'], 'applied_revision': current['revision'], 'pending_restart': [],
                'runtime_state': 'running' if running else 'stopped', 'restarted': running,
                'skipped': [] if running else ['service_inactive']}

    def wait_ready(self):
        deadline = time.monotonic()+35
        marker = self.ready_file()
        while time.monotonic() < deadline:
            if not self.running():
                return False
            if marker.exists() and marker.read_text().strip() == str(int(self.current.resolve().name)):
                return True
            time.sleep(.5)
        return False

    def runtime(self):
        snapshot = self.snapshot()
        config = self.read_file(self.current/'params.yaml')['quad_csi_quickview']['ros__parameters']
        web = config['webrtc']
        url = urlsplit(web['signal_url'])
        marker = self.ready_file()
        loaded = marker.read_text().strip() if marker.exists() else ''
        runtime_state = 'stopped'
        if self.running():
            runtime_state = ('running' if loaded == str(snapshot['applied_revision']) else
                             'degraded' if loaded else 'starting')
        from runtime_context import recording_storage, STATE_ROOT
        storage = recording_storage()
        deployed = STATE_ROOT/'runtime/storage.json'
        loaded_storage = None
        if runtime_state != 'stopped':
            try:
                loaded_storage = json.loads(deployed.read_text())
                if not isinstance(loaded_storage, dict):
                    raise ValueError('Invalid recording storage status')
            except FileNotFoundError:
                pass
            except (OSError, ValueError) as exc:
                loaded_storage = {'root': storage['root'], 'ready': False,
                                  'code': 'storage_status_unavailable', 'reason': str(exc)}
        if loaded_storage is not None and storage['code'] not in {
                'storage_context_missing', 'storage_context_unavailable'}:
            if loaded_storage.get('root') != storage['root']:
                storage.update(ready=False, code='storage_restart_required',
                               reason='Public storage root changed; Camera must be rebuilt through lifecycle')
            elif not loaded_storage.get('ready'):
                storage.update(ready=False, code=loaded_storage.get('code', 'storage_unavailable'),
                               reason=loaded_storage.get('reason', 'Recording storage is unavailable'))
            elif storage['ready'] and any(storage[key] != loaded_storage.get(key)
                                         for key in ('device', 'inode')):
                storage.update(ready=False, code='storage_restart_required',
                               reason='Recording storage changed; Camera must be rebuilt through lifecycle')
        return {'applied_revision': snapshot['applied_revision'], 'runtime_state': runtime_state,
                'loaded_revision': int(loaded) if loaded.isdecimal() else None,
                'recording_storage': storage,
                'signaling': {'scheme': url.scheme or 'ws', 'port': url.port or 8554, 'path': url.path},
                'streams': [{'id': f'mosaic-{room}', 'label': f'Camera {room}', 'room_id': str(room),
                             'width': web['output_width'], 'height': web['output_height']} for room in web['room_ids']]}

    def execute(self, action, payload):
        # The UI reads schema/snapshot/history concurrently. Reads wait for the
        # writer; competing writes still report a conflict instead of queueing.
        with self.locked(blocking=action in {'read', 'schema', 'readiness', 'history', 'runtime'}):
            self.initialize()
            applied = self.state()['applied_revision']
            if self.current.resolve().name != f'{applied:06d}':
                # An interrupted apply must not become active on the next boot.
                self.activate(applied)
            if action == 'read':
                return self.snapshot()
            if action == 'schema':
                return {'api_version': '1', 'schema_version': 1, 'schema': schema(self.factory)}
            if action in ('validate', 'patch'):
                current, config = self.candidate(payload)
                if action == 'validate':
                    return {'valid': True, 'normalized_patch': payload['patch'], 'changed_paths': [],
                            'affected_modules': ['camera'], 'restart_required': ['camera'], 'warnings': []}
                return self.save(current, config)
            if action == 'readiness':
                return self.readiness()
            if action == 'apply':
                return self.apply(payload)
            if action == 'history':
                current = self.initialize()
                return [{'revision': x['revision'], 'schema_version': 1, 'current': x['revision'] == current['revision']}
                        for x in [current, *[self.read_file(p) for p in sorted((self.root/'history').glob('*.yaml'), reverse=True)]]]
            if action == 'rollback':
                current = self.initialize()
                target = payload.get('target_revision')
                if type(target) is not int or target < 1:
                    raise CameraError(400, 'invalid_revision', 'target_revision must be a positive integer')
                if payload.get('base_revision') != current['revision']:
                    raise CameraError(409, 'revision_conflict', 'Camera revision changed', current_revision=current['revision'])
                path = self.root/f'history/{target:06d}.yaml'
                if not path.exists():
                    raise CameraError(404, 'revision_not_found', 'Camera history revision not found')
                config = self.normalize_config(self.read_file(path)['config'])
                validate(config, self.factory_path)
                return self.save(current, config, restored_from_revision=target)
            if action == 'runtime':
                return self.runtime()
            if action == 'lifecycle':
                operation = payload.get('action')
                if operation not in {'start', 'stop', 'restart'}:
                    raise CameraError(400, 'invalid_operation', 'Unknown Camera lifecycle action')
                self.initialize()
                with self.recording_guard():
                    result = self.systemctl(operation, self.service_unit())
                    if result.returncode:
                        raise CameraError(503, 'lifecycle_failed', result.stderr.strip())
                return {'action': operation, 'success': True}
            raise CameraError(400, 'invalid_operation', 'Unknown Camera configuration operation')


def drop_data_identity():
    from runtime_context import settings
    allowed = {'APEX_CAMERA_CONFIG_DIR', 'APEX_CAMERA_RUN_UID', 'APEX_CAMERA_RECORDING_LOCK',
               'APEX_CAMERA_CAPTURE_LOCK', 'APEX_CAMERA_READY_FILE'}
    os.environ.update({key: value for key, value in settings().items() if key in allowed})
    if os.geteuid() == 0:
        uid = os.environ.get('APEX_CAMERA_RUN_UID') or os.environ.get('APEX_PROVIDER_UID')
        if not uid:
            raise CameraError(503, 'deployment_not_initialized', 'Camera deployment account is not configured')
        account = pwd.getpwuid(int(uid))
        if account.pw_uid == 0:
            raise CameraError(503, 'deployment_not_initialized', 'Camera deployment account must be non-root')
        os.initgroups(account.pw_name, account.pw_gid)
        os.setegid(account.pw_gid)
        os.seteuid(account.pw_uid)
        os.environ['HOME'] = account.pw_dir


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', nargs='?')
    parser.add_argument('--root')
    parser.add_argument('--factory')
    parser.add_argument('--payload', help='JSON object for a CLI request')
    parser.add_argument('--legacy-root', type=Path)
    parser.add_argument('--apply', action='store_true', help='Commit a legacy configuration import')
    args = parser.parse_args()
    try:
        drop_data_identity()
        if args.action:
            action, payload = args.action, json.loads(args.payload or '{}')
        else:
            encoded = sys.stdin.buffer.read(LIMIT+1)
            if len(encoded) > LIMIT:
                raise CameraError(413, 'payload_too_large', 'Request exceeds 2 MiB')
            request = json.loads(encoded)
            action, payload = request['action'], request.get('payload', {})
        if not isinstance(payload, dict):
            raise CameraError(400, 'invalid_request', 'payload must be an object')
        manager = CameraConfig(args.root, args.factory)
        if action == 'migrate':
            from migration import prepare_import
            if args.legacy_root is None:
                raise CameraError(400, 'invalid_request', '--legacy-root is required')
            with manager.locked():
                data, document = prepare_import(manager, args.legacy_root)
                if args.apply and document is not None and not manager.config_file.exists():
                    snapshot = {'module': 'camera', 'schema_version': 1, 'revision': 1,
                                'config': document, 'migration_notes': [data]}
                    manager.render(snapshot)
                    manager.activate(1)
                    atomic(manager.root/'state.json', {'applied_revision': 1})
                    atomic(manager.config_file, snapshot)
                    atomic(manager.root/'migration-receipt.json', data)
                    data['imported'] = True
                elif args.apply and manager.config_file.exists():
                    data['imported'] = False
                    data['message'] = 'Existing Camera configuration preserved'
        else:
            data = manager.execute(action, payload)
        response = {'ok': True, 'data': data}
    except CameraError as exc:
        response = {'ok': False, 'status_code': exc.status,
                    'detail': {'code': exc.code, 'message': str(exc), 'context': exc.context}}
    except (ValueError, KeyError, OSError, jsonschema.ValidationError, RuntimeError, subprocess.SubprocessError) as exc:
        response = {'ok': False, 'status_code': 422,
                    'detail': {'code': 'validation_failed', 'message': str(exc), 'errors': [
                        {'path': '.'.join(str(x) for x in getattr(exc, 'absolute_path', [])), 'message': str(exc), 'code': 'invalid'}]}}
    print(json.dumps(response, allow_nan=False))
    return 0 if response['ok'] else 1


if __name__ == '__main__':
    raise SystemExit(main())
