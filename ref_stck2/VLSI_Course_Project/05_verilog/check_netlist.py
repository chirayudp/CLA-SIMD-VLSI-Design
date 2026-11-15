#!/usr/bin/env python3
"""Compares rtl/cla4.v with the transistor netlist 02_spice/lib/cla.sp, block by block.
The port order of every gate cell and block must agree. For pg, pg0, carry4, sum and cla4 every instance must have the same name, the same cell
and the same nets in the same pin order (vdd dropped, a[0] written a0, inv parameters dropped).
Usage: python3 check_netlist.py [cla.sp] [cla4.v]   Exit code 0 = MATCH.
--neg swaps two nets of one Verilog instance in memory (negative test: must give MISMATCH)."""
import os, re, sys
here = os.path.dirname(os.path.abspath(__file__))
args = [x for x in sys.argv[1:] if x != "--neg"]
neg = "--neg" in sys.argv
sp = args[0] if len(args) > 0 else os.path.join(here, "..", "02_spice", "lib", "cla.sp")
vf = args[1] if len(args) > 1 else os.path.join(here, "rtl", "cla4.v")
BLOCKS = ["pg", "pg0", "carry4", "sum", "cla4"]
CELLS = ["nand2", "nor2", "aoi21", "oai21", "aoi22", "maj"]   # pin order only (inv is in dff.sp: a y)

def read_spice(path):
    out, cur = {}, None
    for line in open(path):
        w = line.split()
        if not w:
            continue
        if w[0].lower() == ".subckt":
            cur = w[1]; out[cur] = {"ports": [x for x in w[2:] if x != "vdd"], "inst": {}}
        elif w[0].lower() == ".ends":
            cur = None
        elif cur and w[0][0] in "xX":
            w = [x for x in w if "=" not in x]
            out[cur]["inst"][w[0]] = (w[-1], [x for x in w[1:-1] if x != "vdd"])
    return out

def read_verilog(path):
    txt = re.sub(r"//[^\n]*", "", open(path).read())
    out = {}
    for name, ports, body in re.findall(r"\bmodule\s+(\w+)\s*\((.*?)\)\s*;(.*?)\bendmodule", txt, re.S):
        plist = []
        for p in ports.split(","):
            m = re.match(r"\s*(?:input|output)\s+wire\s*(\[(\d+):(\d+)\])?\s*(\w+)\s*$", p)
            if m.group(1):
                hi, lo = int(m.group(2)), int(m.group(3))
                plist += ["%s%d" % (m.group(4), i) for i in range(lo, hi + 1)]
            else:
                plist.append(m.group(4))
        inst = {}
        for cell, iname, nets in re.findall(r"\b(\w+)\s+(X\w+)\s*\((.*?)\)\s*;", body, re.S):
            inst[iname] = (cell, [re.sub(r"\[(\d+)\]", r"\1", n.strip()) for n in nets.split(",")])
        out[name] = {"ports": plist, "inst": inst}
    return out

S, V = read_spice(sp), read_verilog(vf)
if neg:
    c, n = V["carry4"]["inst"]["Xa3"]; n[0], n[2] = n[2], n[0]
bad = 0; total = 0
for b in BLOCKS + CELLS:
    if b not in S or b not in V:
        print("MISSING block %s" % b); bad += 1; continue
    if S[b]["ports"] != V[b]["ports"]:
        print("PORTS differ in %s: spice %s verilog %s" % (b, S[b]["ports"], V[b]["ports"])); bad += 1
    for i in sorted(set(S[b]["inst"]) | set(V[b]["inst"])):
        total += 1
        if S[b]["inst"].get(i) != V[b]["inst"].get(i):
            print("DIFF %s.%s: spice %s verilog %s" % (b, i, S[b]["inst"].get(i), V[b]["inst"].get(i))); bad += 1
    print("block %-6s instances=%d" % (b, len(S[b]["inst"])))
print("RESULT check_netlist: instances compared=%d differences=%d %s" % (total, bad, "MATCH" if bad == 0 else "MISMATCH"))
sys.exit(0 if bad == 0 else 1)
