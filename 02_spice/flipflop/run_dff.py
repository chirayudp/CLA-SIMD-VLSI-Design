#!/usr/bin/env python3
"""Helper (not a figure tool): runs the DFF decks with ngspice, parses .meas lines, does the
setup/hold bisection. Run from the project root: python3 02_spice/flipflop/run_dff.py [func|tcq|setup|hold|char|cand]
Every number printed comes from a .meas line in logs/m1/."""
import os, re, subprocess, sys
ROOT = os.getcwd(); D = "02_spice/flipflop"; LOG = "logs/m1"; TMP = "/tmp/dffrun"
os.makedirs(TMP, exist_ok=True); os.makedirs(LOG, exist_ok=True)
ENV = dict(os.environ, OMP_NUM_THREADS="1")

def run(deck, params, tag, keep=False):
    txt = open(f"{D}/{deck}").read()
    for k, v in params.items():
        txt, n = re.subn(rf"(?m)^\.param {k}=.*$", f".param {k}={v}", txt)
        assert n == 1, k
    p = f"{TMP}/{tag}.sp"; open(p, "w").write(txt)
    out = subprocess.run(["ngspice", "-b", p], capture_output=True, text=True, env=ENV).stdout
    if keep:
        tmp = f"{LOG}/{tag}.log.tmp"; open(tmp, "w").write(out); os.replace(tmp, f"{LOG}/{tag}.log")
    m = {}
    for line in out.splitlines():
        g = re.match(r"^(\w+)\s*=\s*([-+0-9.eE]+)", line)
        if g: m[g.group(1)] = float(g.group(2))
    return m

def ok(m, pol, lim):
    """capture is good if Q ends at the right rail and tcq is within the limit"""
    if "tcq" not in m or "qend" not in m: return False
    good = m["qend"] > 1.62 if pol else m["qend"] < 0.18
    return good and m["tcq"] <= lim

def bisect(deck, key, pol, lim, lo, hi, extra, tag):
    """lo fails, hi passes; returns the smallest passing value to 0.1 ps"""
    assert ok(run(deck, dict(extra, pol=pol, **{key: f"{hi}p"}), tag), pol, lim)
    assert not ok(run(deck, dict(extra, pol=pol, **{key: f"{lo}p"}), tag), pol, lim)
    while hi - lo > 0.1:
        mid = (lo + hi) / 2
        if ok(run(deck, dict(extra, pol=pol, **{key: f"{mid}p"}), tag), pol, lim): hi = mid
        else: lo = mid
    hi = round(hi, 2)
    run(deck, dict(extra, pol=pol, **{key: f"{hi}p"}), tag, keep=True)   # log of the reported point
    return hi

def char(wo, nl, pre):
    ex = dict(wo=wo, nl=nl); res = {}
    for pol in (1, 0):
        n = "r" if pol else "f"
        m = run("dff_setup.sp", dict(ex, pol=pol, tdc="800p"), f"{pre}tcq_{n}", keep=True)
        t0 = m["tcq"]; res[f"tcq_{n}"] = t0 * 1e12
        res[f"tsu_{n}"] = bisect("dff_setup.sp", "tdc", pol, 1.1 * t0, -300, 400, ex, f"{pre}setup_{n}")
        res[f"th_{n}"] = bisect("dff_hold.sp", "th", pol, 1.1 * t0, -300, 300, ex, f"{pre}hold_{n}")
    return res

def func():
    m = run("dff_func.sp", {}, "dff_func", keep=True)
    exp = [0, 1, 0, 0, 1, 1, 0, 1]
    def errors(e):
        n = 0
        for i, b in enumerate(e, 1):
            for s in "ab":
                v = m[f"q{s}{i}"]
                n += 0 if (v > 1.62 if b else v < 0.18) else 1
        return n
    e = errors(exp); neg = errors([1 - b for b in exp])
    g = (m["qglitch_max"] < 0.18) and (m["qglitch_min"] > 1.62)
    print(f"FUNC errors={e}/16 (must be 0)  negative_test_errors={neg}/16 (must be 16)  glitch_free={g}")
    print("FUNC", "PASS" if (e == 0 and neg == 16 and g) else "FAIL")

if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else "func"
    if what == "func": func()
    elif what == "tcq":
        res = {}
        for pol in (1, 0):
            n = "r" if pol else "f"
            m = run("dff_setup.sp", dict(wo=1, nl=1, pol=pol, tdc="800p"), f"dff_tcq_{n}", keep=True)
            res[f"tcq_{n}"] = m["tcq"] * 1e12
        print("TCQ wo=1 nl=1 (ps):", res)
    elif what == "setup":
        res = {}
        for pol in (1, 0):
            n = "r" if pol else "f"
            m = run("dff_setup.sp", dict(wo=1, nl=1, pol=pol, tdc="800p"), f"dff_tcq_{n}", keep=True)
            t0 = m["tcq"]
            res[f"tsu_{n}"] = bisect("dff_setup.sp", "tdc", pol, 1.1 * t0, -300, 400, dict(wo=1, nl=1), f"dff_setup_{n}")
        print("SETUP wo=1 nl=1 (ps):", res)
    elif what == "hold":
        res = {}
        for pol in (1, 0):
            n = "r" if pol else "f"
            m = run("dff_setup.sp", dict(wo=1, nl=1, pol=pol, tdc="800p"), f"dff_tcq_{n}", keep=True)
            t0 = m["tcq"]
            res[f"th_{n}"] = bisect("dff_hold.sp", "th", pol, 1.1 * t0, -300, 300, dict(wo=1, nl=1), f"dff_hold_{n}")
        print("HOLD wo=1 nl=1 (ps):", res)
    elif what == "char":
        r = char(1, 1, "dff_"); print("CHAR wo=1 nl=1 (ps):", r)
    elif what == "cand":
        for wo in (1, 2):
            for nl in (1, 4):
                r = char(wo, nl, f"cand_wo{wo}_nl{nl}_"); print(f"CAND wo={wo} nl={nl} (ps):", r)
