#!/usr/bin/env python3
"""Usage: pltmap.py BIN < objdump.s > annotated.s
Annotates `bl 0x... <$x+...>` PLT calls with the imported symbol (via .rela.plt order)."""
import re, subprocess, sys

binp = sys.argv[1]
sec = subprocess.run(["readelf", "-SW", binp], capture_output=True, text=True).stdout
plt = None
for l in sec.splitlines():
    m = re.search(r"\]\s+\.plt\s+\S+\s+([0-9a-f]+)", l)
    if m:
        plt = int(m.group(1), 16)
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
table = {plt + 32 + 16 * i: n for i, n in enumerate(dm)}
if len(sys.argv) > 2 and sys.argv[2] == "--dump":
    for a, n in sorted(table.items()):
        print(hex(a), n)
    sys.exit()
for line in sys.stdin:
    m = re.search(r"\b(?:bl|b)\s+0x([0-9a-f]+)", line)
    if m and int(m.group(1), 16) in table:
        line = line.rstrip("\n") + "    ; " + table[int(m.group(1), 16)][:160] + "\n"
    sys.stdout.write(line)
