#!/usr/bin/env python3
"""Annotate llvm-objdump output with IL2CPP method names from a REA Evidence bundle.

usage: annotate.py <evidence.json> <in.s> [<in.s> ...]   (writes <in>.ann.s)
IL2CPP_MATCH=<substring of the metadata path> selects the record when the bundle holds several.
"""
import json
import os
import re
import sys


def load(path):
    match = os.environ.get('IL2CPP_MATCH', '')
    for rec in json.load(open(path))['records']:
        if rec['operation'] == 'inspect_il2cpp_metadata' and match in (rec['subject'].get('local_path') or ''):
            return rec['normalized_result']
    raise SystemExit(f'no inspect_il2cpp_metadata record matching {match!r}')


def build_map(r):
    types, methods, addrs = r['types'], r['methods'], r['method_addresses']

    def tname(t):
        parts = []
        while t is not None and t >= 0:
            parts.append(types[t]['name'])
            ns, t = types[t]['namespace'], types[t].get('declaring_type')
            if (t is None or t < 0) and ns:
                parts.append(ns)
        return '.'.join(reversed(parts))

    out = {}
    for i, a in enumerate(addrs):
        if a['state'] != 'code':
            continue
        name = f"{tname(methods[i]['declaring_type'])}::{methods[i]['name']}"
        out.setdefault(int(a['rva'], 16), name)
    return out


def main():
    m = build_map(load(sys.argv[1]))
    call = re.compile(r'\b(bl|b)\s+0x([0-9a-f]+)')
    for path in sys.argv[2:]:
        with open(path) as fh, open(path[:-2] + '.ann.s', 'w') as out:
            for line in fh:
                line = line.rstrip('\n')
                hit = call.search(line)
                if hit and int(hit.group(2), 16) in m:
                    line = re.sub(r'<[^>]*>', '', line).rstrip() + '    ; ' + m[int(hit.group(2), 16)]
                out.write(line + '\n')


if __name__ == '__main__':
    main()
