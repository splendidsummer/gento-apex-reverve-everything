#!/usr/bin/env python3
# usage: resolve_fnptr.py BINARY ANNOTATED.s -> append symbol names for adrp+add pairs that point into .text
import sys, re, subprocess
b, f = sys.argv[1], sys.argv[2]
syms = {}
for l in subprocess.run(['nm', '-C', b], capture_output=True, text=True).stdout.splitlines():
    p = l.split(' ', 2)
    if len(p) == 3 and p[0] and p[1] in 'TtWw' and not p[2].startswith('$'):
        s = re.sub(r'::\{lambda\(int\)#1\}::operator\(\)\(int\) const::\{lambda\(wujihandcpp::protocol::Handler::Buffer8, bool\)#1\}::_FUN.*', ' [cb]', p[2])
        s = re.sub(r'\(wujihandcpp::device::Latch&.*', '', s)
        syms.setdefault(int(p[0], 16), s[:170])
reg = {}
for l in open(f):
    l = l.rstrip('\n'); note = ''
    m = re.search(r'adrp\s+(x\d+), 0x([0-9a-f]+)', l)
    if m: reg[m.group(1)] = int(m.group(2), 16)
    m = re.search(r'add\s+(x\d+), (x\d+), #(\d+)', l)
    if m and m.group(2) in reg:
        va = reg[m.group(2)] + int(m.group(3))
        if va in syms: note = '  ;; -> ' + syms[va]
    print(l + note)
