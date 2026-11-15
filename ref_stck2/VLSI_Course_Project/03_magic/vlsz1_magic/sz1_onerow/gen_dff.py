#!/usr/bin/env python3
"""DFF layout (D-1 to D-4, 20 transistors) from the verified leaf cells, STATE.md D-M4-2.

    python3 03_magic/gen_dff.py         (from the project root, after gen_cells.py)

Ten leaf cells abut in one row (shared rails and wells). Every signal pin of a leaf is a metal2 pad;
the parent draws one vertical metal2 stub per pin up to a horizontal metal3 track (one track per
net, packed by x interval) and a via2 (m3contact) at the crossing. Writes 03_magic/scripts/dff.tcl
and 03_magic/cells/dff.mag.
"""
import os, subprocess

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TECH = os.path.join(ROOT, "01_tech", "SCN6M_DEEP.09.tech27")
CELLS = os.path.join(ROOT, "03_magic", "cells")

# pad lower-left x and y (5 x 5) of each pin, as drawn by gen_cells.py
PADS = {"inv": {"a": (12, 30), "y": (20, 20)},
        "tg": {"cn": (2, 21), "a": (13, 9), "b": (28, 9), "cp": (38, 36)}}
WIDTH = {"inv": 30, "tg": 48}

# instance, leaf cell, pin -> net (dff.sp: Xck1 .. Xt4)
ROW = [("xck1", "inv_10_20", {"a": "clk", "y": "cb"}),
       ("xck2", "inv_10_20", {"a": "cb", "y": "ci"}),
       ("xt1", "tg_10_20", {"a": "d", "b": "m1", "cn": "cb", "cp": "ci"}),
       ("xi1", "inv_10_20", {"a": "m1", "y": "m2"}),
       ("xi2", "inv_5_10", {"a": "m2", "y": "m1f"}),
       ("xt2", "tg_5_10", {"a": "m1f", "b": "m1", "cn": "ci", "cp": "cb"}),
       ("xt3", "tg_10_20", {"a": "m2", "b": "s1", "cn": "ci", "cp": "cb"}),
       ("xi3", "inv_10_20", {"a": "s1", "y": "q"}),
       ("xi4", "inv_5_10", {"a": "q", "y": "s1f"}),
       ("xt4", "tg_5_10", {"a": "s1f", "b": "s1", "cn": "cb", "cp": "ci"})]
PORTS = ["d", "clk", "q"]          # single-pin ports get a label only (q also has a track)
T0, TP = 50, 9                     # first metal3 track (bottom edge) and track pitch


def main():
    L = [f"tech load {TECH}", "snap lambda", "load dff -force", "edit"]
    pins, x = {}, 0
    for inst, cell, conn in ROW:
        L += [f"box {x} 0 {x} 0", f"getcell {cell} child 0 0", f"identify {inst}", "select clear"]
        kind = cell.split("_")[0]
        for pin, net in conn.items():
            px, py = PADS[kind][pin]
            pins.setdefault(net, []).append((x + px, py))
        x += WIDTH[kind]
    width = x
    rects, labels = [], []
    # one track per multi-pin net, greedy packing of x intervals
    tracks = []                     # list of lists of (x1, x2)
    ty = {}
    for net in sorted((n for n in pins if len(pins[n]) > 1), key=lambda n: min(p[0] for p in pins[n])):
        x1 = min(p[0] for p in pins[net]); x2 = max(p[0] for p in pins[net]) + 5
        for k, used in enumerate(tracks):
            if all(x2 + 4 <= a or x1 >= b + 4 for a, b in used):
                used.append((x1, x2)); ty[net] = T0 + TP * k; break
        else:
            tracks.append([(x1, x2)]); ty[net] = T0 + TP * (len(tracks) - 1)
        t = ty[net]
        rects.append(("metal3", x1, t, x2, t + 3))
        for (px, py) in pins[net]:
            rects.append(("metal2", px + 1, py, px + 4, t + 4))
            rects.append(("m3contact", px, t - 1, px + 5, t + 4))
    rects += [("metal1", 0, 0, width, 6), ("metal1", 0, 70, width, 76)]
    for net in PORTS:
        px, py = pins[net][0]
        rects.append(("metal2", px + 1, py, px + 4, py + 5))
        labels.append((net, "metal2", px + 2, py + 2))
    labels += [("vdd", "metal1", width // 2, 73), ("gnd", "metal1", width // 2, 3)]
    for (layer, a, b, c, d) in rects:
        L += [f"box {a} {b} {c} {d}", f"paint {layer}"]
    for k, (text, layer, a, b) in enumerate(labels):
        L += [f"box {a} {b} {a} {b}", f"label {text} c {layer}", f"port make {k + 1}"]
    L += ["select top cell", "save dff", "quit -noprompt"]
    mag = os.path.join(CELLS, "dff.mag")
    if os.path.exists(mag): os.remove(mag)
    p = os.path.join(ROOT, "03_magic", "scripts", "dff.tcl")
    open(p, "w").write("\n".join(L) + "\n")
    r = subprocess.run(["magic", "-dnull", "-noconsole", p], cwd=CELLS, capture_output=True, text=True, timeout=300)
    print("dff built" if os.path.exists(mag) else "MAGIC FAILED " + (r.stdout + r.stderr)[-1500:],
          f"width {width} lambda, {len(tracks)} metal3 tracks, top track y {T0 + TP * (len(tracks) - 1) + 4}")


if __name__ == "__main__":
    main()
