#!/usr/bin/env python3
"""Disassemble IL2CPP methods by name and annotate calls and runtime-metadata references.

usage: disasm.py <evidence.json> <libil2cpp.so> <out dir> <Type::Method | range:0xSTART-0xEND> [...]
A method ends at the next method address in the code-pointer table. A range is written to
one file with a `<name>:` header at every method start.
`adrp`+`ldr` (via a relocated GOT entry) or `adrp`+`add` pairs that reach an IL2CPP
runtime-metadata slot are decoded from the slot's initial value
((usage << 29) | (index << 1) | 1): string literals, types, fields and methods.
IL2CPP_MATCH=<substring of the metadata path> selects the record when the bundle holds several.
"""
import bisect
import os
import re
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from annotate import build_map, load  # noqa: E402

USAGE = {1: 'type', 2: 'il2cpptype', 3: 'method', 4: 'field', 5: 'string', 6: 'methodref'}


class Image:
    def __init__(self, path):
        self.data = open(path, 'rb').read()
        ph = subprocess.run(['readelf', '-W', '-l', path], check=True, capture_output=True, text=True).stdout
        self.segs = []
        for line in ph.splitlines():
            p = line.split()
            if p and p[0] == 'LOAD':
                self.segs.append((int(p[2], 16), int(p[1], 16), int(p[4], 16)))
        rel = subprocess.run(['readelf', '-W', '-r', path], check=True, capture_output=True, text=True).stdout
        self.rel = {}
        for line in rel.splitlines():
            m = re.match(r'^([0-9a-f]+)\s+[0-9a-f]+\s+R_AARCH64_RELATIVE\s+([0-9a-f]+)', line)
            if m:
                self.rel[int(m.group(1), 16)] = int(m.group(2), 16)

    def u64(self, va):
        for v, off, size in self.segs:
            if v <= va < v + size - 7:
                return struct.unpack_from('<Q', self.data, off + va - v)[0]
        return None


class Metadata:
    def __init__(self, meta_path, r):
        meta = open(meta_path, 'rb').read()
        h = struct.unpack_from('<2I62i', meta, 0)
        fr_off, fr_size = h[2 + 44], h[3 + 44]
        self.field_refs = list(struct.iter_unpack('<2i', meta[fr_off:fr_off + fr_size]))
        self.r = r
        self.types = r['types']
        self.type_names = {}
        for key in ('field_types', 'return_types', 'parameter_types'):
            for row in r[key]:
                if row.get('name') is not None:
                    self.type_names.setdefault(row['type'], row['name'])
        self.fields_by_owner = {}
        for i, f in enumerate(r['fields']):
            self.fields_by_owner.setdefault(f['declaring_type'], []).append(i)
        self.owner_by_type_name = {}
        for t in range(len(self.types)):
            self.owner_by_type_name.setdefault(self.tname(t), t)

    def tname(self, t):
        parts = []
        while t is not None and t >= 0:
            parts.append(self.types[t]['name'])
            ns, t = self.types[t]['namespace'], self.types[t].get('declaring_type')
            if (t is None or t < 0) and ns:
                parts.append(ns)
        return '.'.join(reversed(parts))

    def describe(self, value):
        if value is None or not value & 1:
            return None
        usage, index = value >> 29, (value & 0x1fffffff) >> 1
        kind = USAGE.get(usage)
        if kind == 'string':
            return f'"{self.r["string_literals"][index]["value"]}"'
        if kind in ('type', 'il2cpptype'):
            return f'{kind} {self.type_names.get(index, index)}'
        if kind == 'method':
            m = self.r['methods'][index]
            return f'method {self.tname(m["declaring_type"])}::{m["name"]}'
        if kind == 'field' and index < len(self.field_refs):
            type_index, field_index = self.field_refs[index]
            owner = self.owner_by_type_name.get(self.type_names.get(type_index))
            if owner is not None and field_index < len(self.fields_by_owner.get(owner, [])):
                fi = self.fields_by_owner[owner][field_index]
                return f'field {self.tname(owner)}.{self.r["fields"][fi]["name"]}'
            return f'field ref {index} (type {self.type_names.get(type_index, type_index)}, #{field_index})'
        if kind:
            return f'{kind} {index}'
        return None


def main():
    evidence, binary, out_dir = sys.argv[1:4]
    r = load(evidence)
    names = build_map(r)
    meta_path = os.environ.get('IL2CPP_METADATA') or os.path.join(
        os.path.dirname(os.path.dirname(os.path.dirname(binary))),
        'assets/bin/Data/Managed/Metadata/global-metadata.dat')
    md = Metadata(meta_path, r)
    img = Image(binary)
    by_name = {}
    for addr, name in names.items():
        by_name.setdefault(name, []).append(addr)
    starts = sorted(names)
    call = re.compile(r'\b(bl|b)\s+0x([0-9a-f]+)')
    adrp = re.compile(r'adrp\s+(x\d+), 0x([0-9a-f]+)')
    ldr = re.compile(r'\bldr\s+(x\d+), \[(x\d+), #(\d+)\]')
    add = re.compile(r'\badd\s+(x\d+), (x\d+), #(\d+)$')
    os.makedirs(out_dir, exist_ok=True)

    def slot_note(slot):
        if slot is None:
            return None
        return md.describe(img.u64(slot))

    addr_line = re.compile(r'^\s*([0-9a-f]+):')

    def render(start, end):
        text = subprocess.run(
            ['llvm-objdump-14', '-d', '--no-show-raw-insn',
             f'--start-address={start:#x}', f'--stop-address={end:#x}', binary],
            check=True, capture_output=True, text=True).stdout
        lines, pages = [], {}
        for line in text.splitlines()[6:]:
            line = re.sub(r'\s*<[^>]*>', '', line).rstrip()
            if (a := addr_line.match(line)) and int(a.group(1), 16) in names and int(a.group(1), 16) != start:
                lines.append(f'\n{names[int(a.group(1), 16)]}:')
                pages = {}
            note = None
            if (m := adrp.search(line)):
                pages[m.group(1)] = int(m.group(2), 16)
            elif (m := ldr.search(line)) and m.group(2) in pages:
                got = pages.pop(m.group(2)) + int(m.group(3))
                note = slot_note(img.rel.get(got))
            elif (m := add.search(line)) and m.group(2) in pages:
                note = slot_note(pages.pop(m.group(2)) + int(m.group(3)))
            elif (m := call.search(line)) and int(m.group(2), 16) in names:
                note = names[int(m.group(2), 16)]
            lines.append(line + (f'    ; {note}' if note else ''))
        return lines

    for want in sys.argv[4:]:
        if want.startswith('range:'):
            start, end = (int(x, 16) for x in want[6:].split('-'))
            path = os.path.join(out_dir, f'range_{start:x}_{end:x}.s')
            lines = [f'; range {start:#x}-{end:#x}', f'{names.get(start, "?")}:'] + render(start, end)
            with open(path, 'w') as fh:
                fh.write('\n'.join(lines) + '\n')
            print(f'{path}: {len(lines)} lines')
            continue
        for n, addr in enumerate(sorted(by_name.get(want, []))):
            end = starts[bisect.bisect_right(starts, addr)]
            lines = [f'; {want} {addr:#x}-{end:#x}'] + render(addr, end)
            stem = f"{want.split('::')[0].split('.')[-1]}__{want.split('::')[1].strip('.')}"
            path = os.path.join(out_dir, stem + (f'_{n}' if n else '') + '.s')
            with open(path, 'w') as fh:
                fh.write('\n'.join(lines) + '\n')
            print(f'{path}: {len(lines)} lines')
        if want not in by_name:
            print(f'not found: {want}', file=sys.stderr)


if __name__ == '__main__':
    main()
