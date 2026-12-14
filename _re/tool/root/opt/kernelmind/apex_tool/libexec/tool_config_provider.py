#!/usr/bin/env python3
"""Independent Tool configuration CLI and JSON provider protocol v1."""
from __future__ import annotations

import argparse
from contextlib import contextmanager, nullcontext
import copy
import fcntl
import json
import os
from pathlib import Path
import pwd
import re
import subprocess
import sys
import tempfile
import time

import yaml
import jsonschema

from tool_config_contract import FACTORY, check_patch, load_factory, merge, schema, validate, generated, capabilities, public_context

LIMIT = 2 * 1024 * 1024


class ToolError(Exception):
    def __init__(self, status, code, message, **context):
        super().__init__(message)
        self.status, self.code, self.context = status, code, context


def atomic(path, value):
    path.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
    fd, temporary = tempfile.mkstemp(prefix='.tool-', dir=path.parent)
    try:
        with os.fdopen(fd, 'w') as stream:
            if path.suffix == '.env':
                stream.write(value)
            elif path.suffix == '.json':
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


class ToolConfig:
    def __init__(self, root=None, factory=None):
        self.root = Path(root or os.environ.get('APEX_TOOL_CONFIG_DIR') or Path.home()/'.tj_config/apex-tool')
        self.factory_path = Path(factory or os.environ.get('APEX_TOOL_FACTORY_DIR') or FACTORY)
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
                raise ToolError(409, 'config_operation_in_progress', 'Another Tool operation is in progress') from exc
            yield

    @contextmanager
    def lifecycle_guard(self):
        # Share the existing host lifecycle lock with apexctl. systemd children
        # do not re-acquire it: apply holds it through restart and rollback.
        path = Path(os.environ.get('APEX_RUNTIME_DIR', '/run/apex'))/'apexctl.lock'
        user = os.geteuid()
        if os.getuid() == 0:
            os.seteuid(0)
        try:
            path.parent.mkdir(mode=0o755, parents=True, exist_ok=True)
            descriptor = os.open(path, os.O_CREAT | os.O_RDWR, 0o600)
        finally:
            if os.getuid() == 0:
                os.seteuid(user)
        with os.fdopen(descriptor, 'a+') as lock:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as exc:
                raise ToolError(409, 'lifecycle_operation_in_progress',
                                'Core lifecycle/Tool apply is in progress; retry after it completes') from exc
            yield

    def read_file(self, path):
        if path.stat().st_size > LIMIT:
            raise ToolError(413, 'payload_too_large', 'Tool configuration exceeds 2 MiB')
        return yaml.safe_load(path.read_text())

    def initialize(self):
        if self.config_file.exists():
            snapshot = self.read_file(self.config_file)
            if snapshot.get('schema_version') != 1:
                raise ToolError(409, 'schema_version_conflict', 'Unsupported stored Tool schema')
            updated = merge(self.factory, snapshot['config'])
            updated = validate(updated, self.factory)
            if updated != snapshot['config']:
                atomic(self.root/f"history/{snapshot['revision']:06d}.yaml", snapshot)
                snapshot = {**snapshot, 'revision': snapshot['revision']+1, 'config': updated}
                self.render(snapshot)
                atomic(self.config_file, snapshot)
            self.upgrade_public_context(snapshot)
            return snapshot
        snapshot = {'module': 'tool', 'schema_version': 1, 'revision': 1,
                    'config': copy.deepcopy(self.factory), 'migration_notes': []}
        validate(snapshot['config'], self.factory)
        self.render(snapshot)
        self.activate(1)
        atomic(self.root/'state.json', {'applied_revision': 1})
        atomic(self.config_file, snapshot)
        return snapshot

    def state(self):
        return self.read_file(self.root/'state.json')

    def snapshot(self):
        value = copy.deepcopy(self.initialize())
        value.update(provider_version=os.environ.get('APEX_TOOL_PACKAGE_VERSION', 'development'),
                     applied_revision=self.state()['applied_revision'])
        value['pending_restart'] = [] if value['revision'] == value['applied_revision'] else ['tool']
        return value

    def render(self, snapshot):
        revision = self.root/f"generated/revisions/{snapshot['revision']:06d}"
        for name, data in generated(snapshot['config']).items():
            atomic(revision/name, data)
        atomic(revision/'runtime.env', public_context(snapshot))
        import shutil
        shutil.copyfile(self.factory_path/'wuji2_home_pose.json', revision/'wuji2_home_pose.json')
        atomic(revision/'snapshot.yaml', snapshot)

    def upgrade_public_context(self, candidate):
        # Add derived protocol fields to old revisions without changing customer
        # parameters, revision numbers, applied selection or hardware state.
        for revision in {candidate['revision'], self.state()['applied_revision']}:
            directory = self.root/f'generated/revisions/{revision:06d}'
            snapshot = candidate if revision == candidate['revision'] else self.read_file(directory/'snapshot.yaml')
            context = directory/'runtime.env'
            expected = public_context(snapshot)
            if not context.exists() or context.read_text() != expected:
                atomic(context, expected)

    def activate(self, revision):
        self.current.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
        temporary = self.current.with_name(f'.current-{os.getpid()}')
        temporary.unlink(missing_ok=True)
        temporary.symlink_to(f'revisions/{revision:06d}')
        os.replace(temporary, self.current)

    def candidate(self, payload):
        current = self.initialize()
        if type(payload.get('base_revision')) is not int or payload['base_revision'] != current['revision']:
            raise ToolError(409, 'revision_conflict', 'Tool revision changed', current_revision=current['revision'])
        if payload.get('schema_version', 1) != 1:
            raise ToolError(409, 'schema_version_conflict', 'Tool schema changed')
        patch = payload.get('patch')
        check_patch(patch, schema(self.factory))
        config = merge(current['config'], patch)
        config = validate(config, self.factory)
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

    def running(self):
        return self.systemctl('is-active', 'apex-tool-overlay.service').stdout.strip() == 'active'

    def readiness(self):
        blockers = []
        status = self.systemctl('is-active', 'apex-teleop.service')
        if status.stdout.strip() in {'active', 'activating', 'reloading', 'deactivating'}:
            blockers.append({'code': 'teleop_active', 'message': 'Stop Teleop before changing Tool configuration'})
        # Common Core executes Teleop in Docker rather than a host unit.
        from tool_runtime import read_env, STACK
        stack = read_env(STACK, optional=True)
        if stack:
            prefix = stack.get('APEX_CONTAINER_PREFIX', 'apex')
            if not re.fullmatch(r'[a-zA-Z0-9][a-zA-Z0-9_.-]{0,60}', prefix):
                raise ValueError('Invalid Core container prefix')
            uid = os.geteuid()
            if os.getuid() == 0: os.seteuid(0)
            try:
                result = subprocess.run(['/usr/bin/docker', 'container', 'inspect', prefix+'-teleop'],
                                        text=True, capture_output=True, timeout=10)
            finally:
                if os.getuid() == 0: os.seteuid(uid)
            if result.returncode == 0:
                if json.loads(result.stdout)[0]['State']['Running']:
                    blockers.append({'code': 'teleop_active', 'message': 'Stop Teleop before changing Tool configuration'})
            elif 'No such' not in result.stderr:
                blockers.append({'code': 'teleop_state_unknown', 'message': 'Cannot verify Teleop state: '+result.stderr.strip()})
        return {'revision': self.initialize()['revision'], 'ready': not blockers, 'blockers': blockers}

    def apply(self, payload):
        current = self.initialize()
        if payload.get('confirm') is not True:
            raise ToolError(400, 'confirmation_required', 'confirm=true is required')
        if type(payload.get('revision')) is not int or payload['revision'] != current['revision']:
            raise ToolError(409, 'revision_conflict', 'Tool revision changed', current_revision=current['revision'])
        readiness = self.readiness()
        if not readiness['ready']:
            raise ToolError(423, readiness['blockers'][0]['code'], 'Tool is not ready for apply', blockers=readiness['blockers'])
        validate(current['config'], self.factory)
        previous = self.state()['applied_revision']
        running = self.running()
        if previous == current['revision']:
            return {'revision': previous, 'applied_revision': previous, 'pending_restart': [],
                    'runtime_state': 'running' if running else 'stopped', 'restarted': False,
                    'skipped': ['already_applied']}
        self.activate(current['revision'])
        try:
            if running:
                result = self.systemctl('restart', 'apex-tool-overlay.service')
                if result.returncode or not self.wait_ready():
                    raise RuntimeError(result.stderr.strip() or 'Tool did not load the selected revision')
            atomic(self.root/'state.json', {'applied_revision': current['revision']})
        except (RuntimeError, OSError, subprocess.SubprocessError) as exc:
            stopped = not running
            try:
                if running:
                    stopped = self.systemctl('stop', 'apex-tool-overlay.service').returncode == 0
            except (OSError, subprocess.SubprocessError):
                stopped = False
            finally:
                self.activate(previous)
            message = ('Previous Tool configuration restored; Tool stopped. Review before starting again.' if stopped else
                       'Previous Tool configuration restored, but Tool stop failed. Verify the device before continuing.')
            raise ToolError(503, 'apply_failed', message, restored_revision=previous, stopped=stopped, error=str(exc)) from exc
        return {'revision': current['revision'], 'applied_revision': current['revision'], 'pending_restart': [],
                'runtime_state': 'running' if running else 'stopped', 'restarted': running,
                'skipped': [] if running else ['service_inactive']}

    def wait_ready(self):
        from tool_runtime import STATE
        deadline = time.monotonic()+10
        while time.monotonic() < deadline:
            if not self.running(): return False
            marker = STATE/'selection.json'
            if marker.exists() and json.loads(marker.read_text()).get('tool_revision') == int(self.current.resolve().name):
                return True
            time.sleep(.2)
        return False

    def runtime(self):
        from tool_runtime import STATE
        snapshot = self.snapshot()
        config = self.read_file(self.current/'snapshot.yaml')['config']
        marker = STATE/'selection.json'
        loaded = json.loads(marker.read_text()).get('tool_revision') if marker.exists() else None
        active = self.running()
        return {'applied_revision': snapshot['applied_revision'],
                'loaded_revision': loaded if active else None,
                'runtime_state': ('running' if loaded == snapshot['applied_revision'] else 'degraded') if active else 'stopped',
                'tool_type': config['tool_type'], 'transport': config['transport'],
                'context_version': 1, 'capabilities': capabilities(config),
                'feedback_verified': False}

    def execute(self, action, payload):
        if action == 'lifecycle' and payload.get('action') == 'stop':
            result = self.systemctl('stop', 'apex-tool-overlay.service')
            if result.returncode:
                raise ToolError(503, 'lifecycle_failed', result.stderr.strip())
            return {'action': 'stop', 'success': True}
        changes_runtime = action == 'apply' or (action == 'lifecycle' and payload.get('action') in {'start', 'restart'})
        # The UI reads schema/snapshot/history concurrently. Reads wait for the
        # writer; competing writes still report a conflict instead of queueing.
        with self.locked(blocking=action in {'read', 'schema', 'readiness', 'history', 'runtime'}), (
            self.lifecycle_guard() if changes_runtime else nullcontext()
        ):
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
                            'affected_modules': ['tool'], 'restart_required': ['tool'], 'warnings': []}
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
                    raise ToolError(400, 'invalid_revision', 'target_revision must be a positive integer')
                if type(payload.get('base_revision')) is not int or payload['base_revision'] != current['revision']:
                    raise ToolError(409, 'revision_conflict', 'Tool revision changed', current_revision=current['revision'])
                path = self.root/f'history/{target:06d}.yaml'
                if not path.exists():
                    raise ToolError(404, 'revision_not_found', 'Tool history revision not found')
                config = self.read_file(path)['config']
                validate(config, self.factory)
                return self.save(current, config, restored_from_revision=target)
            if action == 'runtime':
                return self.runtime()
            if action == 'lifecycle':
                operation = payload.get('action')
                if operation not in {'start', 'stop', 'restart'}:
                    raise ToolError(400, 'invalid_operation', 'Unknown Tool lifecycle action')
                self.initialize()
                if operation in {'start', 'restart'}:
                    readiness = self.readiness()
                    if not readiness['ready']:
                        raise ToolError(423, readiness['blockers'][0]['code'], 'Stop Teleop before starting/restarting Tool', blockers=readiness['blockers'])
                result = self.systemctl(operation, 'apex-tool-overlay.service')
                if result.returncode:
                    raise ToolError(503, 'lifecycle_failed', result.stderr.strip())
                return {'action': operation, 'success': True}
            raise ToolError(400, 'invalid_operation', 'Unknown Tool configuration operation')


def drop_data_identity():
    if os.geteuid() == 0:
        uid = os.environ.get('APEX_PROVIDER_UID')
        if not uid:
            from tool_runtime import read_env, STACK
            uid = read_env(STACK).get('APEX_RUN_UID')
        account = pwd.getpwuid(int(uid))
        if account.pw_uid == 0:
            raise ToolError(503, 'deployment_not_initialized', 'Tool deployment account must be non-root')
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
                raise ToolError(413, 'payload_too_large', 'Request exceeds 2 MiB')
            request = json.loads(encoded)
            action, payload = request['action'], request.get('payload', {})
        if not isinstance(payload, dict):
            raise ToolError(400, 'invalid_request', 'payload must be an object')
        manager = ToolConfig(args.root, args.factory)
        if action == 'migrate':
            from tool_config_migration import prepare_import
            if args.legacy_root is None:
                raise ToolError(400, 'invalid_request', '--legacy-root is required')
            with manager.locked():
                data, document = prepare_import(manager, args.legacy_root)
                if args.apply and document is not None and not manager.config_file.exists():
                    snapshot = {'module': 'tool', 'schema_version': 1, 'revision': 1,
                                'config': document, 'migration_notes': [data]}
                    manager.render(snapshot)
                    manager.activate(1)
                    atomic(manager.root/'state.json', {'applied_revision': 1})
                    atomic(manager.config_file, snapshot)
                    atomic(manager.root/'migration-receipt.json', data)
                    data['imported'] = True
                elif args.apply and manager.config_file.exists():
                    data['imported'] = False
                    data['message'] = 'Existing Tool configuration preserved'
        else:
            data = manager.execute(action, payload)
        response = {'ok': True, 'data': data}
    except ToolError as exc:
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
