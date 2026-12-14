"""Camera-owned applied configuration shared by host and Docker executors."""
import fcntl
import json
import os
from pathlib import Path
import shlex
import tempfile

CAMERA_ROOT = Path('/opt/kernelmind/apex_camera')
STATE_ROOT = Path(os.environ.get('APEX_CAMERA_STATE_ROOT', '/var/lib/apex-camera'))
CONTEXT_ROOT = Path('/run/apex-camera-context')
ROS_KEYS = {'ROS_DOMAIN_ID', 'ROS_LOCALHOST_ONLY', 'APEX_ROS_NAMESPACE',
            'RMW_IMPLEMENTATION', 'CYCLONEDDS_URI', 'APEX_CYCLONEDDS_INTERFACE'}
PUBLIC_KEYS = ROS_KEYS | {'BAG_STORAGE_ROOT'}


def read_env(path):
    result = {}
    for raw in Path(path).read_text().splitlines():
        if not raw.strip() or raw.lstrip().startswith('#'):
            continue
        parts = shlex.split(raw.removeprefix('export '), comments=True)
        if len(parts) != 1 or '=' not in parts[0]:
            raise ValueError('Invalid Camera environment assignment')
        key, value = parts[0].split('=', 1)
        result[key] = value
    return result


def settings():
    path = Path(os.environ.get('APEX_CAMERA_ENV_FILE', '/etc/apex-camera/runtime.env'))
    return read_env(path) if path.is_file() else {}


def config_root():
    return Path(os.environ.get('APEX_CAMERA_CONFIG_DIR') or
                settings().get('APEX_CAMERA_CONFIG_DIR') or Path.home()/'.tj_config/apex-camera')


def active(config):
    config = Path(config)
    revisions = (config/'generated/revisions').resolve(strict=True)
    current = (config/'generated/current').resolve(strict=True)
    if current.parent != revisions or not current.name.isdecimal() or int(current.name) < 1:
        raise ValueError('Camera current configuration escapes generated revisions')
    params = current/'params.yaml'
    if params.is_symlink() or not params.is_file():
        raise ValueError('Camera parameters must be a regular generated file')
    state = json.loads((config/'state.json').read_text())
    # During apply the validated candidate is selected before restart; state is
    # committed only after the new process has produced its first frame.
    if type(state.get('applied_revision')) is not int or state['applied_revision'] < 1:
        raise ValueError('Camera applied revision is invalid')
    if state['applied_revision'] != int(current.name):
        with (config/'config.lock').open('rb') as lease:
            try:
                fcntl.flock(lease, fcntl.LOCK_SH | fcntl.LOCK_NB)
            except BlockingIOError:
                pass  # The provider owns an in-progress apply transaction.
            else:
                raise ValueError('Camera activation was interrupted; read configuration before starting')
    return current


def environment(config=None):
    config = Path(config) if config is not None else config_root()
    current = active(config)
    common = Path(os.environ.get('APEX_CAMERA_PUBLIC_CONTEXT') or CONTEXT_ROOT/'ros.env')
    result = {key: os.environ[key] for key in PUBLIC_KEYS if key in os.environ}
    if common.is_file():
        public = read_env(common)
        result.update({key: value for key, value in public.items() if key in PUBLIC_KEYS})
        # A published context with no storage field is an old Core, not
        # permission to fall back to a Camera/default/shell storage directory.
        result['BAG_STORAGE_ROOT'] = public.get('BAG_STORAGE_ROOT', '')
    result.setdefault('BAG_STORAGE_ROOT', '')
    result.update(
        APEX_CAMERA_CONFIG_DIR=str(config),
        APEX_CAMERA_CONFIG_FILE=str(current/'params.yaml'),
        APEX_CAMERA_CONFIG_REVISION=str(int(current.name)),
        APEX_CAMERA_RECORDING_LOCK=str(STATE_ROOT/'locks/recording.lock'),
        APEX_CAMERA_CAPTURE_LOCK=str(STATE_ROOT/'locks/capture.lock'),
        APEX_CAMERA_READY_FILE=str(STATE_ROOT/'runtime/ready'),
    )
    return result


def prepare_common_context(gid):
    """Snapshot public ROS/storage data; private Core directories stay unmounted."""
    source = Path(settings().get('APEX_COMMON_CONTEXT_FILE', '/etc/apex/module-runtime.env'))
    values = {key: value for key, value in read_env(source).items() if key in PUBLIC_KEYS} if source.exists() else {}
    values.setdefault('BAG_STORAGE_ROOT', '')
    CONTEXT_ROOT.mkdir(mode=0o750, exist_ok=True)
    os.chown(CONTEXT_ROOT, 0, gid)
    os.chmod(CONTEXT_ROOT, 0o750)
    def write(name, content):
        fd, temporary = tempfile.mkstemp(dir=CONTEXT_ROOT)
        try:
            with os.fdopen(fd, 'wb') as stream:
                stream.write(content)
                os.fchmod(stream.fileno(), 0o640)
                os.fchown(stream.fileno(), 0, gid)
            os.replace(temporary, CONTEXT_ROOT/name)
        finally:
            Path(temporary).unlink(missing_ok=True)
    uri = values.get('CYCLONEDDS_URI', '')
    if uri.startswith('file://'):
        if uri != 'file:///etc/apex/cyclonedds.xml':
            raise ValueError('Unsupported public Camera DDS file')
        write('cyclonedds.xml', Path('/etc/apex/cyclonedds.xml').read_bytes())
        values['CYCLONEDDS_URI'] = 'file://'+str(CONTEXT_ROOT/'cyclonedds.xml')
    write('ros.env', ''.join(f'export {key}={shlex.quote(value)}\n' for key, value in values.items()).encode())
    return values


def recording_storage():
    """Read optional storage diagnostics without blocking preview discovery."""
    from storage_context import storage_status
    source = Path('/etc/apex/module-runtime.env')
    try:
        source = Path(settings().get('APEX_COMMON_CONTEXT_FILE', str(source)))
        try:
            values = read_env(source)
        except FileNotFoundError:
            values = {}
    except (OSError, ValueError) as exc:
        status = storage_status('')
        status.update(code='storage_context_unavailable',
                      reason=f'Cannot read Core public recording context {source}: {exc}')
        return status
    return storage_status(values.get('BAG_STORAGE_ROOT', ''))
