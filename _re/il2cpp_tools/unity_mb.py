#!/usr/bin/env python3
"""List MonoBehaviours in a Unity bundle by script class; dump raw bytes of selected classes.

usage: unity_mb.py <data.unity3d> [--list] [ClassName ...]
"""
import sys
from collections import Counter

import UnityPy


def main():
    path = sys.argv[1]
    want = [a for a in sys.argv[2:] if not a.startswith('--')]
    env = UnityPy.load(path)
    scripts = {}
    for obj in env.objects:
        if obj.type.name == 'MonoScript':
            d = obj.read()
            scripts[(obj.assets_file.name, obj.path_id)] = (d.m_Namespace, d.m_ClassName)
    counts = Counter()
    for obj in env.objects:
        if obj.type.name != 'MonoBehaviour':
            continue
        raw = obj.get_raw_data()
        try:
            mb = obj.read(check_read=False)
            sp = mb.m_Script
            key = (sp.assets_file.name if hasattr(sp, 'assets_file') and sp.assets_file else obj.assets_file.name, sp.path_id)
            ns, cls = scripts.get(key) or next(((n, c) for (f, p), (n, c) in scripts.items() if p == sp.path_id), ('?', '?'))
            go = mb.m_GameObject.read().m_Name if mb.m_GameObject.path_id else ''
        except Exception as e:
            ns, cls, go = '?', f'?{e!r}'[:40], ''
        full = f'{ns}.{cls}' if ns else cls
        counts[full] += 1
        if cls in want or full in want:
            print(f'== {full} go={go!r} file={obj.assets_file.name} pid={obj.path_id} len={len(raw)}')
            print(raw.hex())
    if '--list' in sys.argv:
        for k, v in sorted(counts.items()):
            print(f'{v:4d} {k}')


if __name__ == '__main__':
    main()
