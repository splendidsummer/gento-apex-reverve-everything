#!/usr/bin/env python3
"""Run the selected Camera revision, retaining capture ownership until exit."""
import fcntl
import os
from pathlib import Path
import sys
from urllib.parse import urlsplit

import yaml

from runtime_context import environment, STATE_ROOT
from storage_context import recording_environment, publish_status


def main():
    os.environ.update(environment())
    lock = Path(os.environ['APEX_CAMERA_CAPTURE_LOCK'])
    lock.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
    descriptor = os.open(lock, os.O_CREAT | os.O_RDWR, 0o640)
    try:
        fcntl.flock(descriptor, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        print('Camera is already owned by another executor', file=sys.stderr)
        return 73
    os.set_inheritable(descriptor, True)
    if os.environ.get('APEX_CAMERA_EXECUTION') != 'docker':
        values, storage = recording_environment(os.environ)
        os.environ.update(values)
        publish_status(storage, STATE_ROOT)
        if not storage['ready']:
            print('Camera preview is available; recording is unavailable: '+storage['reason'], file=sys.stderr, flush=True)
    ready = Path(os.environ['APEX_CAMERA_READY_FILE'])
    ready.parent.mkdir(parents=True, exist_ok=True, mode=0o750)
    ready.unlink(missing_ok=True)
    params = os.environ['APEX_CAMERA_CONFIG_FILE']
    document = yaml.safe_load(Path(params).read_text())
    signal = document['quad_csi_quickview']['ros__parameters']['webrtc']['signal_url']
    os.execvp('ros2', ['ros2', 'launch', 'gmsl_quadcam', 'quad_csi_quickview.launch.py',
                       f'params_file:={params}', f'signal_port:={urlsplit(signal).port}', *sys.argv[1:]])


if __name__ == '__main__':
    raise SystemExit(main())
