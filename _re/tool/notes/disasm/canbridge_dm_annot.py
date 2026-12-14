#!/usr/bin/env python3
"""Annotate llvm-objdump aarch64 output: PLT names, adrp+add strings, GOT symbols, literal loads.
usage: canbridge_dm_annot.py BINARY START END (hex)  |  canbridge_dm_annot.py BINARY FUNC_SUBSTRING
"""
import re, subprocess, sys, struct

binp = sys.argv[1]
data = open(binp, 'rb').read()

def run(*a):
    return subprocess.run(a, capture_output=True, text=True).stdout

secs = []
for l in run('readelf', '-S', '-W', binp).splitlines():
    m = re.match(r'\s*\[\s*\d+\]\s+(\S+)\s+\S+\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)', l)
    if m:
        secs.append((m.group(1), int(m.group(2), 16), int(m.group(3), 16), int(m.group(4), 16)))

def off(va):
    for n, a, o, s in secs:
        if a <= va < a + s and n not in ('.bss', '.tbss'):
            return o + va - a
    return None

def secname(va):
    for n, a, o, s in secs:
        if a <= va < a + s:
            return n
    return None

plt = [s for s in secs if s[0] == '.plt'][0]
pltmap, relocs, cur, i = {}, {}, None, 0
for l in run('readelf', '-r', '-W', binp).splitlines():
    if "'.rela.plt'" in l:
        cur = 'plt'; i = 0; continue
    if "'.rela.dyn'" in l:
        cur = 'dyn'; continue
    m = re.match(r'([0-9a-f]{8,})\s+[0-9a-f]+\s+(\S+)\s+([0-9a-f]+)?\s*(.*)', l)
    if not m:
        continue
    addr, sym = int(m.group(1), 16), m.group(4).strip()
    if cur == 'plt':
        pltmap[plt[1] + 0x20 + 16 * i] = sym
        i += 1
    relocs[addr] = (m.group(2), sym)

def cstr(va):
    o = off(va)
    if o is None:
        return None
    e = data.find(b'\0', o, o + 300)
    s = data[o:(e if e >= 0 else o + 300)]
    try:
        t = s.decode()
    except Exception:
        return None
    if t and all(32 <= ord(c) < 127 or c in '\n\t' for c in t):
        return t
    return None

_dm = {}
def demangle(s):
    s = s.split('@')[0].split(' + ')[0]
    if s not in _dm:
        _dm[s] = run('c++filt', s).strip()
    return _dm[s]

if len(sys.argv) == 3:
    for l in run('nm', '-C', '-S', '--defined-only', binp).splitlines():
        p = l.split(None, 3)
        if len(p) == 4 and sys.argv[2] in p[3] and p[2] in 'tTwW':
            start = int(p[0], 16); end = start + int(p[1], 16); print('#', p[3]); break
else:
    start, end = int(sys.argv[2], 16), int(sys.argv[3], 16)

out = run('llvm-objdump-14', '-d', '--no-show-raw-insn', '-C', '--start-address=%#x' % start,
          '--stop-address=%#x' % end, binp)
adrp = {}
for l in out.splitlines():
    m = re.match(r'\s*([0-9a-f]+):\s+(\S+)\s*(.*)', l)
    if not m:
        print(l); continue
    a, op, args = m.groups()
    note = ''
    if op == 'adrp':
        mm = re.match(r'(x\d+), 0x([0-9a-f]+)', args)
        if mm:
            adrp[mm.group(1)] = int(mm.group(2), 16)
        args = re.sub(r' <.*>', '', args)
    elif op == 'add':
        mm = re.match(r'(x\d+), (x\d+), #(\d+)$', args)
        if mm and mm.group(2) in adrp:
            va = adrp[mm.group(2)] + int(mm.group(3))
            s = cstr(va)
            note = '%#x %s' % (va, ('"%s"' % s.replace('\n', '\\n')) if s else secname(va))
    elif op.startswith('ldr') or op.startswith('ldp'):
        mm = re.match(r'([xwdsq]\d+), \[(x\d+), #(\d+)\]$', args)
        if mm and mm.group(2) in adrp:
            va = adrp[mm.group(2)] + int(mm.group(3))
            o = off(va); r = mm.group(1)[0]
            if va in relocs:
                note = 'GOT %#x -> %s' % (va, demangle(relocs[va][1]) or relocs[va][0])
            elif o is not None and r == 'd':
                note = '%#x double %r' % (va, struct.unpack('<d', data[o:o+8])[0])
            elif o is not None and r == 's':
                note = '%#x float %r' % (va, struct.unpack('<f', data[o:o+4])[0])
            elif o is not None and r == 'q':
                q = data[o:o+16]
                note = '%#x q %s (d %r %r) (f %s)' % (va, q.hex(), *struct.unpack('<2d', q),
                                                     ' '.join('%g' % f for f in struct.unpack('<4f', q)))
            elif o is not None and r == 'x':
                note = '%#x x=%#x' % (va, struct.unpack('<Q', data[o:o+8])[0])
            elif o is not None and r == 'w':
                note = '%#x w=%#x' % (va, struct.unpack('<I', data[o:o+4])[0])
    elif op in ('bl', 'b') or op.startswith('b.'):
        mm = re.match(r'0x([0-9a-f]+)', args)
        if mm and int(mm.group(1), 16) in pltmap:
            args = '%#x <%s@plt>' % (int(mm.group(1), 16), demangle(pltmap[int(mm.group(1), 16)])[:220])
    if op != 'adrp' and not op.startswith(('st', 'cmp', 'cmn', 'tst', 'cb', 'tb', 'b', 'ret', 'fcmp', 'ccmp', 'prfm')):
        mm = re.match(r'[xw](\d+)\b', args)
        if mm:
            adrp.pop('x' + mm.group(1), None)
    if op in ('bl', 'blr'):
        for k in list(adrp):
            if int(k[1:]) < 19:
                adrp.pop(k)
    print('%8s:\t%-6s %s%s' % (a, op, args, ('\t// ' + note) if note else ''))
