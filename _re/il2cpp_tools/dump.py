#!/usr/bin/env python3
"""Render a REA inspect_il2cpp_metadata Evidence bundle as a C#-like dump.

usage: dump.py <evidence.json> <out.cs> [image name ...]
IL2CPP_MATCH=<substring of the metadata path> selects the record when the bundle holds several.
"""
import json
import os
import sys
from collections import defaultdict


def load(path):
    match = os.environ.get('IL2CPP_MATCH', '')
    for rec in json.load(open(path))['records']:
        if rec['operation'] == 'inspect_il2cpp_metadata' and match in (rec['subject'].get('local_path') or ''):
            return rec['normalized_result']
    raise SystemExit(f'no inspect_il2cpp_metadata record matching {match!r} in {path}')


def main():
    src, out = sys.argv[1], sys.argv[2]
    images = set(sys.argv[3:]) or {'Assembly-CSharp.dll'}
    r = load(src)
    types, methods, fields = r['types'], r['methods'], r['fields']
    params, addrs = r['parameters'], r['method_addresses']
    rtypes, ftypes, ptypes = r['return_types'], r['field_types'], r['parameter_types']

    fields_by_type = defaultdict(list)
    for i, f in enumerate(fields):
        fields_by_type[f['declaring_type']].append(i)
    params_by_method = defaultdict(list)
    for i, p in enumerate(params):
        params_by_method[p['method']].append(i)

    def full_name(t):
        parts = []
        while t is not None and t >= 0:
            parts.append(types[t]['name'])
            ns = types[t]['namespace']
            t = types[t].get('declaring_type')
            if t is None or t < 0:
                if ns:
                    parts.append(ns)
                break
        return '.'.join(reversed(parts))

    with open(out, 'w') as fh:
        for idx, img in enumerate(r['images']):
            if img['name'] not in images:
                continue
            fh.write(f"// ===== image {idx}: {img['name']} =====\n")
            for t in range(img['type_start'], img['type_start'] + img['type_count']):
                ty = types[t]
                fh.write(f"\n// type {t}\nclass {full_name(t)}\n{{\n")
                for fi in fields_by_type.get(t, []):
                    fh.write(f"    {ftypes[fi]['name']} {fields[fi]['name']};  // field {fi}\n")
                for m in range(ty['method_start'], ty['method_start'] + ty['method_count']) if ty['method_start'] >= 0 else []:
                    ps = ', '.join(f"{ptypes[p]['name']} {params[p]['name']}" for p in params_by_method.get(m, []))
                    a = addrs[m]
                    loc = a['rva'] if a['state'] == 'code' else a['state']
                    fh.write(f"    {rtypes[m]['name']} {methods[m]['name']}({ps});  // {loc} m{m}\n")
                fh.write("}\n")


if __name__ == '__main__':
    main()
