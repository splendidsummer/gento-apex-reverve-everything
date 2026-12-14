"""Camera-owned schema and native runtime validation (no Core imports)."""
from __future__ import annotations

import copy
import json
import importlib.util
import math
from pathlib import Path
import re

import sys
import os

# The Deb owns these dependencies; old environment images need no installation.
_vendor = Path(__file__).resolve().parents[1]/'python/vendor'
if _vendor.is_dir():
    sys.path.insert(0, str(_vendor))
    os.environ.setdefault("PYRSISTENT_NO_C_EXTENSION", "1")

import jsonschema
import yaml

SLOTS = ("head_left", "head_right", "wrist_left", "wrist_right")
PREFIX = "quad_csi_quickview.ros__parameters"


def merge(base, patch):
    result = copy.deepcopy(base)
    for key, value in patch.items():
        if isinstance(value, dict) and isinstance(result.get(key), dict):
            result[key] = merge(result[key], value)
        else:
            result[key] = copy.deepcopy(value)
    return result


def load_factory(path):
    document = yaml.safe_load(path.read_text())
    params = document['quad_csi_quickview']['ros__parameters']
    params.get('recorder', {}).pop('directory', None)
    for name, value in params['camera_profiles'].items():
        params['camera_profiles'][name] = str((path.parent / value).resolve())
    return document


def schema_node(value, name=''):
    node = {'title': name.replace('_', ' '), 'default': value}
    if isinstance(value, dict):
        node.update(type='object', additionalProperties=False,
                    properties={k: schema_node(v, k) for k, v in value.items()})
    elif isinstance(value, bool):
        node['type'] = 'boolean'
    elif isinstance(value, int):
        node.update(type='integer', minimum=0)
    elif isinstance(value, float):
        node.update(type='number', minimum=0)
    elif isinstance(value, list):
        node.update(type='array', items={'type': 'string'}, maxItems=32)
    else:
        node.update(type='string', maxLength=4096)
    return node


def schema(factory):
    result = schema_node(factory, 'Camera')
    params = result['properties']['quad_csi_quickview']['properties']['ros__parameters']['properties']
    params['camera_profiles']['readOnly'] = True
    params['recovery']['properties']['argus_restart_command']['readOnly'] = True
    profiles = list(factory['quad_csi_quickview']['ros__parameters']['camera_profiles'])
    for slot in SLOTS:
        slot_schema = params['camera']['properties'][slot]
        props = slot_schema['properties']
        props['profile']['enum'] = profiles
        props['source']['pattern'] = r'^(none|csi://[0-9]+|/dev/[A-Za-z0-9_./:-]+)$'
        props['depth_source'] = {'title': 'Depth device (D405)', 'type': 'string',
                                 'description': 'Required for enabled D405 slots; leave empty for CSI cameras.',
                                 'pattern': r'^(|/dev/[A-Za-z0-9_./:-]+)$'}
        # Generic forms submit an empty string when a D405-only field is
        # cleared during a CSI profile switch. Validate that complete switch
        # while continuing to require a real depth device for an active D405.
        slot_schema['allOf'] = [{
            'if': {'properties': {'profile': {'const': 'd405'},
                                  'source': {'not': {'const': 'none'}}},
                   'required': ['profile', 'source']},
            'then': {'required': ['depth_source'],
                     'properties': {'depth_source': {'pattern': r'^/dev/[A-Za-z0-9_./:-]+$'}}},
        }]
        # Common per-slot overrides are owned by Camera, even when the factory
        # selects a different profile. No Core camera enum is involved.
        for key in ('fps', 'input_width', 'input_height', 'h264_output_width', 'h264_output_height'):
            props.setdefault(key, {'title': key, 'type': 'integer', 'minimum': 1, 'maximum': 8192})
    mosaic = params['mosaic']['properties']
    mosaic['master_slot'].update(minimum=0, maximum=3)
    mosaic['sync_policy']['enum'] = ['latest', 'nearest']
    mosaic['sync_queue_size']['enum'] = [2, 3]
    for group in params.values():
        for key, item in group.get('properties', {}).items():
            if key.endswith(('_width', '_height')) or key in {'fps', 'gop', 'h264_gop'}:
                item['minimum'] = 1
            if 'quality' in key:
                item.update(minimum=1, maximum=100)
    params['outputs']['properties']['camera_stream_codec']['enum'] = ['disabled', 'h264', 'mjpeg']
    result['$schema'] = 'http://json-schema.org/draft-07/schema#'
    from sync_parameters import extend_schema
    return extend_schema(result)


def check_patch(patch, node, path=''):
    if not isinstance(patch, dict) or not patch:
        raise ValueError('patch must be a non-empty object')
    for key, value in patch.items():
        child = node.get('properties', {}).get(key)
        field = f'{path}.{key}'.strip('.')
        if child is None:
            raise ValueError(f'{field}: unknown field')
        if child.get('readOnly'):
            raise ValueError(f'{field}: read-only package setting')
        if isinstance(value, dict):
            check_patch(value, child, field)
        else:
            jsonschema.Draft7Validator(child).validate(value)


def validate(document, factory_path):
    # Historical applied revisions remain readable; the obsolete path is
    # ignored and never appears in the new editable schema.
    document = copy.deepcopy(document)
    document['quad_csi_quickview']['ros__parameters'].get('recorder', {}).pop('directory', None)
    json.dumps(document, allow_nan=False)
    factory = load_factory(factory_path)
    jsonschema.Draft7Validator(schema(factory)).validate(document)
    params = document['quad_csi_quickview']['ros__parameters']
    if params['camera_profiles'] != factory['quad_csi_quickview']['ros__parameters']['camera_profiles']:
        raise ValueError('camera_profiles is managed by the Camera package')
    if params['recovery']['argus_restart_command'] != factory['quad_csi_quickview']['ros__parameters']['recovery']['argus_restart_command']:
        raise ValueError('recovery command is managed by the Camera package')
    # Invoke the actual launch validators on devices. They parse configuration
    # without opening cameras, and remain the authority on profile semantics.
    launch_path = factory_path.parent.parent / 'launch/quad_csi_quickview.launch.py'
    if launch_path.exists():
        try:
            spec = importlib.util.spec_from_file_location('camera_native_validation', launch_path)
            native = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(native)
        except ModuleNotFoundError as exc:
            if exc.name not in {'launch', 'launch_ros', 'ament_index_python'}:
                raise
        else:
            native._load_per_camera_configs(params, str(factory_path))
            native._load_output_settings(params, str(factory_path))
            native._load_diagnostics_settings(params, str(factory_path))
            native._load_recovery_settings(params, str(factory_path))
    sources = []
    for slot in SLOTS:
        value = params['camera'][slot]
        source = value['source']
        if source != 'none':
            if source in sources:
                raise ValueError(f'camera.{slot}.source duplicates another enabled source')
            sources.append(source)
        for key in ('input_width', 'input_height', 'h264_output_width', 'h264_output_height'):
            if key in value and value[key] % 2:
                raise ValueError(f'camera.{slot}.{key} must be even')
    mosaic = params['mosaic']
    master = params['camera'][SLOTS[mosaic['master_slot']]]
    if not sources or master['source'] == 'none':
        raise ValueError('mosaic.master_slot must select an enabled camera')
    profile = yaml.safe_load(Path(params['camera_profiles'][master['profile']]).read_text())['camera_profile']
    fps = master.get('fps', profile['fps'])
    wait = mosaic['sync_wait_ms']
    if not math.isfinite(wait) or not 0 <= wait <= 500.0 / fps:
        raise ValueError('mosaic.sync_wait_ms must not exceed half the master capture period')
    web = params['webrtc']
    from urllib.parse import urlsplit
    signal = urlsplit(web['signal_url'])
    if signal.scheme != 'ws' or signal.hostname not in {'127.0.0.1', 'localhost'} or not signal.port:
        raise ValueError('webrtc.signal_url must address the local ws://127.0.0.1:<port> signaling server')
    if not 0 < web['min_bitrate'] <= web['bitrate'] <= web['max_bitrate']:
        raise ValueError('webrtc bitrate must be between min_bitrate and max_bitrate')
    for group in ('mosaic', 'webrtc', 'mjpeg', 'recorder'):
        for key, value in params[group].items():
            if key.endswith(('_width', '_height')) and value % 2:
                raise ValueError(f'{group}.{key} must be even')
    return document
