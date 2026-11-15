#!/usr/bin/env python3
"""flat_lvs.py: compare two SPICE decks after ngspice has flattened them (D-017 Xschem check).

    python3 tools/flat_lvs.py <deckA.sp> <deckB.sp> <name> <port> [<port> ...]

Each deck holds .include lines and top-level instances only (no sources, no analysis). ngspice
reads it and prints the flat netlist with `listing expand`, which evaluates every .param and
per-instance parameter (SC=...), so stack multipliers and scale factors are checked as numbers.
The MOSFET lines of both flat netlists are written as one subckt <name> with the given ports
(node 0 becomes gnd) and compared by tools/lvs.py (netgen: device type, W, L, connectivity;
S/D permutable). Work files: logs/xschem/<name>/. Exit 0 on a unique match.
Helper only: the netlists themselves come from Xschem and from the hand-written library.
"""
import os, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
deck_a, deck_b, name, ports = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
work = os.path.join(ROOT, "logs", "xschem", name)
os.makedirs(work, exist_ok=True)


SCALE = {"f": 1e-15, "p": 1e-12, "n": 1e-9, "u": 1e-6, "m": 1e-3}


def num(t):
    t = t.lower()
    return float(t[:-1]) * SCALE[t[-1]] if t[-1] in SCALE else float(t)


def flatten(deck, tag):
    deck = os.path.abspath(deck)
    r = subprocess.run(["ngspice", "-p"], input=f"source {deck}\nlisting expand\nquit\n",
                       capture_output=True, text=True, cwd=os.path.dirname(deck), timeout=300)
    devs = []
    for ln in r.stdout.splitlines():
        m = re.match(r"\s*\d+\s*:\s*(m\S+)\s+(\S+)\s+(\S+)\s+(\S+)\s+(\S+)\s+(cmos[np])\s+w=\s*(\S+)\s+l=\s*(\S+)", ln, re.I)
        if not m:
            continue
        nm, d, g, s, b, mod, w, l = m.groups()
        fix = lambda n: "gnd" if n == "0" else n.replace(".", "_").replace("#", "_")
        devs.append(f"M{nm[1:].replace('.', '_')} {fix(d)} {fix(g)} {fix(s)} {fix(b)} {mod.upper()} "
                    f"W={num(w):.4e} L={num(l):.4e}")
    nets = {t for d in devs for t in d.split()[1:5]}
    missing = [p for p in ports if p not in nets]
    if missing:
        sys.exit(f"{tag}: ports not connected to any MOSFET in the flat netlist: {missing}")
    if not devs:
        sys.exit(f"{tag}: ngspice gave no MOSFETs\n" + r.stdout[-2000:] + r.stderr[-2000:])
    out = os.path.join(work, f"{name}_{tag}_flat.spice")
    with open(out + ".tmp", "w") as f:
        f.write(f"* {tag}: {os.path.relpath(deck, ROOT)} flattened by ngspice (listing expand)\n")
        f.write(f".subckt {name} {' '.join(ports)}\n" + "\n".join(devs) + f"\n.ends {name}\n.end\n")
    os.replace(out + ".tmp", out)
    print(f"{tag}: {len(devs)} MOSFETs from {os.path.relpath(deck, ROOT)}")
    return out


fa, fb = flatten(deck_a, "A"), flatten(deck_b, "B")
r = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "lvs.py"), fa, fb, name, name])
sys.exit(r.returncode)
