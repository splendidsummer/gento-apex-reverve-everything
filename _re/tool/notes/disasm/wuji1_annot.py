#!/usr/bin/env python3
# usage: wuji1_annot.py BINARY START STOP > out.s
# llvm-objdump range, annotated with adrp+add string xrefs and adrp+ldr literal values.
import re
import struct
import subprocess
import sys

b, s, e = sys.argv[1], sys.argv[2], sys.argv[3]
data = open(b, 'rb').read()
secs = []
for l in subprocess.run(['readelf', '-S', '-W', b], capture_output=True, text=True).stdout.splitlines():
    m = re.match(r'\s*\[\s*\d+\]\s+(\S+)\s+\S+\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)', l)
    if m:
        secs.append((m.group(1), int(m.group(2), 16), int(m.group(3), 16), int(m.group(4), 16)))


def rd(va, n):
    for nm, a, o, sz in secs:
        if a and a <= va < a + sz and nm != '.bss':
            return data[o + va - a:o + va - a + n]
    return None


def cstr(va):
    d = rd(va, 200)
    if not d:
        return None
    z = d.split(b'\0')[0]
    if len(z) >= 2 and all(32 <= c < 127 for c in z):
        return z.decode()
    return None


out = subprocess.run(['llvm-objdump-14', '-d', '--no-show-raw-insn', '-C',
                      '--start-address=' + s, '--stop-address=' + e, b],
                     capture_output=True, text=True).stdout
regs = {}
for l in out.splitlines():
    note = ''
    m = re.search(r'adrp\s+(x\d+), 0x([0-9a-f]+)', l)
    if m:
        regs[m.group(1)] = int(m.group(2), 16)
    m = re.search(r'add\s+(x\d+), (x\d+), #(0x[0-9a-f]+|\d+)\s*$', l)
    if m and m.group(2) in regs:
        va = regs[m.group(2)] + int(m.group(3), 0)
        regs[m.group(1)] = va
        st = cstr(va)
        note = f'  ; 0x{va:x}' + (f' "{st}"' if st else '')
    m = re.search(r'ldr\s+([xdsq]\d+), \[(x\d+), #(0x[0-9a-f]+|\d+)\]', l)
    if m and m.group(2) in regs and regs[m.group(2)] >= 0x80000:
        va = regs[m.group(2)] + int(m.group(3), 0)
        d = rd(va, 8)
        if d and len(d) == 8:
            note = (f'  ; [0x{va:x}] q=0x{struct.unpack("<Q", d)[0]:x} '
                    f'd={struct.unpack("<d", d)[0]:.6g} f={struct.unpack("<f", d[:4])[0]:.6g}')
    print(l + note)
