#!/usr/bin/env python3
"""Placement search for the compact floor plan, STATE.md D-M4-4. Prints results only, writes nothing.

    python3 03_magic/floor_opt.py rows        best left-to-right order of the subcells inside dff, pg, pg0, carry4
    python3 03_magic/floor_opt.py adder       best order of the 9 adder blocks (all 9! orders)
    python3 03_magic/floor_opt.py dffs        DFF slots around the adder row (simulated annealing)
Cost = sum over nets of the x span of their pins (half-perimeter wire length); for 'dffs' plus the row distance.
"""
import itertools, json, math, random, sys
sys.path.insert(0, "03_magic")
import gen_block as gb

P = json.load(open("03_magic/cells/pads.json"))


def hpwl(row, skip=()):
    x, pins = 0, {}
    for inst, cell, conn in row:
        for pin, net in conn.items():
            pins.setdefault(net, []).append(x + P[cell]["pads"][pin][0])
        x += P[cell]["w"]
    return sum(max(v) - min(v) for n, v in pins.items() if n not in skip), pins


def best_order(row, iters=60000, seed=1, f=lambda o: o):
    """f maps an order of the base row to the drawn row (parallel copies of sized gates next to their original)"""
    if len(row) <= 9:
        return list(min(itertools.permutations(row), key=lambda o: hpwl(f(o))[0]))
    random.seed(seed); cur = list(row); v = hpwl(f(cur))[0]; best = (v, cur[:]); T = 200.0
    for _ in range(iters):
        i, j = random.sample(range(len(cur)), 2); new = cur[:]; new[i], new[j] = new[j], new[i]
        nv = hpwl(f(new))[0]
        if nv <= v or random.random() < math.exp((v - nv) / T): cur, v = new, nv
        if v < best[0]: best = (v, cur[:])
        T = max(T * 0.9998, 0.5)
    return best[1]


if __name__ == "__main__":
    what = sys.argv[1]
    if what == "rows":
        for b in ("dff", "pg", "pg0", "carry4"):
            row = gb.BLOCKS[b][1]; f = lambda o, b=b: gb.sizes.expand(b, o); o = best_order(row, f=f)
            print(f"{b}: HPWL {hpwl(f(row))[0]} -> {hpwl(f(o))[0]} lambda; order {[i[0] for i in o]}")
    if what in ("adder", "dffs"):
        sys.path.insert(0, "03_magic")
        import gen_floor as gf
        blocks = {k: v for k, v in zip(gf.ORDER, gf.adder_row())}
        ext = set(gf.ADD.values()) | {"s0", "s1", "s2", "s3", "c4"}       # nets that also go to a DFF: weighted in 'dffs'
        if what == "adder":
            o = min(itertools.permutations(blocks), key=lambda o: hpwl([blocks[k] for k in o], skip=ext | {"tb0"})[0])
            print(f"adder order {list(o)}: HPWL without DFF nets {hpwl([blocks[k] for k in o], skip=ext | {'tb0'})[0]} "
                  f"(one-row cla4 order: {hpwl([blocks[k] for k in ['pg0','pg1','pg2','pg3','carry','s0','s1','s2','s3']], skip=ext | {'tb0'})[0]})")
        else:
            _, ap = hpwl(gf.adder_row())
            D = {n: ("q", r) for n, r in gf.REG.items()}; D.update({n: ("d", n) for n in ("s0", "s1", "s2", "s3", "c4")})
            off = {k: P["dff"]["pads"][k][0] for k in ("q", "d")}; DW = P["dff"]["w"]
            RY = {0: 330, 1: 220, 3: 230, 4: 340, 5: 450}        # vertical distance of each DFF row to the adder pins (lambda)
            NS = max(5, -(-2200 // DW)); slots = [(r, k) for r in RY for k in range(NS)]
            def tot(a):
                s = 0
                for n, (r, k) in a.items():
                    xs = ap[D[n][1]] + [k * DW + off[D[n][0]]]; s += max(xs) - min(xs) + RY[r]
                return s
            random.seed(2); best = None
            for rep in range(30):
                a = dict(zip(D, random.sample(slots, 14))); v = tot(a); T = 500.0
                for _ in range(20000):
                    x, y = random.sample(list(D), 2); new = dict(a)
                    if random.random() < .5: new[x], new[y] = a[y], a[x]
                    else: new[x] = random.choice([s for s in slots if s not in a.values()])
                    nv = tot(new)
                    if nv < v or random.random() < math.exp((v - nv) / T): a, v = new, nv
                    T *= 0.9997
                if best is None or v < best[0]: best = (v, a)
            rows = {r: [None] * NS for r in RY}
            for n, (r, k) in best[1].items(): rows[r][k] = n
            print(f"DFF slots (cost {best[0]}):", {r: v for r, v in rows.items() if any(v)})
