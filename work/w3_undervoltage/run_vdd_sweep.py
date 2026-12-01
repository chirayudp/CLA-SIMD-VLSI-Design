#!/usr/bin/env python3
"""Supply-voltage (undervoltage) sweep for EC2.201 VLSI Design Project (Task T3).

Evaluates reliable operation below nominal VDD = 1.8 V (TSMC 180nm BSIM3v3,
VTH0_n = 0.382 V, |VTH0_p| = 0.394 V) for:
  1. cla4_reg (schematic) across VDD in [1.8, 1.5, 1.2, 1.0, 0.9, 0.8, 0.7, 0.65, 0.6, 0.55, 0.5] V
  2. cla4_reg_pex (post-layout) across VDD in [1.8, 1.5, 1.2, 1.0, 0.9, 0.8, 0.7, 0.65, 0.6, 0.55, 0.5] V
  3. simd8 (schematic & post-layout, Mode 0 & Mode 1) across [1.8, 1.5, 1.2, 1.0, 0.9, 0.8, 0.7, 0.65, 0.6] V

All inputs, 50% crossing .meas thresholds (0.5*VDD), and logic rail checks
(0.9*VDD / 0.1*VDD) scale strictly with VDD. Multi-vector correctness (40+
transitions including HAND, CRIT 7,A,0->B,3,1, 0,0,0->F,F,1, and random vectors)
is enforced at every operating point.

Run from the project root:
    python3 work/w3_undervoltage/run_vdd_sweep.py
Optional filter:
    python3 work/w3_undervoltage/run_vdd_sweep.py --only cla4_sch cla4_post simd8_sch simd8_post
"""

import argparse
import csv
import json
import math
import os
import random
import re
import subprocess
import sys
import time

OUT_DIR = "work/w3_undervoltage"
DECK_DIR = f"{OUT_DIR}/decks"
LOG_DIR = f"{OUT_DIR}/logs"
PLOT_DIR = f"{OUT_DIR}/plots"
CSV_PATH = f"{OUT_DIR}/vdd_sweep_data.csv"
JSON_PATH = f"{OUT_DIR}/vdd_sweep_summary.json"

ENV = dict(os.environ, OMP_NUM_THREADS="1")

# Maximum clock/vector period cap: 50 ns (50,000 ps => f_min = 20 MHz)
T_CAP_PS = 50000
FIXED_T_PS = 10000.0  # 100 MHz fixed-frequency power reference

# Supply voltage grids
VDD_CLA = [1.8, 1.5, 1.2, 1.0, 0.9, 0.8, 0.7, 0.65, 0.6, 0.55, 0.5]
VDD_SIMD = [1.8, 1.5, 1.2, 1.0, 0.9, 0.8, 0.7, 0.65, 0.6]

# Pin definitions
INS_4 = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
REG_4 = [f"ar{i}" for i in range(4)] + [f"br{i}" for i in range(4)] + ["cr"]
OUT_4 = ["s0", "s1", "s2", "s3", "c4"]
QO_4 = ["qs0", "qs1", "qs2", "qs3", "qc4"]

A8 = [f"a{i}" for i in range(8)]
B8 = [f"b{i}" for i in range(8)]
S8 = [f"s{i}" for i in range(8)]
OUT_8 = S8 + ["c4", "c8"]


def fmt(val, spec=".2f"):
    return "N/A" if val is None else format(val, spec)


def ensure_dirs():
    for d in (OUT_DIR, DECK_DIR, LOG_DIR, PLOT_DIR):
        os.makedirs(d, exist_ok=True)
    if not os.path.exists("02_spice/lib/common.sp"):
        raise RuntimeError(
            "Must be executed from the project root containing 02_spice/lib/common.sp"
        )


def write_text(path, content):
    tmp = path + ".tmp"
    with open(tmp, "w") as f:
        f.write(content)
    os.replace(tmp, path)


def run_ngspice(deck_path, log_tag=None, timeout_s=120):
    """Run ngspice -b and parse scalar .meas outputs."""
    try:
        proc = subprocess.run(
            ["ngspice", "-b", deck_path],
            capture_output=True,
            text=True,
            env=ENV,
            timeout=timeout_s,
        )
        stdout = proc.stdout
        stderr = proc.stderr
        rc = proc.returncode
        if "run simulation(s) aborted" in (stdout + stderr) or rc != 0:
            txt = open(deck_path).read()
            if "method=gear" not in txt:
                alt = deck_path + ".gear.sp"
                open(alt, "w").write(txt.replace(".end", ".options method=gear reltol=3e-3\n.end"))
                proc2 = subprocess.run(["ngspice", "-b", alt], capture_output=True, text=True, env=ENV, timeout=timeout_s)
                if os.path.exists(alt): os.remove(alt)
                if proc2.returncode == 0 and "run simulation(s) aborted" not in (proc2.stdout + proc2.stderr):
                    stdout, stderr, rc = proc2.stdout, proc2.stderr, proc2.returncode
    except subprocess.TimeoutExpired:
        return {}, -1, "TIMEOUT"

    if log_tag:
        keep = [
            line
            for line in stdout.splitlines()
            if line.strip()
            and not line.startswith(
                ("Reference value", "Warning: v(", "Note: Starting dynamic", " Reference value")
            )
        ]
        if stderr.strip():
            keep.append("--- STDERR ---")
            keep.extend(stderr.splitlines()[-20:])
        write_text(f"{LOG_DIR}/{log_tag}.log", "\n".join(keep) + "\n")

    meas = {}
    for line in stdout.splitlines():
        m = re.match(r"^\s*(\w+)\s*=\s*([-+0-9.eE]+)", line)
        if m:
            try:
                meas[m.group(1).lower()] = float(m.group(2))
            except ValueError:
                pass
    return meas, rc, stderr


# ---------------------------------------------------------------------------
# 4-bit CLA vector suite & helpers
# ---------------------------------------------------------------------------
def build_cla4_vectors():
    """Multi-vector suite (62 vectors = 61 transitions): HAND, SW, 000->FF1, CRIT, RAND."""
    hand = [(15, 0, 0), (15, 0, 1), (15, 0, 0)]
    sw_path = "02_spice/cla/screen_worst.json"
    sw = []
    if os.path.exists(sw_path):
        with open(sw_path) as f:
            for pair in json.load(f):
                sw.extend([tuple(pair[0]), tuple(pair[1])])
    else:
        sw = [(7, 10, 0), (11, 3, 1), (6, 10, 0), (3, 11, 1)]

    crit_key = [
        (0, 0, 0), (15, 15, 1), (0, 0, 0),
        (15, 1, 0), (15, 0, 0),
        (14, 0, 1), (15, 0, 1),
        (15, 2, 0), (15, 0, 0),
        (13, 0, 1), (15, 0, 1),
        (11, 0, 1), (15, 0, 1),
        (7, 0, 1), (15, 0, 1),
        (5, 10, 0), (10, 5, 1), (5, 10, 0),
        (0, 15, 0), (0, 15, 1), (1, 15, 0), (0, 15, 0),
    ]
    rng = random.Random(2025102013)
    rnd = [(rng.randrange(16), rng.randrange(16), rng.randrange(2)) for _ in range(16)]
    return hand + sw + crit_key + rnd


def build_cla4_power_vectors():
    """Fixed 20-vector (19-cycle) power sequence matching run_cla.py (HAND + 16 RAND)."""
    hand = [(15, 0, 0), (15, 0, 1), (15, 0, 0), (15, 0, 1)]
    rng = random.Random(2025102013)
    rnd = [(rng.randrange(16), rng.randrange(16), rng.randrange(2)) for _ in range(16)]
    return hand + rnd


def bits_4(v):
    a, b, c = v
    return [(a >> i) & 1 for i in range(4)] + [(b >> i) & 1 for i in range(4)] + [c]


def expect_4(v):
    n = v[0] + v[1] + v[2]
    return [(n >> i) & 1 for i in range(5)]


def rail_ok(val, bit, vdd):
    if val is None or math.isnan(val):
        return False
    return val > 0.9 * vdd if bit else val < 0.1 * vdd


def choose_tran_steps(T_ps, high_res=False):
    if T_ps <= 2000.0:
        return 1.0, 2.0
    if high_res:
        tmax = min(50.0, max(2.0, T_ps / 500.0))
    else:
        tmax = min(200.0, max(2.0, T_ps / 250.0))
    return max(1.0, tmax / 2.0), tmax


def write_cla4_deck(vecs, T_ps, vdd, kind, path, timing=True, measure_power=False):
    """Write a VDD-scaled SPICE deck for cla4_reg (sch or post)."""
    t0_offset = max(1000.0, float(T_ps))
    t = lambda n: t0_offset + n * T_ps
    N = len(vecs)
    tstep, tmax = choose_tran_steps(T_ps, high_res=timing)

    lines = [
        f"* {os.path.basename(path)} : cla4_reg ({kind}) VDD={vdd:g}V T={T_ps:.2f}ps N={N}",
        ".include 02_spice/lib/common.sp",
    ]
    if kind == "sch":
        lines += [".include 02_spice/lib/dff.sp", ".include 02_spice/lib/cla.sp"]
    else:
        lines += [".include 04_postlayout/load_inv.sp", ".include 04_postlayout/cla4_reg_pex.sp"]

    lines.append(f"Vdd vdd 0 {vdd:.6g}")
    lines.append(
        f"Vclk clk 0 PULSE(0 {vdd:.6g} {t0_offset - 25.0:.2f}p 50p 50p {T_ps / 2.0 - 50.0:.2f}p {T_ps:.2f}p)"
    )

    bl = [bits_4(v) for v in vecs]
    for j, name in enumerate(INS_4):
        pts = [f"0 {vdd * bl[0][j]:.6g}"]
        for n in range(1, N):
            if bl[n][j] != bl[n - 1][j]:
                tc = t(n) - T_ps / 2.0
                pts.append(f"{tc - 25.0:.2f}p {vdd * bl[n - 1][j]:.6g} {tc + 25.0:.2f}p {vdd * bl[n][j]:.6g}")
        lines.append(f"V{name} {name} 0 PWL({' '.join(pts)})")

    if kind == "sch":
        lines.append(f"Xdut {' '.join(INS_4)} clk {' '.join(QO_4)} vdd cla4_reg")
    else:
        lines.append(f"Xdut {' '.join(INS_4)} clk {' '.join(QO_4)} vdd 0 cla4_reg_pex")

    for i, q in enumerate(QO_4):
        lines.append(f"Xl{i} {q} l{i} vdd inv wn=10 wp=20")

    lines.append(f".tran {tstep:.2f}p {t(N) + T_ps:.2f}p 0 {tmax:.2f}p")

    for n in range(N):
        tsamp = t(n + 1) + 0.9 * T_ps
        for q in QO_4:
            lines.append(f".meas tran v_{q}_{n} find v({q}) at={tsamp:.2f}p")

    vmid = 0.5 * vdd
    if timing:
        for n in range(1, N):
            w = f"from={t(n):.2f}p to={t(n + 1):.2f}p"
            for r, name in zip(REG_4, INS_4):
                idx = INS_4.index(name)
                if bl[n][idx] != bl[n - 1][idx]:
                    lines.append(f".meas tran tq_{r}_{n} when v(xdut.{r})={vmid:.6g} cross=1 {w}")
            for o in OUT_4:
                lines.append(f".meas tran tl_{o}_{n} when v(xdut.{o})={vmid:.6g} cross=last {w}")

    if measure_power:
        lines.append(f".meas tran ivdd avg i(Vdd) from={t(1):.2f}p to={t(N):.2f}p")

    lines.append(".end")
    write_text(path, "\n".join(lines) + "\n")
    return t0_offset


def check_cla4(meas, vecs, vdd, neg=False):
    err = 0
    for n, v in enumerate(vecs):
        for q, bit in zip(QO_4, expect_4(v)):
            want = (1 - bit) if neg else bit
            if not rail_ok(meas.get(f"v_{q}_{n}"), want, vdd):
                err += 1
    return err


def extract_cla4_timing(meas, vecs, T_ps, t0_offset):
    rows = []
    for n in range(1, len(vecs)):
        t0 = (t0_offset + n * T_ps) * 1e-12
        tq = {k: v - t0 for k, v in meas.items() if k.startswith("tq_") and k.endswith(f"_{n}")}
        tl = {k: v - t0 for k, v in meas.items() if k.startswith("tl_") and k.endswith(f"_{n}")}
        if not tq or not tl:
            continue
        ko = max(tl, key=tl.get)
        kq = min(tq, key=tq.get)
        rows.append(
            {
                "n": n,
                "frm": vecs[n - 1],
                "to": vecs[n],
                "tq_ps": tq[kq] * 1e12,
                "tq_max_ps": max(tq.values()) * 1e12,
                "tco_ps": tl[ko] * 1e12,
                "out": ko.split("_")[1],
                "tpd_ps": (tl[ko] - tq[kq]) * 1e12,
            }
        )
    return rows


def sweep_cla4(kind, vdd_list):
    """Run VDD sweep for cla4_reg (sch or post)."""
    vecs = build_cla4_vectors()
    pvecs = build_cla4_power_vectors()
    total_samples = 5 * len(vecs)
    results = []
    prev_tmin = 400

    for vdd in vdd_list:
        vtag = f"{vdd:.2f}".replace(".", "p")
        print(f"\n=== cla4_reg ({kind}) @ VDD = {vdd:.2f} V ===")

        def is_good(T_ps, tag=None):
            deck_p = f"{DECK_DIR}/cla4_{kind}_{vtag}_T{int(T_ps)}.sp"
            write_cla4_deck(vecs, float(T_ps), vdd, kind, deck_p, timing=False)
            m, rc, _ = run_ngspice(deck_p, log_tag=tag)
            if tag is None and os.path.exists(deck_p):
                os.remove(deck_p)
            if rc != 0 or not m:
                return False, total_samples, 0
            e = check_cla4(m, vecs, vdd, neg=False)
            ne = check_cla4(m, vecs, vdd, neg=True)
            return (e == 0 and ne == total_samples), e, ne

        # 1. Verify cap T_CAP_PS passes
        cap_ok, cap_e, cap_ne = is_good(T_CAP_PS, tag=f"cla4_{kind}_{vtag}_cap")
        if not cap_ok:
            print(f"  FAIL at T_cap={T_CAP_PS} ps (errors={cap_e}/{total_samples}, neg={cap_ne}/{total_samples})")
            results.append(
                {
                    "circuit": f"cla4_reg_{kind}",
                    "mode": "reg",
                    "vdd_V": vdd,
                    "reliable": False,
                    "errors": cap_e,
                    "total_samples": total_samples,
                    "neg_errors": cap_ne,
                    "T_min_ps": None,
                    "fmax_MHz": None,
                    "tpd_max_ps": None,
                    "tco_max_ps": None,
                    "tcq_max_ps": None,
                    "worst_transition": "",
                    "worst_out": "",
                    "hand_tpd_ps": None,
                    "crit_tpd_ps": None,
                    "P_avg_fmax_mW": None,
                    "PDP_fmax_fJ": None,
                    "EDP_fmax_e21Js": None,
                    "E_cycle_fmax_fJ": None,
                    "P_avg_100MHz_mW": None,
                    "PDP_100MHz_fJ": None,
                    "EDP_100MHz_e21Js": None,
                    "E_cycle_100MHz_fJ": None,
                    "notes": f"Fails within {T_CAP_PS/1000:.0f} ns cap",
                }
            )
            continue

        # 2. Bracket lo (fails) and hi (passes)
        hi = min(T_CAP_PS, max(600, int(prev_tmin * 1.25)))
        lo = None
        ok_hi, _, _ = is_good(hi)
        while not ok_hi and hi < T_CAP_PS:
            lo = hi
            hi = min(T_CAP_PS, int(hi * 1.25) + 10)
            ok_hi, _, _ = is_good(hi)

        if lo is None:
            lo = max(250, min(hi // 2, int(prev_tmin * 0.6)))
            ok_lo, _, _ = is_good(lo)
            while ok_lo and lo > 250:
                hi = lo
                lo = max(250, lo // 2)
                ok_lo, _, _ = is_good(lo)
            if ok_lo:
                lo = 200

        tol = 1 if hi <= 2500 else (10 if hi <= 10000 else 50)
        while hi - lo > tol:
            mid = (lo + hi) // 2
            ok_mid, _, _ = is_good(mid)
            if ok_mid:
                hi = mid
            else:
                lo = mid

        T_min = hi
        prev_tmin = T_min
        fmax_MHz = 1e6 / T_min
        print(f"  T_min = {T_min} ps (fmax = {fmax_MHz:.2f} MHz)")

        # 3. Full timing measurement at T_min
        crit_deck = f"{DECK_DIR}/cla4_{kind}_{vtag}_crit_T{T_min}.sp"
        t0_off = write_cla4_deck(vecs, float(T_min), vdd, kind, crit_deck, timing=True)
        m_crit, _, _ = run_ngspice(crit_deck, log_tag=f"cla4_{kind}_{vtag}_crit")
        err_c = check_cla4(m_crit, vecs, vdd, neg=False)
        neg_c = check_cla4(m_crit, vecs, vdd, neg=True)
        rows = extract_cla4_timing(m_crit, vecs, float(T_min), t0_off)

        w_tpd = max(rows, key=lambda r: r["tpd_ps"]) if rows else None
        w_tco = max(rows, key=lambda r: r["tco_ps"]) if rows else None
        tcq_max = max((r["tq_max_ps"] for r in rows), default=None)

        fmt_v = lambda v: f"{v[0]:X},{v[1]:X},{v[2]}"
        hand_row = next((r for r in rows if r["frm"] == (15, 0, 0) and r["to"] == (15, 0, 1)), None)
        crit_row = next((r for r in rows if r["frm"] == (7, 10, 0) and r["to"] == (11, 3, 1)), None)

        tpd_max = w_tpd["tpd_ps"] if w_tpd else None
        tco_max = w_tco["tco_ps"] if w_tco else None
        worst_trans = f"{fmt_v(w_tpd['frm'])}->{fmt_v(w_tpd['to'])}" if w_tpd else ""
        worst_out = w_tpd["out"] if w_tpd else ""

        print(
            f"  check={total_samples - err_c}/{total_samples} neg={neg_c}/{total_samples} | "
            f"tpd_max={fmt(tpd_max, '.1f')} ps ({worst_trans}, {worst_out}) | tco_max={fmt(tco_max, '.1f')} ps"
        )

        # 4. Power at fmax (T = T_min)
        p_deck_fmax = f"{DECK_DIR}/cla4_{kind}_{vtag}_pwr_fmax.sp"
        write_cla4_deck(pvecs, float(T_min), vdd, kind, p_deck_fmax, timing=False, measure_power=True)
        m_pf, _, _ = run_ngspice(p_deck_fmax, log_tag=f"cla4_{kind}_{vtag}_pwr_fmax")
        e_pf = check_cla4(m_pf, pvecs, vdd, neg=False)
        P_fmax_W = -m_pf["ivdd"] * vdd if "ivdd" in m_pf else None
        P_fmax_mW = P_fmax_W * 1e3 if P_fmax_W is not None else None
        PDP_fmax_fJ = (P_fmax_W * (tpd_max * 1e-12) * 1e15) if (P_fmax_W is not None and tpd_max is not None) else None
        EDP_fmax_e21 = (P_fmax_W * ((tpd_max * 1e-12) ** 2) * 1e21) if (P_fmax_W is not None and tpd_max is not None) else None
        E_cyc_fmax_fJ = (P_fmax_W * (T_min * 1e-12) * 1e15) if P_fmax_W is not None else None

        # 5. Power at fixed 100 MHz (T = 10,000 ps), where valid
        P_100_mW = PDP_100_fJ = EDP_100_e21 = E_cyc_100_fJ = None
        if T_min <= FIXED_T_PS:
            p_deck_100 = f"{DECK_DIR}/cla4_{kind}_{vtag}_pwr_100MHz.sp"
            write_cla4_deck(pvecs, FIXED_T_PS, vdd, kind, p_deck_100, timing=False, measure_power=True)
            m_p100, _, _ = run_ngspice(p_deck_100, log_tag=f"cla4_{kind}_{vtag}_pwr_100MHz")
            P_100_W = -m_p100["ivdd"] * vdd if "ivdd" in m_p100 else None
            if P_100_W is not None:
                P_100_mW = P_100_W * 1e3
                if tpd_max is not None:
                    PDP_100_fJ = P_100_W * (tpd_max * 1e-12) * 1e15
                    EDP_100_e21 = P_100_W * ((tpd_max * 1e-12) ** 2) * 1e21
                E_cyc_100_fJ = P_100_W * (FIXED_T_PS * 1e-12) * 1e15

        print(
            f"  P@fmax={fmt(P_fmax_mW, '.3f')} mW (EDP={fmt(EDP_fmax_e21, '.3f')}e-21 J.s) | "
            + (
                f"P@100MHz={fmt(P_100_mW, '.3f')} mW (EDP={fmt(EDP_100_e21, '.3f')}e-21 J.s)"
                if P_100_mW is not None
                else "100MHz=N/A (T_min>10ns)"
            )
        )

        results.append(
            {
                "circuit": f"cla4_reg_{kind}",
                "mode": "reg",
                "vdd_V": vdd,
                "reliable": (err_c == 0 and neg_c == total_samples and e_pf == 0),
                "errors": err_c,
                "total_samples": total_samples,
                "neg_errors": neg_c,
                "T_min_ps": T_min,
                "fmax_MHz": round(fmax_MHz, 2),
                "tpd_max_ps": round(tpd_max, 2) if tpd_max is not None else None,
                "tco_max_ps": round(tco_max, 2) if tco_max is not None else None,
                "tcq_max_ps": round(tcq_max, 2) if tcq_max is not None else None,
                "worst_transition": worst_trans,
                "worst_out": worst_out,
                "hand_tpd_ps": round(hand_row["tpd_ps"], 2) if hand_row else None,
                "crit_tpd_ps": round(crit_row["tpd_ps"], 2) if crit_row else None,
                "P_avg_fmax_mW": round(P_fmax_mW, 5) if P_fmax_mW is not None else None,
                "PDP_fmax_fJ": round(PDP_fmax_fJ, 3) if PDP_fmax_fJ is not None else None,
                "EDP_fmax_e21Js": round(EDP_fmax_e21, 4) if EDP_fmax_e21 is not None else None,
                "E_cycle_fmax_fJ": round(E_cyc_fmax_fJ, 3) if E_cyc_fmax_fJ is not None else None,
                "P_avg_100MHz_mW": round(P_100_mW, 5) if P_100_mW is not None else None,
                "PDP_100MHz_fJ": round(PDP_100_fJ, 3) if PDP_100_fJ is not None else None,
                "EDP_100MHz_e21Js": round(EDP_100_e21, 4) if EDP_100_e21 is not None else None,
                "E_cycle_100MHz_fJ": round(E_cyc_100_fJ, 3) if E_cyc_100_fJ is not None else None,
                "notes": "PASS",
            }
        )
    return results


# ---------------------------------------------------------------------------
# 8-bit SIMD vector suite & helpers
# ---------------------------------------------------------------------------
def expect_8(a, b, cin, mode):
    if mode == 1:
        lo = (a & 15) + (b & 15) + cin
        hi = (a >> 4) + (b >> 4)
        s = (lo & 15) | ((hi & 15) << 4)
        return [(s >> i) & 1 for i in range(8)] + [lo >> 4, hi >> 4]
    t = a + b + cin
    lo = (a & 15) + (b & 15) + cin
    return [(t >> i) & 1 for i in range(8)] + [lo >> 4, t >> 8]


def build_simd8_vectors(mode):
    """42 vectors (41 transitions): HAND, long-carry HARD pairs, 00->FF, and random."""
    hard = [
        ((0xFF, 0x00, 0), (0xFF, 0x00, 1)),
        ((0xFF, 0x00, 1), (0xFF, 0x00, 0)),
        ((0x7F, 0x80, 0), (0xFF, 0x01, 0)),
        ((0x07, 0x0A, 0), (0xFB, 0x03, 1)),
        ((0x70, 0xA0, 0), (0xB0, 0x30, 0)),
        ((0xF7, 0x0A, 0), (0xFB, 0x03, 1)),
        ((0x77, 0xAA, 0), (0xBB, 0x33, 1)),
        ((0x00, 0x00, 0), (0xFF, 0xFF, 1)),
        ((0xFF, 0xFF, 1), (0x00, 0x00, 0)),
        ((0x0F, 0xF0, 0), (0x0F, 0xF0, 1)),
    ]
    vecs = []
    for p, q in hard:
        vecs += [p + (mode,), q + (mode,)]
    r1 = random.Random(2025102013)
    vecs += [(r1.randrange(256), r1.randrange(256), r1.randrange(2), mode) for _ in range(12)]
    r2 = random.Random(7)
    vecs += [(r2.randrange(256), r2.randrange(256), r2.randrange(2), mode) for _ in range(10)]
    return vecs


def build_simd8_power_vectors(mode):
    r2 = random.Random(7)
    return [(r2.randrange(256), r2.randrange(256), r2.randrange(2), mode) for _ in range(11)]


def write_simd8_deck(kind, vecs, TV_ps, vdd, path, timing=True, measure_power=False):
    t0_offset = max(1000.0, float(TV_ps))
    t = lambda n: t0_offset + n * TV_ps
    tstep, tmax = choose_tran_steps(TV_ps, high_res=timing)

    lines = [
        f"* {os.path.basename(path)} : simd8 ({kind}) VDD={vdd:g}V TV={TV_ps:.2f}ps N={len(vecs)}",
        ".include 02_spice/lib/common.sp",
    ]
    if kind == "sch":
        lines += [
            ".include 02_spice/lib/dff.sp",
            ".include 02_spice/lib/cla.sp",
            ".include 02_spice/lib/simd.sp",
        ]
    else:
        lines += [".include 04_postlayout/load_inv.sp", ".include 04_postlayout/simd8_pex.sp"]

    lines.append(f"Vdd vdd 0 {vdd:.6g}")
    bits_list = []
    for a, b, c, m in vecs:
        d = {f"a{i}": (a >> i) & 1 for i in range(8)}
        d.update({f"b{i}": (b >> i) & 1 for i in range(8)})
        d["cin"] = c
        d["mode"] = m
        bits_list.append(d)

    ins = A8 + B8 + ["cin", "mode"]
    for name in ins:
        pts = [f"0 {vdd * bits_list[0][name]:.6g}"]
        for n in range(1, len(vecs)):
            if bits_list[n][name] != bits_list[n - 1][name]:
                tn = t(n)
                pts.append(f"{tn - 25.0:.2f}p {vdd * bits_list[n - 1][name]:.6g} {tn + 25.0:.2f}p {vdd * bits_list[n][name]:.6g}")
        lines.append(f"V{name} {name} 0 PWL({' '.join(pts)})")

    pins = " ".join(ins + OUT_8)
    if kind == "sch":
        lines.append(f"Xdut {pins} vdd simd8")
    else:
        lines.append(f"Xdut {pins} vdd 0 simd8_pex")

    for o in OUT_8:
        lines.append(f"Xl{o} {o} l{o} vdd inv wn=10 wp=20")

    lines.append(f".tran {tstep:.2f}p {t(len(vecs)) + 333.0:.2f}p 0 {tmax:.2f}p")

    vmid = 0.5 * vdd
    for n in range(len(vecs)):
        tsamp = t(n + 1) - 0.05 * TV_ps
        for o in OUT_8:
            lines.append(f".meas tran v_{o}_{n} find v({o}) at={tsamp:.2f}p")
        if timing and n > 0:
            for o in OUT_8:
                lines.append(
                    f".meas tran tl_{o}_{n} when v({o})={vmid:.6g} cross=last from={t(n):.2f}p to={t(n + 1):.2f}p"
                )

    if measure_power:
        lines.append(f".meas tran ivdd avg i(Vdd) from={t(1):.2f}p to={t(len(vecs)):.2f}p")

    lines.append(".end")
    write_text(path, "\n".join(lines) + "\n")
    return t


def check_simd8(meas, vecs, vdd, neg=False):
    err = 0
    for n, (a, b, c, mo) in enumerate(vecs):
        for o, bit in zip(OUT_8, expect_8(a, b, c, mo)):
            want = (1 - bit) if neg else bit
            if not rail_ok(meas.get(f"v_{o}_{n}"), want, vdd):
                err += 1
    return err


def simd8_tv_guess(vdd):
    if vdd >= 1.45:
        return 2000.0
    if vdd >= 1.15:
        return 3000.0
    if vdd >= 0.95:
        return 5000.0
    if vdd >= 0.85:
        return 8000.0
    if vdd >= 0.75:
        return 15000.0
    if vdd >= 0.68:
        return 30000.0
    return 50000.0


def sweep_simd8(kind, mode, vdd_list):
    vecs = build_simd8_vectors(mode)
    pvecs = build_simd8_power_vectors(mode)
    total_samples = 10 * len(vecs)
    results = []

    for vdd in vdd_list:
        vtag = f"{vdd:.2f}".replace(".", "p")
        print(f"\n=== simd8 ({kind}, Mode {mode}) @ VDD = {vdd:.2f} V ===")

        TV = simd8_tv_guess(vdd)
        passed = False
        m = {}
        err = total_samples
        neg_err = 0
        t_fn = None

        for attempt_tv in sorted(set([TV, 50000.0])):
            if attempt_tv < TV:
                continue
            deck_p = f"{DECK_DIR}/simd8_{kind}_m{mode}_{vtag}_TV{int(attempt_tv)}.sp"
            t_fn = write_simd8_deck(kind, vecs, attempt_tv, vdd, deck_p, timing=True)
            m, rc, _ = run_ngspice(deck_p, log_tag=f"simd8_{kind}_m{mode}_{vtag}")
            if rc != 0 or not m:
                continue
            err = check_simd8(m, vecs, vdd, neg=False)
            neg_err = check_simd8(m, vecs, vdd, neg=True)
            TV = attempt_tv
            if err == 0 and neg_err == total_samples:
                passed = True
                break

        if not passed:
            print(f"  FAIL at TV={TV:g} ps (errors={err}/{total_samples}, neg={neg_err}/{total_samples})")
            results.append(
                {
                    "circuit": f"simd8_{kind}",
                    "mode": f"m{mode}",
                    "vdd_V": vdd,
                    "reliable": False,
                    "errors": err,
                    "total_samples": total_samples,
                    "neg_errors": neg_err,
                    "T_min_ps": None,
                    "fmax_MHz": None,
                    "tpd_max_ps": None,
                    "tco_max_ps": None,
                    "tcq_max_ps": None,
                    "worst_transition": "",
                    "worst_out": "",
                    "hand_tpd_ps": None,
                    "crit_tpd_ps": None,
                    "P_avg_fmax_mW": None,
                    "PDP_fmax_fJ": None,
                    "EDP_fmax_e21Js": None,
                    "E_cycle_fmax_fJ": None,
                    "P_avg_100MHz_mW": None,
                    "PDP_100MHz_fJ": None,
                    "EDP_100MHz_e21Js": None,
                    "E_cycle_100MHz_fJ": None,
                    "notes": f"Fails within TV={TV:g} ps",
                }
            )
            continue

        # Extract worst combinational tpd
        rows = []
        for n in range(1, len(vecs)):
            tl = {o: m[f"tl_{o}_{n}"] * 1e12 - t_fn(n) for o in OUT_8 if f"tl_{o}_{n}" in m}
            if tl:
                o = max(tl, key=tl.get)
                rows.append((tl[o], o, vecs[n - 1], vecs[n], n))
        rows.sort(reverse=True)
        worst_tpd, worst_out, vf, vt, _ = rows[0]
        fmt_s = lambda v: f"{v[0]:02X},{v[1]:02X},{v[2]}"
        worst_trans = f"{fmt_s(vf)}->{fmt_s(vt)}"

        # Handout transition FF,00,0 -> FF,00,1 (Cin0 -> S7 in Mode 0)
        hand_s7 = None
        idx_ff = next(
            (i for i in range(1, len(vecs)) if vecs[i - 1][:3] == (0xFF, 0, 0) and vecs[i][:3] == (0xFF, 0, 1)),
            None,
        )
        if idx_ff is not None and f"tl_s7_{idx_ff}" in m:
            hand_s7 = m[f"tl_s7_{idx_ff}"] * 1e12 - t_fn(idx_ff)

        # Effective max-rate period = max(1400 ps, ceil_100(1.1 * worst_tpd))
        T_eff = max(1400.0, float(math.ceil((worst_tpd * 1.1) / 100.0) * 100.0))
        f_eff_MHz = 1e6 / T_eff

        print(
            f"  PASS {total_samples}/{total_samples} | worst_tpd={worst_tpd:.1f} ps ({worst_out}, {worst_trans})"
            + (f" | Cin0->S7={hand_s7:.1f} ps" if hand_s7 else "")
        )

        # Power at effective max-rate T_eff (<= T_CAP_PS)
        P_eff_mW = PDP_eff_fJ = EDP_eff_e21 = E_cyc_eff_fJ = None
        if T_eff <= T_CAP_PS:
            pd_eff = f"{DECK_DIR}/simd8_{kind}_m{mode}_{vtag}_pwr_eff.sp"
            write_simd8_deck(kind, pvecs, T_eff, vdd, pd_eff, timing=False, measure_power=True)
            mp_eff, _, _ = run_ngspice(pd_eff, log_tag=f"simd8_{kind}_m{mode}_{vtag}_pwr_eff")
            if "ivdd" in mp_eff:
                P_eff_W = -mp_eff["ivdd"] * vdd
                P_eff_mW = P_eff_W * 1e3
                PDP_eff_fJ = P_eff_W * (worst_tpd * 1e-12) * 1e15
                EDP_eff_e21 = P_eff_W * ((worst_tpd * 1e-12) ** 2) * 1e21
                E_cyc_eff_fJ = P_eff_W * (T_eff * 1e-12) * 1e15

        # Power at fixed 100 MHz (T = 10,000 ps), if worst_tpd <= 9,500 ps
        P_100_mW = PDP_100_fJ = EDP_100_e21 = E_cyc_100_fJ = None
        if worst_tpd <= 9500.0:
            pd_100 = f"{DECK_DIR}/simd8_{kind}_m{mode}_{vtag}_pwr_100MHz.sp"
            write_simd8_deck(kind, pvecs, FIXED_T_PS, vdd, pd_100, timing=False, measure_power=True)
            mp_100, _, _ = run_ngspice(pd_100, log_tag=f"simd8_{kind}_m{mode}_{vtag}_pwr_100MHz")
            if "ivdd" in mp_100:
                P_100_W = -mp_100["ivdd"] * vdd
                P_100_mW = P_100_W * 1e3
                PDP_100_fJ = P_100_W * (worst_tpd * 1e-12) * 1e15
                EDP_100_e21 = P_100_W * ((worst_tpd * 1e-12) ** 2) * 1e21
                E_cyc_100_fJ = P_100_W * (FIXED_T_PS * 1e-12) * 1e15

        print(
            f"  P@T_eff({T_eff:.2f}ps)={fmt(P_eff_mW, '.3f')} mW (EDP={fmt(EDP_eff_e21, '.3f')}e-21 J.s) | "
            + (
                f"P@100MHz={fmt(P_100_mW, '.3f')} mW (EDP={fmt(EDP_100_e21, '.3f')}e-21 J.s)"
                if P_100_mW is not None
                else "100MHz=N/A"
            )
        )

        results.append(
            {
                "circuit": f"simd8_{kind}",
                "mode": f"m{mode}",
                "vdd_V": vdd,
                "reliable": True,
                "errors": err,
                "total_samples": total_samples,
                "neg_errors": neg_err,
                "T_min_ps": round(T_eff, 1),
                "fmax_MHz": round(f_eff_MHz, 2),
                "tpd_max_ps": round(worst_tpd, 2),
                "tco_max_ps": None,
                "tcq_max_ps": None,
                "worst_transition": worst_trans,
                "worst_out": worst_out,
                "hand_tpd_ps": round(hand_s7, 2) if hand_s7 is not None else None,
                "crit_tpd_ps": None,
                "P_avg_fmax_mW": round(P_eff_mW, 5) if P_eff_mW is not None else None,
                "PDP_fmax_fJ": round(PDP_eff_fJ, 3) if PDP_eff_fJ is not None else None,
                "EDP_fmax_e21Js": round(EDP_eff_e21, 4) if EDP_eff_e21 is not None else None,
                "E_cycle_fmax_fJ": round(E_cyc_eff_fJ, 3) if E_cyc_eff_fJ is not None else None,
                "P_avg_100MHz_mW": round(P_100_mW, 5) if P_100_mW is not None else None,
                "PDP_100MHz_fJ": round(PDP_100_fJ, 3) if PDP_100_fJ is not None else None,
                "EDP_100MHz_e21Js": round(EDP_100_e21, 4) if EDP_100_e21 is not None else None,
                "E_cycle_100MHz_fJ": round(E_cyc_100_fJ, 3) if E_cyc_100_fJ is not None else None,
                "notes": f"PASS (TV={TV:.2f}ps, T_eff={T_eff:.2f}ps)",
            }
        )
    return results


CSV_FIELDS = [
    "circuit",
    "mode",
    "vdd_V",
    "reliable",
    "errors",
    "total_samples",
    "neg_errors",
    "T_min_ps",
    "fmax_MHz",
    "tpd_max_ps",
    "tco_max_ps",
    "tcq_max_ps",
    "worst_transition",
    "worst_out",
    "hand_tpd_ps",
    "crit_tpd_ps",
    "P_avg_fmax_mW",
    "PDP_fmax_fJ",
    "EDP_fmax_e21Js",
    "E_cycle_fmax_fJ",
    "P_avg_100MHz_mW",
    "PDP_100MHz_fJ",
    "EDP_100MHz_e21Js",
    "E_cycle_100MHz_fJ",
    "notes",
]


def save_outputs(rows):
    with open(CSV_PATH, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=CSV_FIELDS)
        w.writeheader()
        for r in rows:
            w.writerow(r)
    write_text(JSON_PATH, json.dumps(rows, indent=2) + "\n")


def main():
    parser = argparse.ArgumentParser(description="Undervoltage VDD sweep (Task T3)")
    parser.add_argument(
        "--only",
        nargs="+",
        choices=["cla4_sch", "cla4_post", "simd8_sch", "simd8_post"],
        default=["cla4_sch", "cla4_post", "simd8_sch", "simd8_post"],
        help="Subset of suites to run",
    )
    args = parser.parse_args()

    ensure_dirs()
    t_start = time.time()
    all_rows = []

    if "cla4_sch" in args.only:
        all_rows.extend(sweep_cla4("sch", VDD_CLA))
        save_outputs(all_rows)
    if "cla4_post" in args.only:
        all_rows.extend(sweep_cla4("post", VDD_CLA))
        save_outputs(all_rows)
    if "simd8_sch" in args.only:
        all_rows.extend(sweep_simd8("sch", 0, VDD_SIMD))
        save_outputs(all_rows)
        all_rows.extend(sweep_simd8("sch", 1, VDD_SIMD))
        save_outputs(all_rows)
    if "simd8_post" in args.only:
        all_rows.extend(sweep_simd8("post", 0, VDD_SIMD))
        save_outputs(all_rows)
        all_rows.extend(sweep_simd8("post", 1, VDD_SIMD))
        save_outputs(all_rows)

    elapsed = time.time() - t_start
    print(f"\nCompleted {len(all_rows)} sweep points in {elapsed:.1f} s.")
    print(f"Saved CSV:  {CSV_PATH}")
    print(f"Saved JSON: {JSON_PATH}")

    plot_script = f"{OUT_DIR}/plot_vdd_sweep.py"
    if os.path.exists(plot_script):
        try:
            subprocess.run([sys.executable, plot_script], check=True)
        except Exception as exc:
            print(f"Plotting skipped/failed ({exc}); run `python3 {plot_script}` manually.")


if __name__ == "__main__":
    main()
