#!/usr/bin/env python3
"""Helper: writes 02_spice/lib/cla.sp, the static CMOS 4-bit CLA of STATE.md D-13/D-14 (tallest series stack 2).
Run from the project root:  python3 02_spice/cla/gen_cla_lib.py [k] [outfile] [v1]
k scales the base widths of D-14 (k = 0.5, D-16). Every width is a whole number of lambda.
Final sizing (STATE.md D-17): on top of k = 0.5, the critical-path gates listed in 02_spice/lib/sizes.json are drawn
k times in parallel (same inputs, same output: k x the width, stack depth unchanged). Give "v1" as third argument
for sizing version 1 (D-16 only, no parallel copies; as used up to 11 Nov, backup in 02_spice/vlsz1_spice)."""
import json, os, re, sys
K = float(sys.argv[1]) if len(sys.argv) > 1 else 0.5
OUT = sys.argv[2] if len(sys.argv) > 2 else "02_spice/lib/cla.sp"
V1 = len(sys.argv) > 3 and sys.argv[3] == "v1"
SIZES = {} if V1 else json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lib", "sizes.json")))


def parallel(text):
    """D-17: duplicate the instance line X<name> of subckt <block> k times (names X<name>_2 ..), per sizes.json"""
    out, cur = [], None
    for l in text.split("\n"):
        m = re.match(r"\.subckt\s+(\S+)", l)
        if m: cur = m.group(1)
        if l.startswith(".ends"): cur = None
        k = int(SIZES.get(f"{cur}.x{l.split()[0][1:].lower()}", 1)) if cur and l.startswith("X") else 1
        if k > 1: out.append(f"* D-17: {l.split()[0]} drawn {k} times in parallel (k x width)")
        out.append(l)
        out += [f"{l.split()[0]}_{j}" + l[len(l.split()[0]):] for j in range(2, k + 1)]
    return "\n".join(out)

def w(base):
    v = base * K
    assert abs(v - round(v)) < 1e-9 and v >= 3, f"width {v} lambda is not a whole number >= 3"
    return int(round(v))

def mos(name, d, g, s, typ, width):
    b, mod = ("vdd", "CMOSP") if typ == "p" else ("0", "CMOSN")
    return (f"M{name} {d} {g} {s} {b} {mod} W={{{width}*LAMBDA}} L={{2*LAMBDA}}\n"
            f"+ AS={{5*{width}*LAMBDA*LAMBDA}} AD={{5*{width}*LAMBDA*LAMBDA}} PS={{10*LAMBDA+2*{width}*LAMBDA}} PD={{10*LAMBDA+2*{width}*LAMBDA}}\n")

# gate: (ports, comment, [(name, drain, gate, source, type, base width)])
GATES = {
 "nand2": ("a b y vdd", "y = not(a b). b is next to the output.",
   [("P1", "y", "a", "vdd", "p", 20), ("P2", "y", "b", "vdd", "p", 20),
    ("N1", "y", "b", "n1", "n", 20), ("N2", "n1", "a", "0", "n", 20)]),
 "nor2": ("a b y vdd", "y = not(a + b). b is next to the output.",
   [("P1", "m", "a", "vdd", "p", 40), ("P2", "y", "b", "m", "p", 40),
    ("N1", "y", "a", "0", "n", 10), ("N2", "y", "b", "0", "n", 10)]),
 "aoi21": ("a b c y vdd", "y = not(a b + c). Pull-up: c in series with (a parallel b), the pair is next to the output.",
   [("P1", "m", "c", "vdd", "p", 40), ("P2", "y", "a", "m", "p", 40), ("P3", "y", "b", "m", "p", 40),
    ("N1", "y", "b", "n1", "n", 20), ("N2", "n1", "a", "0", "n", 20), ("N3", "y", "c", "0", "n", 10)]),
 "oai21": ("a b c y vdd", "y = not((a + b) c). Pull-down: c in series with (a parallel b), the pair is next to the output.",
   [("P1", "m", "a", "vdd", "p", 40), ("P2", "y", "b", "m", "p", 40), ("P3", "y", "c", "vdd", "p", 20),
    ("N1", "y", "a", "n1", "n", 20), ("N2", "y", "b", "n1", "n", 20), ("N3", "n1", "c", "0", "n", 20)]),
 "aoi22": ("a b c d y vdd", "y = not(a b + c d). b and d are next to the output in the pull-down.",
   [("P1", "m", "a", "vdd", "p", 40), ("P2", "m", "b", "vdd", "p", 40), ("P3", "y", "c", "m", "p", 40), ("P4", "y", "d", "m", "p", 40),
    ("N1", "y", "b", "n1", "n", 20), ("N2", "n1", "a", "0", "n", 20), ("N3", "y", "d", "n2", "n", 20), ("N4", "n2", "c", "0", "n", 20)]),
 "maj": ("a b c y vdd", "mirror carry gate: y = not(a b + c (a + b)) = not(majority). Same network up and down. c is next to the output.",
   [("P1", "m1", "a", "vdd", "p", 40), ("P2", "m1", "b", "vdd", "p", 40), ("P3", "y", "c", "m1", "p", 40),
    ("P4", "m2", "b", "vdd", "p", 40), ("P5", "y", "a", "m2", "p", 40),
    ("N1", "n1", "a", "0", "n", 20), ("N2", "n1", "b", "0", "n", 20), ("N3", "y", "c", "n1", "n", 20),
    ("N4", "n2", "b", "0", "n", 20), ("N5", "y", "a", "n2", "n", 20)]),
}
WN, WP = w(10), w(20)          # adder inverters
I = f"inv wn={WN} wp={WP}"

def text():
    s = f"""* cla.sp : static CMOS 4-bit carry look-ahead adder, tallest series stack 2 (STATE.md D-13, D-14). 150 transistors.
* Needs common.sp and dff.sp (inv, dff). Widths in lambda, L = 2*LAMBDA, ground is node 0.
* Written by 02_spice/cla/gen_cla_lib.py with k = {K:g} (base widths of D-14 times k).
* Signals: g = a b, t = a + b, p = a xor b; gb, tb, pb, cb are their complements.
* The carries use t in place of p: g + p c = g + t c (they differ only for a = b = 1, where g = 1 already).

"""
    for g, (ports, com, devs) in GATES.items():
        s += f"* {g.upper()}: {com} {len(devs)} transistors.\n.subckt {g} {ports}\n"
        s += "".join(mos(n, d, gt, src, t, w(b)) for n, d, gt, src, t, b in devs) + f".ends {g}\n\n"
    s += f"""* P/G block, bits 1 to 3: gb = NAND2(a,b), tb = NOR2(a,b), p = AOI21(a,b,tb) = a xor b, pb = INV(p). 16 transistors.
.subckt pg a b gb tb p pb vdd
Xg a b gb vdd nand2
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd {I}
.ends pg

* P/G block of bit 0: no gb (c1 comes from the mirror carry gate on a0, b0, c0). 12 transistors.
.subckt pg0 a b tb p pb vdd
Xt a b tb vdd nor2
Xp a b tb p vdd aoi21
Xi p pb vdd {I}
.ends pg0

* Carry block, two-level look-ahead with 2-bit group signals. 58 transistors.
*   c1b = not maj(a0, b0, c0)                      c1 = INV(c1b)
*   c2  = OAI21(tb1, c1b; gb1) = g1 + t1 c1        c2b = INV(c2)
*   G21 = OAI21(tb2, gb1; gb2) = g2 + t2 g1        T21 = NOR2(tb2, tb1) = t2 t1
*   G32 = OAI21(tb3, gb2; gb3) = g3 + t3 g2        T32 = NOR2(tb3, tb2) = t3 t2
*   c3b = AOI21(T21, c1; G21) = not(G21 + T21 c1)  c3 = INV(c3b)
*   c4b = AOI21(T32, c2; G32) = not(G32 + T32 c2)  c4 = INV(c4b)
.subckt carry4 a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd
Xi0 c0 c0b vdd {I}
Xm a0 b0 c0 c1b vdd maj
Xi1 c1b c1 vdd {I}
Xo2 tb1 c1b gb1 c2 vdd oai21
Xi2 c2 c2b vdd {I}
Xg21 tb2 gb1 gb2 g21 vdd oai21
Xt21 tb2 tb1 t21 vdd nor2
Xg32 tb3 gb2 gb3 g32 vdd oai21
Xt32 tb3 tb2 t32 vdd nor2
Xa3 t21 c1 g21 c3b vdd aoi21
Xi3 c3b c3 vdd {I}
Xa4 t32 c2 g32 c4b vdd aoi21
Xi4 c4b c4 vdd {I}
.ends carry4

* Sum block of one bit: s = AOI22(pb, cb; p, c) = p xor c. 8 transistors.
.subckt sum pb cb p c s vdd
Xx pb cb p c s vdd aoi22
.ends sum

* 4-bit CLA: pg0, 3 pg, carry4, 4 sum. 12 + 48 + 58 + 32 = 150 transistors.
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd
Xpg0 a0 b0 tb0 p0 pb0 vdd pg0
Xpg1 a1 b1 gb1 tb1 p1 pb1 vdd pg
Xpg2 a2 b2 gb2 tb2 p2 pb2 vdd pg
Xpg3 a3 b3 gb3 tb3 p3 pb3 vdd pg
Xc a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd carry4
Xs0 pb0 c0b p0 c0 s0 vdd sum
Xs1 pb1 c1b p1 c1 s1 vdd sum
Xs2 pb2 c2b p2 c2 s2 vdd sum
Xs3 pb3 c3b p3 c3 s3 vdd sum
.ends cla4

* Fig. 1(i): 9 input flip-flops, the adder, 5 output flip-flops. ar/br/cr = registered inputs, s/c4 = adder outputs.
* 14 x 20 + 150 = 430 transistors.
.subckt cla4_reg a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd
Xfa0 a0 clk ar0 vdd dff
Xfa1 a1 clk ar1 vdd dff
Xfa2 a2 clk ar2 vdd dff
Xfa3 a3 clk ar3 vdd dff
Xfb0 b0 clk br0 vdd dff
Xfb1 b1 clk br1 vdd dff
Xfb2 b2 clk br2 vdd dff
Xfb3 b3 clk br3 vdd dff
Xfc0 c0 clk cr vdd dff
Xadd ar0 ar1 ar2 ar3 br0 br1 br2 br3 cr s0 s1 s2 s3 c4 vdd cla4
Xfs0 s0 clk qs0 vdd dff
Xfs1 s1 clk qs1 vdd dff
Xfs2 s2 clk qs2 vdd dff
Xfs3 s3 clk qs3 vdd dff
Xfc4 c4 clk qc4 vdd dff
.ends cla4_reg
"""
    return s

if __name__ == "__main__":
    t = text()
    if SIZES:
        t = t.replace("* Written by 02_spice/cla/gen_cla_lib.py with k = ", "* FINAL SIZING (STATE.md D-17): critical gates as parallel copies, see the D-17 comments. Written by 02_spice/cla/gen_cla_lib.py with k = ")
        t = parallel(t).replace("* Signals: g = a b", "* Transistor counts in the comments below are per single gate (sizing v1); with the D-17 copies: pg 24, pg0 12,\n* carry4 96, sum 8, cla4 212, cla4_reg 632 (dff 30, see dff.sp).\n* Signals: g = a b", 1)
    open(OUT + ".tmp", "w").write(t); os.replace(OUT + ".tmp", OUT)
    print("wrote", OUT, "k =", K, "sizing", "v1 (D-16)" if not SIZES else f"final (D-17) {SIZES}")
