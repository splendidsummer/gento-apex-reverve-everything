"""Import applied legacy Tool inputs once; leave pending Core edits archived."""
import copy
import hashlib
from pathlib import Path
import yaml
from tool_config_contract import validate


def prepare_import(manager, legacy_root):
    if manager.config_file.exists():
        return {'imported': False, 'message': 'Existing independent Tool configuration preserved'}, None
    root = Path(legacy_root)
    sources = [root, *sorted((root/'migrations/core-config-v2').glob('*'), reverse=True),
               *sorted((root/'migrations/core-config-v1').glob('*'), reverse=True)]
    document = copy.deepcopy(manager.factory)
    receipt = {'imported': False, 'source': 'factory', 'pending_core_config_imported': False}
    applied = None
    for source in sources:
        snapshot = source/'generated/current/runtime.env'
        if snapshot.exists():
            from tool_runtime import read_env
            env = read_env(snapshot)
            if 'APEX_TOOL_TYPE' not in env: continue
            applied = source
            receipt.update(source=str(snapshot), source_revision=env.get('APEX_CONFIG_REVISION'),
                           sha256=hashlib.sha256(snapshot.read_bytes()).hexdigest())
            document['tool_type'] = env['APEX_TOOL_TYPE']
            break
    from tool_runtime import SELECTION, CORE_ENV, read_env, read_selection
    selection = read_selection(SELECTION)
    kind = selection['tool_type']
    if kind != 'core' and (applied is None or document['tool_type'] != 'none'):
        document['tool_type'] = kind
    elif applied is None:
        # Old native deployments have no generated revision. This is only a
        # migration input, never a runtime fallback after initialization.
        env = read_env(CORE_ENV, optional=True)
        document['tool_type'] = env.get('APEX_TOOL_TYPE', 'none')
        if 'APEX_TOOL_TYPE' in env: receipt['source'] = str(CORE_ENV)
    document['transport'] = selection['transport']
    if document['tool_type'] in {'wuji', 'wujihand', 'wuji2', 'xhand', 'zy_rs485'}:
        document['transport'] = 'direct'
    if applied is not None and document['transport'] == 'bridge':
        dm = applied/'generated/current/dm_gripper.yaml'
        if dm.exists():
            raw = yaml.safe_load(dm.read_text())
            params = next(iter(raw.values()))['ros__parameters']
            document['profiles']['dm_bridge'].update(params)
    if applied is not None:
        candidate = applied/'config.yaml'
        if candidate.exists():
            raw = yaml.safe_load(candidate.read_text())
            if str(raw.get('revision')) != str(receipt.get('source_revision')):
                receipt['pending_core_config_archive'] = str(candidate)
    document = validate(document, manager.factory)
    return receipt, document
