#!/usr/bin/env python3
"""Generate MAGIC layouts of the D-14/D-16 gate cells (stack of 2) on one common template.

    python3 03_magic/gen_cells.py [cell ...]      (from the project root; default: all cells)

Writes 03_magic/scripts/<cell>.tcl and runs MAGIC headless to make 03_magic/cells/<cell>.mag.

Template (all in lambda, lambda = 0.09 um), STATE.md D-M4-1:
  GND rail metal1 y 0..6 with a p-substrate tap strip (psc) y 1..5
  nMOS diffusion y (20 - Wn)..20 (top-aligned at y = 20)
  gap y 20..44: poly contacts (inputs), metal1 tracks
  pMOS diffusion y 44..(44 + Wp) (bottom-aligned at y = 44), n-well y 38..79
  VDD rail metal1 y 70..76 with an n-well tap strip (nsc) y 71..75
  contact columns 4 wide at x = 6 + 16 i, gate (poly) columns 2 wide at x = 15 + 16 i (5 from each contact);
  pin pads (for routing in parent cells): inputs = stacked poly-m1-m2 contact x G-1..G+4, output =
  via x X..X+5 on the output column, in a y band 4 or more away from the neighbouring input pads;
  cell width = last contact column + 10; tap strips stop 3 short (well overlap of the n tap is 3) of the cell edge.
Cells abut left to right with shared rails.
"""
import os, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TECH = os.path.join(ROOT, "01_tech", "SCN6M_DEEP.09.tech27")
CELLS = os.path.join(ROOT, "03_magic", "cells")
SCRIPTS = os.path.join(ROOT, "03_magic", "scripts")

NTOP, PBOT = 20, 44          # inner edges of the diffusion rows
VDD_Y, H_WELL = (70, 76), 79


PITCH = 16
def X(i): return 6 + PITCH * i
def G(i): return X(i) + 9


class Cell:
    def __init__(self, name, ncols):
        self.name, self.ncols = name, ncols
        self.w = X(ncols - 1) + 4 + 6
        self.rects, self.labels = [], []
        self.pads = {}

    def r(self, layer, x1, y1, x2, y2):
        x1, x2 = sorted((x1, x2)); y1, y2 = sorted((y1, y2))
        assert x2 > x1 and y2 > y1, (layer, x1, y1, x2, y2)
        self.rects.append((layer, x1, y1, x2, y2))

    def lab(self, text, layer, x, y):
        self.labels.append((text, layer, x, y))

    # ---- template --------------------------------------------------------------
    def frame(self):
        w = self.w
        self.r("metal1", 0, 0, w, 6)
        self.r("psc", 3, 1, w - 3, 5)
        self.r("metal1", 0, VDD_Y[0], w, VDD_Y[1])
        self.r("nsc", 3, 71, w - 3, 75)
        self.r("nwell", 0, 38, w, H_WELL)
        self.lab("vdd", "metal1", w // 2, 73)
        self.lab("gnd", "metal1", w // 2, 3)

    # ---- transistor rows -------------------------------------------------------
    def rows(self, gates, ncon, pcon):
        """gates: list per gate column of (ngate, pgate, wn, wp, pcs) ; pcs = list of (side, y)
        side 'np' (one pc, continuous poly), 'n' or 'p' (split poly).
        ncon/pcon: per contact column (net, pos) or None; pos 'in' (near gap), 'out' (near rail),
        or an int y (lower edge of the 4x4 contact)."""
        self.wn = [g[2] for g in gates]
        self.wp = [g[3] for g in gates]
        for j, (ng, pg, wn, wp, pcs) in enumerate(gates):
            if wn: self.r("ndiffusion", X(j), NTOP - wn, X(j + 1) + 4, NTOP)
            if wp: self.r("pdiffusion", X(j), PBOT, X(j + 1) + 4, PBOT + wp)
            gx = G(j)
            sides = {s: y for s, y in pcs}
            if "np" in sides:
                y = sides["np"]
                self.r("polysilicon", gx, NTOP - wn - 3, gx + 2, PBOT + wp + 3)
                self.r("pc", gx - 1, y, gx + 3, y + 4)
            else:
                if wn:
                    y = sides["n"]
                    self.r("polysilicon", gx, NTOP - wn - 3, gx + 2, y + 4)
                    self.r("pc", gx - 1, y, gx + 3, y + 4)
                if wp:
                    y = sides["p"]
                    self.r("polysilicon", gx, y, gx + 2, PBOT + wp + 3)
                    self.r("pc", gx - 1, y, gx + 3, y + 4)
        for i in range(self.ncols):
            adj = [j for j in (i - 1, i) if 0 <= j < len(gates)]
            for row, con in (("n", ncon[i]), ("p", pcon[i])):
                if not con: continue
                net, pos = con
                ws = [(self.wn if row == "n" else self.wp)[j] for j in adj]
                wmin = min(w for w in ws if w)
                if row == "n":
                    lo = NTOP - wmin
                    y = NTOP - 4 if pos == "in" else (lo if pos == "out" else pos)
                    self.r("ndcontact", X(i), y, X(i) + 4, y + 4)
                    if net == "gnd": self.r("metal1", X(i), 0, X(i) + 4, y + 4)
                else:
                    hi = PBOT + wmin
                    y = PBOT if pos == "in" else (hi - 4 if pos == "out" else pos)
                    self.r("pdcontact", X(i), y, X(i) + 4, y + 4)
                    if net == "vdd": self.r("metal1", X(i), y, X(i) + 4, VDD_Y[1])

    # ---- routing helpers -------------------------------------------------------
    def vert(self, i, y1, y2):           # metal1 on contact column i
        self.r("metal1", X(i), y1, X(i) + 4, y2)

    def horiz(self, i1, i2, y1, h=3):    # metal1 from contact column i1 to i2
        self.r("metal1", X(i1), y1, X(i2) + 4, y1 + h)

    def inpad(self, j, y, pin=None):
        # replace the poly contact of gate j by a 5x5 stacked poly-m1-m2 contact, pin pad on metal2
        gx = G(j)
        self.rects = [r for r in self.rects if not (r[0] == "pc" and r[1] == gx - 1)]
        self.r("pm12contact", gx - 1, y, gx + 4, y + 5)
        if pin: self.lab(pin, "metal2", gx + 1, y + 2)
        self.pads[pin or f"_g{j}"] = (gx - 1, y)

    def outpad(self, i, y, pin="y"):
        self.r("m2contact", X(i), y, X(i) + 5, y + 5)
        self.lab(pin, "metal2", X(i) + 2, y + 2)
        self.pads[pin] = (X(i), y)

    def tcl(self):
        L = [f"tech load {TECH}", "snap lambda", f"load {self.name} -force", "edit"]
        for (layer, x1, y1, x2, y2) in self.rects:
            L += [f"box {x1} {y1} {x2} {y2}", f"paint {layer}"]
        for k, (text, layer, x, y) in enumerate(self.labels):
            L += [f"box {x} {y} {x} {y}", f"label {text} c {layer}", f"port make {k + 1}"]
        L += ["select top cell", f"save {self.name}", "quit -noprompt"]
        return "\n".join(L) + "\n"


PC_LO = 24   # default pc row (lower part of the gap)


def inv(wn, wp):
    c = Cell(f"inv_{wn}_{wp}", 2); c.frame()
    c.rows([("a", "a", wn, wp, [("np", 30)])],
           [("gnd", "out"), ("y", "in")], [("vdd", "out"), ("y", "in")])
    c.vert(1, 16, 48)
    c.inpad(0, 30, "a"); c.outpad(1, 20)
    return c


def tg(wn, wp):
    # own geometry: contact columns at x 14 and 28, gate x 22..24; the n and p gates are brought out
    # by poly jogs under the column metal to two stacked contacts at different x (cn left, cp right),
    # so the metal2 stubs of a parent cell never meet. Pins a, b on vias over the n diffusion.
    c = Cell(f"tg_{wn}_{wp}", 2); c.w = 48; c.frame()
    c.r("ndiffusion", 14, NTOP - wn, 32, NTOP); c.r("pdiffusion", 14, PBOT, 32, PBOT + wp)
    for x in (14, 28):
        c.r("ndcontact", x, 16, x + 4, 20); c.r("pdcontact", x, 44, x + 4, 48)
        c.r("metal1", x, 9, x + 4, 48)
    c.r("polysilicon", 22, NTOP - wn - 3, 24, 24); c.r("polysilicon", 2, 22, 24, 24)
    c.r("pm12contact", 2, 21, 7, 26)
    c.r("polysilicon", 22, 38, 24, PBOT + wp + 3); c.r("polysilicon", 22, 38, 43, 40)
    c.r("pm12contact", 38, 36, 43, 41)
    c.r("m2contact", 13, 9, 18, 14); c.r("m2contact", 28, 9, 33, 14)
    c.lab("a", "metal2", 15, 11); c.lab("b", "metal2", 30, 11)
    c.lab("cn", "metal2", 4, 23); c.lab("cp", "metal2", 40, 38)
    c.pads = {"cn": (2, 21), "a": (13, 9), "b": (28, 9), "cp": (38, 36)}
    return c


def nand2():
    c = Cell("nand2", 3); c.frame()
    c.rows([("a", "a", 10, 10, [("np", PC_LO)]), ("b", "b", 10, 10, [("np", PC_LO)])],
           [("gnd", "out"), None, ("y", "in")], [("y", "in"), ("vdd", "out"), ("y", "in")])
    c.vert(2, 16, 48); c.vert(0, 37, 48); c.horiz(0, 2, 37)
    c.inpad(0, PC_LO, "a"); c.inpad(1, PC_LO, "b"); c.outpad(2, 34)
    return c


def nor2():
    c = Cell("nor2", 3); c.frame()
    c.rows([("a", "a", 5, 20, [("np", 32)]), ("b", "b", 5, 20, [("np", 32)])],
           [("y", "in"), ("gnd", "out"), ("y", "in")], [("vdd", "out"), None, ("y", "in")])
    c.vert(2, 16, 48); c.vert(0, 16, 25); c.horiz(0, 2, 22)
    c.inpad(0, 32, "a"); c.inpad(1, 32, "b"); c.outpad(2, 22)
    return c


def aoi21():
    # gate order a b c ; n: gnd a . b y c gnd ; p: m a y b m c vdd
    c = Cell("aoi21", 4); c.frame()
    c.rows([("a", "a", 10, 20, [("np", PC_LO)]), ("b", "b", 10, 20, [("np", PC_LO)]),
            ("c", "c", 5, 20, [("np", PC_LO)])],
           [("gnd", "out"), None, ("y", "in"), ("gnd", "out")],
           [("m", "out"), ("y", "in"), ("m", "out"), ("vdd", "out")])
    c.horiz(0, 2, 60)                                   # m over the p diffusion
    c.vert(1, 37, 48); c.vert(2, 16, 40); c.horiz(1, 2, 37)
    for k, n in enumerate("abc"): c.inpad(k, PC_LO, n)
    c.outpad(2, 34)
    return c


def oai21():
    # gate order c a b ; n: gnd c n1 a y b n1 ; p: y c vdd a . b y
    c = Cell("oai21", 4); c.frame()
    c.rows([("c", "c", 10, 10, [("np", PC_LO)]), ("a", "a", 10, 20, [("np", PC_LO)]),
            ("b", "b", 10, 20, [("np", PC_LO)])],
           [("gnd", "out"), ("n1", "out"), ("y", "in"), ("n1", "out")],
           [("y", "in"), ("vdd", "out"), None, ("y", "in")])
    c.horiz(1, 3, 10)                                   # n1 over the n diffusion
    c.vert(0, 37, 48); c.vert(3, 37, 48); c.vert(2, 16, 40); c.horiz(0, 3, 37)
    for k, n in enumerate("cab"): c.inpad(k, PC_LO, n)
    c.outpad(2, 34)
    return c


def aoi22():
    # gate order a b d c ; n: gnd a . b y d . c gnd ; p: m a vdd b m d y c m
    c = Cell("aoi22", 5); c.frame()
    c.rows([(g, g, 10, 20, [("np", PC_LO)]) for g in "abdc"],
           [("gnd", "out"), None, ("y", "in"), None, ("gnd", "out")],
           [("m", 52), ("vdd", "out"), ("m", 52), ("y", "in"), ("m", 52)])
    c.horiz(0, 4, 52)                                   # m through the middle of the p diffusion
    c.vert(3, 37, 48); c.vert(2, 16, 40); c.horiz(2, 3, 37)
    for k, n in enumerate("abdc"): c.inpad(k, PC_LO, n)
    c.outpad(2, 34)
    return c


def maj():
    # gate order b a c a b ; n: gnd b . a y c n1 a gnd b n1 ; p: vdd b . a y c m1 a vdd b m1
    # the two a gates and the two b gates are joined inside the cell in metal3 below the pads
    # (metal2 stubs down to via2), so the c pad keeps a free way up for a parent stub.
    c = Cell("maj", 6); c.frame()
    c.rows([(g, g, 10, 20, [("np", 28)]) for g in "bacab"],
           [("gnd", "out"), None, ("y", "in"), ("n1", "in"), ("gnd", "out"), ("n1", "in")],
           [("vdd", "out"), None, ("y", "in"), ("m1", "in"), ("vdd", "out"), ("m1", "in")])
    c.vert(2, 16, 48)
    c.vert(3, 16, 24); c.vert(5, 16, 24); c.horiz(3, 5, 21)       # n1
    c.vert(3, 40, 48); c.vert(5, 40, 48); c.horiz(3, 5, 40)       # m1
    c.inpad(0, 28, "b"); c.inpad(1, 28, "a"); c.inpad(2, 28, "c"); c.inpad(3, 28); c.inpad(4, 28)
    for (j, k, ym) in ((1, 3, 12), (0, 4, 3)):                     # a: g1-g3 at y 12, b: g0-g4 at y 3
        for g in (j, k):
            c.r("metal2", G(g), ym, G(g) + 3, 33)
            c.r("m3contact", G(g) - 1, ym, G(g) + 4, ym + 5)
        c.r("metal3", G(j) - 1, ym + 1, G(k) + 4, ym + 4)
    c.outpad(2, 37)
    return c


GEN = {"inv_5_10": lambda: inv(5, 10), "inv_10_20": lambda: inv(10, 20),
       "tg_5_10": lambda: tg(5, 10), "tg_10_20": lambda: tg(10, 20),
       "nand2": nand2, "nor2": nor2, "aoi21": aoi21, "oai21": oai21, "aoi22": aoi22, "maj": maj}


def build(name):
    c = GEN[name]()
    os.makedirs(CELLS, exist_ok=True); os.makedirs(SCRIPTS, exist_ok=True)
    mag = os.path.join(CELLS, name + ".mag")
    if os.path.exists(mag): os.remove(mag)          # TOOLCHAIN: never rebuild over an old .mag
    p = os.path.join(SCRIPTS, name + ".tcl")
    open(p, "w").write(c.tcl())
    r = subprocess.run(["magic", "-dnull", "-noconsole", p], cwd=CELLS, capture_output=True, text=True, timeout=300)
    if not os.path.exists(mag):
        print(name, "MAGIC FAILED\n", (r.stdout + r.stderr)[-1500:]); return False
    print(name, "built, width", c.w, "lambda")
    import json
    pj = os.path.join(CELLS, "pads.json")
    d = json.load(open(pj)) if os.path.exists(pj) else {}
    d[name] = {"w": c.w, "pads": {k: v for k, v in c.pads.items() if not k.startswith("_")}}
    open(pj + ".tmp", "w").write(json.dumps(d, indent=1)); os.replace(pj + ".tmp", pj)
    return True


if __name__ == "__main__":
    for n in sys.argv[1:] or GEN:
        build(n)
