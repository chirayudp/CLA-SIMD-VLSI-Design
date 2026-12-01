#!/usr/bin/env python3
"""Plot VDD undervoltage sweep results from work/w3_undervoltage/vdd_sweep_data.csv.

Generates PNG and SVG figures inside work/w3_undervoltage/plots/:
  1. vdd_vs_delay.{png,svg}     : Worst-case tpd(VDD) and clk-to-out(VDD)
  2. vdd_vs_frequency.{png,svg} : fmax(VDD) for cla4_reg and max rate for simd8
  3. vdd_vs_power.{png,svg}     : Pavg(VDD) at fmax and fixed 100 MHz
  4. vdd_vs_edp_pdp.{png,svg}   : EDP = Pavg * tpd^2 and PDP = Pavg * tpd vs VDD
"""

import csv
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

OUT_DIR = "work/w3_undervoltage"
CSV_PATH = f"{OUT_DIR}/vdd_sweep_data.csv"
PLOT_DIR = f"{OUT_DIR}/plots"

VTH_AVG = 0.388  # |VTH0_p| = 0.394 V, VTH0_n = 0.382 V


def to_float(val):
    if val is None or val == "" or val == "None":
        return None
    return float(val)


def load_rows():
    rows = []
    with open(CSV_PATH, newline="") as f:
        for r in csv.DictReader(f):
            if r["reliable"] != "True":
                continue
            rows.append(
                {
                    "circuit": r["circuit"],
                    "mode": r["mode"],
                    "vdd": float(r["vdd_V"]),
                    "T_min_ps": to_float(r["T_min_ps"]),
                    "fmax_MHz": to_float(r["fmax_MHz"]),
                    "tpd_max_ps": to_float(r["tpd_max_ps"]),
                    "tco_max_ps": to_float(r["tco_max_ps"]),
                    "P_fmax_mW": to_float(r["P_avg_fmax_mW"]),
                    "PDP_fmax_fJ": to_float(r["PDP_fmax_fJ"]),
                    "EDP_fmax_e21": to_float(r["EDP_fmax_e21Js"]),
                    "E_cyc_fmax_fJ": to_float(r["E_cycle_fmax_fJ"]),
                    "P_100_mW": to_float(r["P_avg_100MHz_mW"]),
                    "PDP_100_fJ": to_float(r["PDP_100MHz_fJ"]),
                    "EDP_100_e21": to_float(r["EDP_100MHz_e21Js"]),
                    "E_cyc_100_fJ": to_float(r["E_cycle_100MHz_fJ"]),
                }
            )
    return rows


def series(rows, circuit, mode, ykey):
    pts = [
        (r["vdd"], r[ykey])
        for r in rows
        if r["circuit"] == circuit and r["mode"] == mode and r[ykey] is not None
    ]
    pts.sort(key=lambda p: p[0])
    return [p[0] for p in pts], [p[1] for p in pts]


def add_vth_guides(ax):
    ax.axvline(VTH_AVG, color="#b91c1c", linestyle="--", linewidth=1.2, alpha=0.85, label=r"$|V_{th}| \approx 0.39\,\mathrm{V}$")
    ax.axvline(2 * VTH_AVG, color="#d97706", linestyle=":", linewidth=1.2, alpha=0.85, label=r"$2|V_{th}| \approx 0.78\,\mathrm{V}$")
    ax.axvline(1.8, color="#475569", linestyle="-.", linewidth=1.0, alpha=0.6, label=r"Nominal $1.8\,\mathrm{V}$")


def style_ax(ax, xlabel, ylabel, title, logy=False):
    ax.set_xlabel(xlabel, fontsize=11)
    ax.set_ylabel(ylabel, fontsize=11)
    ax.set_title(title, fontsize=12, fontweight="bold")
    if logy:
        ax.set_yscale("log")
    ax.grid(True, which="both", linestyle="--", alpha=0.35)
    ax.set_xlim(0.35, 1.90)


def save_fig(fig, stem):
    fig.tight_layout()
    fig.savefig(f"{PLOT_DIR}/{stem}.png", dpi=220)
    fig.savefig(f"{PLOT_DIR}/{stem}.svg")
    plt.close(fig)


def plot_delay(rows):
    fig, axes = plt.subplots(1, 2, figsize=(13, 5.2))

    # Left: cla4_reg sch vs post (tpd and clk-to-out)
    ax = axes[0]
    for circ, lbl, col, mk in [
        ("cla4_reg_sch", "cla4_reg (Sch) worst tpd", "#1d4ed8", "o"),
        ("cla4_reg_post", "cla4_reg_pex (Post) worst tpd", "#dc2626", "s"),
    ]:
        x, y = series(rows, circ, "reg", "tpd_max_ps")
        if x:
            ax.plot(x, [v / 1000.0 for v in y], marker=mk, linewidth=2.0, color=col, label=lbl)
        x2, y2 = series(rows, circ, "reg", "tco_max_ps")
        if x2:
            ax.plot(x2, [v / 1000.0 for v in y2], marker=mk, linestyle="--", linewidth=1.5, color=col, alpha=0.75, label=lbl.replace("worst tpd", "clk-to-out"))
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", "Delay (ns)", r"Registered 4-bit CLA: Delay vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.2, loc="upper right")

    # Right: simd8 Mode 0 vs Mode 1 (sch & post)
    ax = axes[1]
    for circ, mode, lbl, col, ls, mk in [
        ("simd8_sch", "m0", "simd8 Mode 0 (Sch)", "#1d4ed8", "-", "o"),
        ("simd8_post", "m0", "simd8 Mode 0 (Post PEX)", "#dc2626", "-", "s"),
        ("simd8_sch", "m1", "simd8 Mode 1 (Sch)", "#059669", "--", "^"),
        ("simd8_post", "m1", "simd8 Mode 1 (Post PEX)", "#7c3aed", "--", "d"),
    ]:
        x, y = series(rows, circ, mode, "tpd_max_ps")
        if x:
            ax.plot(x, [v / 1000.0 for v in y], marker=mk, linestyle=ls, linewidth=1.9, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", r"Worst-Case $t_{pd}$ (ns)", r"8-bit SIMD CLA: Delay vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.2, loc="upper right")

    save_fig(fig, "vdd_vs_delay")


def plot_frequency(rows):
    fig, axes = plt.subplots(1, 2, figsize=(13, 5.2))

    # Left: Linear scale fmax
    ax = axes[0]
    for circ, mode, lbl, col, mk in [
        ("cla4_reg_sch", "reg", "cla4_reg (Sch) fmax", "#1d4ed8", "o"),
        ("cla4_reg_post", "reg", "cla4_reg_pex (Post) fmax", "#dc2626", "s"),
        ("simd8_sch", "m0", "simd8 Mode 0 (Sch) 1/Teff", "#059669", "^"),
        ("simd8_post", "m0", "simd8 Mode 0 (Post) 1/Teff", "#7c3aed", "d"),
    ]:
        x, y = series(rows, circ, mode, "fmax_MHz")
        if x:
            ax.plot(x, y, marker=mk, linewidth=2.0, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", "Max Operating Frequency (MHz)", r"Frequency Scaling vs $V_{DD}$ (Linear)", logy=False)
    ax.legend(fontsize=8.5, loc="upper left")

    # Right: Log scale fmax
    ax = axes[1]
    for circ, mode, lbl, col, mk in [
        ("cla4_reg_sch", "reg", "cla4_reg (Sch) fmax", "#1d4ed8", "o"),
        ("cla4_reg_post", "reg", "cla4_reg_pex (Post) fmax", "#dc2626", "s"),
        ("simd8_sch", "m0", "simd8 Mode 0 (Sch) 1/Teff", "#059669", "^"),
        ("simd8_post", "m0", "simd8 Mode 0 (Post) 1/Teff", "#7c3aed", "d"),
    ]:
        x, y = series(rows, circ, mode, "fmax_MHz")
        if x:
            ax.plot(x, y, marker=mk, linewidth=2.0, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", "Max Operating Frequency (MHz)", r"Frequency Scaling vs $V_{DD}$ (Log Scale)", logy=True)
    ax.legend(fontsize=8.5, loc="lower right")

    save_fig(fig, "vdd_vs_frequency")


def plot_power(rows):
    fig, axes = plt.subplots(1, 2, figsize=(13, 5.2))

    # Left: Power at fmax
    ax = axes[0]
    for circ, mode, lbl, col, mk in [
        ("cla4_reg_sch", "reg", "cla4_reg (Sch) @ fmax", "#1d4ed8", "o"),
        ("cla4_reg_post", "reg", "cla4_reg_pex (Post) @ fmax", "#dc2626", "s"),
        ("simd8_sch", "m0", "simd8 Mode 0 (Sch) @ Teff", "#059669", "^"),
        ("simd8_post", "m0", "simd8 Mode 0 (Post) @ Teff", "#7c3aed", "d"),
        ("simd8_post", "m1", "simd8 Mode 1 (Post) @ Teff", "#0891b2", "v"),
    ]:
        x, y = series(rows, circ, mode, "P_fmax_mW")
        if x:
            ax.plot(x, y, marker=mk, linewidth=2.0, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", r"Average Power $P_{\mathrm{avg}}$ (mW)", r"Power at Maximum Operating Frequency vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.2, loc="lower right")

    # Right: Power at fixed 100 MHz
    ax = axes[1]
    for circ, mode, lbl, col, mk in [
        ("cla4_reg_sch", "reg", "cla4_reg (Sch) @ 100 MHz", "#1d4ed8", "o"),
        ("cla4_reg_post", "reg", "cla4_reg_pex (Post) @ 100 MHz", "#dc2626", "s"),
        ("simd8_sch", "m0", "simd8 Mode 0 (Sch) @ 100 MHz", "#059669", "^"),
        ("simd8_post", "m0", "simd8 Mode 0 (Post) @ 100 MHz", "#7c3aed", "d"),
        ("simd8_post", "m1", "simd8 Mode 1 (Post) @ 100 MHz", "#0891b2", "v"),
    ]:
        x, y = series(rows, circ, mode, "P_100_mW")
        if x:
            ax.plot(x, y, marker=mk, linewidth=2.0, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", r"Average Power $P_{\mathrm{avg}}$ (mW)", r"Iso-Frequency Power ($100\,\mathrm{MHz}$, $T=10\,\mathrm{ns}$) vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.2, loc="lower right")

    save_fig(fig, "vdd_vs_power")


def plot_edp_pdp(rows):
    fig, axes = plt.subplots(1, 2, figsize=(13, 5.2))

    # Left: EDP = Pavg * tpd^2 (at fmax and 100 MHz)
    ax = axes[0]
    for circ, mode, key, lbl, col, ls, mk in [
        ("cla4_reg_sch", "reg", "EDP_fmax_e21", "cla4_reg (Sch) EDP @ fmax", "#1d4ed8", "-", "o"),
        ("cla4_reg_post", "reg", "EDP_fmax_e21", "cla4_reg_pex (Post) EDP @ fmax", "#dc2626", "-", "s"),
        ("cla4_reg_post", "reg", "EDP_100_e21", "cla4_reg_pex (Post) EDP @ 100 MHz", "#dc2626", "--", "x"),
        ("simd8_post", "m0", "EDP_100_e21", "simd8 Mode 0 (Post) EDP @ 100 MHz", "#7c3aed", "-", "d"),
        ("simd8_post", "m1", "EDP_100_e21", "simd8 Mode 1 (Post) EDP @ 100 MHz", "#059669", "-", "^"),
    ]:
        x, y = series(rows, circ, mode, key)
        if x:
            ax.plot(x, y, marker=mk, linestyle=ls, linewidth=1.9, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", r"EDP $= P_{\mathrm{avg}} \cdot t_{pd}^2$ ($10^{-21}\,\mathrm{J\cdot s}$)", r"Energy-Delay Product (EDP) vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.0, loc="upper right")

    # Right: PDP = Pavg * tpd and Energy/cycle
    ax = axes[1]
    for circ, mode, key, lbl, col, ls, mk in [
        ("cla4_reg_sch", "reg", "PDP_fmax_fJ", "cla4_reg (Sch) PDP @ fmax", "#1d4ed8", "-", "o"),
        ("cla4_reg_post", "reg", "PDP_fmax_fJ", "cla4_reg_pex (Post) PDP @ fmax", "#dc2626", "-", "s"),
        ("cla4_reg_post", "reg", "E_cyc_fmax_fJ", "cla4_reg_pex (Post) E/cycle @ fmax", "#f59e0b", ":", "p"),
        ("simd8_post", "m0", "PDP_100_fJ", "simd8 Mode 0 (Post) PDP @ 100 MHz", "#7c3aed", "-", "d"),
        ("simd8_post", "m1", "PDP_100_fJ", "simd8 Mode 1 (Post) PDP @ 100 MHz", "#059669", "-", "^"),
    ]:
        x, y = series(rows, circ, mode, key)
        if x:
            ax.plot(x, y, marker=mk, linestyle=ls, linewidth=1.9, color=col, label=lbl)
    add_vth_guides(ax)
    style_ax(ax, r"Supply Voltage $V_{DD}$ (V)", r"Energy / PDP (fJ)", r"Power-Delay Product (PDP) & Cycle Energy vs $V_{DD}$", logy=True)
    ax.legend(fontsize=8.0, loc="upper right")

    save_fig(fig, "vdd_vs_edp_pdp")


def main():
    os.makedirs(PLOT_DIR, exist_ok=True)
    if not os.path.exists(CSV_PATH):
        raise FileNotFoundError(f"Missing {CSV_PATH}; run run_vdd_sweep.py first.")
    rows = load_rows()
    plot_delay(rows)
    plot_frequency(rows)
    plot_power(rows)
    plot_edp_pdp(rows)
    print(f"Saved 4 PNG + 4 SVG plots in {PLOT_DIR}/")


if __name__ == "__main__":
    main()
