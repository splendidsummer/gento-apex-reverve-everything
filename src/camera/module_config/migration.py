"""One-time import of the last applied Core v1 camera configuration."""
from __future__ import annotations

import copy
import hashlib
import os
from pathlib import Path

import yaml

from contract import load_factory, merge, validate


def prepare_import(manager, legacy_root):
    root = Path(legacy_root)
    if manager.config_file.exists():
        return {'available': False, 'target_exists': True, 'source': str(root),
                'message': 'Existing Camera configuration preserved'}, None
    archives = sorted((root/'migrations/core-config-v1').glob('*/complete.json'))
    if archives:
        root = archives[-1].parent
    baseline = copy.deepcopy(manager.factory)
    previous = Path(os.environ.get('APEX_CAMERA_PREVIOUS_FACTORY',
                    '/var/lib/apex-camera/previous-factory/quad_quickview.yaml'))
    if previous.exists():
        old = load_factory(previous)['quad_csi_quickview']['ros__parameters']
        old.pop('camera_profiles', None)
        old.pop('recovery', None)
        old.get('webrtc', {}).pop('enabled', None)
        baseline = merge(baseline, {'quad_csi_quickview': {'ros__parameters': old}})
    config_file = root/'config.yaml'
    params_file = root/'generated/current/camera.yaml'
    if not config_file.exists() or not params_file.exists():
        if previous.exists():
            validate(baseline, manager.factory_path)
            return {'available': True, 'source': str(previous),
                    'source_hash': hashlib.sha256(previous.read_bytes()).hexdigest(),
                    'message': 'Imported previous standalone Camera factory configuration'}, baseline
        return {'available': False, 'source': str(root), 'message': 'No applied Camera configuration'}, None
    raw = yaml.safe_load(config_file.read_text())
    params = yaml.safe_load(params_file.read_text())['quad_csi_quickview']['ros__parameters']
    params = copy.deepcopy(params)
    params.pop('camera_profiles', None)
    params.pop('recovery', None)  # Never retain a Core executable in Camera config.
    params.get('webrtc', {}).pop('enabled', None)
    document = merge(baseline, {'quad_csi_quickview': {'ros__parameters': params}})
    validate(document, manager.factory_path)
    state_file = root/'state.json'
    state = yaml.safe_load(state_file.read_text()) if state_file.exists() else {}
    digest = hashlib.sha256(params_file.read_bytes()).hexdigest()
    report = {'available': True, 'source': str(root), 'source_hash': digest,
              'source_applied_revision': state.get('applied_revision', raw.get('revision')),
              'unapplied_source_revision': raw.get('revision') if state.get('applied_revision', raw.get('revision')) != raw.get('revision') else None,
              'target_exists': manager.config_file.exists()}
    return report, document
