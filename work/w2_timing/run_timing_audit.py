#!/usr/bin/env python3
"""
Task T2 — Part I.9-I.11 Critical-Path & Timing Audit
Author: worker-2-timing (EC2.201 VLSI Design, Chirayu D P, 2025102013)

Run from project root:
    python3 work/w2_timing/run_timing_audit.py

Outputs (all inside work/w2_timing/):
    work/w2_timing/decks/*.sp
    work/w2_timing/logs/*.log
    work/w2_timing/timing_audit_results.json
"""

import json
import os
import random
import re
import subprocess
import sys

ROOT = os.getcwd()
OUT_DIR = "work/w2_timing"
DECK_DIR = f"{OUT_DIR}/decks"
LOG_DIR = f"{OUT_DIR}/logs"
os.makedirs(DECK_DIR, exist_ok=True)
os.makedirs(LOG_DIR, exist_ok=True)

ENV = dict(os.environ, OMP_NUM_THREADS="1")

INS = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
REG = [f"ar{i}" for i in range(4)] + [f"br{i}" for i in range(4)] + ["cr"]
OUT = ["s0", "s1", "s2", "s3", "c4"]
QO = ["qs0", "qs1", "qs2", "qs3", "qc4"]


def write_file(path, text):
    tmp = path + ".tmp"
    with open(tmp, "w") as f:
        f.write(text)
    os.replace(tmp, path)


def run_ngspice(deck_path, log_tag):
    proc = subprocess.run(
        ["ngspice", "-b", deck_path],
        capture_output=True,
        text=True,
        env=ENV,
    )
    out = proc.stdout + ("\n" + proc.stderr if proc.stderr else "")
    keep = [
        line
        for line in out.splitlines()
        if line.strip()
        and not line.startswith(
            (
                "Reference value",
                "Warning: v(",
                "Note: Starting dynamic",
                " Reference value",
            )
        )
    ]
    write_file(f"{LOG_DIR}/{log_tag}.log", "\n".join(keep) + "\n")
    meas = {}
    for line in out.splitlines():
        m = re.match(r"^\s*([a-zA-Z_][a-zA-Z0-9_]*)\s*=\s*([-+0-9.eE]+)", line)
        if m:
            meas[m.group(1).lower()] = float(m.group(2))
    return meas


def ok_rail(val, bit, vdd=1.8):
    if val is None:
        return False
    return val > 0.9 * vdd if bit else val < 0.1 * vdd


def bits_of(vec):
    a, b, c = vec
    return [(a >> i) & 1 for i in range(4)] + [(b >> i) & 1 for i in range(4)] + [c]


def expect_bits(vec):
    s = vec[0] + vec[1] + vec[2]
    return [(s >> i) & 1 for i in range(5)]


def expect_dict(vec):
    return dict(zip(OUT, expect_bits(vec)))


def fmt_vec(vec):
    return f"{vec[0]:X},{vec[1]:X},{vec[2]}"


# ---------------------------------------------------------------------------
# Section A: DFF Characterization (Schematic & Post-Layout)
# ---------------------------------------------------------------------------
def build_dff_deck(mode, kind, pol, val_ps, slew_ps=50.0, wo=1, nl=1):
    """mode: 'setup' or 'hold'; kind: 'sch' or 'post'."""
    va = (1 - pol) * 1.8
    vb = pol * 1.8
    half_slew = slew_ps / 2.0
    s = f"* dff_{mode}_{kind} pol={pol} val={val_ps}ps slew={slew_ps}ps\n"
    s += ".include 02_spice/lib/common.sp\n"
    if kind == "sch":
        s += ".include 02_spice/lib/dff.sp\n"
    else:
        s += ".include 04_postlayout/load_inv.sp\n"
        s += ".include 04_postlayout/dff_pex.sp\n"
    s += "Vdd vdd 0 {SUPPLY}\n"
    s += "Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)\n"
    if mode == "setup":
        t1 = 3000.0 - val_ps - half_slew
        t2 = 3000.0 - val_ps + half_slew
        s += f"Vd d 0 PWL(0 {va:g} {t1:.2f}p {va:g} {t2:.2f}p {vb:g})\n"
    else:
        t1 = 3000.0 + val_ps - half_slew
        t2 = 3000.0 + val_ps + half_slew
        s += (
            f"Vd d 0 PWL(0 {va:g} 1975p {va:g} 2025p {vb:g} "
            f"{t1:.2f}p {vb:g} {t2:.2f}p {va:g})\n"
        )
    if kind == "sch":
        s += f"Xdut d clk q vdd dff wo={wo}\n"
    else:
        s += "Xdut d clk q vdd 0 dff_pex\n"
    s += f"Xload q ql vdd inv wn=10 wp=20 m={nl}\n"
    s += ".tran 1p 4.2n 0 2p\n"
    s += ".meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 cross=1 td=2.5n\n"
    if mode == "setup":
        s += ".meas tran tdcm trig v(d) val=0.9 cross=1 td=1.5n targ v(clk) val=0.9 rise=2\n"
    else:
        s += ".meas tran thm trig v(clk) val=0.9 rise=2 targ v(d) val=0.9 cross=1 td=2.5n\n"
    s += ".meas tran qend find v(q) at=3.9n\n"
    s += ".end\n"
    return s


def dff_ok(meas, pol, tcq_limit=None):
    if "qend" not in meas:
        return False
    rail_ok = meas["qend"] > 1.62 if pol else meas["qend"] < 0.18
    if not rail_ok:
        return False
    if tcq_limit is not None:
        if "tcq" not in meas:
            return False
        return meas["tcq"] <= tcq_limit
    return True


def bisect_dff(mode, kind, pol, tcq_limit, lo, hi, tag, slew_ps=50.0):
    def eval_pt(x, save_tag=None):
        p = f"{DECK_DIR}/{tag}_tmp.sp" if save_tag is None else f"{DECK_DIR}/{save_tag}.sp"
        write_file(p, build_dff_deck(mode, kind, pol, x, slew_ps=slew_ps))
        m = run_ngspice(p, save_tag if save_tag else f"{tag}_tmp")
        return dff_ok(m, pol, tcq_limit), m

    ok_hi, _ = eval_pt(hi)
    ok_lo, _ = eval_pt(lo)
    assert ok_hi and not ok_lo, f"Bisection bounds failed for {tag}: lo={lo}({ok_lo}), hi={hi}({ok_hi})"
    while hi - lo > 0.1:
        mid = (lo + hi) / 2.0
        ok_mid, _ = eval_pt(mid)
        if ok_mid:
            hi = mid
        else:
            lo = mid
    hi = round(hi, 2)
    _, m_final = eval_pt(hi, save_tag=tag)
    return hi, m_final


def audit_dff():
    print("\n=== SECTION A: DFF CHARACTERIZATION (Schematic vs Post-Layout) ===")
    results = {}
    for kind in ("sch", "post"):
        res = {}
        for pol in (1, 0):
            edge = "r" if pol else "f"
            p_tcq = f"{DECK_DIR}/dff_{kind}_tcq_{edge}.sp"
            write_file(p_tcq, build_dff_deck("setup", kind, pol, 800.0, slew_ps=50.0))
            m0 = run_ngspice(p_tcq, f"dff_{kind}_tcq_{edge}")
            t0 = m0["tcq"]
            res[f"tcq_{edge}_ps"] = round(t0 * 1e12, 3)

            tsu, m_su = bisect_dff("setup", kind, pol, 1.1 * t0, -300.0, 400.0, f"dff_{kind}_setup_{edge}")
            res[f"tsu_{edge}_ps"] = tsu
            res[f"tcq_at_tsu_{edge}_ps"] = round(m_su["tcq"] * 1e12, 3)

            tsu_func, _ = bisect_dff("setup", kind, pol, None, -300.0, 400.0, f"dff_{kind}_setup_func_{edge}")
            res[f"tsu_func_{edge}_ps"] = tsu_func

            tsu_200, _ = bisect_dff(
                "setup", kind, pol, 1.1 * t0, -300.0, 500.0, f"dff_{kind}_setup_slew200_{edge}", slew_ps=200.0
            )
            res[f"tsu_slew200_{edge}_ps"] = tsu_200

            th, _ = bisect_dff("hold", kind, pol, 1.1 * t0, -300.0, 300.0, f"dff_{kind}_hold_{edge}")
            res[f"th_{edge}_ps"] = th
        results[kind] = res
        print(
            f"DFF {kind.upper():4s}: tcq_r={res['tcq_r_ps']:.2f}, tcq_f={res['tcq_f_ps']:.2f} | "
            f"tsu_r={res['tsu_r_ps']:.2f} (func={res['tsu_func_r_ps']:.2f}, slew200={res['tsu_slew200_r_ps']:.2f}), "
            f"tsu_f={res['tsu_f_ps']:.2f} (func={res['tsu_func_f_ps']:.2f}, slew200={res['tsu_slew200_f_ps']:.2f}) | "
            f"th_r={res['th_r_ps']:.2f}, th_f={res['th_f_ps']:.2f} ps"
        )
    return results


# ---------------------------------------------------------------------------
# Section B: Combinational CLA4 (Schematic & Post-Layout) — Full tpLH / tpHL
# ---------------------------------------------------------------------------
def build_comb_vectors():
    sw_path = "02_spice/cla/screen_worst.json"
    sw_pairs = [tuple(tuple(x) for x in pair) for pair in json.load(open(sw_path))] if os.path.exists(sw_path) else []

    # Explicit pairs to test in both forward and reverse directions
    explicit_pairs = [
        ((15, 0, 0), (15, 0, 1)),  # Handout example: F,0,0 -> F,0,1
        ((0, 0, 0), (15, 0, 1)),   # Zero -> propagate all + cin
        ((0, 0, 0), (15, 1, 0)),   # Zero -> propagate + gen bit 0
        ((0, 0, 1), (15, 0, 0)),
        ((15, 1, 1), (0, 0, 0)),
        ((5, 10, 0), (10, 5, 1)),
        ((0, 15, 0), (0, 15, 1)),
    ]
    for p in sw_pairs:
        if p not in explicit_pairs:
            explicit_pairs.append(p)

    # Build vector sequence traversing (u -> v -> u) for every explicit pair
    vecs = []
    pair_tags = {}
    for u, v in explicit_pairs:
        if not vecs or vecs[-1] != u:
            vecs.append(u)
        idx_fwd = len(vecs)
        vecs.append(v)
        pair_tags[idx_fwd] = f"{fmt_vec(u)}->{fmt_vec(v)}"
        idx_rev = len(vecs)
        vecs.append(u)
        pair_tags[idx_rev] = f"{fmt_vec(v)}->{fmt_vec(u)}"

    # Append CRIT + 16 RAND vectors
    crit = [
        (15, 0, 0), (15, 1, 0), (15, 0, 0),
        (14, 0, 1), (15, 0, 1), (14, 0, 1),
        (15, 1, 1), (14, 1, 1), (15, 1, 1),
        (15, 2, 0), (15, 0, 0),
        (13, 0, 1), (15, 0, 1), (13, 0, 1),
        (11, 0, 1), (15, 0, 1), (11, 0, 1),
        (7, 0, 1), (15, 0, 1), (7, 0, 1),
        (0, 0, 0), (15, 15, 1), (0, 0, 0),
        (1, 15, 0), (0, 15, 0),
    ]
    random.seed(2025102013)
    rand_vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(16)]
    for v in crit + rand_vecs:
        vecs.append(v)
    return vecs


def audit_comb():
    print("\n=== SECTION B: COMBINATIONAL CLA4 & CLA4_PEX TIMING AUDIT (tpLH / tpHL) ===")
    vecs = build_comb_vectors()
    TV = 2000.0
    t_edge = lambda n: 1000.0 + n * TV
    N = len(vecs)
    bl = [bits_of(v) for v in vecs]

    results = {}
    for kind in ("sch", "post"):
        s = f"* comb_cla4_{kind}.sp : {N} vectors, TV={TV:.2f}ps, 50ps edges, 20/10 loads\n"
        s += ".include 02_spice/lib/common.sp\n"
        if kind == "sch":
            s += ".include 02_spice/lib/dff.sp\n.include 02_spice/lib/cla.sp\n"
        else:
            s += ".include 04_postlayout/load_inv.sp\n.include 04_postlayout/cla4_pex.sp\n"
        s += "Vdd vdd 0 {SUPPLY}\n"
        for j, name in enumerate(INS):
            pts = [f"0 {1.8*bl[0][j]:g}"]
            for n in range(1, N):
                if bl[n][j] != bl[n - 1][j]:
                    te = t_edge(n)
                    pts.append(f"{te - 25.0:.2f}p {1.8*bl[n-1][j]:g} {te + 25.0:.2f}p {1.8*bl[n][j]:g}")
            s += f"V{name} {name} 0 PWL({' '.join(pts)})\n"

        if kind == "sch":
            s += f"Xa {' '.join(INS)} {' '.join(OUT)} vdd cla4\n"
        else:
            s += f"Xa {' '.join(INS)} {' '.join(OUT)} vdd 0 cla4_pex\n"
        s += "".join(f"Xl{i} {o} l{i} vdd inv wn=10 wp=20\n" for i, o in enumerate(OUT))
        s += f".tran 1p {t_edge(N) + 333.0:.2f}p 0 2p\n"

        for n in range(N):
            tsample = 950.0 if n == 0 else (t_edge(n) + 0.95 * TV)
            for o in OUT:
                s += f".meas tran v_{o}_{n} find v({o}) at={tsample:.2f}p\n"
            if n >= 1:
                te = t_edge(n)
                t_hi = te + 0.9 * TV
                for o in OUT:
                    s += f".meas tran tl_{o}_{n} when v({o})=0.9 cross=last from={te:.2f}p to={t_hi:.2f}p\n"
                    s += f".meas tran tf_{o}_{n} when v({o})=0.9 cross=1 from={te:.2f}p to={t_hi:.2f}p\n"
        s += ".end\n"

        deck_path = f"{DECK_DIR}/comb_cla4_{kind}.sp"
        write_file(deck_path, s)
        m = run_ngspice(deck_path, f"comb_cla4_{kind}")

        # Functional check
        errors = 0
        for n, v in enumerate(vecs):
            exp = expect_dict(v)
            for o in OUT:
                if not ok_rail(m.get(f"v_{o}_{n}"), exp[o]):
                    errors += 1

        # Collect tpLH and tpHL per output and per transition
        per_out = {o: {"LH": [], "HL": [], "hazards": []} for o in OUT}
        all_rows = []
        hand_fwd = None
        hand_rev = None

        for n in range(1, N):
            if vecs[n] == vecs[n - 1]:
                continue
            te_s = t_edge(n) * 1e-12
            ep = expect_dict(vecs[n - 1])
            ec = expect_dict(vecs[n])
            row_delays = {}
            for o in OUT:
                kl = f"tl_{o}_{n}"
                kf = f"tf_{o}_{n}"
                if ep[o] == 0 and ec[o] == 1 and kl in m:
                    d_ps = (m[kl] - te_s) * 1e12
                    df_ps = (m[kf] - te_s) * 1e12 if kf in m else d_ps
                    rec = dict(n=n, frm=fmt_vec(vecs[n - 1]), to=fmt_vec(vecs[n]), delay_ps=round(d_ps, 2), first_ps=round(df_ps, 2), out=o, pol="LH")
                    per_out[o]["LH"].append(rec)
                    row_delays[o] = ("LH", round(d_ps, 2))
                    if d_ps - df_ps > 5.0:
                        per_out[o]["hazards"].append(rec)
                elif ep[o] == 1 and ec[o] == 0 and kl in m:
                    d_ps = (m[kl] - te_s) * 1e12
                    df_ps = (m[kf] - te_s) * 1e12 if kf in m else d_ps
                    rec = dict(n=n, frm=fmt_vec(vecs[n - 1]), to=fmt_vec(vecs[n]), delay_ps=round(d_ps, 2), first_ps=round(df_ps, 2), out=o, pol="HL")
                    per_out[o]["HL"].append(rec)
                    row_delays[o] = ("HL", round(d_ps, 2))
                    if d_ps - df_ps > 5.0:
                        per_out[o]["hazards"].append(rec)
                elif ep[o] == ec[o] and kl in m:
                    # Static hazard crossing 0.9V
                    d_ps = (m[kl] - te_s) * 1e12
                    df_ps = (m[kf] - te_s) * 1e12 if kf in m else d_ps
                    per_out[o]["hazards"].append(dict(n=n, frm=fmt_vec(vecs[n - 1]), to=fmt_vec(vecs[n]), delay_ps=round(d_ps, 2), first_ps=round(df_ps, 2), out=o, pol=f"STATIC_{ec[o]}"))
            if row_delays:
                worst_o = max(row_delays, key=lambda x: row_delays[x][1])
                entry = dict(
                    n=n,
                    frm=fmt_vec(vecs[n - 1]),
                    to=fmt_vec(vecs[n]),
                    worst_out=worst_o,
                    worst_pol=row_delays[worst_o][0],
                    worst_ps=row_delays[worst_o][1],
                    outputs=row_delays,
                )
                all_rows.append(entry)
                if vecs[n - 1] == (15, 0, 0) and vecs[n] == (15, 0, 1) and hand_fwd is None:
                    hand_fwd = entry
                if vecs[n - 1] == (15, 0, 1) and vecs[n] == (15, 0, 0) and hand_rev is None:
                    hand_rev = entry

        worst_table = {}
        for o in OUT:
            lh_max = max(per_out[o]["LH"], key=lambda r: r["delay_ps"]) if per_out[o]["LH"] else None
            hl_max = max(per_out[o]["HL"], key=lambda r: r["delay_ps"]) if per_out[o]["HL"] else None
            worst_table[o] = dict(tpLH_max=lh_max, tpHL_max=hl_max, n_hazards=len(per_out[o]["hazards"]))

        all_rows.sort(key=lambda r: -r["worst_ps"])
        results[kind] = dict(
            errors=errors,
            total_samples=N * len(OUT),
            hand_fwd=hand_fwd,
            hand_rev=hand_rev,
            worst_per_output=worst_table,
            top10=all_rows[:10],
        )

        print(f"COMB {kind.upper():4s}: func errors={errors}/{N*len(OUT)}")
        print("  Handout F,0,0->F,0,1:", hand_fwd["outputs"])
        print("  Handout F,0,1->F,0,0:", hand_rev["outputs"])
        for o in OUT:
            lh = worst_table[o]["tpLH_max"]
            hl = worst_table[o]["tpHL_max"]
            print(
                f"  {o:2s}: max tpLH={lh['delay_ps']:6.2f} ps ({lh['frm']}->{lh['to']}) | "
                f"max tpHL={hl['delay_ps']:6.2f} ps ({hl['frm']}->{hl['to']}) | hazards={worst_table[o]['n_hazards']}"
            )
        print(f"  Overall worst comb delay: {all_rows[0]['worst_ps']:.2f} ps ({all_rows[0]['worst_out']} {all_rows[0]['worst_pol']}) on {all_rows[0]['frm']}->{all_rows[0]['to']}")

    return results


# ---------------------------------------------------------------------------
# Section C: Internal Critical-Node Stage-by-Stage Trace (cla4 & cla4_pex)
# ---------------------------------------------------------------------------
def audit_internal_trace():
    print("\n=== SECTION C: INTERNAL CRITICAL-PATH STAGE TRACE (cla4 & cla4_pex) ===")
    vecs = [
        (15, 0, 0), (15, 0, 1),  # n=1: F,0,0 -> F,0,1 (handout)
        (0, 0, 0), (15, 0, 1),   # n=3: 0,0,0 -> F,0,1 (pg + carry + sum)
        (7, 10, 0), (11, 3, 1),  # n=5: 7,A,0 -> B,3,1 (true worst s3 LH)
        (7, 10, 0),              # n=6: B,3,1 -> 7,A,0 (reverse)
        (6, 10, 0), (3, 11, 1),  # n=8: 6,A,0 -> 3,B,1 (all 5 outs switch)
        (13, 3, 0), (3, 11, 0),  # n=10: D,3,0 -> 3,B,0
    ]
    TV = 2500.0
    t_edge = lambda n: 1000.0 + n * TV
    N = len(vecs)
    bl = [bits_of(v) for v in vecs]
    focus_n = [1, 3, 5, 6, 8, 10]
    nodes = ["tb2", "gb1", "gb2", "c0b", "c1b", "c1", "c2", "c2b", "c3b", "c3", "pb3", "p3", "s3", "c4"]

    results = {}
    for kind in ("sch", "post"):
        s = f"* internal_trace_{kind}.sp\n.include 02_spice/lib/common.sp\n"
        if kind == "sch":
            s += ".include 02_spice/lib/dff.sp\n.include 02_spice/lib/cla.sp\n"
        else:
            s += ".include 04_postlayout/load_inv.sp\n.include 04_postlayout/cla4_pex.sp\n"
        s += "Vdd vdd 0 {SUPPLY}\n"
        for j, name in enumerate(INS):
            pts = [f"0 {1.8*bl[0][j]:g}"]
            for n in range(1, N):
                if bl[n][j] != bl[n - 1][j]:
                    te = t_edge(n)
                    pts.append(f"{te - 25.0:.2f}p {1.8*bl[n-1][j]:g} {te + 25.0:.2f}p {1.8*bl[n][j]:g}")
            s += f"V{name} {name} 0 PWL({' '.join(pts)})\n"
        if kind == "sch":
            s += f"Xa {' '.join(INS)} {' '.join(OUT)} vdd cla4\n"
        else:
            s += f"Xa {' '.join(INS)} {' '.join(OUT)} vdd 0 cla4_pex\n"
        s += "".join(f"Xl{i} {o} l{i} vdd inv wn=10 wp=20\n" for i, o in enumerate(OUT))
        s += f".tran 1p {t_edge(N) + 333.0:.2f}p 0 2p\n"
        for n in focus_n:
            te = t_edge(n)
            th = te + 0.9 * TV
            for nd in nodes:
                ref = nd if nd in OUT else f"xa.{nd}"
                s += f".meas tran nd_{nd}_{n} when v({ref})=0.9 cross=last from={te:.2f}p to={th:.2f}p\n"
            if kind == "sch":
                for gnd_sub in ("g21", "t21", "g32", "t32", "c4b"):
                    s += f".meas tran nd_{gnd_sub}_{n} when v(xa.xc.{gnd_sub})=0.9 cross=last from={te:.2f}p to={th:.2f}p\n"
            for o in ("s3", "c4"):
                s += f".meas tran t10_{o}_{n} when v({o})=0.18 cross=last from={te:.2f}p to={th:.2f}p\n"
                s += f".meas tran t90_{o}_{n} when v({o})=1.62 cross=last from={te:.2f}p to={th:.2f}p\n"
        s += ".end\n"

        deck_path = f"{DECK_DIR}/internal_trace_{kind}.sp"
        write_file(deck_path, s)
        m = run_ngspice(deck_path, f"internal_trace_{kind}")

        trace_out = {}
        all_nd = nodes + (["g21", "t21", "g32", "t32", "c4b"] if kind == "sch" else [])
        for n in focus_n:
            te_s = t_edge(n) * 1e-12
            label = f"{fmt_vec(vecs[n-1])}->{fmt_vec(vecs[n])}"
            timings = {}
            for nd in all_nd:
                k = f"nd_{nd}_{n}"
                if k in m:
                    timings[nd] = round((m[k] - te_s) * 1e12, 2)
            slews = {}
            for o in ("s3", "c4"):
                k10, k90 = f"t10_{o}_{n}", f"t90_{o}_{n}"
                if k10 in m and k90 in m:
                    slews[o] = round(abs(m[k90] - m[k10]) * 1e12, 2)
            trace_out[label] = dict(nodes_ps=timings, slews_10_90_ps=slews)
            print(f"  [{kind.upper()}] {label}: {timings} | slews={slews}")
        results[kind] = trace_out
    return results


# ---------------------------------------------------------------------------
# Section D: Registered CLA4_REG & CLA4_REG_PEX Timing & T_min Reconciliation
# ---------------------------------------------------------------------------
def build_reg_vectors():
    sw_path = "02_spice/cla/screen_worst.json"
    sw = [tuple(v) for pair in json.load(open(sw_path)) for v in pair] if os.path.exists(sw_path) else []
    crit = [
        (15, 0, 0), (15, 0, 1), (15, 0, 0),
        (15, 1, 0), (15, 0, 0),
        (14, 0, 1), (15, 0, 1), (14, 0, 1),
        (15, 1, 1), (14, 1, 1), (15, 1, 1),
        (15, 2, 0), (15, 0, 0),
        (13, 0, 1), (15, 0, 1), (13, 0, 1),
        (11, 0, 1), (15, 0, 1), (11, 0, 1),
        (7, 0, 1), (15, 0, 1), (7, 0, 1),
        (0, 0, 0), (15, 0, 1), (0, 0, 0), (15, 15, 1), (0, 0, 0),
        (5, 10, 0), (10, 5, 1), (5, 10, 0),
        (0, 15, 0), (0, 15, 1), (0, 15, 0), (1, 15, 0), (0, 15, 0),
        (15, 0, 0), (15, 0, 1), (15, 0, 0),
    ]
    random.seed(2025102013)
    rand_vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(16)]
    return sw + crit + rand_vecs


def build_reg_deck(vecs, T, kind, timing=True):
    t = lambda n: 1000.0 + n * T
    N = len(vecs)
    bl = [bits_of(v) for v in vecs]
    s = f"* reg_{kind}_T{T:g}.sp : {N} vectors, T={T:.2f}ps\n.include 02_spice/lib/common.sp\n"
    if kind == "sch":
        s += ".include 02_spice/lib/dff.sp\n.include 02_spice/lib/cla.sp\n"
    else:
        s += ".include 04_postlayout/load_inv.sp\n.include 04_postlayout/cla4_reg_pex.sp\n"
    s += f"Vdd vdd 0 {{SUPPLY}}\nVclk clk 0 PULSE(0 {{SUPPLY}} 975p 50p 50p {T/2-50:.2f}p {T:.2f}p)\n"
    for j, name in enumerate(INS):
        pts = [f"0 {1.8*bl[0][j]:g}"]
        for n in range(1, N):
            if bl[n][j] != bl[n - 1][j]:
                tc = t(n) - T / 2.0
                pts.append(f"{tc - 25.0:.2f}p {1.8*bl[n-1][j]:g} {tc + 25.0:.2f}p {1.8*bl[n][j]:g}")
        s += f"V{name} {name} 0 PWL({' '.join(pts)})\n"
    if kind == "sch":
        s += f"Xdut {' '.join(INS)} clk {' '.join(QO)} vdd cla4_reg\n"
    else:
        s += f"Xdut {' '.join(INS)} clk {' '.join(QO)} vdd 0 cla4_reg_pex\n"
    s += "".join(f"Xl{i} {q} l{i} vdd inv wn=10 wp=20\n" for i, q in enumerate(QO))
    s += f".tran 1p {t(N) + T + 33:.2f}p 0 2p\n"
    for n in range(N):
        for q in QO:
            s += f".meas tran v_{q}_{n} find v({q}) at={t(n+1) + 0.9*T:.2f}p\n"
    if timing:
        for n in range(1, N):
            w = f"from={t(n):.2f}p to={t(n+1) + 120.0:.2f}p"
            for r, name in zip(REG, INS):
                if bl[n][INS.index(name)] != bl[n - 1][INS.index(name)]:
                    s += f".meas tran tq_{r}_{n} when v(xdut.{r})=0.9 cross=1 {w}\n"
            ep = expect_dict(vecs[n - 1])
            ec = expect_dict(vecs[n])
            for o, q in zip(OUT, QO):
                s += f".meas tran tl_{o}_{n} when v(xdut.{o})=0.9 cross=last {w}\n"
                s += f".meas tran tf_{o}_{n} when v(xdut.{o})=0.9 cross=1 {w}\n"
                if ep[o] != ec[o]:
                    s += f".meas tran t10_{o}_{n} when v(xdut.{o})=0.18 cross=last {w}\n"
                    s += f".meas tran t90_{o}_{n} when v(xdut.{o})=1.62 cross=last {w}\n"
                    s += f".meas tran tcqout_{q}_{n} when v({q})=0.9 cross=1 from={t(n+1):.2f}p to={t(n+1) + 0.92*T:.2f}p\n"
    s += ".end\n"
    return s


def check_reg(meas, vecs):
    errs = []
    for n, v in enumerate(vecs):
        for q, b in zip(QO, expect_bits(v)):
            val = meas.get(f"v_{q}_{n}")
            if not ok_rail(val, b):
                errs.append(
                    dict(
                        n=n,
                        frm=fmt_vec(vecs[n - 1]) if n > 0 else "INIT",
                        to=fmt_vec(v),
                        pin=q,
                        expected=b,
                        measured_v=round(val, 4) if val is not None else None,
                    )
                )
    return errs


def extract_reg_timing(meas, vecs, T):
    rows = []
    for n in range(1, len(vecs)):
        t0 = (1000.0 + n * T) * 1e-12
        t1 = (1000.0 + (n + 1) * T) * 1e-12
        tq = {k: (v - t0) * 1e12 for k, v in meas.items() if k.startswith("tq_") and k.endswith(f"_{n}")}
        tl = {k: (v - t0) * 1e12 for k, v in meas.items() if k.startswith("tl_") and k.endswith(f"_{n}")}
        if not tq or not tl:
            continue
        ko = max(tl, key=tl.get)
        out_name = ko.split("_")[1]
        q_name = "q" + out_name
        kq_min = min(tq, key=tq.get)
        kq_max = max(tq, key=tq.get)
        tco = tl[ko]
        tcq_launch_min = tq[kq_min]
        tcq_launch_max = tq[kq_max]
        tpd = tco - tcq_launch_min

        k10 = f"t10_{out_name}_{n}"
        k90 = f"t90_{out_name}_{n}"
        slew_out = abs(meas[k90] - meas[k10]) * 1e12 if (k10 in meas and k90 in meas) else None

        k_cap = f"tcqout_{q_name}_{n}"
        tcq_cap = (meas[k_cap] - t1) * 1e12 if k_cap in meas else None

        ep = expect_dict(vecs[n - 1])
        ec = expect_dict(vecs[n])
        pol = "LH" if (ep[out_name] == 0 and ec[out_name] == 1) else ("HL" if (ep[out_name] == 1 and ec[out_name] == 0) else "SAME")

        rows.append(
            dict(
                n=n,
                frm=fmt_vec(vecs[n - 1]),
                to=fmt_vec(vecs[n]),
                out=out_name,
                pol=pol,
                tcq_min_ps=round(tcq_launch_min, 2),
                tcq_max_ps=round(tcq_launch_max, 2),
                clk_to_out_ps=round(tco, 2),
                tpd_ps=round(tpd, 2),
                setup_margin_ps=round(T - tco, 2),
                slew_out_ps=round(slew_out, 2) if slew_out is not None else None,
                tcq_capture_ps=round(tcq_cap, 2) if tcq_cap is not None else None,
            )
        )
    return rows


def audit_reg():
    print("\n=== SECTION D: REGISTERED CLA4_REG & CLA4_REG_PEX AUDIT ===")
    vecs = build_reg_vectors()
    # Add reverse of SW pairs to check if any reverse pair lowers fmax
    sw_path = "02_spice/cla/screen_worst.json"
    sw_rev = [tuple(v) for pair in json.load(open(sw_path)) for v in reversed(pair)] if os.path.exists(sw_path) else []
    vecs_plus = vecs + sw_rev

    results = {}
    for kind, lo_init, hi_init in (("sch", 700, 820), ("post", 920, 1060)):
        # 1. Relaxed T=1500ps timing baseline
        p1500 = f"{DECK_DIR}/reg_{kind}_T1500.sp"
        write_file(p1500, build_reg_deck(vecs, 1500.0, kind, timing=True))
        m1500 = run_ngspice(p1500, f"reg_{kind}_T1500")
        e1500 = check_reg(m1500, vecs)
        rows1500 = extract_reg_timing(m1500, vecs, 1500.0)
        w_tco_1500 = max(rows1500, key=lambda r: r["clk_to_out_ps"])
        w_tpd_1500 = max(rows1500, key=lambda r: r["tpd_ps"])
        hand_rows_1500 = [r for r in rows1500 if r["frm"] == "F,0,0" and r["to"] == "F,0,1"]

        # 2. Bisection for T_min,sim on vecs (78 vectors)
        def passes(T_ps, tag=None, vlist=vecs, do_timing=False):
            p = f"{DECK_DIR}/reg_{kind}_bisect_tmp.sp" if tag is None else f"{DECK_DIR}/{tag}.sp"
            write_file(p, build_reg_deck(vlist, float(T_ps), kind, timing=do_timing))
            m = run_ngspice(p, tag if tag else f"reg_{kind}_bisect_tmp")
            return check_reg(m, vlist), m

        lo, hi = lo_init, hi_init
        e_hi, _ = passes(hi)
        e_lo, _ = passes(lo)
        assert len(e_hi) == 0 and len(e_lo) > 0, f"{kind} bounds invalid: lo={lo}({len(e_lo)}), hi={hi}({len(e_hi)})"
        while hi - lo > 1:
            mid = (lo + hi) // 2
            em, _ = passes(mid)
            if len(em) == 0:
                hi = mid
            else:
                lo = mid

        # 3. Diagnostic runs WITH timing at T_min (hi) and T_min - 1 (lo)
        e_min, m_min = passes(hi, tag=f"reg_{kind}_tmin_T{hi}", do_timing=True)
        e_fail, m_fail = passes(lo, tag=f"reg_{kind}_fail_T{lo}", do_timing=True)
        rows_min = extract_reg_timing(m_min, vecs, float(hi))
        rows_fail = extract_reg_timing(m_fail, vecs, float(lo))

        w_tco_min = max(rows_min, key=lambda r: r["clk_to_out_ps"])
        w_tpd_min = max(rows_min, key=lambda r: r["tpd_ps"])
        hand_min = [r for r in rows_min if r["frm"] == "F,0,0" and r["to"] == "F,0,1"]

        # Also check vecs_plus (with reverse SW) at T_min and T_min - 1, and 120 random vectors at T_min
        e_plus_min, _ = passes(hi, tag=f"reg_{kind}_plus_T{hi}", vlist=vecs_plus, do_timing=False)
        random.seed(47)
        rand120 = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(120)]
        e_r120, _ = passes(hi, tag=f"reg_{kind}_rand120_T{hi}", vlist=rand120, do_timing=False)

        # Find rows matching failing vector indices
        fail_ns = sorted({e["n"] for e in e_fail})
        fail_timing_rows = [r for r in rows_fail if r["n"] in fail_ns]
        min_at_fail_ns = [r for r in rows_min if r["n"] in fail_ns]

        results[kind] = dict(
            T_min_ps=hi,
            f_max_MHz=round(1e6 / hi, 2),
            T_fail_ps=lo,
            errors_at_T1500=len(e1500),
            errors_at_Tmin=len(e_min),
            errors_at_Tfail=len(e_fail),
            total_samples=5 * len(vecs),
            errors_plus_revSW_at_Tmin=len(e_plus_min),
            errors_rand120_at_Tmin=len(e_r120),
            worst_tco_T1500=w_tco_1500,
            worst_tpd_T1500=w_tpd_1500,
            hand_T1500=hand_rows_1500[0] if hand_rows_1500 else None,
            worst_tco_Tmin=w_tco_min,
            worst_tpd_Tmin=w_tpd_min,
            hand_Tmin=hand_min[0] if hand_min else None,
            failing_samples_at_Tfail=e_fail,
            failing_transition_timing_at_Tfail=fail_timing_rows,
            failing_transition_timing_at_Tmin=min_at_fail_ns,
            top5_tco_Tmin=sorted(rows_min, key=lambda r: -r["clk_to_out_ps"])[:5],
        )

        print(f"REG {kind.upper():4s}: T_min={hi} ps (fmax={1e6/hi:.2f} MHz); T={lo} ps fails {len(e_fail)}/{5*len(vecs)}")
        print(f"  Check +rev(SW) at T={hi}: {len(e_plus_min)} errors | Check 120 rand at T={hi}: {len(e_r120)}/{5*len(rand120)} errors")
        print(f"  At T=1500ps: worst clk-to-out={w_tco_1500['clk_to_out_ps']} ps, tpd={w_tpd_1500['tpd_ps']} ps ({w_tco_1500['frm']}->{w_tco_1500['to']}, {w_tco_1500['out']} {w_tco_1500['pol']}, slew={w_tco_1500['slew_out_ps']} ps, cap_tcq={w_tco_1500['tcq_capture_ps']} ps)")
        print(f"  At T={hi}ps:  worst clk-to-out={w_tco_min['clk_to_out_ps']} ps, tpd={w_tpd_min['tpd_ps']} ps ({w_tco_min['frm']}->{w_tco_min['to']}, {w_tco_min['out']} {w_tco_min['pol']}, margin={w_tco_min['setup_margin_ps']} ps, cap_tcq={w_tco_min['tcq_capture_ps']} ps)")
        if hand_min:
            hm = hand_min[0]
            print(f"  Handout F,0,0->F,0,1 at T={hi}ps: clk-to-out={hm['clk_to_out_ps']} ps, tpd={hm['tpd_ps']} ps ({hm['out']})")
        print(f"  Failing at T={lo}ps: {e_fail}")
        for r in min_at_fail_ns:
            print(f"    Transition n={r['n']} at T={hi}ps: {r}")

    return results


if __name__ == "__main__":
    summary = {
        "dff": audit_dff(),
        "comb": audit_comb(),
        "internal_trace": audit_internal_trace(),
        "reg": audit_reg(),
    }
    out_json = f"{OUT_DIR}/timing_audit_results.json"
    write_file(out_json, json.dumps(summary, indent=2))
    print(f"\nSaved complete timing audit results to {out_json}")
