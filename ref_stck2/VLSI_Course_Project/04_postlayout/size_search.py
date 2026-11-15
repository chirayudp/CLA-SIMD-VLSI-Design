#!/usr/bin/env python3
"""Post-layout sizing search (STATE.md D-M4-5). Greedy: one gate role at a time is made wider (all widths x k) in a
copy of the extracted netlist, keeping a change only if the worst clock-to-output time of the critical-path deck
(run_post.py crit vectors, T = 1300 ps so every cycle settles) drops. Wiring capacitance is kept from the current
layout, so this is an estimate; the final numbers come from the re-drawn layout.

    python3 04_postlayout/size_search.py <pex.sp> <log>  [block.inst=k ...] [roles=block.inst,...]   (start point, roles to try)
The deck is run_post.py VECS (M2 set + post-layout screen worst, D-M4-6).
Logic is never changed: only W of existing transistors.
"""
import re, sys, os, json
sys.argv_ = sys.argv[:]; sys.argv = ["x"]
sys.path.insert(0, "04_postlayout"); sys.path.insert(0, "02_spice/cla")
import run_post as rp, run_cla as rc

SRC, LOGF = sys.argv_[1], sys.argv_[2]
ROLES = [("pg", "xt"), ("pg", "xp"), ("pg", "xi"), ("pg", "xg"), ("pg0", "xt"), ("pg0", "xp"), ("pg0", "xi"), ("sum", "xx"),
         ("dff", "xi3"), ("dff", "xck1"), ("dff", "xck2"), ("dff", "xt3"), ("dff", "xi1"), ("dff", "xt1")] + \
        [("carry4", x) for x in ("xi0", "xm", "xi1", "xo2", "xi2", "xg21", "xt21", "xg32", "xt32", "xa3", "xi3", "xa4", "xi4")]


def scaled(text, sizes):
    """sizes {(block, inst): k}: give each sized instance its own copy of the leaf subckt with every W (and AD/AS/PD/PS) x k"""
    leafs = {}
    for (blk, inst), k in sizes.items():
        if k == 1: continue
        m = re.search(rf"(?ms)^\.subckt {blk} .*?^\.ends", text)
        body = m.group(0)
        line = re.search(rf"(?m)^X{inst} .*$", body).group(0)
        leaf = line.split()[-1]; new = f"{leaf}_k{k:g}"
        if new not in leafs:
            lm = re.search(rf"(?ms)^\.subckt {leaf} .*?^\.ends", text).group(0)
            L = lm.split("\n"); L[0] = L[0].replace(f".subckt {leaf} ", f".subckt {new} ")
            for j, l in enumerate(L):
                if l.startswith("M"):
                    w = float(re.search(r"w=([\d.]+)u", l).group(1)); L[j] = re.sub(r"w=[\d.]+u", f"w={w*k:.4g}u", l)
                    L[j+1] = re.sub(r"(ad|as)=([\d.]+)p", lambda q: f"{q.group(1)}={float(q.group(2))*k:.4g}p", L[j+1])
                    L[j+1] = re.sub(r"(pd|ps)=([\d.]+)u", lambda q: f"{q.group(1)}={float(q.group(2))+2*w*(k-1):.4g}u", L[j+1])
            leafs[new] = "\n".join(L)
        text = text.replace(body, body.replace(line, line[: -len(leaf)] + new))
    return "\n".join(leafs.values()) + "\n" + text


def evaluate(sizes, T=1300):
    open("/tmp/size_pex.sp", "w").write(scaled(open(SRC).read(), sizes))
    p = "/tmp/size_crit.sp"; rp.deck(rp.VECS, T, p)
    s = open(p).read().replace(rp.PEX, "/tmp/size_pex.sp"); open(p, "w").write(s)
    m = rc.run(p); e = rc.check(m, rp.VECS); rows = rc.timing(m, rp.VECS, T)
    return max(r["tco"] for r in rows), e


if __name__ == "__main__":
    sizes = {}
    roles = None
    for a in sys.argv_[3:]:
        if a.startswith("roles="): roles = [tuple(x.split(".")) for x in a[6:].split(",")]; continue
        r, k = a.split("="); b, i = r.split("."); sizes[(b, i)] = float(k)
    if roles: ROLES[:] = roles
    log = open(LOGF, "a")
    best, e = evaluate(sizes); print(f"start {best:.1f} ps errors {e} sizes {sizes}", file=log, flush=True)
    for rnd in range(2):
        improved = False
        for role in ROLES:
            for k in (2, 3):
                if sizes.get(role, 1) >= k: continue
                trial = dict(sizes); trial[role] = k
                v, e = evaluate(trial)
                print(f"  try {role[0]}.{role[1]} x{k}: {v:.1f} ps errors {e}", file=log, flush=True)
                if e == 0 and v < best - 2:
                    best, sizes, improved = v, trial, True
                    print(f"KEEP {role[0]}.{role[1]} x{k} -> {best:.1f} ps", file=log, flush=True)
                else:
                    break
        if not improved: break
    print("FINAL", best, json.dumps({f"{b}.{i}": k for (b, i), k in sizes.items()}), file=log, flush=True)
