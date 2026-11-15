#!/usr/bin/env python3
"""Helper: gate-level screen of ALL 512 x 511 input transitions of the D-14 adder, to choose which transitions
are simulated in NGSPICE (STATE.md D-15). It is not a timing result: the delays below are rough per-gate
values in units of about 10 ps (rise, fall), only good enough to rank transitions by the time of the LAST
output change (glitches included). All inputs switch at t = 0.
Writes 02_spice/cla/screen_top.json: 200 transitions drawn at random from those within 2 units of the latest one and 100 from the next 3 units.
Run from the project root: python3 02_spice/cla/screen.py"""
import json, random
import numpy as np
DLY = dict(inv=(4, 3), nand2=(5, 5), nor2=(9, 4), aoi21=(9, 6), oai21=(7, 7), aoi22=(10, 8), maj=(10, 8))   # (rise, fall)
F = dict(inv=lambda a: ~a, nand2=lambda a, b: ~(a & b), nor2=lambda a, b: ~(a | b), aoi21=lambda a, b, c: ~((a & b) | c),
         oai21=lambda a, b, c: ~((a | b) & c), aoi22=lambda a, b, c, d: ~((a & b) | (c & d)), maj=lambda a, b, c: ~((a & b) | (c & (a | b))))
NET = []          # (output, gate, inputs) in topological order, same connectivity as lib/cla.sp
for i in range(4):
    if i: NET.append((f"gb{i}", "nand2", (f"a{i}", f"b{i}")))
    NET += [(f"tb{i}", "nor2", (f"a{i}", f"b{i}")), (f"p{i}", "aoi21", (f"a{i}", f"b{i}", f"tb{i}")), (f"pb{i}", "inv", (f"p{i}",))]
NET += [("c0b", "inv", ("c0",)), ("c1b", "maj", ("a0", "b0", "c0")), ("c1", "inv", ("c1b",)), ("c2", "oai21", ("tb1", "c1b", "gb1")),
        ("c2b", "inv", ("c2",)), ("g21", "oai21", ("tb2", "gb1", "gb2")), ("t21", "nor2", ("tb2", "tb1")),
        ("g32", "oai21", ("tb3", "gb2", "gb3")), ("t32", "nor2", ("tb3", "tb2")), ("c3b", "aoi21", ("t21", "c1", "g21")),
        ("c3", "inv", ("c3b",)), ("c4b", "aoi21", ("t32", "c2", "g32")), ("c4", "inv", ("c4b",)),
        ("s0", "aoi22", ("pb0", "c0b", "p0", "c0")), ("s1", "aoi22", ("pb1", "c1b", "p1", "c1")),
        ("s2", "aoi22", ("pb2", "c2b", "p2", "c2")), ("s3", "aoi22", ("pb3", "c3b", "p3", "c3"))]
INS = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
OUT = ["s0", "s1", "s2", "s3", "c4"]
TMAX = 90

def inputs(code):          # code = a | b << 4 | c0 << 8, array of ints -> dict of bool arrays
    return {n: ((code >> j) & 1).astype(bool) for j, n in enumerate(INS)}

def steady(v):
    for o, g, i in NET: v[o] = F[g](*[v[x] for x in i])
    return v

allc = np.arange(512)
res = []
for f0 in range(0, 512, 16):
    frm = np.repeat(np.arange(f0, f0 + 16), 512); to = np.tile(allc, 16)
    old = steady(inputs(frm)); new = inputs(to)
    # w[node][t + H] for t in -H .. TMAX: history before 0 is the old steady state
    H = 12
    w = {n: np.empty((TMAX + H, len(frm)), bool) for n in list(old)}
    for n in INS: w[n][:H] = old[n]; w[n][H:] = new[n]
    for o, g, i in NET:
        dr, df = DLY[g]; w[o][:H] = old[o]
    for t in range(H, TMAX + H):          # time-stepped: every gate looks only at earlier times, so any order works
        for o, g, i in NET:
            dr, df = DLY[g]
            fr = F[g](*[w[x][t - dr] for x in i]); ff = F[g](*[w[x][t - df] for x in i])
            w[o][t] = (fr & ff) if dr > df else (fr | ff)
    last = np.zeros(len(frm), int); who = np.zeros(len(frm), int)
    for k, o in enumerate(OUT):
        ch = w[o][H:] != w[o][H - 1:-1]                       # change at step t
        lt = np.where(ch.any(0), TMAX - 1 - np.argmax(ch[::-1], 0), 0)
        who = np.where(lt > last, k, who); last = np.maximum(last, lt)
        fin = steady(inputs(to))[o]; assert (w[o][-1] == fin).all(), "not settled"
    res += [(int(l), int(a), int(b), OUT[k]) for l, a, b, k in zip(last, frm, to, who) if a != b]
res.sort(reverse=True)
dec = lambda c: (c & 15, (c >> 4) & 15, c >> 8)
random.seed(2047)
top = [r for r in res if r[0] >= res[0][0] - 2]          # every transition within 2 units of the latest one
nxt = [r for r in res if res[0][0] - 5 <= r[0] < res[0][0] - 2]
pick = random.sample(top, 200) + random.sample(nxt, 100)
chk = [r for r in res if dec(r[1]) == (13, 6, 0) and dec(r[2]) == (3, 9, 1)][0]
print("model time of D,6,0->3,9,1 (slowest of the 120 random SPICE vectors):", chk[0], chk[3])
json.dump([dict(rank_time=l, frm=dec(a), to=dec(b), out=o) for l, a, b, o in pick], open("02_spice/cla/screen_top.json", "w"))
import collections
print(f"screened {len(res)} transitions; latest model time {res[0][0]} units; histogram of the last 6 values:", sorted(collections.Counter(r[0] for r in res).items())[-6:])
print(f"top tier: {len(top)} transitions, outputs:", dict(collections.Counter(r[3] for r in top)))
f = lambda c: "%X,%X,%d" % dec(c)
print("top 5:", [f"{f(a)}->{f(b)} {o} {l}" for l, a, b, o in res[:5]])
