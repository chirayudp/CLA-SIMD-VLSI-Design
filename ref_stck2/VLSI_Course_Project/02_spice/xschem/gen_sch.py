#!/usr/bin/env python3
"""Helper: writes the Xschem schematics (.sch) and symbols (.sym) of the flip-flop and the 4-bit CLA into
this folder (adder of STATE.md D-13/D-14, tallest series stack 2). The drawings carry the same W/L as
02_spice/lib/dff.sp and cla.sp (final sizing, k = 0.5) but are written out here independently of the library;
tools/flat_lvs.py checks that. Series devices are drawn pin on pin; all other connections are by net label.
Run: python3 02_spice/xschem/gen_sch.py   (then run_xschem.sh)"""
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
# final sizing (STATE.md D-17): gates listed in 02_spice/lib/sizes.json are drawn k times in parallel, like the library
SIZES = json.load(open(os.path.join(HERE, "..", "lib", "sizes.json")))
HDR = "v {xschem version=3.4.4 file_version=1.2}\nG {}\nK {}\nV {}\nS {}\nE {}\n"
TITLE = "P.Saidarsan-2025102047-Q2-"
SYMS = {}          # cell -> (left pins, right pins, params dict)

def lab(x, y, net, right):
    lab.n += 1
    return f"C {{devices/lab_pin.sym}} {x} {y} 0 {1 if right else 0} {{name=l{lab.n} sig_type=std_logic lab={net}}}\n"
lab.n = 0

def ports(ins, outs, x, y):
    s = ""
    for i, p in enumerate(ins):
        s += f"C {{devices/ipin.sym}} {x} {y+20*i} 0 0 {{name=p{i} lab={p}}}\n"
    for i, p in enumerate(outs):
        s += f"C {{devices/opin.sym}} {x+120} {y+20*i} 0 0 {{name=q{i} lab={p}}}\n"
    return s

def symbol(cell, ins, outs, params, pitch=20):
    SYMS[cell] = (ins, outs, params)
    n = max(len(ins), len(outs)); h = pitch * n + pitch; top = -h // 2
    fmt = "@name @pinlist @symname" + "".join(f" {k}=@{k}" for k in params)
    tpl = "name=x1" + "".join(f" {k}={v}" for k, v in params.items())
    s = HDR.replace("K {}", f'K {{type=subcircuit\nformat="{fmt}"\ntemplate="{tpl}"}}')
    s += f"L 4 -60 {top} 60 {top} {{}}\nL 4 -60 {top+h} 60 {top+h} {{}}\nL 4 -60 {top} -60 {top+h} {{}}\nL 4 60 {top} 60 {top+h} {{}}\n"
    pos = {}
    for i, p in enumerate(ins):
        y = top + pitch + pitch * i; pos[p] = (-80, y)
        s += f"L 4 -80 {y} -60 {y} {{}}\nB 5 -82.5 {y-2.5} -77.5 {y+2.5} {{name={p} dir=in}}\nT {{{p}}} -55 {y-6} 0 0 0.2 0.2 {{}}\n"
    for i, p in enumerate(outs):
        y = top + pitch + pitch * i; pos[p] = (80, y)
        s += f"L 4 60 {y} 80 {y} {{}}\nB 5 77.5 {y-2.5} 82.5 {y+2.5} {{name={p} dir=out}}\nT {{{p}}} 55 {y-6} 0 1 0.2 0.2 {{}}\n"
    s += f"T {{@symname}} -30 {top-32} 0 0 0.25 0.25 {{}}\nT {{@name}} -30 {top-18} 0 0 0.2 0.2 {{}}\n"
    if params:
        s += "T {" + " ".join(f"{k}=@{k}" for k in params) + f"}} -55 {top+h+4} 0 0 0.18 0.18 {{}}\n"
    open(f"{HERE}/{cell}.sym", "w").write(s)
    return pos

PINPOS = {}
def fets():
    """nfet.sym / pfet.sym: Xschem's nmos4 / pmos4 with W and L given in lambda (netlisted as w='W*LAMBDA')"""
    for src, dst, mod in (("nmos4", "nfet", "CMOSN"), ("pmos4", "pfet", "CMOSP")):
        t = open(f"/usr/share/xschem/xschem_library/devices/{src}.sym").read()
        a = t.index('format="'); b = t.index('"', a + 8)
        t = t[:a] + "format=\"@spiceprefix@name @pinlist @model w='LAMBDA*@w ' l='LAMBDA*@l '\"" + t[b + 1:]
        a = t.index('template="'); b = t.index('"', a + 10)
        t = t[:a] + f'template="name=M1 model={mod} w=10 l=2"' + t[b + 1:]
        t = t.replace("T {@w\\\\/@l\\\\/@m}", "T {@w\\\\/@l}")
        assert "@m}" not in t
        open(f"{HERE}/{dst}.sym", "w").write(t)

def leaf(cell, ins, outs, devs, params=None, note=""):
    """devs: (name, 'n'|'p', x, y, top net, gate net, bottom net, width in lambda or parameter name).
    Series devices in one column are joined by wires, a body on its own source rail is tied by a wire,
    every other connection is by net label (one label per wired group)."""
    PINPOS[cell] = symbol(cell, ins, outs, params or {})
    s = HDR; pins = []          # (x, y, net, kind)
    for name, t, x, y, top, g, bot, w in devs:
        x = x * 3 // 2; y = y * 2
        sym, mod, body = ("nfet", "CMOSN", "0") if t == "n" else ("pfet", "CMOSP", "vdd")
        s += f"C {{{sym}.sym}} {x} {y} 0 0 {{name=M{name} model={mod} w={w} l=2}}\n"
        pins += [(x + 20, y - 30, top, "t"), (x + 20, y + 30, bot, "b"), (x - 20, y, g, "g"), (x + 20, y, body, "body")]
    par = list(range(len(pins)))
    def find(i):
        while par[i] != i: i = par[i]
        return i
    def wire(i, j):
        nonlocal s
        s += f"N {pins[i][0]} {pins[i][1]} {pins[j][0]} {pins[j][1]} {{lab={pins[i][2]}}}\n"; par[find(i)] = find(j)
    for i in range(0, len(pins), 4):                      # body tied to the device's own rail-side terminal
        for j in (i, i + 1):
            if pins[j][2] == pins[i + 3][2] and pins[j][2] in ("0", "vdd"): wire(i + 3, j); break
    for i, (x, y, net, k) in enumerate(pins):             # series neighbours in the same column
        if k != "b": continue
        below = [(q[1], j) for j, q in enumerate(pins) if q[0] == x and q[3] == "t" and q[1] > y]
        if below:
            yj, j = min(below)
            if pins[j][2] == net and yj - y <= 60: wire(i, j)
    done = set()
    for i, (x, y, net, k) in enumerate(pins):
        r = find(i)
        if r in done or k == "body" and any(find(j) == r for j in range(len(pins)) if j != i): continue
        done.add(r)
        if net == "0" and k == "b": s += f"C {{devices/gnd.sym}} {x} {y} 0 0 {{name=l{i}_{cell} lab=0}}\n"
        else: s += lab(x, y, net, k != "g")
    ymin = min(d[3] for d in devs) * 2; xmax = max(d[2] for d in devs) * 3 // 2
    s += ports(ins, outs, -300, ymin)
    s += f"T {{{TITLE}{cell}}} -300 {ymin-150} 0 0 0.5 0.5 {{}}\nT {{W/L in lambda (0.09 um). {note}}} -300 {ymin-105} 0 0 0.3 0.3 {{}}\n"
    open(f"{HERE}/{cell}.sch", "w").write(s)

def hier(cell, ins, outs, insts, note="", cols=4, dx=360, dy=None):
    """insts: (name, symbol, {pin: net}, {param: value})"""
    PINPOS[cell] = symbol(cell, ins, outs, {})
    ex = []
    for it in insts:
        k = int(SIZES.get(f"{cell}.{it[0]}", 1))
        ex += [it] + [(f"{it[0]}_{j}",) + tuple(it[1:]) for j in range(2, k + 1)]
    if len(ex) > len(insts):
        note += " Final sizing (D-17): " + ", ".join(f"{i[0]} x{int(SIZES[cell + '.' + i[0]])}" for i in insts if f"{cell}.{i[0]}" in SIZES) + " drawn as parallel copies (suffix _2, _3)."
    insts = ex
    s = HDR
    dy = dy or max(20 * max(len(SYMS[i[1]][0]), len(SYMS[i[1]][1])) for i in insts) + 100
    for k, (name, sym, nets, par) in enumerate(insts):
        x, y = 360 * 0 + dx * (k % cols), dy * (k // cols)
        attr = f"name={name}" + "".join(f" {a}={b}" for a, b in par.items())
        s += f"C {{{sym}.sym}} {x} {y} 0 0 {{{attr}}}\n"
        for p, (px, py) in PINPOS[sym].items():
            s += lab(x + px, y + py, nets[p], px > 0)
    s += ports(ins, outs, -420, -40)
    s += f"T {{{TITLE}{cell}}} -420 -160 0 0 0.5 0.5 {{}}\nT {{{note}}} -420 -120 0 0 0.3 0.3 {{}}\n"
    open(f"{HERE}/{cell}.sch", "w").write(s)

# ---------- leaf gates (widths in lambda, final sizing) ----------
fets()
leaf("inv", ["a", "vdd"], ["y"], [("P", "p", 0, -60, "vdd", "a", "y", "wp"), ("N", "n", 0, 0, "y", "a", "0", "wn")],
     {"wn": 10, "wp": 20}, "wn, wp are set per instance.")
leaf("tg", ["a", "cn", "cp", "vdd"], ["b"], [("P", "p", 0, 0, "a", "cp", "b", "wp"), ("N", "n", 200, 0, "a", "cn", "b", "wn")],
     {"wn": 10, "wp": 20}, "On when cn = 1 and cp = 0.")
leaf("nand2", ["a", "b", "vdd"], ["y"], [("P1", "p", 0, -60, "vdd", "a", "y", 10), ("P2", "p", 200, -60, "vdd", "b", "y", 10),
     ("N1", "n", 0, 0, "y", "b", "n1", 10), ("N2", "n", 0, 60, "n1", "a", "0", 10)], note="y = not(a b)")
leaf("nor2", ["a", "b", "vdd"], ["y"], [("P1", "p", 0, -120, "vdd", "a", "m", 20), ("P2", "p", 0, -60, "m", "b", "y", 20),
     ("N1", "n", 0, 0, "y", "a", "0", 5), ("N2", "n", 200, 0, "y", "b", "0", 5)], note="y = not(a + b)")
leaf("aoi21", ["a", "b", "c", "vdd"], ["y"], [("P1", "p", 0, -120, "vdd", "c", "m", 20), ("P2", "p", 0, -60, "m", "a", "y", 20),
     ("P3", "p", 200, -60, "m", "b", "y", 20), ("N1", "n", 0, 0, "y", "b", "n1", 10), ("N2", "n", 0, 60, "n1", "a", "0", 10),
     ("N3", "n", 200, 0, "y", "c", "0", 5)], note="y = not(a b + c)")
leaf("oai21", ["a", "b", "c", "vdd"], ["y"], [("P1", "p", 0, -120, "vdd", "a", "m", 20), ("P2", "p", 0, -60, "m", "b", "y", 20),
     ("P3", "p", 200, -60, "vdd", "c", "y", 10), ("N1", "n", 0, 0, "y", "a", "n1", 10), ("N2", "n", 200, 0, "y", "b", "n1", 10),
     ("N3", "n", 0, 60, "n1", "c", "0", 10)], note="y = not((a + b) c)")
leaf("aoi22", ["a", "b", "c", "d", "vdd"], ["y"], [("P1", "p", 0, -120, "vdd", "a", "m", 20), ("P2", "p", 200, -120, "vdd", "b", "m", 20),
     ("P3", "p", 0, -60, "m", "c", "y", 20), ("P4", "p", 200, -60, "m", "d", "y", 20), ("N1", "n", 0, 0, "y", "b", "n1", 10),
     ("N2", "n", 0, 60, "n1", "a", "0", 10), ("N3", "n", 200, 0, "y", "d", "n2", 10), ("N4", "n", 200, 60, "n2", "c", "0", 10)],
     note="y = not(a b + c d)")
leaf("maj", ["a", "b", "c", "vdd"], ["y"], [("P1", "p", 0, -120, "vdd", "a", "m1", 20), ("P2", "p", 200, -120, "vdd", "b", "m1", 20),
     ("P3", "p", 0, -60, "m1", "c", "y", 20), ("P4", "p", 400, -120, "vdd", "b", "m2", 20), ("P5", "p", 400, -60, "m2", "a", "y", 20),
     ("N3", "n", 0, 0, "y", "c", "n1", 10), ("N1", "n", 0, 60, "n1", "a", "0", 10), ("N2", "n", 200, 60, "n1", "b", "0", 10),
     ("N5", "n", 400, 0, "y", "a", "n2", 10), ("N4", "n", 400, 60, "n2", "b", "0", 10)],
     note="Mirror carry gate: y = not(a b + c (a + b)), same network up and down, longest stack 2")

# ---------- blocks ----------
V = "vdd"
I = lambda n, a, y, wn, wp: (n, "inv", dict(a=a, y=y, vdd=V), dict(wn=wn, wp=wp))
T = lambda n, a, b, cn, cp, wn, wp: (n, "tg", dict(a=a, b=b, cn=cn, cp=cp, vdd=V), dict(wn=wn, wp=wp))
G2 = lambda n, sym, a, b, y: (n, sym, dict(a=a, b=b, y=y, vdd=V), {})
G3 = lambda n, sym, a, b, c, y: (n, sym, dict(a=a, b=b, c=c, y=y, vdd=V), {})
hier("dff", ["d", "clk", "vdd"], ["q"], [I("xck1", "clk", "cb", 10, 20), I("xck2", "cb", "ci", 10, 20),
     T("xt1", "d", "m1", "cb", "ci", 10, 20), I("xi1", "m1", "m2", 10, 20), I("xi2", "m2", "m1f", 5, 10), T("xt2", "m1f", "m1", "ci", "cb", 5, 10),
     T("xt3", "m2", "s1", "ci", "cb", 10, 20), I("xi3", "s1", "q", 10, 20), I("xi4", "q", "s1f", 5, 10), T("xt4", "s1f", "s1", "cb", "ci", 5, 10)],
     "Positive-edge master-slave TG flip-flop, 30 transistors.", cols=7, dx=300)
hier("pg", ["a", "b", V], ["gb", "tb", "p", "pb"], [G2("xg", "nand2", "a", "b", "gb"), G2("xt", "nor2", "a", "b", "tb"),
     G3("xp", "aoi21", "a", "b", "tb", "p"), I("xi", "p", "pb", 5, 10)],
     "P/G block, bits 1 to 3: gb = not(a b), tb = not(a + b), p = AOI21(a, b, tb) = a xor b, pb = not p. 24 transistors.")
hier("pg0", ["a", "b", V], ["tb", "p", "pb"], [G2("xt", "nor2", "a", "b", "tb"), G3("xp", "aoi21", "a", "b", "tb", "p"), I("xi", "p", "pb", 5, 10)],
     "P/G block of bit 0 (no gb: c1 comes from the mirror carry gate). 12 transistors.")
hier("sum", ["pb", "cb", "p", "c", V], ["s"], [("xx", "aoi22", dict(a="pb", b="cb", c="p", d="c", y="s", vdd=V), {})],
     "Sum block: s = AOI22(pb, cb; p, c) = p xor c. 8 transistors.")
CIN = ["a0", "b0", "c0", "gb1", "gb2", "gb3", "tb1", "tb2", "tb3"]; COUT = ["c0b", "c1b", "c1", "c2b", "c2", "c3b", "c3", "c4"]
hier("carry4", CIN + [V], COUT, [I("xi0", "c0", "c0b", 5, 10), G3("xm", "maj", "a0", "b0", "c0", "c1b"), I("xi1", "c1b", "c1", 5, 10),
     G3("xo2", "oai21", "tb1", "c1b", "gb1", "c2"), I("xi2", "c2", "c2b", 5, 10),
     G3("xg21", "oai21", "tb2", "gb1", "gb2", "g21"), G2("xt21", "nor2", "tb2", "tb1", "t21"),
     G3("xg32", "oai21", "tb3", "gb2", "gb3", "g32"), G2("xt32", "nor2", "tb3", "tb2", "t32"),
     G3("xa3", "aoi21", "t21", "c1", "g21", "c3b"), I("xi3", "c3b", "c3", 5, 10),
     G3("xa4", "aoi21", "t32", "c2", "g32", "c4b"), I("xi4", "c4b", "c4", 5, 10)],
     "Carry block: c1b = not maj(a0,b0,c0); c2 = g1 + t1 c1; G21 = g2 + t2 g1, T21 = t2 t1; G32, T32 alike; c3 = G21 + T21 c1; c4 = G32 + T32 c2. 96 transistors.",
     cols=6, dx=300)
a4 = [("xpg0", "pg0", dict(a="a0", b="b0", tb="tb0", p="p0", pb="pb0", vdd=V), {})]
for i in (1, 2, 3): a4.append((f"xpg{i}", "pg", dict(a=f"a{i}", b=f"b{i}", gb=f"gb{i}", tb=f"tb{i}", p=f"p{i}", pb=f"pb{i}", vdd=V), {}))
nets = {x: x for x in CIN + COUT}; nets["vdd"] = V
a4.append(("xc", "carry4", nets, {}))
for i in range(4):
    c = "c0" if i == 0 else f"c{i}"
    a4.append((f"xs{i}", "sum", dict(pb=f"pb{i}", cb=c + "b", p=f"p{i}", c=c, s=f"s{i}", vdd=V), {}))
A = [f"a{i}" for i in range(4)]; B = [f"b{i}" for i in range(4)]; S = [f"s{i}" for i in range(4)]
hier("cla4", A + B + ["c0", V], S + ["c4"], a4, "4-bit carry look-ahead adder: pg0, 3 pg, carry block, 4 sum blocks. 212 transistors (final sizing D-17), tallest series stack 2.", cols=5, dx=300, dy=300)
PINPOS["cla4"] = symbol("cla4", A + B + ["c0", V], S + ["c4"], {}, pitch=100)      # tall symbol for the block diagram
SYMS["cla4_reg"] = (A + B + ["c0", "clk", V], ["qs0", "qs1", "qs2", "qs3", "qc4"], {}); symbol("cla4_reg", *SYMS["cla4_reg"])
s = HDR + "C {cla4.sym} 0 0 0 0 {name=xadd}\n" + lab(*PINPOS["cla4"][V], V, False)
dp = PINPOS["dff"]
for p, q in zip(A + B + ["c0"], [f"ar{i}" for i in range(4)] + [f"br{i}" for i in range(4)] + ["cr"]):       # input registers
    px, py = PINPOS["cla4"][p]; x, y = px - 240 - dp["q"][0], py - dp["q"][1]
    s += f"C {{dff.sym}} {x} {y} 0 0 {{name=xf{p}}}\nN {x+dp['q'][0]} {py} {px} {py} {{lab={q}}}\n"
    s += lab(x + dp["d"][0], y + dp["d"][1], p, False) + lab(x + dp["clk"][0], y + dp["clk"][1], "clk", False) + lab(x + dp[V][0], y + dp[V][1], V, False)
    s += f"C {{devices/lab_wire.sym}} {px-120} {py} 0 0 {{name=w{p} sig_type=std_logic lab={q}}}\n"
for p, q in zip(S + ["c4"], ["qs0", "qs1", "qs2", "qs3", "qc4"]):                                             # output registers
    px, py = PINPOS["cla4"][p]; x, y = px + 240 - dp["d"][0], py - dp["d"][1]
    s += f"C {{dff.sym}} {x} {y} 0 0 {{name=xf{p}}}\nN {px} {py} {x+dp['d'][0]} {py} {{lab={p}}}\n"
    s += lab(x + dp["q"][0], y + dp["q"][1], q, True) + lab(x + dp["clk"][0], y + dp["clk"][1], "clk", False) + lab(x + dp[V][0], y + dp[V][1], V, False)
    s += f"C {{devices/lab_wire.sym}} {px+120} {py} 0 0 {{name=w{p} sig_type=std_logic lab={p}}}\n"
top = PINPOS["cla4"]["a0"][1]
s += ports(*SYMS["cla4_reg"][:2], -900, top)
s += f"T {{{TITLE}cla4_reg}} -900 {top-220} 0 0 0.7 0.7 {{}}\nT {{Fig. 1(i): 9 input flip-flops, the 4-bit CLA, 5 output flip-flops. 632 transistors (final sizing D-17).}} -900 {top-150} 0 0 0.4 0.4 {{}}\n"
open(f"{HERE}/cla4_reg.sch", "w").write(s)
print("wrote", len(SYMS), "cells")
