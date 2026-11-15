#!/usr/bin/env python3
"""Transistor count and total drawn width (area measure before layout, R-30) of dff, cla4, cla4_reg from 02_spice/lib.
Run from the project root: python3 02_spice/cla/area.py   -> logs/m2/area.log"""
import os, sys
sys.path.insert(0, "03_magic")
import make_ref as mr
LIBS = sys.argv[1:] or ["02_spice/lib/dff.sp", "02_spice/lib/cla.sp"]     # give the vlsz1 copies for sizing v1
subs = mr.read_lib(LIBS)
out = []
for cell in ("cla4", "cla4_reg", "dff"):
    devs = []; mr.flatten(subs, cell, {}, list(subs[cell]["pins"]), "", devs)
    n = [d for d in devs if d[5].upper() == "CMOSN"]; p = [d for d in devs if d[5].upper() == "CMOSP"]
    wn = sum(d[6] for d in n); wp = sum(d[6] for d in p); L = 0.09
    out.append(f"AREA {cell}: {len(devs)} transistors ({len(n)} nMOS, {len(p)} pMOS); total W = {wn + wp:g} lambda = {(wn + wp) * L:.2f} um "
               f"(nMOS {wn:g}, pMOS {wp:g} lambda); W x L = {sum(d[6] * L * d[7] * L for d in devs):.3f} um^2")
os.makedirs("logs/m2", exist_ok=True); open("logs/m2/area.log" if len(sys.argv) == 1 else "/tmp/area_other.log", "w").write("\n".join(out) + "\n"); print("\n".join(out))
