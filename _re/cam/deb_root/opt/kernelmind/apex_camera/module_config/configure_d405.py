#!/usr/bin/env python3
"""Optional package-install D405 port binding; never start a Camera executor."""
from contextlib import ExitStack
import os
from pathlib import Path
import subprocess
import sys

import yaml

from runtime_context import active, config_root


def configure(params_file, *, environ=None, reader=None, writer=None, run=None):
    environ = os.environ if environ is None else environ
    writer = writer or sys.stdout
    run = run or subprocess.run
    camera = yaml.safe_load(Path(params_file).read_text())['quad_csi_quickview']['ros__parameters']['camera']
    mode = environ.get('APEX_CAMERA_D405_SETUP', '')
    left = environ.get('APEX_CAMERA_D405_LEFT_OF', '')
    right = environ.get('APEX_CAMERA_D405_RIGHT_OF', '')
    if mode not in ('', 'keep', 'configure'):
        raise ValueError('APEX_CAMERA_D405_SETUP must be keep or configure')
    if left or right:
        if mode == 'keep' or not left or not right:
            raise ValueError('D405 binding requires both LEFT_OF and RIGHT_OF, without SETUP=keep')
        mode = 'configure'
    uses_d405 = any(camera[key].get('profile') == 'd405' and camera[key].get('source') != 'none'
                    for key in ('wrist_left', 'wrist_right'))
    if not uses_d405:
        if mode == 'configure':
            raise ValueError('Select D405 wrist models before configuring D405 ports')
        return
    if not mode and reader is not None:
        writer.write('\nD405 稳定设备绑定（不会启动相机）\n'
                     '  1) 保留已有绑定 / 稍后配置（默认）\n'
                     '  2) 按物理左右腕选择设备树端口并安装 udev 规则\n')
        while True:
            writer.write('请选择：')
            writer.flush()
            answer = reader.readline()
            if not answer or answer.strip() in ('', '1', 'keep'):
                mode = 'keep'
                break
            if answer.strip() in ('2', 'configure'):
                mode = 'configure'
                break
            writer.write('选项无效，请重新选择。\n')
    if mode != 'configure':
        writer.write('D405 bindings preserved; configure later with sudo /opt/kernelmind/apex_camera/bin/camera-setup-d405.\n')
        return
    if reader is None and not (left and right):
        raise ValueError('Noninteractive D405 setup requires APEX_CAMERA_D405_LEFT_OF and APEX_CAMERA_D405_RIGHT_OF')
    command = ['/opt/kernelmind/apex_camera/bin/camera-setup-d405', '--config', str(params_file)]
    if left and right:
        command += ['--left-of', left, '--right-of', right, '--yes']
    # The helper validates actual OF identities and aliases; it contains no
    # service start/restart/enable operations and refuses active executors.
    run(command, stdin=reader, stdout=writer, check=True)


def main():
    try:
        with ExitStack() as streams:
            reader, writer = None, sys.stdout
            if os.environ.get('DEBIAN_FRONTEND') != 'noninteractive':
                try:
                    reader = streams.enter_context(open('/dev/tty', 'r'))
                    writer = streams.enter_context(open('/dev/tty', 'w'))
                except OSError:
                    reader, writer = None, sys.stdout
            configure(active(config_root())/'params.yaml', reader=reader, writer=writer)
    except (OSError, ValueError, KeyError, subprocess.SubprocessError) as exc:
        print(f'D405 binding configuration failed: {exc}', file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
