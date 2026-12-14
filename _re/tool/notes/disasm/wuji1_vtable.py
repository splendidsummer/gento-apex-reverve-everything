#!/usr/bin/env python3
# usage: vtable.py BINARY VTABLE_VA [N]  -> resolve R_AARCH64_RELATIVE vtable slots to symbols
import subprocess, sys, re
b = sys.argv[1]; va = int(sys.argv[2], 16); n = int(sys.argv[3]) if len(sys.argv) > 3 else 8
rel = {}
for l in subprocess.run(['readelf', '-r', '-W', b], capture_output=True, text=True).stdout.splitlines():
    m = re.match(r'([0-9a-f]{16})\s+\S+\s+R_AARCH64_(RELATIVE|ABS64|GLOB_DAT)\s+(\S+)(?:\s+(.*))?', l)
    if m: rel[int(m.group(1), 16)] = (m.group(2), m.group(3), m.group(4))
syms = {}
for l in subprocess.run(['nm', '-C', b], capture_output=True, text=True).stdout.splitlines():
    p = l.split(' ', 2)
    if len(p) == 3 and p[0] and p[1] in 'TtWw' and not p[2].startswith('$'): syms.setdefault(int(p[0], 16), p[2][:160])
for i in range(n):
    a = va + 8 * i; r = rel.get(a)
    if not r: print(f'+{8*i:3d} -'); continue
    if r[0] == 'RELATIVE': t = int(r[1], 16); print(f'+{8*i:3d} 0x{t:x} {syms.get(t, "?")}')
    else: print(f'+{8*i:3d} {r[0]} {r[2]}')
