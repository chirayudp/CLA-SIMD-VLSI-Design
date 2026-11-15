#!/usr/bin/env python3
"""Write flat, real-unit reference netlists for LVS from the schematic library.

    python3 03_magic/make_ref.py        (from the project root)

Reads 02_spice/lib/dff.sp and 02_spice/lib/cla.sp (the netlists simulated in M1/M2), evaluates the
widths (W in lambda * 0.09 um, L = 2 lambda), flattens the hierarchy and writes
03_magic/ref/<cell>_ref.sp with ports "<pins> vdd gnd" and node 0 renamed gnd.
Size variants of inv and tg are written as inv_<wn>_<wp> and tg_<wn>_<wp>.
"""
import os, re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LAM = 0.09
OUT = os.path.join(ROOT, "03_magic", "ref")


def read_lib(paths):
    subs = {}
    for p in paths:
        lines = []
        for raw in open(p):
            raw = raw.rstrip("\n")
            if raw.startswith("+") and lines: lines[-1] += " " + raw[1:]
            else: lines.append(raw)
        cur = None
        for ln in lines:
            t = ln.split()
            if not t or t[0].startswith("*"): continue
            if t[0].lower() == ".subckt":
                pins, par = [], {}
                for x in t[2:]:
                    if "=" in x: k, v = x.split("="); par[k.lower()] = float(v)
                    else: pins.append(x.lower())
                cur = subs[t[1].lower()] = {"pins": pins, "par": par, "body": []}
            elif t[0].lower().startswith(".ends"): cur = None
            elif cur is not None: cur["body"].append(t)
    return subs


def ev(expr, par):
    e = expr.strip("{}").lower().replace("lambda", "1")
    for k, v in sorted(par.items(), key=lambda kv: -len(kv[0])):
        e = re.sub(rf"\b{k}\b", repr(v), e)
    return eval(e)


def flatten(subs, name, par_over, nets, prefix, out):
    s = subs[name]
    par = dict(s["par"]); par.update(par_over)
    m = dict(zip(s["pins"], nets)); m["0"] = "gnd"
    def n(x):
        x = x.lower()
        return m.get(x, prefix + x)
    for t in s["body"]:
        if t[0][0] in "Mm":
            kw = {k.lower(): v for k, v in (x.split("=", 1) for x in t[6:] if "=" in x)}
            w = ev(kw["w"], par); l = ev(kw["l"], par)
            out.append((prefix + t[0], n(t[1]), n(t[2]), n(t[3]), n(t[4]), t[5], w, l))
        elif t[0][0] in "Xx":
            args = [a for a in t[1:] if "=" not in a]
            sub = args[-1].lower(); conn = args[:-1]
            po = {}
            for a in t[1:]:
                if "=" in a: k, v = a.split("="); po[k.lower()] = ev(v, par)
            flatten(subs, sub, po, [n(c) for c in conn], prefix + t[0].lower() + "/", out)


def write(subs, name, cellname, par=None):
    s = subs[name]
    devs = []
    flatten(subs, name, par or {}, list(s["pins"]), "", devs)
    pins = [p for p in s["pins"] if p != "vdd"] + ["vdd", "gnd"]
    L = [f"* reference for LVS: {name} {par or ''} from 02_spice/lib, flattened, real units",
         f".subckt {cellname} " + " ".join(pins)]
    for (nm, d, g, so, b, mod, w, l) in devs:
        nm = "M" + re.sub(r"[^A-Za-z0-9]", "_", nm)
        L.append(f"{nm} {d} {g} {so} {b} {mod} w={w * LAM:.4g}u l={l * LAM:.4g}u")
    L.append(".ends")
    os.makedirs(OUT, exist_ok=True)
    open(os.path.join(OUT, cellname + "_ref.sp"), "w").write("\n".join(L) + "\n")
    return len(devs)


if __name__ == "__main__":
    subs = read_lib([os.path.join(ROOT, "02_spice", "lib", f) for f in ("dff.sp", "cla.sp", "simd.sp")])   # final sizing D-17
    jobs = [("inv", "inv_5_10", {"wn": 5, "wp": 10}), ("inv", "inv_10_20", {"wn": 10, "wp": 20}),
            ("tg", "tg_5_10", {"wn": 5, "wp": 10}), ("tg", "tg_10_20", {"wn": 10, "wp": 20}),
            ("dff", "dff", {})]
    jobs += [(c, c, {}) for c in ("nand2", "nor2", "aoi21", "oai21", "aoi22", "maj", "pg", "pg0", "sum", "carry4", "cla4", "cla4_reg", "cgate", "simd8", "cla8")]
    for sub, cell, par in jobs:
        print(cell, write(subs, sub, cell, par), "devices")
