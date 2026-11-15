#!/usr/bin/env python3
"""Compact multi-row floor plan of the registered 4-bit CLA (Fig. 1(i)), STATE.md D-M4-4.

    python3 03_magic/gen_floor.py            (from the project root, after gen_cells.py and gen_block.py dff pg pg0 sum carry4)

Replaces the one-row cla4_reg of gen_block.py (D-M4-3). Same netlist (02_spice/lib/dff.sp, cla.sp), new placement:
  row 2 (middle): the adder, flattened into its blocks in the order ORDER below
           (order with the smallest total wire length of all 9! orders, 03_magic/floor_opt.py adder)
  rows 0, 1 (below) and 3 to 5 (above): the 14 DFFs, each slot chosen by annealing so that every DFF sits next
           to the adder pins it drives or is driven by (03_magic/floor_opt.py dffs).
Routing: inside a row as gen_block.py (metal2 stub from each pad up to a metal3 track above the row, one track
segment per net, packed by x). A net with pins in several rows gets one vertical metal4 column (via3 = m4contact
on its metal3 segment in every row it touches). Rows have separate rails; a metal1 strap at the left ties all gnd
rails, one at the right all vdd rails. The n-well is painted over the full row width so the wells of all cells of
a row merge.
"""
import json, os, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TECH = os.path.join(ROOT, "01_tech", "SCN6M_DEEP.09.tech27")
CELLS = os.path.join(ROOT, "03_magic", "cells")
PADS = os.path.join(CELLS, "pads.json")
TP, GAP, CP = 9, 14, 10           # metal3 track pitch, gap between rows, metal4 column pitch

PORTS = ["a0", "a1", "a2", "a3", "b0", "b1", "b2", "b3", "c0", "clk", "qs0", "qs1", "qs2", "qs3", "qc4"]
REG = {"a0": "ar0", "a1": "ar1", "a2": "ar2", "a3": "ar3", "b0": "br0", "b1": "br1", "b2": "br2", "b3": "br3", "c0": "cr"}
ADD = {"a0": "ar0", "a1": "ar1", "a2": "ar2", "a3": "ar3", "b0": "br0", "b1": "br1", "b2": "br2", "b3": "br3", "c0": "cr"}


def ff(n):
    """DFF instance for input n (a0..c0) or output n (s0..s3, c4)"""
    if n in REG: return (f"xf{n}", "dff", {"d": n, "clk": "clk", "q": REG[n]})
    return (f"xf{n}", "dff", {"d": n, "clk": "clk", "q": "q" + n})


def adder_row():
    a = lambda n: ADD.get(n, n)
    blocks = {
        "pg0": ("xpg0", "pg0", {"a": a("a0"), "b": a("b0"), "tb": "tb0", "p": "p0", "pb": "pb0"}),
        "carry": ("xc", "carry4", {"a0": a("a0"), "b0": a("b0"), "c0": a("c0"), "gb1": "gb1", "gb2": "gb2", "gb3": "gb3",
                                   "tb1": "tb1", "tb2": "tb2", "tb3": "tb3", "c0b": "c0b", "c1b": "c1b", "c1": "c1",
                                   "c2b": "c2b", "c2": "c2", "c3b": "c3b", "c3": "c3", "c4": "c4"})}
    for i in (1, 2, 3):
        blocks[f"pg{i}"] = (f"xpg{i}", "pg", {"a": a(f"a{i}"), "b": a(f"b{i}"), "gb": f"gb{i}", "tb": f"tb{i}", "p": f"p{i}", "pb": f"pb{i}"})
    for i in range(4):
        blocks[f"s{i}"] = (f"xs{i}", "sum", {"pb": f"pb{i}", "cb": f"c{i}b" if i else "c0b", "p": f"p{i}", "c": f"c{i}" if i else a("c0"), "s": f"s{i}"})
    return [blocks[k] for k in ORDER]


ORDER = ["pg2", "s2", "pg1", "s1", "carry", "pg3", "s3", "pg0", "s0"]
# DFF slots (slot k = x 384*k) per row, from floor_opt.py
DROWS = {0: ["b2", None, None, "b0"], 1: ["s2", "s3", "a1", "c0", "s1"], 3: ["a2", "c4", "b1", "a0", "s0"], 4: ["a3"], 5: ["b3"]}
UNUSED = {"tb0"}


def build(name="cla4_reg"):
    lib = json.load(open(PADS))
    rows = []
    for r in range(max(DROWS) + 1):
        if r == 2:
            x, cells = 0, []
            for inst, cell, conn in adder_row():
                cells.append((inst, cell, conn, x)); x += lib[cell]["w"]
        else:
            cells = [ff(n) + (lib["dff"]["w"] * k,) for k, n in enumerate(DROWS[r]) if n]
        rows.append(cells)
    floor(name, rows, PORTS, UNUSED)


def floor(name, rows, PORTS, UNUSED):
    """generic multi-row placement + routing: rows = [[(inst, cell, {pin: net}, x), ...], ...] bottom to top"""
    lib = json.load(open(PADS))
    W = max(c[3] + lib[c[1]]["w"] for row in rows for c in row)
    # pins per net: (x, row, pad y relative to row)
    pins = {}
    for r, row in enumerate(rows):
        for inst, cell, conn, x in row:
            for pin, net in conn.items():
                px, py = lib[cell]["pads"][pin]
                pins.setdefault(net, []).append((x + px, r, py))
    for net, p in pins.items():
        if len(p) == 1 and net not in PORTS and net not in UNUSED:
            sys.exit(f"net {net} has one pin and is not a port")
    # metal4 columns for nets that touch more than one row
    cols, used = {}, []
    multi = sorted((n for n, p in pins.items() if len({q[1] for q in p}) > 1),
                   key=lambda n: -(max(q[1] for q in pins[n]) - min(q[1] for q in pins[n])))
    for net in multi:
        p = pins[net]; r1, r2 = min(q[1] for q in p), max(q[1] for q in p)
        xs = sorted(q[0] for q in p); want = xs[len(xs) // 2] + 2
        for d in sorted(range(-W, W), key=abs):
            c = want + d
            if not (8 <= c <= W - 8): continue
            if any(abs(c - q[0] - 2) < 9 for q in p): continue             # keep the via3 off the net's own via2
            if any(abs(c - cc) < CP and not (rr2 < r1 or rr1 > r2) for cc, rr1, rr2 in used): continue
            break
        cols[net] = c; used.append((c, r1, r2))
    L = [f"tech load {TECH}", "snap lambda", f"load {name} -force", "edit"]
    rects, labels, names, Y, ys = [], [], [], 0, []
    named = set()
    for r, row in enumerate(rows):
        ys.append(Y)
        ttop = max(lib[c[1]].get("ttop", 0) for c in row)
        t0 = Y + max(50, ttop + 6)
        for inst, cell, conn, x in row:
            L += [f"box {x} {Y} {x} {Y}", f"getcell {cell} child 0 0", f"identify {inst}", "select clear"]
        segs = {}
        for net, p in pins.items():
            here = [(q[0], Y + q[2]) for q in p if q[1] == r]
            if not here: continue
            if len(p) == 1: continue
            xs = [q[0] for q in here]
            x1, x2 = min(xs), max(xs) + 5
            if net in cols: x1, x2 = min(x1, cols[net] - 2), max(x2, cols[net] + 3)    # via3 is c-2 .. c+3
            segs[net] = (x1, x2, here)
        tracks = []
        for net in sorted(segs, key=lambda n: segs[n][0]):
            x1, x2, here = segs[net]
            for k, u in enumerate(tracks):
                if all(x2 + 4 <= a or x1 >= b + 4 for a, b in u):
                    u.append((x1, x2)); t = t0 + TP * k; break
            else:
                tracks.append([(x1, x2)]); t = t0 + TP * (len(tracks) - 1)
            rects.append(("metal3", x1, t, x2, t + 3))
            if net not in PORTS and net not in named:
                names.append((net, "metal3", x1 + 2, t + 1)); named.add(net)
            for px, py in here:
                rects.append(("metal2", px + 1, py, px + 4, t + 4))
                rects.append(("m3contact", px, t - 1, px + 5, t + 4))
            if net in cols:
                c = cols[net]
                rects.append(("m4contact", c - 2, t - 1, c + 3, t + 4))
                segs[net] = segs[net] + (t,)
        for net in segs:
            if net in cols: cols.setdefault(("t", net), []).append(segs[net][3])
        top = max(Y + 79, (t0 + TP * (len(tracks) - 1) + 4) if tracks else 0)
        rects += [("metal1", -12, Y, W, Y + 6), ("metal1", 0, Y + 70, W + 12, Y + 76), ("nwell", 0, Y + 38, W, Y + 79)]
        Y = top + GAP
    for net in multi:
        ts = cols[("t", net)]; c = cols[net]
        rects.append(("metal4", c - 1, min(ts), c + 2, max(ts) + 3))
    rects += [("metal1", -12, 0, -6, ys[-1] + 6), ("metal1", W + 6, 70, W + 12, ys[-1] + 76)]
    for k, net in enumerate(PORTS):
        px, r, py = pins[net][0]
        rects.append(("metal2", px + 1, ys[r] + py, px + 4, ys[r] + py + 5))
        labels.append((net, "metal2", px + 2, ys[r] + py + 2))
    labels += [("vdd", "metal1", W // 2, 73), ("gnd", "metal1", W // 2, 3)]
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
    fl = {"W": W, "H": Y - GAP, "rows": ys, "inst": [(inst, cell, x, ys[r], lib[cell]["w"]) for r, row in enumerate(rows) for inst, cell, conn, x in row],
          "cols": {n: cols[n] for n in multi}}
    json.dump(fl, open(os.path.join(CELLS, name + "_floor.json"), "w"))
    print(f"{name} built: {W + 24} x {Y - GAP} lambda ({(W + 24) * 0.09:.0f} x {(Y - GAP) * 0.09:.0f} um), "
          f"{len(multi)} metal4 columns, row bases {ys}")


def part2(name):
    """Part II (STATE.md D-M4-8): CLA0 row, gating-cell row (simd8 only), CLA1 row; netlists of 02_spice/lib/simd.sp"""
    lib = json.load(open(PADS))
    lo = {f"a{i}": f"a{i}" for i in range(4)} | {f"b{i}": f"b{i}" for i in range(4)} | {"c0": "cin", "c4": "c4"} | {f"s{i}": f"s{i}" for i in range(4)}
    hi = {f"a{i}": f"a{i+4}" for i in range(4)} | {f"b{i}": f"b{i+4}" for i in range(4)} | {"c4": "c8"} | {f"s{i}": f"s{i+4}" for i in range(4)}
    hi["c0"] = "cin1" if name == "simd8" else "c4"
    ports = [f"a{i}" for i in range(8)] + [f"b{i}" for i in range(8)] + ["cin"] + (["mode"] if name == "simd8" else []) + \
            [f"s{i}" for i in range(8)] + ["c4", "c8"]
    rows = [[("xlo", "cla4", lo, 0)]]
    if name == "simd8":                      # gating cell between the c4 pin of CLA0 and the c0 pin of CLA1
        xg = (lib["cla4"]["pads"]["c4"][0] + lib["cla4"]["pads"]["c0"][0]) // 2 - lib["cgate"]["w"] // 2
        rows.append([("xg", "cgate", {"c4": "c4", "mode": "mode", "cin1": "cin1"}, xg)])
    rows.append([("xhi", "cla4", hi, 0)])
    floor(name, rows, ports, set())


if __name__ == "__main__":
    for n in sys.argv[1:] or ["cla4_reg"]:
        build() if n == "cla4_reg" else part2(n)
