#!/usr/bin/env python3
"""
Task T1: SPICE & Logic Optimization Benchmark Suite (EC2.201 VLSI Design)
Student: Chirayu D P (2025102013)
Technology: TSMC 180nm CMOS (01_tech/TSMC_180nm.txt), VDD=1.8V, temp=27C,
            50ps input slew, 20*LAMBDA/10*LAMBDA inverter loads.

Run from the repository/worktree root:
    python3 work/w1_logic_opt/run_opt.py

Generates reproducible NGSPICE decks under work/w1_logic_opt/decks/,
verifies Boolean equivalence across all truth-table/vector states first,
and measures transistor count, max stack depth, worst-case delay, and Pavg
across all 5 required comparisons, saving logs to logs/w1/.
"""

import json
import os
import random
import re
import subprocess
import sys

DECK_DIR = "work/w1_logic_opt/decks"
LOG_DIR = "logs/w1"
ENV = dict(os.environ, OMP_NUM_THREADS="1")
VDD = 1.8

os.makedirs(DECK_DIR, exist_ok=True)
os.makedirs(LOG_DIR, exist_ok=True)


def check_cwd():
    if not os.path.exists("02_spice/lib/common.sp"):
        sys.exit("ERROR: Run this script from the project/worktree root (missing 02_spice/lib/common.sp).")


def write_file(path, text):
    tmp = path + ".tmp"
    with open(tmp, "w") as f:
        f.write(text)
    os.replace(tmp, path)


def run_ngspice(deck_path, tag):
    proc = subprocess.run(
        ["ngspice", "-b", deck_path],
        capture_output=True,
        text=True,
        env=ENV,
    )
    out = proc.stdout + ("\n--- STDERR ---\n" + proc.stderr if proc.stderr.strip() else "")
    keep = [
        line
        for line in out.splitlines()
        if line.strip()
        and not line.startswith(
            ("Reference value", " Reference value", "Warning: v(", "Note: Starting dynamic")
        )
    ]
    write_file(f"{LOG_DIR}/{tag}.log", "\n".join(keep) + "\n")
    meas = {}
    for line in out.splitlines():
        m = re.match(r"^\s*([a-zA-Z_][a-zA-Z0-9_]*)\s*=\s*([-+0-9.eE]+)", line)
        if m:
            meas[m.group(1).lower()] = float(m.group(2))
    return meas, proc.returncode


def rail_ok(val, bit):
    return val is not None and (val > 1.62 if bit else val < 0.18)


def pwl_sources(ins, vec_dicts, t_fn):
    lines = []
    for name in ins:
        pts = [f"0 {VDD * vec_dicts[0][name]:g}"]
        for n in range(1, len(vec_dicts)):
            if vec_dicts[n][name] != vec_dicts[n - 1][name]:
                tc = t_fn(n)
                pts.append(
                    f"{tc - 25:.2f}p {VDD * vec_dicts[n - 1][name]:g} "
                    f"{tc + 25:.2f}p {VDD * vec_dicts[n][name]:g}"
                )
        lines.append(f"V{name} {name} 0 PWL({' '.join(pts)})")
    return "\n".join(lines) + "\n"


def verify_vectors(meas, exp_list, outputs, prefix_map=None):
    """Returns (errors, neg_errors, total_samples)."""
    err = 0
    neg_err = 0
    tot = len(exp_list) * len(outputs)
    for n, exp in enumerate(exp_list):
        for o in outputs:
            key = f"v_{(prefix_map[o] if prefix_map else o)}_{n}".lower()
            v = meas.get(key)
            if not rail_ok(v, exp[o]):
                err += 1
            if not rail_ok(v, 1 - exp[o]):
                neg_err += 1
    return err, neg_err, tot


# =============================================================================
# Comparison 1: XOR Alternatives (10T Static vs 8T TG vs 12T Static CMOS)
# =============================================================================
def run_comp1():
    print("\n=== COMPARISON 1: XOR Alternatives ===")
    # Visits all 4 states and exercises all 8 single-input transitions (4 rise, 4 fall)
    seq = [(0, 0), (1, 0), (1, 1), (0, 1), (0, 0), (0, 1), (1, 1), (1, 0), (0, 0)]
    TV = 2000.0
    t = lambda n: 1000.0 + n * TV
    vdicts = [{"a": a, "b": b} for a, b in seq]
    exp_list = [{"p": a ^ b} for a, b in seq]

    duts = [
        ("static_10t", "xor2", 10, 2, "nor2 + aoi21 (02_spice/gates/xor2.sp)"),
        ("tg_8t", "xor2_tg", 8, 1, "2*inv + 2*tg (02_spice/alternatives/xor2_tg.sp)"),
        ("cmos_12t", "xor2_12t", 12, 2, "2*inv + aoi22 (work/w1_logic_opt/lib_xor.sp)"),
    ]

    deck = [
        "* comp1_xor.sp : XOR Alternatives (10T Static vs 8T TG vs 12T CMOS)",
        ".include 02_spice/lib/common.sp",
        ".include 02_spice/gates/xor2.sp",
        ".include 02_spice/alternatives/xor2_tg.sp",
        ".include work/w1_logic_opt/lib_xor.sp",
        "",
    ]
    for tag, sub, _, _, _ in duts:
        deck.append(f"Vdd_{tag} vdd_{tag} 0 {{SUPPLY}}")
    deck.append(pwl_sources(["a", "b"], vdicts, t))
    for tag, sub, _, _, _ in duts:
        deck.append(f"X_{tag} a b p_{tag} vdd_{tag} {sub}")
        deck.append(f"Xl_{tag} p_{tag} ld_{tag} vdd_{tag} inv wn=10 wp=20")
    deck.append(f".tran 1p {t(len(seq)) + 333:.2f}p 0 2p")

    for n in range(len(seq)):
        ts = t(n + 1) - 100.0
        for tag, _, _, _, _ in duts:
            deck.append(f".meas tran v_{tag}_{n} find v(p_{tag}) at={ts:.2f}p")
        if n > 0:
            for tag, _, _, _, _ in duts:
                deck.append(
                    f".meas tran td_{tag}_{n} when v(p_{tag})=0.9 cross=last from={t(n):.2f}p to={t(n+1):.2f}p"
                )
    for tag, _, _, _, _ in duts:
        deck.append(f".meas tran i_{tag} avg i(Vdd_{tag}) from={t(1):.2f}p to={t(len(seq)):.2f}p")
    deck.append(".end\n")

    path = f"{DECK_DIR}/comp1_xor.sp"
    write_file(path, "\n".join(deck))
    m, rc = run_ngspice(path, "comp1_xor")

    res = {}
    for tag, sub, tr, st, desc in duts:
        err, neg, tot = verify_vectors(m, exp_list, ["p"], {"p": tag})
        tplh_list, tphl_list, arcs = [], [], []
        for n in range(1, len(seq)):
            val = m.get(f"td_{tag}_{n}")
            if val is None:
                continue
            d_ps = val * 1e12 - t(n)
            frm, to = seq[n - 1], seq[n]
            arc = f"{frm}->{to}"
            arcs.append((arc, exp_list[n]["p"], d_ps))
            if exp_list[n]["p"] == 1:
                tplh_list.append(d_ps)
            else:
                tphl_list.append(d_ps)
        pavg_uw = -m[f"i_{tag}"] * VDD * 1e6
        tplh_max = max(tplh_list)
        tphl_max = max(tphl_list)
        tpd_avg = 0.5 * (sum(tplh_list) / len(tplh_list) + sum(tphl_list) / len(tphl_list))
        tpd_worst = max(tplh_max, tphl_max)
        status = "PASS" if err == 0 and neg == tot else "FAIL"
        res[tag] = dict(
            subckt=sub,
            transistors=tr,
            max_stack=st,
            desc=desc,
            bool_status=status,
            errors=err,
            neg_errors=neg,
            total_samples=tot,
            tplh_max_ps=tplh_max,
            tphl_max_ps=tphl_max,
            tpd_avg_ps=tpd_avg,
            tpd_worst_ps=tpd_worst,
            pavg_uw=pavg_uw,
            arcs=arcs,
        )
        print(
            f"  {tag:10s} ({tr:2d}T, stack={st}): Bool={status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={tplh_max:6.2f} ps, tpHL_max={tphl_max:6.2f} ps, "
            f"tpd_worst={tpd_worst:6.2f} ps, Pavg={pavg_uw:6.2f} uW"
        )
    return res


# =============================================================================
# Comparison 2: Carry-Generation Alternatives (Mirror MAJ vs OAI21 vs NAND2-only)
# =============================================================================
def run_comp2():
    print("\n=== COMPARISON 2: Carry-Generation Alternatives ===")
    # All 8 (a0, b0, c0) states + every single-input transition that flips c1
    seq = [
        (0, 0, 0), (0, 1, 0), (0, 1, 1), (0, 0, 1), (1, 0, 1),
        (1, 0, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1), (0, 1, 0),
        (1, 1, 0), (1, 0, 0), (1, 0, 1), (0, 0, 1), (0, 0, 0),
    ]
    TV = 2000.0
    t = lambda n: 1000.0 + n * TV
    vdicts = [{"a0": a, "b0": b, "c0": c} for a, b, c in seq]
    maj_fn = lambda a, b, c: 1 if (a + b + c) >= 2 else 0
    exp_c1 = [{"c1": maj_fn(a, b, c)} for a, b, c in seq]
    exp_c1b = [{"c1b": 1 - maj_fn(a, b, c)} for a, b, c in seq]

    duts = [
        ("maj_inv", 12, 2, "maj (10T) + inv 5/10 (2T) -> c1"),
        ("maj_raw", 10, 2, "maj (10T) alone -> c1b (inverting)"),
        ("oai21_decomp", 16, 2, "nor2 + nand2 + inv + oai21 -> c1"),
        ("nand2_only", 24, 2, "6 * nand2 -> c1"),
    ]

    deck = [
        "* comp2_carry.sp : Carry-Generation Alternatives",
        ".include 02_spice/lib/common.sp",
        ".include 02_spice/lib/dff.sp",
        ".include 02_spice/lib/cla.sp",
        ".include 02_spice/lib/simd.sp",
        ".include work/w1_logic_opt/lib_opt.sp",
        "",
    ]
    for tag, _, _, _ in duts:
        deck.append(f"Vdd_{tag} vdd_{tag} 0 {{SUPPLY}}")
    deck.append(pwl_sources(["a0", "b0", "c0"], vdicts, t))
    deck += [
        "X_maj0 a0 b0 c0 c1b_mi vdd_maj_inv maj",
        "X_inv0 c1b_mi c1_maj_inv vdd_maj_inv inv wn=5 wp=10",
        "Xl_maj_inv c1_maj_inv ld_mi vdd_maj_inv inv wn=10 wp=20",
        "X_mraw a0 b0 c0 c1_maj_raw vdd_maj_raw maj",
        "Xl_maj_raw c1_maj_raw ld_mr vdd_maj_raw inv wn=10 wp=20",
        "X_oai a0 b0 c0 c1_oai21_decomp vdd_oai21_decomp carry_oai21",
        "Xl_oai c1_oai21_decomp ld_oai vdd_oai21_decomp inv wn=10 wp=20",
        "X_nand a0 b0 c0 c1_nand2_only vdd_nand2_only carry_nand2",
        "Xl_nand c1_nand2_only ld_nand vdd_nand2_only inv wn=10 wp=20",
        f".tran 1p {t(len(seq)) + 333:.2f}p 0 2p",
    ]
    for n in range(len(seq)):
        ts = t(n + 1) - 100.0
        for tag, _, _, _ in duts:
            deck.append(f".meas tran v_{tag}_{n} find v(c1_{tag}) at={ts:.2f}p")
        if n > 0 and exp_c1[n]["c1"] != exp_c1[n - 1]["c1"]:
            for tag, _, _, _ in duts:
                deck.append(
                    f".meas tran td_{tag}_{n} when v(c1_{tag})=0.9 cross=last from={t(n):.2f}p to={t(n+1):.2f}p"
                )
    for tag, _, _, _ in duts:
        deck.append(f".meas tran i_{tag} avg i(Vdd_{tag}) from={t(1):.2f}p to={t(len(seq)):.2f}p")
    deck.append(".end\n")

    path = f"{DECK_DIR}/comp2_carry.sp"
    write_file(path, "\n".join(deck))
    m, rc = run_ngspice(path, "comp2_carry")

    res = {}
    for tag, tr, st, desc in duts:
        if tag == "maj_raw":
            err, neg, tot = verify_vectors(m, exp_c1b, ["c1b"], {"c1b": tag})
        else:
            err, neg, tot = verify_vectors(m, exp_c1, ["c1"], {"c1": tag})
        tplh_list, tphl_list = [], []
        for n in range(1, len(seq)):
            if exp_c1[n]["c1"] == exp_c1[n - 1]["c1"]:
                continue
            val = m.get(f"td_{tag}_{n}")
            if val is None:
                continue
            d_ps = val * 1e12 - t(n)
            target_bit = exp_c1b[n]["c1b"] if tag == "maj_raw" else exp_c1[n]["c1"]
            if target_bit == 1:
                tplh_list.append(d_ps)
            else:
                tphl_list.append(d_ps)
        pavg_uw = -m[f"i_{tag}"] * VDD * 1e6
        tplh_max = max(tplh_list)
        tphl_max = max(tphl_list)
        tpd_worst = max(tplh_max, tphl_max)
        status = "PASS" if err == 0 and neg == tot else "FAIL"
        res[tag] = dict(
            transistors=tr,
            max_stack=st,
            desc=desc,
            bool_status=status,
            errors=err,
            neg_errors=neg,
            total_samples=tot,
            tplh_max_ps=tplh_max,
            tphl_max_ps=tphl_max,
            tpd_worst_ps=tpd_worst,
            pavg_uw=pavg_uw,
        )
        print(
            f"  {tag:14s} ({tr:2d}T, stack={st}): Bool={status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={tplh_max:6.2f} ps, tpHL_max={tphl_max:6.2f} ps, "
            f"tpd_worst={tpd_worst:6.2f} ps, Pavg={pavg_uw:6.2f} uW"
        )
    return res


# =============================================================================
# Comparison 3: Propagate (P = A^B) vs Carry-Transfer (T = A+B)
# =============================================================================
def carries4(a, b, c0):
    c = [c0]
    for i in range(4):
        ai, bi = (a >> i) & 1, (b >> i) & 1
        c.append((ai & bi) | ((ai | bi) & c[i]))
    return c


def bits4(v):
    a, b, c = v
    return [(a >> i) & 1 for i in range(4)] + [(b >> i) & 1 for i in range(4)] + [c]


def expect4(v):
    tot = v[0] + v[1] + v[2]
    return {
        "s0": (tot >> 0) & 1,
        "s1": (tot >> 1) & 1,
        "s2": (tot >> 2) & 1,
        "s3": (tot >> 3) & 1,
        "c4": (tot >> 4) & 1,
    }


def run_comp3():
    print("\n=== COMPARISON 3: Propagate (P=A^B) vs Carry-Transfer (T=A+B) ===")
    # 3a: Single-bit Boolean & gate equivalence g + p*c == g + t*c across all 8 (a,b,c)
    seq1 = [
        (0, 0, 0), (0, 1, 0), (0, 1, 1), (0, 0, 1), (1, 0, 1),
        (1, 0, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1), (0, 1, 0),
        (1, 1, 0), (1, 0, 0), (1, 0, 1), (0, 0, 1), (0, 0, 0),
    ]
    TV = 2000.0
    t = lambda n: 1000.0 + n * TV
    vdicts1 = [{"a": a, "b": b, "c": c} for a, b, c in seq1]
    exp1 = [{"y": (a & b) | ((a | b) & c)} for a, b, c in seq1]

    deck1 = [
        "* comp3_pt_1bit.sp : Single-bit g+t*c vs g+p*c across all 8 (a,b,c) states",
        ".include 02_spice/lib/common.sp",
        ".include 02_spice/lib/dff.sp",
        ".include 02_spice/lib/cla.sp",
        ".include 02_spice/lib/simd.sp",
        ".include work/w1_logic_opt/lib_opt.sp",
        "Vdd_t vdd_t 0 {SUPPLY}",
        "Vdd_p vdd_p 0 {SUPPLY}",
        pwl_sources(["a", "b", "c"], vdicts1, t),
        "Xt a b c y_t vdd_t carry1_t",
        "Xlt y_t ldt vdd_t inv wn=10 wp=20",
        "Xp a b c y_p vdd_p carry1_p",
        "Xlp y_p ldp vdd_p inv wn=10 wp=20",
        f".tran 1p {t(len(seq1)) + 333:.2f}p 0 2p",
    ]
    for n in range(len(seq1)):
        ts = t(n + 1) - 100.0
        deck1.append(f".meas tran v_t_{n} find v(y_t) at={ts:.2f}p")
        deck1.append(f".meas tran v_p_{n} find v(y_p) at={ts:.2f}p")
        if n > 0 and exp1[n]["y"] != exp1[n - 1]["y"]:
            deck1.append(f".meas tran td_t_{n} when v(y_t)=0.9 cross=last from={t(n):.2f}p to={t(n+1):.2f}p")
            deck1.append(f".meas tran td_p_{n} when v(y_p)=0.9 cross=last from={t(n):.2f}p to={t(n+1):.2f}p")
    deck1.append(f".meas tran i_t avg i(Vdd_t) from={t(1):.2f}p to={t(len(seq1)):.2f}p")
    deck1.append(f".meas tran i_p avg i(Vdd_p) from={t(1):.2f}p to={t(len(seq1)):.2f}p")
    deck1.append(".end\n")
    p1 = f"{DECK_DIR}/comp3_pt_1bit.sp"
    write_file(p1, "\n".join(deck1))
    m1, _ = run_ngspice(p1, "comp3_pt_1bit")

    res_1bit = {}
    for tag, tr in (("t", 16), ("p", 24)):
        err, neg, tot = verify_vectors(m1, exp1, ["y"], {"y": tag})
        tplh = [m1[f"td_{tag}_{n}"] * 1e12 - t(n) for n in range(1, len(seq1)) if exp1[n]["y"] == 1 and exp1[n - 1]["y"] == 0]
        tphl = [m1[f"td_{tag}_{n}"] * 1e12 - t(n) for n in range(1, len(seq1)) if exp1[n]["y"] == 0 and exp1[n - 1]["y"] == 1]
        pavg = -m1[f"i_{tag}"] * VDD * 1e6
        status = "PASS" if err == 0 and neg == tot else "FAIL"
        res_1bit[tag] = dict(
            transistors=tr,
            max_stack=2,
            bool_status=status,
            errors=err,
            neg_errors=neg,
            total_samples=tot,
            tplh_max_ps=max(tplh),
            tphl_max_ps=max(tphl),
            tpd_worst_ps=max(max(tplh), max(tphl)),
            pavg_uw=pavg,
        )
        print(
            f"  1-bit carry1_{tag} ({tr}T): Bool={status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={max(tplh):6.2f} ps, tpHL_max={max(tphl):6.2f} ps, "
            f"tpd_worst={max(tplh+tphl):6.2f} ps, Pavg={pavg:6.2f} uW"
        )

    # 3b: Full pg + carry4 + sum (cla4 vs cla4_p)
    # Exhaustive 512-vector Boolean equivalence + critical-path/power benchmark
    ins = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
    outs = ["s0", "s1", "s2", "s3", "c4"]
    all_vecs = [((n >> 0) & 15, (n >> 4) & 15, (n >> 8) & 1) for n in range(512)]
    all_vdicts = [dict(zip(ins, bits4(v))) for v in all_vecs]
    all_exp = [expect4(v) for v in all_vecs]

    res_4bit = {}
    for tag, sub, tr, desc in (
        ("cla4_t", "cla4", 212, "Ours: pg (tb) + carry4 (T=A+B)"),
        ("cla4_p", "cla4_p", 206, "Alt: pg_p (pb) + carry4_p (P=A^B)"),
    ):
        # 512-vector functional check
        TV_f = 2000.0
        tf = lambda n: 1000.0 + n * TV_f
        df = [
            f"* comp3_{tag}_func.sp : 512-vector exhaustive Boolean check for {sub}",
            ".include 02_spice/lib/common.sp",
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
            ".include work/w1_logic_opt/lib_opt.sp",
            ".options interp",
            "Vdd vdd 0 {SUPPLY}",
            pwl_sources(ins, all_vdicts, tf),
            f"Xdut {' '.join(ins)} {' '.join(outs)} vdd {sub}",
        ]
        df += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs]
        df.append(f".tran 10p {tf(len(all_vecs)) + 333:.2f}p")
        for n in range(len(all_vecs)):
            ts = tf(n + 1) - 100.0
            for o in outs:
                df.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
        df.append(".end\n")
        pf = f"{DECK_DIR}/comp3_{tag}_func.sp"
        write_file(pf, "\n".join(df))
        mf, _ = run_ngspice(pf, f"comp3_{tag}_func")
        err, neg, tot = verify_vectors(mf, all_exp, outs)
        f_status = "PASS" if err == 0 and neg == tot else "FAIL"

        # Performance & Power check
        crit_vecs = [
            (15, 0, 0), (15, 0, 1), (15, 0, 0), (15, 0, 1),
            (7, 10, 0), (11, 3, 1), (7, 10, 0),
            (6, 10, 0), (3, 11, 1), (6, 10, 0),
            (0, 0, 0), (15, 0, 1), (0, 0, 0),
            (13, 0, 1), (15, 0, 1), (11, 0, 1), (15, 0, 1), (7, 0, 1), (15, 0, 1),
            (5, 10, 0), (10, 5, 1), (5, 10, 0),
            (0, 15, 0), (1, 15, 0), (0, 15, 0),
        ]
        random.seed(2025102013)
        rand_vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(16)]
        pvecs = crit_vecs + rand_vecs
        p_vdicts = [dict(zip(ins, bits4(v))) for v in pvecs]
        p_exp = [expect4(v) for v in pvecs]
        TV_p = 2000.0
        tp = lambda n: 1000.0 + n * TV_p

        dp = [
            f"* comp3_{tag}_perf.sp : Timing & Power check for {sub}",
            ".include 02_spice/lib/common.sp",
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
            ".include work/w1_logic_opt/lib_opt.sp",
            "Vdd vdd 0 {SUPPLY}",
            pwl_sources(ins, p_vdicts, tp),
            f"Xdut {' '.join(ins)} {' '.join(outs)} vdd {sub}",
        ]
        dp += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs]
        dp.append(f".tran 1p {tp(len(pvecs)) + 333:.2f}p 0 2p")
        for n in range(len(pvecs)):
            ts = tp(n + 1) - 100.0
            for o in outs:
                dp.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
            if n > 0:
                for o in outs:
                    if p_exp[n][o] != p_exp[n - 1][o]:
                        dp.append(f".meas tran tl_{o}_{n} when v({o})=0.9 cross=last from={tp(n):.2f}p to={tp(n+1):.2f}p")
        dp.append(f".meas tran ivdd avg i(Vdd) from={tp(1):.2f}p to={tp(len(pvecs)):.2f}p")
        dp.append(".end\n")
        pp = f"{DECK_DIR}/comp3_{tag}_perf.sp"
        write_file(pp, "\n".join(dp))
        mp, _ = run_ngspice(pp, f"comp3_{tag}_perf")
        perr, _, ptot = verify_vectors(mp, p_exp, outs)

        worst_rise, worst_fall = (0.0, "", ""), (0.0, "", "")
        for n in range(1, len(pvecs)):
            frm, to = pvecs[n - 1], pvecs[n]
            tstr = f"{frm[0]:X},{frm[1]:X},{frm[2]}->{to[0]:X},{to[1]:X},{to[2]}"
            for o in outs:
                if p_exp[n][o] == p_exp[n - 1][o]:
                    continue
                val = mp.get(f"tl_{o}_{n}")
                if val is None:
                    continue
                d_ps = val * 1e12 - tp(n)
                if p_exp[n][o] == 1 and d_ps > worst_rise[0]:
                    worst_rise = (d_ps, o, tstr)
                elif p_exp[n][o] == 0 and d_ps > worst_fall[0]:
                    worst_fall = (d_ps, o, tstr)
        worst_all = max(worst_rise, worst_fall, key=lambda x: x[0])
        pavg_uw = -mp["ivdd"] * VDD * 1e6
        res_4bit[tag] = dict(
            subckt=sub,
            transistors=tr,
            max_stack=2,
            desc=desc,
            func512_status=f_status,
            func512_errors=err,
            func512_neg=neg,
            func512_total=tot,
            perf_errors=perr,
            tplh_max_ps=worst_rise[0],
            tplh_arc=f"{worst_rise[1]} ({worst_rise[2]})",
            tphl_max_ps=worst_fall[0],
            tphl_arc=f"{worst_fall[1]} ({worst_fall[2]})",
            tpd_worst_ps=worst_all[0],
            worst_arc=f"{worst_all[1]} ({worst_all[2]})",
            pavg_uw=pavg_uw,
        )
        print(
            f"  4-bit {tag:7s} ({tr}T, stack=2): 512-vec={f_status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={worst_rise[0]:6.2f} ps, tpHL_max={worst_fall[0]:6.2f} ps, "
            f"tpd_worst={worst_all[0]:6.2f} ps [{worst_all[1]} {worst_all[2]}], Pavg={pavg_uw:6.2f} uW"
        )
    return {"1bit": res_1bit, "4bit": res_4bit}


# =============================================================================
# Comparison 4: 4-Bit Adder Architectures (RCA4 vs Expanded CLA4 vs Grouped CLA4)
# =============================================================================
def run_comp4():
    print("\n=== COMPARISON 4: 4-Bit Adder Architectures ===")
    ins = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
    outs = ["s0", "s1", "s2", "s3", "c4"]
    all_vecs = [((n >> 0) & 15, (n >> 4) & 15, (n >> 8) & 1) for n in range(512)]
    all_vdicts = [dict(zip(ins, bits4(v))) for v in all_vecs]
    all_exp = [expect4(v) for v in all_vecs]

    archs = [
        ("rca4", "rca4", 130, 2, "4-bit Ripple-Carry Adder (pg0 + maj + inv + sum)"),
        ("cla4_exp", "cla4_exp", 152, 5, "Expanded Flat 4-bit CLA (direct OAI stack 2..5)"),
        ("cla4_grp", "cla4", 212, 2, "Ours: 2-Bit Grouped 4-bit CLA (02_spice/lib/cla.sp, D-17)"),
    ]

    # Targeted critical vectors covering full ripple, flat SOP, and grouped CLA worst cases
    crit_vecs = [
        (15, 0, 0), (15, 0, 1), (15, 0, 0), (15, 0, 1),
        (0, 0, 0), (15, 0, 1), (0, 0, 0),
        (7, 10, 0), (11, 3, 1), (7, 10, 0),
        (6, 10, 0), (3, 11, 1), (6, 10, 0),
        (0, 15, 0), (0, 15, 1), (0, 15, 0),
        (7, 0, 1), (15, 0, 1), (7, 0, 1),
        (15, 1, 0), (15, 0, 0), (15, 1, 0),
        (0, 0, 1), (15, 0, 0), (0, 0, 1),
    ]
    hand = [(15, 0, 0), (15, 0, 1), (15, 0, 0), (15, 0, 1)]
    random.seed(2025102013)
    rand_vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(16)]
    pwr_vecs = hand + rand_vecs  # 20 vectors, 19 transitions (same as run_cla.py I.11)

    res = {}
    for tag, sub, tr, st, desc in archs:
        # 1. Exhaustive 512-vector Boolean equivalence (TV = 3000 ps so all architectures settle cleanly)
        TV_f = 3000.0
        tf = lambda n: 1000.0 + n * TV_f
        df = [
            f"* comp4_{tag}_func.sp : 512-vector exhaustive Boolean check for {sub}",
            ".include 02_spice/lib/common.sp",
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
            ".include work/w1_logic_opt/lib_opt.sp",
            ".options interp",
            "Vdd vdd 0 {SUPPLY}",
            pwl_sources(ins, all_vdicts, tf),
            f"Xdut {' '.join(ins)} {' '.join(outs)} vdd {sub}",
        ]
        df += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs]
        df.append(f".tran 10p {tf(len(all_vecs)) + 333:.2f}p")
        for n in range(len(all_vecs)):
            ts = tf(n + 1) - 100.0
            for o in outs:
                df.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
        df.append(".end\n")
        pf = f"{DECK_DIR}/comp4_{tag}_func.sp"
        write_file(pf, "\n".join(df))
        mf, _ = run_ngspice(pf, f"comp4_{tag}_func")
        err, neg, tot = verify_vectors(mf, all_exp, outs)
        f_status = "PASS" if err == 0 and neg == tot else "FAIL"

        # 2. High-resolution critical-path timing (1p step, TV = 3000 ps)
        TV_c = 3000.0
        tc = lambda n: 1000.0 + n * TV_c
        c_vdicts = [dict(zip(ins, bits4(v))) for v in crit_vecs]
        c_exp = [expect4(v) for v in crit_vecs]
        dc = [
            f"* comp4_{tag}_crit.sp : Critical-path delay check for {sub}",
            ".include 02_spice/lib/common.sp",
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
            ".include work/w1_logic_opt/lib_opt.sp",
            "Vdd vdd 0 {SUPPLY}",
            pwl_sources(ins, c_vdicts, tc),
            f"Xdut {' '.join(ins)} {' '.join(outs)} vdd {sub}",
        ]
        dc += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs]
        dc.append(f".tran 1p {tc(len(crit_vecs)) + 333:.2f}p 0 2p")
        for n in range(len(crit_vecs)):
            ts = tc(n + 1) - 100.0
            for o in outs:
                dc.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
            if n > 0:
                for o in outs:
                    if c_exp[n][o] != c_exp[n - 1][o]:
                        dc.append(f".meas tran tl_{o}_{n} when v({o})=0.9 cross=last from={tc(n):.2f}p to={tc(n+1):.2f}p")
        dc.append(".end\n")
        pc = f"{DECK_DIR}/comp4_{tag}_crit.sp"
        write_file(pc, "\n".join(dc))
        mc, _ = run_ngspice(pc, f"comp4_{tag}_crit")
        cerr, _, _ = verify_vectors(mc, c_exp, outs)

        worst_rise, worst_fall = (0.0, "", ""), (0.0, "", "")
        hand_c4, hand_s3 = None, None
        for n in range(1, len(crit_vecs)):
            frm, to = crit_vecs[n - 1], crit_vecs[n]
            tstr = f"{frm[0]:X},{frm[1]:X},{frm[2]}->{to[0]:X},{to[1]:X},{to[2]}"
            for o in outs:
                if c_exp[n][o] == c_exp[n - 1][o]:
                    continue
                val = mc.get(f"tl_{o}_{n}")
                if val is None:
                    continue
                d_ps = val * 1e12 - tc(n)
                if n == 1 and o == "c4":
                    hand_c4 = d_ps
                if n == 1 and o == "s3":
                    hand_s3 = d_ps
                if c_exp[n][o] == 1 and d_ps > worst_rise[0]:
                    worst_rise = (d_ps, o, tstr)
                elif c_exp[n][o] == 0 and d_ps > worst_fall[0]:
                    worst_fall = (d_ps, o, tstr)
        worst_all = max(worst_rise, worst_fall, key=lambda x: x[0])

        # 3. Power benchmark (HAND + 16 RAND at TV = 2500 ps = 400 MHz, 19 cycles)
        TV_p = 2500.0
        tp = lambda n: 1000.0 + n * TV_p
        p_vdicts = [dict(zip(ins, bits4(v))) for v in pwr_vecs]
        p_exp = [expect4(v) for v in pwr_vecs]
        dp = [
            f"* comp4_{tag}_pwr.sp : Average power over HAND+RAND (19 cycles, T=2500ps) for {sub}",
            ".include 02_spice/lib/common.sp",
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
            ".include work/w1_logic_opt/lib_opt.sp",
            "Vdd vdd 0 {SUPPLY}",
            pwl_sources(ins, p_vdicts, tp),
            f"Xdut {' '.join(ins)} {' '.join(outs)} vdd {sub}",
        ]
        dp += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs]
        dp.append(f".tran 1p {tp(len(pwr_vecs)) + 333:.2f}p 0 2p")
        for n in range(len(pwr_vecs)):
            ts = tp(n + 1) - 100.0
            for o in outs:
                dp.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
        dp.append(f".meas tran ivdd avg i(Vdd) from={tp(1):.2f}p to={tp(len(pwr_vecs)):.2f}p")
        dp.append(".end\n")
        pp = f"{DECK_DIR}/comp4_{tag}_pwr.sp"
        write_file(pp, "\n".join(dp))
        mp, _ = run_ngspice(pp, f"comp4_{tag}_pwr")
        perr, _, _ = verify_vectors(mp, p_exp, outs)
        pavg_uw = -mp["ivdd"] * VDD * 1e6
        pdp_fj = pavg_uw * 1e-6 * worst_all[0] * 1e-12 * 1e15

        res[tag] = dict(
            subckt=sub,
            transistors=tr,
            max_stack=st,
            desc=desc,
            func512_status=f_status,
            func512_errors=err,
            func512_neg=neg,
            func512_total=tot,
            crit_errors=cerr,
            pwr_errors=perr,
            hand_c4_ps=hand_c4,
            hand_s3_ps=hand_s3,
            tplh_max_ps=worst_rise[0],
            tplh_arc=f"{worst_rise[1]} ({worst_rise[2]})",
            tphl_max_ps=worst_fall[0],
            tphl_arc=f"{worst_fall[1]} ({worst_fall[2]})",
            tpd_worst_ps=worst_all[0],
            worst_arc=f"{worst_all[1]} ({worst_all[2]})",
            pavg_uw=pavg_uw,
            pdp_fj=pdp_fj,
        )
        print(
            f"  {tag:10s} ({tr:3d}T, stack={st}): 512-vec={f_status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={worst_rise[0]:6.2f} ps, tpHL_max={worst_fall[0]:6.2f} ps, "
            f"tpd_worst={worst_all[0]:6.2f} ps [{worst_all[1]} {worst_all[2]}], "
            f"Pavg={pavg_uw:6.2f} uW, PDP={pdp_fj:6.2f} fJ"
        )
    return res


# =============================================================================
# Comparison 5: SIMD Carry-Gating Alternatives (Gate-level & Full SIMD8)
# =============================================================================
def expect8(a, b, cin, mode):
    if mode == 1:
        lo = (a & 15) + (b & 15) + cin
        hi = (a >> 4) + (b >> 4)
        s = (lo & 15) | ((hi & 15) << 4)
        res = {f"s{i}": (s >> i) & 1 for i in range(8)}
        res["c4"] = lo >> 4
        res["c8"] = hi >> 4
        return res
    tot = a + b + cin
    lo = (a & 15) + (b & 15) + cin
    res = {f"s{i}": (tot >> i) & 1 for i in range(8)}
    res["c4"] = lo >> 4
    res["c8"] = tot >> 8
    return res


def run_comp5():
    print("\n=== COMPARISON 5: SIMD Carry-Gating Alternatives ===")
    # 5a: Standalone gate-level comparison (cgate 8T vs nor2(c4b,mode) 4T vs tg-mux 5T)
    seq_g = [(0, 0), (1, 0), (1, 1), (0, 1), (0, 0), (0, 1), (1, 1), (1, 0), (0, 0)]
    TV_g = 2000.0
    tg = lambda n: 1000.0 + n * TV_g
    vdicts_g = [{"c4": c, "mode": m, "c4b": 1 - c} for c, m in seq_g]
    exp_g = [{"cin1": c & (1 - m)} for c, m in seq_g]

    gduts = [
        ("cgate_8t", "cgate", 8, 2, "c4 mode", "inv + nand2 + inv (02_spice/gates/cgate.sp)"),
        ("nor2_4t", "cgate_nor2", 4, 2, "c4b mode", "nor2(c4b, mode) (4T)"),
        ("tgmux_5t", "cgate_tg", 5, 1, "c4 mode", "inv + tg + NMOS pulldown (5T)"),
    ]
    dg = [
        "* comp5_gate.sp : Standalone SIMD Carry-Gating Alternatives",
        ".include 02_spice/lib/common.sp",
        ".include 02_spice/lib/dff.sp",
        ".include 02_spice/lib/cla.sp",
        ".include 02_spice/lib/simd.sp",
        ".include work/w1_logic_opt/lib_opt.sp",
        "",
    ]
    for tag, _, _, _, _, _ in gduts:
        dg.append(f"Vdd_{tag} vdd_{tag} 0 {{SUPPLY}}")
    dg.append(pwl_sources(["c4", "mode", "c4b"], vdicts_g, tg))
    for tag, sub, _, _, pins, _ in gduts:
        dg.append(f"X_{tag} {pins} cin1_{tag} vdd_{tag} {sub}")
        dg.append(f"Xl_{tag} cin1_{tag} ld_{tag} vdd_{tag} inv wn=10 wp=20")
    dg.append(f".tran 1p {tg(len(seq_g)) + 333:.2f}p 0 2p")
    for n in range(len(seq_g)):
        ts = tg(n + 1) - 100.0
        for tag, _, _, _, _, _ in gduts:
            dg.append(f".meas tran v_{tag}_{n} find v(cin1_{tag}) at={ts:.2f}p")
        if n > 0 and exp_g[n]["cin1"] != exp_g[n - 1]["cin1"]:
            for tag, _, _, _, _, _ in gduts:
                dg.append(
                    f".meas tran td_{tag}_{n} when v(cin1_{tag})=0.9 cross=last from={tg(n):.2f}p to={tg(n+1):.2f}p"
                )
    for tag, _, _, _, _, _ in gduts:
        dg.append(f".meas tran i_{tag} avg i(Vdd_{tag}) from={tg(1):.2f}p to={tg(len(seq_g)):.2f}p")
    dg.append(".end\n")
    pg_path = f"{DECK_DIR}/comp5_gate.sp"
    write_file(pg_path, "\n".join(dg))
    mg, _ = run_ngspice(pg_path, "comp5_gate")

    res_gate = {}
    for tag, sub, tr, st, _, desc in gduts:
        err, neg, tot = verify_vectors(mg, exp_g, ["cin1"], {"cin1": tag})
        tplh = [mg[f"td_{tag}_{n}"] * 1e12 - tg(n) for n in range(1, len(seq_g)) if exp_g[n]["cin1"] == 1 and exp_g[n - 1]["cin1"] == 0]
        tphl = [mg[f"td_{tag}_{n}"] * 1e12 - tg(n) for n in range(1, len(seq_g)) if exp_g[n]["cin1"] == 0 and exp_g[n - 1]["cin1"] == 1]
        pavg = -mg[f"i_{tag}"] * VDD * 1e6
        status = "PASS" if err == 0 and neg == tot else "FAIL"
        res_gate[tag] = dict(
            subckt=sub,
            transistors=tr,
            max_stack=st,
            desc=desc,
            bool_status=status,
            errors=err,
            neg_errors=neg,
            total_samples=tot,
            tplh_max_ps=max(tplh),
            tphl_max_ps=max(tphl),
            tpd_worst_ps=max(max(tplh), max(tphl)),
            pavg_uw=pavg,
        )
        print(
            f"  Gate {tag:10s} ({tr}T, stack={st}): Bool={status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
            f"tpLH_max={max(tplh):6.2f} ps, tpHL_max={max(tphl):6.2f} ps, "
            f"tpd_worst={max(tplh+tphl):6.2f} ps, Pavg={pavg:6.2f} uW"
        )

    # 5b: Full 8-bit SIMD integration (simd8 vs simd8_nor2 vs simd8_tg)
    ins8 = [f"a{i}" for i in range(8)] + [f"b{i}" for i in range(8)] + ["cin", "mode"]
    outs8 = [f"s{i}" for i in range(8)] + ["c4", "c8"]
    hard8 = [
        ((0xFF, 0x00, 0), (0xFF, 0x00, 1)),
        ((0xFF, 0x00, 1), (0xFF, 0x00, 0)),
        ((0x7F, 0x80, 0), (0xFF, 0x01, 0)),
        ((0x07, 0x0A, 0), (0xFB, 0x03, 1)),
        ((0x77, 0xAA, 0), (0xBB, 0x33, 1)),
        ((0x00, 0x00, 0), (0xFF, 0x00, 1)),
        ((0x0F, 0xF0, 0), (0x0F, 0xF0, 1)),
    ]
    random.seed(2025102013)
    rnd20 = [(random.randrange(256), random.randrange(256), random.randrange(2)) for _ in range(20)]
    random.seed(7)
    pwr11 = [(random.randrange(256), random.randrange(256), random.randrange(2)) for _ in range(11)]

    def make_seq8(mode):
        v = []
        for p, q in hard8:
            v += [p + (mode,), q + (mode,)]
        return v + [r + (mode,) for r in rnd20]

    sduts = [
        ("simd8_cgate", "simd8", 432, 2),
        ("simd8_nor2", "simd8_nor2", 428, 2),
        ("simd8_tg", "simd8_tg", 429, 2),
    ]

    res_simd = {}
    for tag, sub, tr, st in sduts:
        res_simd[tag] = {"transistors": tr, "max_stack": st, "subckt": sub}
        for mode in (0, 1):
            vecs8 = make_seq8(mode)
            vdicts8 = [
                {
                    **{f"a{i}": (a >> i) & 1 for i in range(8)},
                    **{f"b{i}": (b >> i) & 1 for i in range(8)},
                    "cin": c,
                    "mode": mo,
                }
                for a, b, c, mo in vecs8
            ]
            exp8 = [expect8(a, b, c, mo) for a, b, c, mo in vecs8]
            TV8 = 2000.0
            t8 = lambda n: 1000.0 + n * TV8
            ds = [
                f"* comp5_{tag}_m{mode}.sp : Full SIMD8 mode={mode} functional + timing for {sub}",
                ".include 02_spice/lib/common.sp",
                ".include 02_spice/lib/dff.sp",
                ".include 02_spice/lib/cla.sp",
                ".include 02_spice/lib/simd.sp",
                ".include work/w1_logic_opt/lib_opt.sp",
                "Vdd vdd 0 {SUPPLY}",
                pwl_sources(ins8, vdicts8, t8),
                f"Xdut {' '.join(ins8)} {' '.join(outs8)} vdd {sub}",
            ]
            ds += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs8]
            ds.append(f".tran 1p {t8(len(vecs8)) + 333:.2f}p 0 2p")
            for n in range(len(vecs8)):
                ts = t8(n + 1) - 100.0
                for o in outs8:
                    ds.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
                if n > 0:
                    for o in outs8:
                        if exp8[n][o] != exp8[n - 1][o]:
                            ds.append(
                                f".meas tran tl_{o}_{n} when v({o})=0.9 cross=last from={t8(n):.2f}p to={t8(n+1):.2f}p"
                            )
            ds.append(".end\n")
            ps = f"{DECK_DIR}/comp5_{tag}_m{mode}.sp"
            write_file(ps, "\n".join(ds))
            ms, _ = run_ngspice(ps, f"comp5_{tag}_m{mode}")
            err, neg, tot = verify_vectors(ms, exp8, outs8)
            status = "PASS" if err == 0 and neg == tot else "FAIL"

            worst_tpd, worst_out, worst_vec = 0.0, "", ""
            cin_s7 = None
            for n in range(1, len(vecs8)):
                frm, to = vecs8[n - 1], vecs8[n]
                vstr = f"{frm[0]:02X},{frm[1]:02X},{frm[2]}->{to[0]:02X},{to[1]:02X},{to[2]}"
                for o in outs8:
                    if exp8[n][o] == exp8[n - 1][o]:
                        continue
                    val = ms.get(f"tl_{o}_{n}")
                    if val is None:
                        continue
                    d_ps = val * 1e12 - t8(n)
                    if n == 1 and o == "s7":
                        cin_s7 = d_ps
                    if d_ps > worst_tpd:
                        worst_tpd, worst_out, worst_vec = d_ps, o, vstr

            # Power run over identical 11 seed-7 vectors at T=2000 ps (10 cycles)
            pvecs8 = [v + (mode,) for v in pwr11]
            pvdicts8 = [
                {
                    **{f"a{i}": (a >> i) & 1 for i in range(8)},
                    **{f"b{i}": (b >> i) & 1 for i in range(8)},
                    "cin": c,
                    "mode": mo,
                }
                for a, b, c, mo in pvecs8
            ]
            pexp8 = [expect8(a, b, c, mo) for a, b, c, mo in pvecs8]
            dp8 = [
                f"* comp5_{tag}_m{mode}_pwr.sp : SIMD8 Pavg (11 seed-7 vectors, T=2000ps)",
                ".include 02_spice/lib/common.sp",
                ".include 02_spice/lib/dff.sp",
                ".include 02_spice/lib/cla.sp",
                ".include 02_spice/lib/simd.sp",
                ".include work/w1_logic_opt/lib_opt.sp",
                "Vdd vdd 0 {SUPPLY}",
                pwl_sources(ins8, pvdicts8, t8),
                f"Xdut {' '.join(ins8)} {' '.join(outs8)} vdd {sub}",
            ]
            dp8 += [f"Xl_{o} {o} ld_{o} vdd inv wn=10 wp=20" for o in outs8]
            dp8.append(f".tran 1p {t8(len(pvecs8)) + 333:.2f}p 0 2p")
            for n in range(len(pvecs8)):
                ts = t8(n + 1) - 100.0
                for o in outs8:
                    dp8.append(f".meas tran v_{o}_{n} find v({o}) at={ts:.2f}p")
            dp8.append(f".meas tran ivdd avg i(Vdd) from={t8(1):.2f}p to={t8(len(pvecs8)):.2f}p")
            dp8.append(".end\n")
            pp8 = f"{DECK_DIR}/comp5_{tag}_m{mode}_pwr.sp"
            write_file(pp8, "\n".join(dp8))
            mp8, _ = run_ngspice(pp8, f"comp5_{tag}_m{mode}_pwr")
            perr, _, _ = verify_vectors(mp8, pexp8, outs8)
            pavg_uw = -mp8["ivdd"] * VDD * 1e6

            res_simd[tag][f"mode{mode}"] = dict(
                bool_status=status,
                errors=err,
                neg_errors=neg,
                total_samples=tot,
                pwr_errors=perr,
                cin_to_s7_ps=cin_s7,
                tpd_worst_ps=worst_tpd,
                worst_arc=f"{worst_out} ({worst_vec})",
                pavg_uw=pavg_uw,
            )
            s7_str = f"{cin_s7:6.2f} ps" if cin_s7 is not None else "  N/A   "
            print(
                f"  SIMD8 {tag:11s} m{mode} ({tr}T): Bool={status} ({tot-err}/{tot}, neg={neg}/{tot}) | "
                f"Cin0->S7={s7_str}, worst_tpd={worst_tpd:6.2f} ps [{worst_out} {worst_vec}], "
                f"Pavg={pavg_uw:7.2f} uW"
            )
    return {"gate": res_gate, "simd8": res_simd}


def main():
    check_cwd()
    print("Running Task T1 Logic & Architecture Optimization Benchmarks (TSMC 180nm, 1.8V, 27C, 50ps slew, 20L/10L loads)...")
    results = {
        "comp1_xor": run_comp1(),
        "comp2_carry": run_comp2(),
        "comp3_p_vs_t": run_comp3(),
        "comp4_adder_arch": run_comp4(),
        "comp5_cgate": run_comp5(),
    }
    write_file(f"{LOG_DIR}/results.json", json.dumps(results, indent=2))
    print(f"\nAll 5 comparisons complete. Structured results written to {LOG_DIR}/results.json")


if __name__ == "__main__":
    main()
