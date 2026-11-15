#!/usr/bin/env python3
"""Hierarchical cells (DFF, adder blocks, cla4) from verified subcells, STATE.md D-M4-2 / D-M4-3.

    python3 03_magic/gen_block.py <block> [...]     (from the project root, after gen_cells.py)
    blocks: dff sum pg pg0 carry4 cla4 cla4_reg (one-row cla4_reg superseded by gen_floor.py, D-M4-4)

The subcells abut in one row (shared rails, wells). Every signal pin of a subcell is a metal2 pad
(position in 03_magic/cells/pads.json). The block draws one vertical metal2 stub per pin up to a
horizontal metal3 track (one track per multi-pin net, packed by x interval, tracks above every track
of the subcells) and a via2 (m3contact) on the track. Port pins get a metal2 label on their pad.
The block's own port pads are recorded in pads.json for the next level up.
Instances, pins and nets follow 02_spice/lib/dff.sp and cla.sp.
"""
import json, os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sizes

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TECH = os.path.join(ROOT, "01_tech", "SCN6M_DEEP.09.tech27")
CELLS = os.path.join(ROOT, "03_magic", "cells")
PADS = os.path.join(CELLS, "pads.json")
TP = 9                                  # metal3 track pitch

INV = lambda a, y: {"a": a, "y": y}
BLOCKS = {
    "dff": (["d", "clk", "q"], [
        ("xck1", "inv_10_20", INV("clk", "cb")), ("xck2", "inv_10_20", INV("cb", "ci")),
        ("xt1", "tg_10_20", {"a": "d", "b": "m1", "cn": "cb", "cp": "ci"}),
        ("xi1", "inv_10_20", INV("m1", "m2")), ("xi2", "inv_5_10", INV("m2", "m1f")),
        ("xt2", "tg_5_10", {"a": "m1f", "b": "m1", "cn": "ci", "cp": "cb"}),
        ("xt3", "tg_10_20", {"a": "m2", "b": "s1", "cn": "ci", "cp": "cb"}),
        ("xi3", "inv_10_20", INV("s1", "q")), ("xi4", "inv_5_10", INV("q", "s1f")),
        ("xt4", "tg_5_10", {"a": "s1f", "b": "s1", "cn": "cb", "cp": "ci"})]),
    "cgate": (["c4", "mode", "cin1"], [                                   # Part II gating cell, 02_spice/lib/simd.sp
        ("xim", "inv_5_10", INV("mode", "mb")), ("xn", "nand2", {"a": "c4", "b": "mb", "y": "nb"}),
        ("xio", "inv_10_20", INV("nb", "cin1"))]),
    "sum": (["pb", "cb", "p", "c", "s"], [
        ("xx", "aoi22", {"a": "pb", "b": "cb", "c": "p", "d": "c", "y": "s"})]),
    "pg": (["a", "b", "gb", "tb", "p", "pb"], [
        ("xg", "nand2", {"a": "a", "b": "b", "y": "gb"}), ("xt", "nor2", {"a": "a", "b": "b", "y": "tb"}),
        ("xp", "aoi21", {"a": "a", "b": "b", "c": "tb", "y": "p"}), ("xi", "inv_5_10", INV("p", "pb"))]),
    "pg0": (["a", "b", "tb", "p", "pb"], [
        ("xt", "nor2", {"a": "a", "b": "b", "y": "tb"}),
        ("xp", "aoi21", {"a": "a", "b": "b", "c": "tb", "y": "p"}), ("xi", "inv_5_10", INV("p", "pb"))]),
    "carry4": (["a0", "b0", "c0", "gb1", "gb2", "gb3", "tb1", "tb2", "tb3", "c0b", "c1b", "c1", "c2b", "c2", "c3b", "c3", "c4"], [
        ("xi0", "inv_5_10", INV("c0", "c0b")),
        ("xm", "maj", {"a": "a0", "b": "b0", "c": "c0", "y": "c1b"}),
        ("xi1", "inv_5_10", INV("c1b", "c1")),
        ("xo2", "oai21", {"a": "tb1", "b": "c1b", "c": "gb1", "y": "c2"}),
        ("xi2", "inv_5_10", INV("c2", "c2b")),
        ("xg21", "oai21", {"a": "tb2", "b": "gb1", "c": "gb2", "y": "g21"}),
        ("xt21", "nor2", {"a": "tb2", "b": "tb1", "y": "t21"}),
        ("xg32", "oai21", {"a": "tb3", "b": "gb2", "c": "gb3", "y": "g32"}),
        ("xt32", "nor2", {"a": "tb3", "b": "tb2", "y": "t32"}),
        ("xa3", "aoi21", {"a": "t21", "b": "c1", "c": "g21", "y": "c3b"}),
        ("xi3", "inv_5_10", INV("c3b", "c3")),
        ("xa4", "aoi21", {"a": "t32", "b": "c2", "c": "g32", "y": "c4b"}),
        ("xi4", "inv_5_10", INV("c4b", "c4"))]),
    "cla4": (["a0", "a1", "a2", "a3", "b0", "b1", "b2", "b3", "c0", "s0", "s1", "s2", "s3", "c4"], [
        ("xpg0", "pg0", {"a": "a0", "b": "b0", "tb": "tb0", "p": "p0", "pb": "pb0"}),
        ("xpg1", "pg", {"a": "a1", "b": "b1", "gb": "gb1", "tb": "tb1", "p": "p1", "pb": "pb1"}),
        ("xpg2", "pg", {"a": "a2", "b": "b2", "gb": "gb2", "tb": "tb2", "p": "p2", "pb": "pb2"}),
        ("xpg3", "pg", {"a": "a3", "b": "b3", "gb": "gb3", "tb": "tb3", "p": "p3", "pb": "pb3"}),
        ("xc", "carry4", {"a0": "a0", "b0": "b0", "c0": "c0", "gb1": "gb1", "gb2": "gb2", "gb3": "gb3",
                          "tb1": "tb1", "tb2": "tb2", "tb3": "tb3", "c0b": "c0b", "c1b": "c1b", "c1": "c1",
                          "c2b": "c2b", "c2": "c2", "c3b": "c3b", "c3": "c3", "c4": "c4"}),
        ("xs0", "sum", {"pb": "pb0", "cb": "c0b", "p": "p0", "c": "c0", "s": "s0"}),
        ("xs1", "sum", {"pb": "pb1", "cb": "c1b", "p": "p1", "c": "c1", "s": "s1"}),
        ("xs2", "sum", {"pb": "pb2", "cb": "c2b", "p": "p2", "c": "c2", "s": "s2"}),
        ("xs3", "sum", {"pb": "pb3", "cb": "c3b", "p": "p3", "c": "c3", "s": "s3"})]),
    "cla4_reg": (["a0", "a1", "a2", "a3", "b0", "b1", "b2", "b3", "c0", "clk", "qs0", "qs1", "qs2", "qs3", "qc4"],
        [(f"xf{n}", "dff", {"d": n, "clk": "clk", "q": r}) for n, r in
         (("a0", "ar0"), ("a1", "ar1"), ("a2", "ar2"), ("a3", "ar3"), ("b0", "br0"), ("b1", "br1"),
          ("b2", "br2"), ("b3", "br3"), ("c0", "cr"))] +
        [("xadd", "cla4", {"a0": "ar0", "a1": "ar1", "a2": "ar2", "a3": "ar3", "b0": "br0", "b1": "br1",
                           "b2": "br2", "b3": "br3", "c0": "cr", "s0": "s0", "s1": "s1", "s2": "s2", "s3": "s3", "c4": "c4"})] +
        [(f"xf{n}", "dff", {"d": n, "clk": "clk", "q": "q" + n}) for n in ("s0", "s1", "s2", "s3", "c4")]),
}
# D-M4-4: subcell order inside each block = smallest total wire length (03_magic/floor_opt.py rows / adder)
ORDER = {
    "dff": ["xck1", "xck2", "xt1", "xt2", "xi2", "xi1", "xt3", "xt4", "xi4", "xi3"],
    "cla4": ["xpg2", "xs2", "xpg1", "xs1", "xc", "xpg3", "xs3", "xpg0", "xs0"],     # same order as the adder row of gen_floor.py
    "carry4": ["xi4", "xi2", "xa4", "xg32", "xt32", "xg21", "xo2", "xt21", "xa3", "xi1", "xi3", "xm", "xi0"],
}
for _b, _o in ORDER.items():
    _r = {i[0]: i for i in BLOCKS[_b][1]}
    BLOCKS[_b] = (BLOCKS[_b][0], [_r[k] for k in _o])
# pg0 has no gb, its tb0 output is unused by the adder (as in cla.sp): it stays a port of pg0 only
UNUSED = {"tb0"}


def build(name):
    ports, row = BLOCKS[name]
    row = sizes.expand(name, row)          # D-M4-5: a gate sized k is k parallel copies
    lib = json.load(open(PADS))
    L = [f"tech load {TECH}", "snap lambda", f"load {name} -force", "edit"]
    pins, x, ttop = {}, 0, 0
    for inst, cell, conn in row:
        L += [f"box {x} 0 {x} 0", f"getcell {cell} child 0 0", f"identify {inst}", "select clear"]
        info = lib[cell]
        for pin, net in conn.items():
            px, py = info["pads"][pin]
            pins.setdefault(net, []).append((x + px, py))
        ttop = max(ttop, info.get("ttop", 0))
        x += info["w"]
    width = x
    t0 = max(50, ttop + 6)
    rects, labels, tracks, names = [], [], [], []
    for net in sorted(pins, key=lambda n: min(p[0] for p in pins[n])):
        if len(pins[net]) == 1:
            if net not in ports and net not in UNUSED:
                sys.exit(f"{name}: net {net} has one pin and is not a port")
            continue
        x1 = min(p[0] for p in pins[net]); x2 = max(p[0] for p in pins[net]) + 5
        for k, used in enumerate(tracks):
            if all(x2 + 4 <= a or x1 >= b + 4 for a, b in used):
                used.append((x1, x2)); t = t0 + TP * k; break
        else:
            tracks.append([(x1, x2)]); t = t0 + TP * (len(tracks) - 1)
        rects.append(("metal3", x1, t, x2, t + 3))
        if net not in ports: names.append((net, "metal3", x1 + 2, t + 1))   # internal net keeps its schematic name
        for (px, py) in pins[net]:
            rects.append(("metal2", px + 1, py, px + 4, t + 4))
            rects.append(("m3contact", px, t - 1, px + 5, t + 4))
    top = t0 + TP * (len(tracks) - 1) + 4 if tracks else ttop
    rects += [("metal1", 0, 0, width, 6), ("metal1", 0, 70, width, 76)]
    own = {}
    for net in ports:
        px, py = pins[net][0]
        own[net] = (px, py)
        rects.append(("metal2", px + 1, py, px + 4, py + 5))
        labels.append((net, "metal2", px + 2, py + 2))
    labels += [("vdd", "metal1", width // 2, 73), ("gnd", "metal1", width // 2, 3)]
    for (layer, a, b, c, d) in rects:
        L += [f"box {a} {b} {c} {d}", f"paint {layer}"]
    for k, (text, layer, a, b) in enumerate(labels):
        L += [f"box {a} {b} {a} {b}", f"label {text} c {layer}", f"port make {k + 1}"]
    for (text, layer, a, b) in names:
        L += [f"box {a} {b} {a} {b}", f"label {text} c {layer}"]
    L += ["select top cell", f"save {name}", "quit -noprompt"]
    mag = os.path.join(CELLS, name + ".mag")
    if os.path.exists(mag): os.remove(mag)
    p = os.path.join(ROOT, "03_magic", "scripts", name + ".tcl")
    open(p, "w").write("\n".join(L) + "\n")
    r = subprocess.run(["magic", "-dnull", "-noconsole", p], cwd=CELLS, capture_output=True, text=True, timeout=900)
    if not os.path.exists(mag):
        sys.exit(f"{name}: MAGIC FAILED " + (r.stdout + r.stderr)[-1500:])
    lib[name] = {"w": width, "pads": own, "ttop": top}
    open(PADS + ".tmp", "w").write(json.dumps(lib, indent=1)); os.replace(PADS + ".tmp", PADS)
    print(f"{name} built, width {width} lambda, {len(tracks)} metal3 tracks, top y {top}")


if __name__ == "__main__":
    for n in sys.argv[1:]:
        build(n)
