"""Read-only recording storage readiness under the actual Camera identity."""
import argparse
import json
import os
from pathlib import Path
import stat

# These are system trees, not explicit recording volumes.
BROAD_ROOTS = {'/', '/home', '/media', '/mnt', '/etc', '/etc/apex', '/opt',
               '/usr', '/usr/local', '/var', '/var/lib', '/tmp', '/run', '/dev', '/proc', '/sys'}


def storage_path(value):
    if not isinstance(value, str) or not value or any(c in value for c in ('\0', '\n', '\r')):
        raise ValueError('Core public BAG_STORAGE_ROOT is missing or invalid')
    path = Path(value)
    if not path.is_absolute() or '..' in path.parts or str(path) in BROAD_ROOTS:
        raise ValueError('BAG_STORAGE_ROOT must be an explicit, narrow absolute storage root: '+value)
    return path


def storage_status(value):
    """Never create storage directories or repair data permissions here."""
    result = {'root': value or '', 'ready': False, 'code': 'storage_unavailable',
              'reason': '', 'device': None, 'inode': None}
    try:
        path = storage_path(value)
        result['root'] = str(path)
        if str(path.resolve()) in BROAD_ROOTS:
            raise ValueError('Recording root resolves to a broad system directory: '+str(path))
        info = path.stat()
        if not stat.S_ISDIR(info.st_mode):
            raise ValueError('Recording root is not a directory: '+str(path))
        if info.st_mode & stat.S_IWOTH:
            raise ValueError('Recording root must not be world writable: '+str(path))
        if not os.access(path, os.W_OK | os.X_OK, effective_ids=True):
            raise PermissionError('Camera account cannot write/traverse recording root: '+str(path))
        result.update(ready=True, code='ready', reason='', device=info.st_dev, inode=info.st_ino)
    except (OSError, ValueError) as exc:
        result['reason'] = str(exc)
        if not value:
            result['code'] = 'storage_context_missing'
    return result


def recording_environment(values, *, docker=False, prepared=None):
    """Freeze storage for one executor lifetime; health does not switch roots."""
    status = storage_status(values.get('BAG_STORAGE_ROOT', ''))
    if docker:
        prepared = prepared or {}
        bound = prepared.get('APEX_CAMERA_STORAGE_BIND_ROOT', '')
        if status['ready'] and (not bound or bound != status['root']):
            status.update(ready=False, code='storage_mount_required',
                reason='Recording storage is not mounted for this Camera executor; '
                       'prepare storage and restart Camera through the supported lifecycle: '+status['root'])
        elif status['ready'] and any(str(status[key]) != prepared.get(env, '') for key, env in (
                ('device', 'APEX_CAMERA_STORAGE_DEVICE'), ('inode', 'APEX_CAMERA_STORAGE_INODE'))):
            status.update(ready=False, code='storage_changed',
                reason='Recording root changed since Docker preparation; rebuild Camera: '+status['root'])
    environment = {
        'BAG_STORAGE_ROOT': status['root'],
        'APEX_CAMERA_RECORDING_READY': '1' if status['ready'] else '0',
        'APEX_CAMERA_RECORDING_ERROR': status['reason'],
        'APEX_CAMERA_STORAGE_DEVICE': str(status['device']) if status['ready'] else '',
        'APEX_CAMERA_STORAGE_INODE': str(status['inode']) if status['ready'] else '',
    }
    return environment, status


def publish_status(status, state_root):
    """Runtime metadata only; it is not a second persistent path setting."""
    import tempfile
    directory = Path(state_root)/'runtime'
    directory.mkdir(parents=True, exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix='.storage-', dir=directory)
    try:
        with os.fdopen(fd, 'w') as stream:
            json.dump(status, stream)
            stream.flush()
            os.fchmod(stream.fileno(), 0o640)
        os.replace(temporary, directory/'storage.json')
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--probe', required=True)
    args = parser.parse_args()
    print(json.dumps(storage_status(args.probe)))
