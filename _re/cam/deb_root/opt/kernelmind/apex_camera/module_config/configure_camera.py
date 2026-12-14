#!/usr/bin/env python3
"""Choose paired Camera models at installation without starting an executor."""
import argparse
from contextlib import ExitStack
import os
from pathlib import Path
import re
import sys

from provider import CameraConfig, CameraError, drop_data_identity
import jsonschema
import yaml

HEAD_MODELS = ('s56', 'sh5', 'zedx_mini')
WRIST_MODELS = ('sh5', 'sh3', 'd405', 'zedx_one_s_fisheye')
HEAD_SLOTS = ('head_left', 'head_right')
WRIST_SLOTS = ('wrist_left', 'wrist_right')


def device_path(value):
    if not re.fullmatch(r'/dev/[A-Za-z0-9_./:-]+', value) or any(part in ('', '.', '..') for part in value.split('/')[2:]):
        raise ValueError('USB device paths must be absolute /dev/... paths')
    return value


def is_device_path(value):
    try:
        device_path(value)
    except ValueError:
        return False
    return True


def choose(reader, writer, label, choices, current):
    writer.write(f'\n{label}（当前：{current}；回车保留）\n')
    for index, model in enumerate(choices, 1):
        writer.write(f'  {index}) {model}\n')
    while True:
        writer.write('请选择编号或型号：')
        writer.flush()
        line = reader.readline()
        if not line:
            raise ValueError('Camera selection cancelled before saving')
        value = line.strip()
        if not value:
            return None
        if value in choices:
            return value
        if value.isdigit() and 1 <= int(value) <= len(choices):
            return choices[int(value)-1]
        writer.write('选项无效，请重新选择。\n')


def usb_source(reader, writer, label):
    while True:
        writer.write(f'{label} V4L2 设备路径（/dev/...）：')
        writer.flush()
        line = reader.readline()
        if not line:
            raise ValueError('Camera selection cancelled before saving')
        try:
            return device_path(line.strip())
        except ValueError as exc:
            writer.write(str(exc)+'\n')


def package_platform():
    marker = Path(__file__).resolve().parents[1]/'ros-distro'
    if marker.is_file():
        return {'humble': 'orin', 'jazzy': 'thor'}[marker.read_text().strip()]
    platform = os.environ.get('APEX_COMPUTE_PLATFORM')
    if platform not in ('orin', 'thor'):
        raise ValueError('Camera platform is unknown; use --platform orin or thor')
    return platform


def model_patch(manager, snapshot, head, wrist, platform, sources):
    """Use model defaults while retaining same-model customization and custom CSI wiring."""
    params = snapshot['config']['quad_csi_quickview']['ros__parameters']
    camera = params['camera']
    patch = {}
    for slots, model, choices in ((HEAD_SLOTS, head, HEAD_MODELS), (WRIST_SLOTS, wrist, WRIST_MODELS)):
        if model is not None and model not in choices:
            raise ValueError(f'Unsupported Camera model: {model}')
        if model is None and (slots == HEAD_SLOTS or not sources):
            continue
        if slots == HEAD_SLOTS:
            standard = ('csi://1', 'csi://0') if model == 'zedx_mini' else ('csi://0', 'csi://1')
            previous_standards = {('csi://0', 'csi://1'), ('csi://1', 'csi://0')}
        else:
            standard = ('csi://4', 'csi://5') if platform == 'orin' else ('csi://2', 'csi://3')
            previous_standards = {('csi://2', 'csi://3'), ('csi://4', 'csi://5')}
        current_sources = tuple(camera[slot]['source'] for slot in slots)
        known_preset = any(all(source == 'none' or source == preset[index]
                              for index, source in enumerate(current_sources))
                           for preset in previous_standards)
        if all(source == 'none' or source.startswith('csi://') for source in current_sources) and not known_preset:
            standard = current_sources
        for index, slot in enumerate(slots):
            current = camera[slot]
            selected = model or current['profile']
            values = {}
            changed_model = selected != current['profile']
            needs_source = current['source'] != 'none' and (
                not is_device_path(current['source']) if selected in ('sh3', 'd405')
                else not current['source'].startswith('csi://') or (
                    model is not None and known_preset and current['source'] != standard[index]))
            if changed_model:
                profile = yaml.safe_load(Path(params['camera_profiles'][selected]).read_text())['camera_profile']
                values.update(profile=selected, **{key: profile[key] for key in (
                    'input_width', 'input_height', 'h264_output_width', 'h264_output_height', 'fps')})
            if changed_model or needs_source:
                if current['source'] == 'none':
                    values['source'] = 'none'
                elif selected == 'sh3':
                    if slot not in sources:
                        raise ValueError(f'SH3 requires --{slot.replace("_", "-")}-source or an interactive device selection')
                    values['source'] = sources[slot]
                elif selected == 'd405':
                    side = 'left' if index == 0 else 'right'
                    values.update(source=f'/dev/rgbd_cam/{side}/color', depth_source=f'/dev/rgbd_cam/{side}/depth')
                else:
                    values['source'] = standard[index]
            if selected == 'd405' and current['source'] != 'none' and not is_device_path(current.get('depth_source', '')):
                side = 'left' if index == 0 else 'right'
                values['depth_source'] = f'/dev/rgbd_cam/{side}/depth'
            if slot in sources:
                if selected not in ('sh3', 'd405'):
                    raise ValueError('USB source overrides require wrist model sh3 or d405')
                values['source'] = device_path(sources[slot])
            if slot+'_depth' in sources:
                if selected != 'd405':
                    raise ValueError('Depth source overrides require wrist model d405')
                values['depth_source'] = device_path(sources[slot+'_depth'])
            values = {key: value for key, value in values.items() if current.get(key) != value}
            if values:
                patch[slot] = values
    if patch:
        models = {patch.get(slot, {}).get('profile', camera[slot]['profile']) for slot in (*HEAD_SLOTS, *WRIST_SLOTS)
                  if patch.get(slot, {}).get('source', camera[slot]['source']) != 'none'}
        if models & {'sh3', 'd405', 'zedx_mini', 'zedx_one_s_fisheye'} and camera['shared_argus_pipeline']:
            patch['shared_argus_pipeline'] = False
        if models & {'zedx_mini', 'zedx_one_s_fisheye'} and camera['group_csi_capture']:
            patch['group_csi_capture'] = False
    devices = []
    for slot in WRIST_SLOTS:
        result = {**camera[slot], **patch.get(slot, {})}
        if result['source'] == 'none':
            continue
        devices.append(result['source'])
        if result['profile'] == 'd405' and result.get('depth_source'):
            devices.append(result['depth_source'])
    if len(devices) != len(set(devices)):
        raise ValueError('Wrist color/depth devices must be distinct')
    return {'quad_csi_quickview': {'ros__parameters': {'camera': patch}}} if patch else {}


def configure(manager, *, head=None, wrist=None, platform=None, sources=None, reader=None, writer=None):
    writer = writer or sys.stdout
    sources = dict(sources or {})
    snapshot = manager.execute('read', {})
    camera = snapshot['config']['quad_csi_quickview']['ros__parameters']['camera']
    if reader is not None:
        writer.write('Camera 型号选择。切换型号使用对应采集尺寸和标准接线；自定义 CSI 接线、安装翻转和禁用状态保留。\n')
        if head is None:
            head = choose(reader, writer, '头部相机型号', HEAD_MODELS,
                          '/'.join(dict.fromkeys(camera[slot]['profile'] for slot in HEAD_SLOTS)))
        if wrist is None:
            wrist = choose(reader, writer, '腕部相机型号', WRIST_MODELS,
                           '/'.join(dict.fromkeys(camera[slot]['profile'] for slot in WRIST_SLOTS)))
        if wrist == 'sh3':
            for slot in WRIST_SLOTS:
                if (camera[slot]['profile'] != 'sh3' or not is_device_path(camera[slot]['source'])) and camera[slot]['source'] != 'none' and slot not in sources:
                    sources[slot] = usb_source(reader, writer, '左腕' if slot == 'wrist_left' else '右腕')
    if head is None and wrist is None and not sources:
        writer.write('Camera configuration preserved; no executor was started.\n')
        return snapshot
    changes = model_patch(manager, snapshot, head, wrist, platform or package_platform(), sources)
    if not changes:
        writer.write('Camera configuration preserved; no executor was started.\n')
        return snapshot
    if snapshot['revision'] != snapshot['applied_revision']:
        # Provider reads may create a revision when a new Deb adds factory
        # fields or refreshes read-only profile paths. Compare the candidate
        # with the applied configuration under the SAME package defaults.
        # Only a real pending user change must block installer selections.
        applied = manager.read_file(manager.root/f"generated/revisions/{snapshot['applied_revision']:06d}/snapshot.yaml")
        if manager.normalize_config(applied['config']) != snapshot['config']:
            raise CameraError(409, 'pending_configuration', 'Camera has unapplied changes; apply or roll back them before changing installer selections')
    if manager.running():
        raise CameraError(423, 'camera_active', 'Stop Camera before changing installer selections')
    readiness = manager.execute('readiness', {})
    if not readiness['ready']:
        raise CameraError(423, 'camera_busy', 'Stop recording and other Camera launchers before changing installer selections')
    saved = manager.execute('patch', {'base_revision': snapshot['revision'], 'schema_version': 1, 'patch': changes})
    # Installation may activate a stopped revision, but never restart an executor.
    with manager.locked():
        applied = manager.apply({'revision': saved['revision'], 'confirm': True}, allow_restart=False)
    writer.write(f"Camera models saved and applied at revision {applied['applied_revision']}; no executor was started.\n")
    return applied


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--head', choices=HEAD_MODELS)
    parser.add_argument('--wrist', choices=WRIST_MODELS)
    parser.add_argument('--platform', choices=('orin', 'thor'))
    parser.add_argument('--noninteractive', action='store_true')
    for side in ('left', 'right'):
        parser.add_argument(f'--wrist-{side}-source')
        parser.add_argument(f'--wrist-{side}-depth-source')
    args = parser.parse_args()
    try:
        sources = {f'wrist_{side}'+suffix: device_path(value)
                   for side in ('left', 'right') for suffix, name in (('', 'source'), ('_depth', 'depth_source'))
                   if (value := getattr(args, f'wrist_{side}_{name}')) is not None}
        drop_data_identity()
        with ExitStack() as streams:
            reader, writer = None, sys.stdout
            if not args.noninteractive:
                try:
                    reader = streams.enter_context(open('/dev/tty', 'r'))
                    writer = streams.enter_context(open('/dev/tty', 'w'))
                except OSError:
                    reader, writer = None, sys.stdout
            configure(CameraConfig(), head=args.head, wrist=args.wrist, platform=args.platform,
                      sources=sources, reader=reader, writer=writer)
    except (CameraError, ValueError, KeyError, OSError, RuntimeError, jsonschema.ValidationError) as exc:
        print(f'Camera model selection failed: {exc}', file=sys.stderr)
        return 1
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
