#!/usr/bin/env python3
"""Usage: annot.py BIN START STOP > out.s
objdump the range, annotate PLT calls (via .rela.plt order) and adrp+add / adrp+ldr string refs."""
import re, subprocess, sys

binp, start, stop = sys.argv[1], sys.argv[2], sys.argv[3]
sec = subprocess.run(["readelf", "-SW", binp], capture_output=True, text=True).stdout
sections, plt = [], None
for l in sec.splitlines():
    m = re.search(r"\]\s+(\S+)\s+\S+\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)", l)
    if m:
        name, addr, off, size = m.group(1), int(m.group(2), 16), int(m.group(3), 16), int(m.group(4), 16)
        sections.append((name, addr, off, size))
        if name == ".plt":
            plt = addr
data = open(binp, "rb").read()
rel = subprocess.run(["readelf", "-rW", binp], capture_output=True, text=True).stdout
names, inplt = [], False
for l in rel.splitlines():
    if ".rela.plt" in l:
        inplt = True
        continue
    if inplt:
        if l.startswith("Relocation section"):
            break
        p = l.split()
        if len(p) >= 5 and re.match(r"[0-9a-f]{8,}", p[0]):
            names.append(p[4])
dm = subprocess.run(["c++filt"], input="\n".join(names), capture_output=True, text=True).stdout.splitlines()
table = {plt + 32 + 16 * i: n for i, n in enumerate(dm)} if plt else {}


def cstr(addr):
    for name, a, off, size in sections:
        if name in (".rodata", ".data.rel.ro", ".data") and a <= addr < a + size:
            o = off + addr - a
            e = data.find(b"\0", o, o + 200)
            s = data[o:e if e >= 0 else o + 200]
            if len(s) >= 2 and all(32 <= c < 127 or c in (9, 10) for c in s):
                return name, s.decode()
            return name, None
    return None, None


dis = subprocess.run(["llvm-objdump-14", "-d", "--no-show-raw-insn", "-C",
                      "--start-address=" + start, "--stop-address=" + stop, binp],
                     capture_output=True, text=True).stdout
pages = {}
for line in dis.splitlines():
    note = ""
    m = re.search(r"\badrp\s+(x\d+), 0x([0-9a-f]+)", line)
    if m:
        pages[m.group(1)] = int(m.group(2), 16)
    m = re.search(r"\badd\s+(x\d+), (x\d+), #(\d+)$", line.strip())
    if m and m.group(2) in pages:
        a = pages[m.group(2)] + int(m.group(3))
        sname, s = cstr(a)
        note = f'    ; {hex(a)} "{s}"' if s else (f"    ; {hex(a)} {sname}" if sname else "")
    m2 = re.search(r"\b(?:bl|b)\s+0x([0-9a-f]+)", line)
    if m2 and int(m2.group(1), 16) in table:
        note = "    ; " + table[int(m2.group(1), 16)][:180]
    print(line + note)
