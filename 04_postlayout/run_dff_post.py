#!/usr/bin/env python3
"""Post-layout DFF characterisation: tcq, setup and hold of the extracted flip-flop (04_postlayout/dff_pex.sp), with the
same decks, load, criterion (tcq 10 % above its settled value) and bisection as M1 (02_spice/dff/run_dff.py, D-6).
    python3 04_postlayout/run_dff_post.py        -> logs/m4/dffpost_*.log
"""
import os, re, sys
sys.path.insert(0, "02_spice/flipflop")
import run_dff as rd

T = "/tmp/dffpost_decks"; os.makedirs(T, exist_ok=True)
for deck in ("dff_setup.sp", "dff_hold.sp"):
    s = open(f"02_spice/flipflop/{deck}").read()
    s = s.replace(".include 02_spice/lib/dff.sp", ".include 02_spice/lib/dff.sp\n.include 04_postlayout/dff_pex.sp")
    s, n = re.subn(r"(?m)^Xdut d clk q vdd dff wo=\{wo\}$", "Xdut d clk q vdd 0 dff_pex", s); assert n == 1
    open(f"{T}/{deck}", "w").write("* POST-LAYOUT copy written by 04_postlayout/run_dff_post.py\n" + s)
rd.D = T; rd.LOG = "logs/m4"
r = rd.char(1, 1, "dffpost_")
line = (f"POST-LAYOUT DFF (extracted, final sizing): tcq {r['tcq_r']:.1f} ps (Q rising) / {r['tcq_f']:.1f} ps (Q falling); "
        f"setup {r['tsu_r']:.2f} ps (D rising) / {r['tsu_f']:.2f} ps (D falling); hold {r['th_r']:.2f} ps (1 captured) / {r['th_f']:.2f} ps (0 captured)")
print(line); open("logs/m4/dffpost_summary.log", "w").write(line + "\n")
