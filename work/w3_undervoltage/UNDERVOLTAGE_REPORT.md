# Undervoltage & Power Optimization Report (Task T3)

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS  
**Author / Owner:** Chirayu D P (`2025102013`), EC2.201 VLSI Design  
**Technology:** TSMC 180 nm CMOS BSIM3v3.2 (`01_tech/TSMC_180nm.txt`, `LEVEL=8`, $T=27^\circ\text{C}$, $\lambda=0.09\,\mu\text{m}$)  
**Transistor Thresholds:** $V_{TH0,n} = 0.3823\,\text{V}$, $|V_{TH0,p}| = 0.3939\,\text{V}$ (average $|V_{th}| \approx 0.388\,\text{V}$, $2|V_{th}| \approx 0.78\,\text{V}$)  
**Data Sources:** [`vdd_sweep_data.csv`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/vdd_sweep_data.csv), [`vdd_sweep_summary.json`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/vdd_sweep_summary.json), [`sweep_stdout.log`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/sweep_stdout.log), and `work/w3_undervoltage/logs/`

---

## 1. Executive Summary

A full $V_{DD}$-scaled NGSPICE transient sweep was executed across **58 operating points** from nominal $V_{DD} = 1.80\,\text{V}$ down to $0.50\,\text{V}$ (`cla4_reg` schematic and post-layout PEX `cla4_reg_pex`) and $0.60\,\text{V}$ (`simd8` schematic and post-layout PEX `simd8_pex` in Mode 0 and Mode 1):

1. **Minimum Reliable Supply Voltage ($V_{DD,\min}$):**
   - **Functional + $50\,\text{ns}$ ($20\,\text{MHz}$) Clock Cap:** **$V_{DD,\min} = 0.60\,\text{V}$** ($\approx 1.55\,|V_{th}|$) for both `cla4_reg_sch` (`325/325` pass, $T_{\min} = 28.44\,\text{ns}$, $f_{\max} = 35.16\,\text{MHz}$) and `cla4_reg_post` (`325/325` pass, $T_{\min} = 38.67\,\text{ns}$, $f_{\max} = 25.86\,\text{MHz}$). Both fail at **$0.55\,\text{V}$** (`33/325` errors sch, `114/325` errors post) and **$0.50\,\text{V}$** (`159/325` sch, `162/325` post) within the $50\,\text{ns}$ cap as gate overdrive $V_{DD}-|V_{th}|$ shrinks below $\approx 0.16\,\text{V}$.
   - **Iso-Frequency $100\,\text{MHz}$ ($T = 10\,\text{ns}$) Target:** **$0.70\,\text{V}$** for `cla4_reg_sch` ($T_{\min}=9.678\,\text{ns}$, $103.33\,\text{MHz}$) and `simd8` Mode 1 (`sch` & `post`), and **$0.80\,\text{V}$** for `cla4_reg_post` ($T_{\min}=6.618\,\text{ns}$, $151.10\,\text{MHz}$) and `simd8` Mode 0 (`sch` & `post`).
   - **Recommended Strong-Inversion Operating Floor ($> 2|V_{th}| \approx 0.78\,\text{V}$):** **$0.80\,\text{V}$** preserves strong-inversion noise margins and limits post-layout delay overhead to $6.03\times$ ($731.7\,\text{ps} \to 4.412\,\text{ns}$) while cutting `cla4_reg_post` power by **$97.1\%$** at $f_{\max}$ ($6.150\,\text{mW} \to 0.179\,\text{mW}$) and **$80.4\%$** at $100\,\text{MHz}$ ($0.606\,\text{mW} \to 0.119\,\text{mW}$).
2. **Minimum Energy-Delay Product ($\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$):**
   - At maximum throughput ($f_{\max}$), **$\text{EDP}$ reaches a clear minimum at $V_{DD} = 1.20\,\text{V}$**:
     - `cla4_reg_sch`: $1.213 \times 10^{-21}\,\text{J}\cdot\text{s}$ (**$-31.8\%$** vs $1.80\,\text{V}$'s $1.779 \times 10^{-21}\,\text{J}\cdot\text{s}$) at $591.4\,\text{MHz}$ and $1.125\,\text{mW}$ (**$-80.7\%$** power).
     - `cla4_reg_post`: $2.595 \times 10^{-21}\,\text{J}\cdot\text{s}$ (**$-21.2\%$** vs $1.80\,\text{V}$'s $3.292 \times 10^{-21}\,\text{J}\cdot\text{s}$) at $513.6\,\text{MHz}$ and $1.363\,\text{mW}$ (**$-77.8\%$** power).
     - `simd8_post` Mode 0 (`@ T_eff`): $1.621 \times 10^{-21}\,\text{J}\cdot\text{s}$ (**$-17.6\%$** vs $1.80\,\text{V}$'s $1.967 \times 10^{-21}\,\text{J}\cdot\text{s}$).
   - At iso-frequency $100\,\text{MHz}$, `simd8_post` **PDP** ($P_{\text{avg}} \cdot t_{pd}$) also minimizes at **$1.20\,\text{V}$** ($181.78\,\text{fJ}$ Mode 0, $-21.8\%$; $80.60\,\text{fJ}$ Mode 1, $-20.4\%$).
3. **Minimum Energy per Operation:**
   - Cycle energy $E_{\text{cyc}} = P_{\text{avg}} \cdot T_{\min}$ and $\text{PDP}_{f_{\max}}$ decrease monotonically all the way to **$0.60\,\text{V}$**, achieving an **$89.1\%$** cycle-energy reduction on `cla4_reg_post` ($6026.7\,\text{fJ} \to 656.0\,\text{fJ}$) and **$90.1\%$** on `simd8_post` Mode 0 ($1916.9\,\text{fJ} \to 189.7\,\text{fJ}$).

---

## 2. Methodology & $V_{DD}$-Scaled Testbench Design

All sweeps were implemented in [`run_vdd_sweep.py`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/run_vdd_sweep.py) and [`plot_vdd_sweep.py`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plot_vdd_sweep.py) inside `work/w3_undervoltage/`:

- **Proper Voltage Scaling:** At every supply point $V_{DD}$:
  - Supply source `Vdd vdd 0 {VDD}`, clock pulse `PULSE(0 {VDD} ...)`, and all PWL data inputs (`0` to `{VDD}`) scale with $V_{DD}$ (`50 ps` input/clock transitions).
  - All `.meas` 50% delay crossings (`tq_*` on launching DFF `ar0..ar3, br0..br3, cr`, `tl_*` on combinational outputs `s0..s3, c4` or `s0..s7, c4, c8`) use `0.5 * VDD`.
  - Pass/fail logic rail checks require `V_out > 0.9 * VDD` for logic `1` and `V_out < 0.1 * VDD` for logic `0`.
  - Initial settling offset `t0_offset = max(1000 ps, T)` ensures input latches/combinational nodes fully settle on vector 0 even when $T > 1\,\text{ns}$ at low $V_{DD}$.
- **Multi-Vector Correctness Criterion (with Negative Test):**
  - **`cla4_reg` / `cla4_reg_pex`:** **65 vectors (64 transitions, 325 output samples)** combining `HAND` (`F,0,0 -> F,0,1 -> F,0,0`), all 12 worst screened pairs from `02_spice/cla/screen_worst.json` (including `7,A,0 -> B,3,1`), `0,0,0 -> F,F,1 -> 0,0,0`, bit-level `CRIT` carry/sum toggles, and 16 deterministic random vectors (`seed=2025102013`), each driving $20\lambda/10\lambda$ load inverters (`wn=10, wp=20`). Both `errors == 0/325` and inverted-expected `neg_errors == 325/325` are required.
  - **`simd8` / `simd8_pex` (Mode 0 & Mode 1):** **42 vectors (41 transitions, 420 output samples)** combining `HAND` (`FF,00,0 -> FF,00,1`), `07,0A,0 -> FB,03,1`, full-ripple `HARD` pairs, `00,00,0 -> FF,FF,1 -> 00,00,0`, and 22 random vectors (`seed=2025102013` and `seed=7`), driving $20\lambda/10\lambda$ loads on all 10 outputs (`s0..s7, c4, c8`).
- **Clock-Period Bisection & Power/Energy Definitions:**
  - $T_{\min}(V_{DD})$ is found by bisection with explicit cap $T_{\text{cap}} = 50\,\text{ns}$ ($50{,}000\,\text{ps}$, $f_{\min} = 20\,\text{MHz}$); resolution is $1\,\text{ps}$ for $T \le 2.5\,\text{ns}$, $10\,\text{ps}$ for $2.5\text{--}10\,\text{ns}$, and $50\,\text{ps}$ for $>10\,\text{ns}$.
  - Power $P_{\text{avg}} = -V_{DD} \cdot \text{avg}(I_{V_{DD}})$ is measured over 19 clock cycles (`HAND + 16 RAND` for `cla4_reg`) or 10 cycles (`11` vectors `seed=7` for `simd8`) at:
    1. **$f_{\max}(V_{DD})$** ($T = T_{\min}$ for `cla4_reg`; $T_{\text{eff}} = \max(1400\,\text{ps}, \lceil 1.1\,t_{pd,\max}\rceil_{100\text{ps}})$ for combinational `simd8`), and
    2. **Fixed $100\,\text{MHz}$** ($T = 10\,\text{ns}$) wherever the circuit meets timing.
  - $\text{PDP} = P_{\text{avg}} \cdot t_{pd,\max}$, $\text{EDP} = P_{\text{avg}} \cdot t_{pd,\max}^2$, and $E_{\text{cycle}} = P_{\text{avg}} \cdot T$.
  - Automatic Gear solver fallback (`method=gear reltol=3e-3`) was included for low-$V_{DD}$ transient convergence robustness.

---

## 3. Registered 4-Bit CLA (`cla4_reg`) Supply-Voltage Sweep

### 3.1 Schematic (`cla4_reg_sch`, 632T)

Every reliable point (`1.80 V` down to `0.60 V`) passed **325/325** output rail checks (and **325/325** negative tests), with the worst-case path consistently on `7,A,0 -> B,3,1` at output `s3`.

| $V_{DD}$ (V) | Pass | $T_{\min}$ (ps) | $f_{\max}$ (MHz) | $t_{pd,\max}$ (ps) | `clk-to-out` (ps) | `HAND` $t_{pd}$ (ps) | $P_{\text{avg}}@f_{\max}$ (mW) | $\text{PDP}@f_{\max}$ (fJ) | $\text{EDP}@f_{\max}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | $E_{\text{cyc}}@f_{\max}$ (fJ) | $P_{\text{avg}}@100\text{MHz}$ (mW) | $\text{EDP}@100\text{MHz}$ ($10^{-21}\,\text{J}\cdot\text{s}$) |
|---:|:---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | 325/325 | 748 | 1336.90 | 552.64 | 693.87 | 366.35 | 5.8258 | 3219.6 | 1.7793 | 4357.7 | 0.4368 | 0.1334 |
| **1.50** | 325/325 | 960 | 1041.67 | 701.33 | 876.46 | 462.66 | 3.1087 | 2180.2 | 1.5291 | 2984.4 | 0.3001 | 0.1476 |
| **1.20** | 325/325 | 1691 | 591.37 | 1038.31 | 1286.83 | 615.80 | 1.1252 | 1168.3 | **1.2131** | 1902.8 | 0.1914 | 0.2063 |
| **1.00** | 325/325 | 2238 | 446.83 | 1543.70 | 1910.60 | 1027.84 | 0.5934 | 916.0 | 1.4140 | 1328.0 | 0.1330 | 0.3169 |
| **0.90** | 325/325 | 3122 | 320.31 | 2114.70 | 2605.30 | 1406.36 | 0.3422 | 723.6 | 1.5302 | 1068.3 | 0.1073 | 0.4796 |
| **0.80** | 325/325 | 4887 | 204.62 | 3204.60 | 3944.50 | 2144.70 | 0.1724 | 552.6 | 1.7708 | 842.7 | 0.0845 | 0.8677 |
| **0.70** | 325/325 | 9678 | 103.33 | 6139.60 | 7525.40 | 4088.50 | 0.0662 | 406.5 | 2.4960 | 640.8 | 0.0641 | 2.4163 |
| **0.65** | 325/325 | 15575 | 64.21 | 9738.20 | 11918.00 | 5868.10 | 0.0353 | 343.7 | 3.3471 | 549.7 | — | — |
| **0.60** | 325/325 | 28440 | 35.16 | 17562.00 | 21560.00 | 10575.00 | 0.0164 | **287.3** | 5.0462 | **465.3** | — | — |
| **0.55** | FAIL (292/325) | $>50000$ | $<20.0$ | — | — | — | — | — | — | — | — | — |
| **0.50** | FAIL (166/325) | $>50000$ | $<20.0$ | — | — | — | — | — | — | — | — | — |

### 3.2 Post-Layout Fresh PEX (`cla4_reg_post`)

Every reliable point (`1.80 V` down to `0.60 V`) passed **325/325** checks (and **325/325** negative tests), with worst path `7,A,0 -> B,3,1` on `s3`.

| $V_{DD}$ (V) | Pass | $T_{\min}$ (ps) | $f_{\max}$ (MHz) | $t_{pd,\max}$ (ps) | `clk-to-out` (ps) | `HAND` $t_{pd}$ (ps) | $P_{\text{avg}}@f_{\max}$ (mW) | $\text{PDP}@f_{\max}$ (fJ) | $\text{EDP}@f_{\max}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | $E_{\text{cyc}}@f_{\max}$ (fJ) | $P_{\text{avg}}@100\text{MHz}$ (mW) | $\text{EDP}@100\text{MHz}$ ($10^{-21}\,\text{J}\cdot\text{s}$) |
|---:|:---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | 325/325 | 980 | 1020.41 | 731.67 | 918.81 | 483.36 | 6.1497 | 4499.5 | 3.2922 | 6026.7 | 0.6058 | 0.3243 |
| **1.50** | 325/325 | 1264 | 791.14 | 935.28 | 1167.80 | 612.83 | 3.2803 | 3068.0 | 2.8694 | 4146.3 | 0.4168 | 0.3646 |
| **1.20** | 325/325 | 1947 | 513.61 | 1379.90 | 1711.20 | 905.13 | 1.3630 | 1880.8 | **2.5953** | 2653.8 | 0.2664 | 0.5072 |
| **1.00** | 325/325 | 3002 | 333.11 | 2097.80 | 2588.50 | 1375.32 | 0.6163 | 1292.9 | 2.7123 | 1850.2 | 0.1857 | 0.8172 |
| **0.90** | 325/325 | 4181 | 239.18 | 2857.90 | 3515.10 | 1874.72 | 0.3606 | 1030.5 | 2.9450 | 1507.5 | 0.1511 | 1.2338 |
| **0.80** | 325/325 | 6618 | 151.10 | 4412.00 | 5404.40 | 2882.70 | 0.1788 | 788.8 | 3.4801 | 1183.2 | 0.1185 | 2.3072 |
| **0.70** | 325/325 | 13149 | 76.05 | 8518.70 | 10382.10 | 5492.70 | 0.0686 | 584.5 | 4.9791 | 902.2 | — | — |
| **0.65** | 325/325 | 21198 | 47.17 | 13572.00 | 16492.00 | 8570.00 | 0.0365 | 495.4 | 6.7237 | 773.8 | — | — |
| **0.60** | 325/325 | 38668 | 25.86 | 24573.00 | 29782.00 | 14515.40 | 0.0170 | **416.9** | 10.2442 | **656.0** | — | — |
| **0.55** | FAIL (211/325) | $>50000$ | $<20.0$ | — | — | — | — | — | — | — | — | — |
| **0.50** | FAIL (163/325) | $>50000$ | $<20.0$ | — | — | — | — | — | — | — | — | — |

### 3.3 Post-Layout Scaling vs Nominal $1.80\,\text{V}$ (`cla4_reg_post`)

| $V_{DD}$ (V) | $t_{pd}$ Ratio vs $1.8\,\text{V}$ | $f_{\max}$ Ratio vs $1.8\,\text{V}$ | $P@f_{\max}$ Change | $P@100\text{MHz}$ Change | $E_{\text{cyc}}@f_{\max}$ Change | $\text{EDP}@f_{\max}$ Change | PEX / Sch $t_{pd}$ Overhead |
|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | $1.00\times$ | $1.000\times$ | baseline | baseline | baseline | baseline | $+32.4\%$ |
| **1.50** | $1.28\times$ | $0.775\times$ | $-46.7\%$ | $-31.2\%$ | $-31.2\%$ | $-12.8\%$ | $+33.4\%$ |
| **1.20** | $1.89\times$ | $0.503\times$ | $-77.8\%$ | $-56.0\%$ | $-56.0\%$ | **$-21.2\%$** | $+32.9\%$ |
| **1.00** | $2.87\times$ | $0.326\times$ | $-90.0\%$ | $-69.3\%$ | $-69.3\%$ | $-17.6\%$ | $+35.9\%$ |
| **0.90** | $3.91\times$ | $0.234\times$ | $-94.1\%$ | $-75.1\%$ | $-75.0\%$ | $-10.5\%$ | $+35.1\%$ |
| **0.80** | $6.03\times$ | $0.148\times$ | $-97.1\%$ | $-80.4\%$ | $-80.4\%$ | $+5.7\%$ | $+37.7\%$ |
| **0.70** | $11.64\times$ | $0.075\times$ | $-98.9\%$ | N/A ($>10\,\text{ns}$) | $-85.0\%$ | $+51.2\%$ | $+38.8\%$ |
| **0.65** | $18.55\times$ | $0.046\times$ | $-99.4\%$ | N/A | $-87.2\%$ | $+104.2\%$ | $+39.4\%$ |
| **0.60** | $33.58\times$ | $0.025\times$ | $-99.7\%$ | N/A | **$-89.1\%$** | $+211.2\%$ | $+39.9\%$ |

*Key insight:* Post-layout PEX capacitance adds $+32.4\%$ to $+39.9\%$ delay across $1.80\,\text{V} \to 0.60\,\text{V}$, and increases switching energy per cycle by $+38\%\text{--}41\%$ ($6026.7\,\text{fJ}$ vs $4357.7\,\text{fJ}$ at $1.80\,\text{V}$; $656.0\,\text{fJ}$ vs $465.3\,\text{fJ}$ at $0.60\,\text{V}$).

---

## 4. 8-Bit SIMD CLA (`simd8`) Supply-Voltage Sweep (Mode 0 & Mode 1)

All points from $1.80\,\text{V}$ down to $0.60\,\text{V}$ passed **420/420** output rail checks and **420/420** negative tests.

### 4.1 Post-Layout Fresh PEX (`simd8_post`, Mode 0 vs Mode 1)

| $V_{DD}$ (V) | Mode 0 $t_{pd,\max}$ (ps) | Mode 0 `Cin0->S7` (ps) | Mode 0 $P@100\text{MHz}$ (mW) | Mode 0 $\text{PDP}@100\text{MHz}$ (fJ) | Mode 0 $\text{EDP}@100\text{MHz}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | Mode 1 $t_{pd,\max}$ (ps) | Mode 1 $P@100\text{MHz}$ (mW) | Mode 1 $\text{PDP}@100\text{MHz}$ (fJ) | Mode 1 $\text{EDP}@100\text{MHz}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | Mode 1 $t_{pd}$ Savings | Mode 1 $P@100\text{MHz}$ Savings |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | 1198.5 | 1029.0 | 0.1939 | 232.36 | 0.2785 | 602.7 | 0.1681 | 101.29 | 0.0610 | $-49.7\%$ | $-13.3\%$ |
| **1.50** | 1522.3 | 1311.0 | 0.1305 | 198.68 | 0.3024 | 769.0 | 0.1137 | 87.40 | 0.0672 | $-49.5\%$ | $-12.9\%$ |
| **1.20** | 2237.3 | 1938.1 | 0.0813 | **181.78** | 0.4067 | 1134.6 | 0.0710 | **80.60** | 0.0914 | $-49.3\%$ | $-12.6\%$ |
| **1.00** | 3405.9 | 2964.7 | 0.0555 | 189.00 | 0.6437 | 1736.2 | 0.0486 | 84.29 | 0.1463 | $-49.0\%$ | $-12.5\%$ |
| **0.90** | 4636.6 | 4042.2 | 0.0448 | 207.56 | 0.9624 | 2376.3 | 0.0389 | 92.41 | 0.2196 | $-48.7\%$ | $-13.1\%$ |
| **0.80** | 7139.0 | 6221.5 | 0.0349 | 248.94 | 1.7772 | 3688.0 | 0.0302 | 111.54 | 0.4114 | $-48.3\%$ | $-13.3\%$ |
| **0.70** | 13743.0 | 11935.1 | — | — | — | 7168.0 | 0.0226 | 162.20 | 1.1627 | $-47.8\%$ | — |
| **0.65** | 21885.0 | 18962.0 | — | — | — | 11460.0 | — | — | — | $-47.6\%$ | — |
| **0.60** | 39687.0 | 34347.0 | — | — | — | 20780.0 | — | — | — | $-47.6\%$ | — |

### 4.2 Schematic (`simd8_sch`) vs Post-Layout (`simd8_post`) at Effective Max Rate ($T_{\text{eff}}$)

| $V_{DD}$ (V) | Sch m0 $t_{pd}$ (ps) | Sch m0 `Cin0->S7` (ps) | Sch m0 $P@T_{\text{eff}}$ (mW) | Sch m0 $\text{EDP}@T_{\text{eff}}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | Sch m1 $t_{pd}$ (ps) | Sch m1 $P@T_{\text{eff}}$ (mW) | Post m0 $T_{\text{eff}}$ (ps) | Post m0 $P@T_{\text{eff}}$ (mW) | Post m0 $\text{EDP}@T_{\text{eff}}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | Post m1 $P@T_{\text{eff}}$ (mW) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | 929.1 | 808.7 | 1.0928 | 0.9433 | 486.7 | 0.9505 | 1400 | 1.3692 | 1.9668 | 1.1855 |
| **1.50** | 1180.8 | 1024.4 | 0.7352 | 1.0250 | 616.9 | 0.6401 | 1700 | 0.7610 | 1.7636 | 0.8013 |
| **1.20** | 1737.1 | 1502.2 | 0.3208 | 0.9679 | 900.8 | 0.3979 | 2500 | 0.3238 | **1.6210** | 0.4998 |
| **1.00** | 2653.3 | 2280.3 | 0.1459 | 1.0268 | 1363.9 | 0.2363 | 3800 | 0.1454 | 1.6865 | 0.2389 |
| **0.90** | 3621.2 | 3094.8 | 0.0874 | 1.1460 | 1853.5 | 0.1439 | 5200 | 0.0855 | 1.8381 | 0.1420 |
| **0.80** | 5595.2 | 4740.0 | 0.0440 | 1.3767 | 2851.0 | 0.0734 | 7900 | 0.0438 | 2.2331 | 0.0728 |
| **0.70** | 10809.0 | 9043.8 | 0.0173 | 2.0161 | 5480.0 | 0.0289 | 15200 | 0.0173 | 3.2611 | 0.0284 |
| **0.65** | 17231.0 | 14318.0 | 0.0092 | 2.7360 | 8702.0 | 0.0157 | 24100 | 0.0093 | 4.4607 | 0.0152 |
| **0.60** | 31246.0 | 25823.0 | 0.0043 | 4.1886 | 15668.0 | 0.0073 | 43700 | 0.0043 | 6.8358 | 0.0071 |

*Key insights for `simd8`:*
- In **Mode 1** (two independent 4-bit lanes, $C_{\text{in1}}=0$), `simd8` runs **$1.91\times\text{--}1.99\times$ faster** than Mode 0 across all voltages ($0.60\text{--}1.80\,\text{V}$), extending $100\,\text{MHz}$ combinational capability down to **$0.70\,\text{V}$** even post-layout ($t_{pd}=7.168\,\text{ns}$) whereas Mode 0 hits $13.743\,\text{ns}$ at $0.70\,\text{V}$.
- In `simd8_sch` Mode 0, the worst transition shifts from `07,0A,0->FB,03,1` ($\ge 1.50\,\text{V}$) to `FF,00,1->FF,00,0` ($\le 1.20\,\text{V}$), whereas in `simd8_post` Mode 0, `07,0A,0->FB,03,1` (`s7`) remains the worst path across all voltages due to post-layout parasitic capacitance on `c1b`/`tb3`/`pb3`/`cin1`.

---

## 5. Physical Interpretation & Minimum Reliable $V_{DD}$ vs $|V_{th}|$

From `01_tech/TSMC_180nm.txt`, $V_{TH0,n} = 0.3823\,\text{V}$ and $|V_{TH0,p}| = 0.3939\,\text{V}$. Because our `cla4` and `dff` topologies restrict series stacks to $\le 2$ transistors (plus single-level transmission gates `Xt1`/`Xt3` in `dff`), the circuit tolerates aggressive voltage scaling well below $1.0\,\text{V}$:

1. **Alpha-Power Delay Law ($t_{pd} \propto \frac{C_L V_{DD}}{(V_{DD} - |V_{th}|)^\alpha}$):**  
   Above $0.90\,\text{V}$, overdrive $(V_{DD} - |V_{th}|) \ge 0.51\,\text{V}$ keeps devices firmly in velocity-saturated / strong inversion, so delay scales smoothly ($1.89\times$ at $1.20\,\text{V}$, $2.87\times$ at $1.00\,\text{V}$). Below $2|V_{th}| \approx 0.78\,\text{V}$, overdrive collapses toward zero and delay explodes super-exponentially ($6.03\times$ at $0.80\,\text{V} \to 11.64\times$ at $0.70\,\text{V} \to 18.55\times$ at $0.65\,\text{V} \to 33.58\times$ at $0.60\,\text{V}$ for `cla4_reg_post`).
2. **Why $0.55\,\text{V}$ Fails Within $50\,\text{ns}$:**  
   At $V_{DD} = 0.55\,\text{V}$, overdrive is only $\approx 0.16\,\text{V}$ (`~1.41 |Vth|`). Extrapolating the $0.65\,\text{V} \to 0.60\,\text{V}$ slope ($1.82\times$ per $50\,\text{mV}$) places $T_{\min}$ at $\approx 52\,\text{ns}$ (sch) and $\approx 70\,\text{ns}$ (post), exceeding the $50\,\text{ns}$ ($20\,\text{MHz}$) clock cap and causing setup/rail capture failures (`33/325` errors in `cla4_sch_0p55_cap.log`, `114/325` in `cla4_post_0p55_cap.log`).
3. **Why $\text{EDP}@f_{\max}$ Minimizes at $1.20\,\text{V}$:**  
   Since $P_{\text{avg}}(f_{\max}) \approx C_{\text{eff}} V_{DD}^2 f_{\max} \propto V_{DD}^2 / t_{pd}$, we have $\text{EDP}_{f_{\max}} = P_{\text{avg}}(f_{\max}) \cdot t_{pd}^2 \propto V_{DD}^2 \cdot t_{pd}$. Dropping $V_{DD}$ from $1.80\,\text{V}$ to $1.20\,\text{V}$ cuts $V_{DD}^2$ by $2.25\times$ ($-55.6\%$) while $t_{pd}$ rises only $1.89\times$, lowering $\text{EDP}_{f_{\max}}$ by **$31.8\%$ (sch)** / **$21.2\%$ (post)**. Below $1.20\,\text{V}$, $t_{pd}$ grows faster than $1/V_{DD}^2$, causing $\text{EDP}_{f_{\max}}$ to climb again.

---

## 6. Generated Plots & Artifacts (`work/w3_undervoltage/`)

| Plot / File | Description | Location |
|---|---|---|
| **Delay vs $V_{DD}$** | `tpd(VDD)` & `clk-to-out(VDD)` for `cla4_reg` and `simd8` with $\|V_{th}\|$ & $2\|V_{th}\|$ guides | [`vdd_vs_delay.png`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_delay.png) / [`.svg`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_delay.svg) |
| **Frequency vs $V_{DD}$** | $f_{\max}(V_{DD})$ linear & log scale (`cla4_reg` & `simd8`) | [`vdd_vs_frequency.png`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_frequency.png) / [`.svg`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_frequency.svg) |
| **Power vs $V_{DD}$** | $P_{\text{avg}}$ at $f_{\max}$ and iso-frequency $100\,\text{MHz}$ | [`vdd_vs_power.png`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_power.png) / [`.svg`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_power.svg) |
| **EDP & PDP vs $V_{DD}$** | $\text{EDP}$, $\text{PDP}$, and $E_{\text{cycle}}$ showing $1.20\,\text{V}$ EDP optimum | [`vdd_vs_edp_pdp.png`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_edp_pdp.png) / [`.svg`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/plots/vdd_vs_edp_pdp.svg) |
| **Sweep Data (CSV/JSON)** | All 58 operating points, metrics, and pass/fail status | [`vdd_sweep_data.csv`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/vdd_sweep_data.csv) / [`vdd_sweep_summary.json`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-3-undervoltage-45663e53/work/w3_undervoltage/vdd_sweep_summary.json) |
