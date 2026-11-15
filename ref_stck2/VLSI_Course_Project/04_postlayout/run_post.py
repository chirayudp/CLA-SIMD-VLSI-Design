#!/usr/bin/env python3
"""Post-layout runs of the registered 4-bit CLA (Fig. 1(i), I.8 to I.10), STATE.md M4 section.

    python3 04_postlayout/run_post.py func <T_ps> | crit <T_ps> | fmax <lo> <hi> | confirm <T_ps> [seed] | screen <T_ps> <chunk> | worst | power <T_ps> <tpd_ps>

Same vectors, stimulus, loads, checker and timing definitions as 02_spice/cla/run_cla.py (D-12, D-15);
the only change is the device under test: the extracted layout 04_postlayout/cla4_reg_pex.sp (parasitic C,
real units) instead of the schematic subckt cla4_reg. Logs go to logs/m4/post_*.log.
"""
import os, sys, json, random
sys.path.insert(0, "02_spice/cla")
import run_cla as rc

rc.LOG = "logs/m4"; os.makedirs(rc.LOG, exist_ok=True)
PEX = "04_postlayout/cla4_reg_pex.sp"
D = "04_postlayout"
_deck = rc.deck


def deck(vecs, T, path, lib=None, title="", timing=True):
    _deck(vecs, T, path, lib=rc.LIB, title="POST-LAYOUT (extracted) " + title, timing=timing)
    s = open(path).read()
    s = s.replace(".include 02_spice/lib/dff.sp\n.include 02_spice/lib/cla.sp\n",
                  f".include {D}/load_inv.sp\n.include {PEX}\n")
    old = f"Xdut {' '.join(rc.INS)} clk {' '.join(rc.QO)} vdd cla4_reg\n"
    assert old in s and PEX in s
    s = s.replace(old, f"Xdut {' '.join(rc.INS)} clk {' '.join(rc.QO)} vdd 0 cla4_reg_pex\n")
    rc.write(path, s)


rc.deck = deck
# D-M4-6: the slowest transitions of the post-layout screen (run_post.py screen) are added to the M2 set
PW = [tuple(v) for pair in json.load(open(f"{D}/post_worst.json")) for v in pair[:2]] if os.path.exists(f"{D}/post_worst.json") else []
VECS = rc.SW + rc.CRIT + rc.RAND + PW

if __name__ == "__main__":
    what = sys.argv[1]
    if what == "func":
        T = float(sys.argv[2]); vecs = rc.HAND + rc.RAND; p = f"{D}/post_func.sp"
        deck(vecs, T, p, title="functional test, handout vector then 16 random vectors", timing=False)
        m = rc.run(p, f"post_func_T{T:g}"); e = rc.check(m, vecs); neg = rc.check(m, vecs, neg=True)
        line = (f"POST FUNC T={T:g} ps errors={e}/{5*len(vecs)} negative_test_errors={neg}/{5*len(vecs)} "
                + ("PASS" if e == 0 and neg == 5 * len(vecs) else "FAIL"))
        print(line); open(f"{rc.LOG}/post_func_T{T:g}.log", "a").write(line + "\n")
    elif what == "crit":
        T = float(sys.argv[2]); p = f"{D}/post_crit_T{T:g}.sp"
        deck(VECS, T, p, title="12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors")
        m = rc.run(p, f"post_crit_T{T:g}"); e = f"POST CRIT T={T:g} ps errors={rc.check(m, VECS)}/{5*len(VECS)}"; print(e)
        ls = rc.show(rc.timing(m, VECS, T), "POSTCRIT"); open(f"{rc.LOG}/post_crit_T{T:g}.log", "a").write("\n".join([e] + ls) + "\n")
    elif what == "fmax":
        def good(T, tag=None):
            p = "/tmp/post_fmax.sp" if not tag else f"{D}/post_tmin.sp"
            deck(VECS, T, p, title="period sweep", timing=False)
            return rc.check(rc.run(p, tag), VECS) == 0
        lo, hi = int(sys.argv[2]), int(sys.argv[3])
        assert good(hi) and not good(lo)
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if good(mid): hi = mid
            else: lo = mid
        assert good(hi, f"post_tmin_T{hi}")
        deck(VECS, lo, "/tmp/post_fail.sp", timing=False); e = rc.check(rc.run("/tmp/post_fail.sp", f"post_tmin_fail_T{lo}"), VECS)
        line = f"POST FMAX_SIM smallest passing period {hi} ps (fmax {1e6/hi:.0f} MHz); {lo} ps fails with {e} wrong samples of {5*len(VECS)}"
        print(line); open(f"{rc.LOG}/post_tmin_T{hi}.log", "a").write(line + "\n")
    elif what == "confirm":
        T = float(sys.argv[2]); seed = int(sys.argv[3]) if len(sys.argv) > 3 else 47; sfx = "" if seed == 47 else f"_s{seed}"
        random.seed(seed); vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(120)]
        p = f"{D}/post_confirm.sp"; deck(vecs, T, p, title=f"120 extra random vectors (seed {seed})")
        m = rc.run(p, f"post_confirm_T{T:g}{sfx}")
        e = f"POST CONFIRM seed {seed} T={T:g} ps errors={rc.check(m, vecs)}/{5*len(vecs)} negative_test_errors={rc.check(m, vecs, neg=True)}/{5*len(vecs)}"; print(e)
        ls = rc.show(rc.timing(m, vecs, T), "POSTCONFIRM", quiet=True); open(f"{rc.LOG}/post_confirm_T{T:g}{sfx}.log", "a").write("\n".join([e] + ls) + "\n")
    elif what == "power":       # I.11 post-layout: same vectors, window and formula as run_cla.py power
        rc.power_run(float(sys.argv[2]), float(sys.argv[3]), "post", D)
    elif what == "screen":      # D-M4-6: post-layout screen, random vectors at a relaxed period, chunk k (100 vectors, seed 11+k)
        T, k = float(sys.argv[2]), int(sys.argv[3]); random.seed(11 + k)
        vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(100)]
        p = f"{D}/post_screen_{k}.sp"; deck(vecs, T, p, title=f"post-layout screen chunk {k}, 100 random vectors (seed {11 + k})")
        m = rc.run(p, f"post_screen_T{T:g}_{k}"); rows = sorted(rc.timing(m, vecs, T), key=lambda r: -r["tco"])
        e = f"POST SCREEN chunk {k} T={T:g} ps errors={rc.check(m, vecs)}/{5*len(vecs)}; 10 slowest transitions (clock to last adder output):"
        ls = [e] + [f"  {r['frm']} -> {r['to']}: clk-to-out {r['tco']:.1f} ps ({r['out']})" for r in rows[:10]]
        print("\n".join(ls)); open(f"{rc.LOG}/post_screen_T{T:g}.log", "a").write("\n".join(ls) + "\n")
        json.dump([[list(r["frm"]), list(r["to"]), r["tco"]] for r in rows[:10]], open(f"{D}/post_screen_{k}.json", "w"))
    elif what == "worst":       # merge the screen chunks: the 12 slowest transitions -> post_worst.json
        import glob
        rows = sorted((r for f in sorted(glob.glob(f"{D}/post_screen_*.json")) for r in json.load(open(f))), key=lambda r: -r[2])[:12]
        json.dump([[r[0], r[1]] for r in rows], open(f"{D}/post_worst.json", "w"))
        print("post_worst.json:", [(tuple(r[0]), tuple(r[1]), round(r[2], 1)) for r in rows])
