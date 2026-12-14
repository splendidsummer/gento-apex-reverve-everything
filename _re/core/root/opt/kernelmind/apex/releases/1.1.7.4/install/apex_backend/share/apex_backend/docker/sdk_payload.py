#!/usr/bin/env python3
"""Verify release-owned SDK bytes without connecting to a controller."""
import ctypes
import hashlib
import json
from pathlib import Path
import sys

SDK_VERSION = '4.7.1'
SDK_ABI = '4.7'
LIBRARY = 'lib/libGentoSDK.so'


def verify(root, load=False):
    root = Path(root)
    manifest = json.loads((root/'sdk-manifest.json').read_text())
    expected = {'version': SDK_VERSION, 'abi': SDK_ABI, 'owner': 'core',
                'collision_models': 'unverified_not_shipped', 'library': LIBRARY}
    if any(manifest.get(k) != v for k,v in expected.items()):
        raise ValueError('Core SDK manifest version/ABI/ownership/resource contract mismatch')
    files = {str(p.relative_to(root)) for p in root.rglob('*') if p.is_file() or p.is_symlink()}
    if files != {LIBRARY, 'sdk-manifest.json'}:
        raise ValueError('Unexpected Core SDK resource; unverified collision models must not be shipped')
    library = root/LIBRARY
    if library.is_symlink() or not library.is_file():
        raise ValueError('Core SDK library must be a release-owned regular file')
    if hashlib.sha256(library.read_bytes()).hexdigest() != manifest.get('sha256'):
        raise ValueError('Core SDK library checksum mismatch')
    if load:
        sdk = ctypes.CDLL(str(library.resolve()))
        version = sdk.FX_L1_System_GetSDKVersion
        version.argtypes, version.restype = [], ctypes.c_int
        if version() != 0x40701:
            raise ValueError('Core SDK actual version mismatch')
        for symbol in ('FX_L1_System_Link','FX_L1_Runtime_SetJointPosCmd',
                       'FX_L1_Config_SetInterferenceEnable','FX_L1_Config_SetInterferenceDisable'):
            getattr(sdk,symbol)
    return manifest


def sdk_path(name):
    """SDK-specific paths only; ordinary SDK dependencies remain in Runtime."""
    name = name.lower().lstrip('./')
    return ('gentosdk' in name or 'gento-sdk' in name)


if __name__ == '__main__':
    try:
        print(json.dumps(verify(sys.argv[1], load=True),sort_keys=True))
    except (OSError,ValueError,AttributeError,KeyError) as exc:
        sys.exit('ERROR: Core SDK rejected: '+str(exc))
