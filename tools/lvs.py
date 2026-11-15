#!/usr/bin/env python3
"""Layout-vs-schematic with netgen.

    python3 tools/lvs.py <layout_lvs.spice> <schematic.sp> <subckt_name> [<schematic_subckt_name>]

The schematic file must define the subckt with real units (W in m) and model names CMOSN/CMOSP.
Prints MATCH / MISMATCH and writes <layout>_lvs_report.txt. Exit 0 on unique match.
"""
import os, subprocess, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
lay, sch, cell = sys.argv[1], sys.argv[2], sys.argv[3]
sch_cell = sys.argv[4] if len(sys.argv) > 4 else cell
rep = os.path.splitext(lay)[0] + "_lvs_report.txt"
setup = os.path.join(ROOT, "tools", "netgen_setup.tcl")
cmd = ["netgen-lvs", "-batch", "lvs", f"{lay} {cell}", f"{sch} {sch_cell}", setup, rep]
r = subprocess.run(cmd, capture_output=True, text=True, timeout=600)
txt = open(rep).read() if os.path.exists(rep) else ""
out = r.stdout + r.stderr
ok = ("Circuits match uniquely" in txt or "Circuits match uniquely" in out) and "Property errors were found" not in txt
# netgen still says "match uniquely" when two top-level pins are swapped; it only marks them
# "**Mismatch**" in the pin table (found in P3). A pin mismatch is a failure.
pin_bad = "**Mismatch**" in txt or "**Mismatch**" in out
ok = ok and not pin_bad
print("LVS:", "MATCH" if ok else ("MISMATCH (pins)" if pin_bad else "MISMATCH"), "| report:", os.path.relpath(rep, ROOT))
if not ok:
    print("\n".join(l for l in (out + txt).splitlines() if any(k in l for k in ("mismatch", "Mismatch", "differ", "Error", "error", "Netlists do not match", "Property")))[:3000])
sys.exit(0 if ok else 1)
