#!/usr/bin/env python3
"""Print raw default-value / field-RVA bytes of selected IL2CPP fields (metadata v24-v31).

usage: field_data.py <global-metadata.dat> <evidence.json> <declaring type full name> [max bytes]
IL2CPP_MATCH=<substring of the metadata path> selects the record when the bundle holds several.
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from annotate import load  # noqa: E402


def main():
    meta_path, evidence, want = sys.argv[1:4]
    limit = int(sys.argv[4]) if len(sys.argv) > 4 else 64
    meta = open(meta_path, 'rb').read()
    hdr = struct.unpack_from('<2I60i', meta, 0)
    # header pairs after sanity/version: stringLiteral, stringLiteralData, string, events,
    # properties, methods, parameterDefaultValues, fieldDefaultValues, fieldAndParameterDefaultValueData
    fdv_off, fdv_size = hdr[2 + 14], hdr[2 + 15]
    data_off = hdr[2 + 16]

    r = load(evidence)
    types, fields, ftypes = r['types'], r['fields'], r['field_types']

    def tname(t):
        parts = []
        while t is not None and t >= 0:
            parts.append(types[t]['name'])
            ns, t = types[t]['namespace'], types[t].get('declaring_type')
            if (t is None or t < 0) and ns:
                parts.append(ns)
        return '.'.join(reversed(parts))

    entries = sorted(struct.iter_unpack('<3i', meta[fdv_off:fdv_off + fdv_size]), key=lambda e: e[2])
    starts = [e[2] for e in entries]
    for n, (fi, _type, di) in enumerate(entries):
        if tname(fields[fi]['declaring_type']) != want:
            continue
        end = starts[n + 1] if n + 1 < len(starts) else di + limit
        blob = meta[data_off + di:data_off + min(end, di + limit)]
        print(f"field {fi} {fields[fi]['name']} : {ftypes[fi]['name']}  data[{di}] ({end - di} bytes)")
        print('   hex', blob.hex(' '))
        if len(blob) % 4 == 0:
            print('   i32', list(struct.unpack(f'<{len(blob) // 4}i', blob)))
        print('   asc', ''.join(chr(b) if 32 <= b < 127 else '.' for b in blob))


if __name__ == '__main__':
    main()
