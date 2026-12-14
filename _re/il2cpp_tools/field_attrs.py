#!/usr/bin/env python3
"""Print field access/static/NotSerialized flags of a type, read from Il2CppType.attrs,
plus the field's custom attributes (e.g. [SerializeField]) from global-metadata.dat.

usage: field_attrs.py <evidence.json> <libil2cpp.so> <TypeName> [...]
The metadata path defaults to <apkroot>/assets/bin/Data/Managed/Metadata/global-metadata.dat
next to lib/arm64-v8a/libil2cpp.so, or IL2CPP_METADATA.
The Il2CppMetadataRegistration `types` array is located as a relocated pointer whose
preceding qword (typesCount) covers every field type index and whose target is a run of
relocated pointers.
"""
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from annotate import load  # noqa: E402
from disasm import Image  # noqa: E402

ACCESS = ['compilercontrolled', 'private', 'famandassem', 'internal', 'protected', 'famorassem', 'public']


def find_types(img, need):
    hits = []
    for a, v in img.rel.items():
        c = img.u64(a - 8)
        if c is None or not need <= c <= need * 2 or (a - 8) in img.rel:
            continue
        if all((v + 8 * k) in img.rel for k in (0, 1, c // 2, c - 1)):
            hits.append((v, c))
    if len(hits) != 1:
        sys.exit(f'types table not unique: {hits}')
    return hits[0]


def read_compressed(m, p):
    b = m[p]
    if b < 0x80:
        return b, p + 1
    if b < 0xc0:
        return ((b & 0x3f) << 8) | m[p + 1], p + 2
    if b < 0xe0:
        return ((b & 0x1f) << 24) | (m[p + 1] << 16) | (m[p + 2] << 8) | m[p + 3], p + 4
    return struct.unpack_from('<I', m, p + 1)[0], p + 5


def field_attributes(meta_path, r):
    """{field index: [attribute type names]} from attributeData/attributeDataRange (metadata v29+)."""
    m = open(meta_path, 'rb').read()
    h = struct.unpack_from('<2I62i', m, 0)
    sec = lambda i: (h[2 + 2 * i], h[3 + 2 * i])  # noqa: E731
    fo, fs = sec(11)
    tokens = [t for _, _, t in struct.iter_unpack('<iiI', m[fo:fo + fs])]
    ro, rs = sec(25)
    ado, _ = sec(24)
    ranges = list(struct.iter_unpack('<II', m[ro:ro + rs]))
    images = list(struct.iter_unpack('<10i', m[sec(20)[0]:sum(sec(20))]))
    owner_image = {}
    for ii, img in enumerate(r['images']):
        for t in range(img['type_start'], img['type_start'] + img['type_count']):
            owner_image[t] = ii
    methods, types = r['methods'], r['types']
    by_image = {}
    for ii, im in enumerate(images):
        start, cnt = im[8], im[9]
        by_image[ii] = {ranges[k][0]: (ranges[k][1], ranges[k + 1][1] if k + 1 < len(ranges) else None)
                        for k in range(start, start + cnt)}
    out = {}
    for i, f in enumerate(r['fields']):
        rng = by_image.get(owner_image.get(f['declaring_type']), {}).get(tokens[i])
        if rng is None:
            continue
        n, p = read_compressed(m, ado + rng[0])
        out[i] = [types[methods[struct.unpack_from('<I', m, p + 4 * j)[0]]['declaring_type']]['name'] for j in range(n)]
    return out


def main():
    r = load(sys.argv[1])
    img = Image(sys.argv[2])
    ft = r['field_types']
    base, count = find_types(img, max(x['type'] for x in ft) + 1)
    meta = os.environ.get('IL2CPP_METADATA') or os.path.join(
        os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(sys.argv[2])))),
        'assets/bin/Data/Managed/Metadata/global-metadata.dat')
    attrs_by_field = field_attributes(meta, r)
    print(f'# types table {base:#x} count {count}')
    for name in sys.argv[3:]:
        owners = [i for i, t in enumerate(r['types']) if t['name'] == name or f"{t['namespace']}.{t['name']}" == name]
        for ti in owners:
            print(f'class {r["types"][ti]["namespace"]}.{name}')
            for i, f in enumerate(r['fields']):
                if f['declaring_type'] != ti:
                    continue
                p = img.rel[base + 8 * ft[i]['type']]
                attrs = img.u64(p + 8) & 0xffff
                flags = [ACCESS[attrs & 7]]
                flags += [n for bit, n in ((0x10, 'static'), (0x20, 'readonly'), (0x40, 'const'), (0x80, 'NonSerialized')) if attrs & bit]
                ca = ''.join(f'[{a.removesuffix("Attribute")}]' for a in attrs_by_field.get(i, []))
                print(f'    {ca}{" " if ca else ""}{" ".join(flags):24s} {ft[i]["name"]} {f["name"]};')


if __name__ == '__main__':
    main()
