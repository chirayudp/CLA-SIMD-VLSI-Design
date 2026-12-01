# Task T1 — SPICE & Logic Optimization Report

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder (`cla4_reg`, `simd8`)  
**Student:** Chirayu D P (`2025102013`), EC2.201 VLSI Design — IIIT Hyderabad  
**Technology & Test Conditions:** TSMC 180 nm CMOS ([TSMC_180nm.txt](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/01_tech/TSMC_180nm.txt) via [common.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/lib/common.sp)), $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$, $\lambda = 0.09\,\mu\text{m}$, $L = 2\lambda = 0.18\,\mu\text{m}$, $50\,\text{ps}$ input rise/fall slew, and $20\lambda/10\lambda$ (`inv wn=10 wp=20`) output loads on every output pin.  
**Automation & Data:** Generated and executed via [run_opt.py](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/run_opt.py), using [lib_xor.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_xor.sp) and [lib_opt.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_opt.sp), with all raw NGSPICE logs and parsed metrics saved in [results.json](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/results.json).

---

## Executive Summary

Every alternative topology and architectural option across all five required comparisons was verified for **Boolean equivalence first** (including negative tests against inverted rails `< 0.18 V` / `> 1.62 V`), then benchmarked under identical $1.8\,\text{V}$, $27^\circ\text{C}$, $50\,\text{ps}$ slew, and $20\lambda/10\lambda$ inverter loading:

1. **XOR Alternatives**: 8T TG XOR (`xor2_tg`) appears fastest standalone (`127.50 ps`, `21.04 uW`) only when ideal voltage sources drive its non-restoring pass path (`21.80 ps` on `(0,0)->(0,1)`). Between restoring static CMOS gates, 12T `2*inv + aoi22` is faster (`133.96 ps` vs `185.30 ps`), **but our CLA chooses 10T `nor2 + aoi21` ([xor2.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/gates/xor2.sp)) because `tb = nor2(a, b)` is already required by `carry4`**, reducing the marginal XOR cost to **6T (`aoi21`)** per bit (saving `24T` across 4 bits).
2. **Carry-Generation Alternatives**: Mirror `maj` ([maj.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/gates/maj.sp)) dominates all alternatives on transistor count (`10T` inverting / `12T` with `inv` vs `16T` decomposed `oai21` and `24T` `nand2`-only), delay (`118.73 ps` for `c1b` / `162.57 ps` for `c1` vs `172.72 ps` and `238.73 ps`), and power (`19.83 uW` / `23.41 uW` vs `26.19 uW` and `29.07 uW`).
3. **Propagate ($P = A \oplus B$) vs Carry-Transfer ($T = A + B$)**: Boolean equivalence $g_i + p_i c_i = g_i + t_i c_i$ passed **15/15** (1-bit) and **2560/2560** across all 512 $(A, B, C_0)$ states (4-bit). Using $T$ instead of $P$ in `pg + carry4` cuts worst-case 4-bit CLA delay by **26.9%** (`483.80 ps` vs `661.40 ps`) at equal power (`328.02 uW` vs `327.98 uW`), because `tb` is ready in **1 `nor2` stage** whereas `pb` requires **3 stages** (`nor2 -> aoi21 -> inv`).
4. **4-Bit Adder Architectures**: All three architectures passed exhaustive 512-vector verification (**2560/2560**). Our 2-bit grouped stack-$\le 2$ `cla4` ([cla.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/lib/cla.sp), `212T` D-17) achieves **$483.90\,\text{ps}$** worst-case delay — **39.4% faster** than `rca4` (`798.50 ps`, `130T`, stack $\le 2$) and **30.8% faster** than the flat expanded `cla4_exp` (`698.81 ps`, `152T`, max stack `5`) — and achieves the **lowest PDP (`139.77 fJ` vs `157.73 fJ` and `177.02 fJ`)**.
5. **SIMD Carry-Gating Alternatives**: Standalone gate results invert under full 8-bit integration (`340/340 PASS` in Mode 0 and Mode 1 for all 3 variants). In `simd8`, TG-mux (`cgate_tg`, `5T`) slows `Cin0 -> S7` down by **$+85.98\,\text{ps}$ (`+10.6%`)** (`894.69 ps` vs `808.71 ps`) due to non-restoring pass-gate loading on `c4`. `nor2(c4b, mode)` (`4T`) saves `11.29 ps` on `Cin0 -> S7` (`797.42 ps`) and `4T` (`428T` vs `432T`), but breaks `cla4` black-box modularity by requiring an internal `c4b` tap; `cgate` (`inv + nand2 + inv`, `8T`) preserves identical `cla4` macro reuse for only a `1.4%` (`11.29 ps`) `Cin0 -> S7` difference.

---

## 1. Comparison 1 — XOR Alternatives

All three XOR topologies were tested across a 9-vector sequence visiting all 4 truth-table states `(0,0)`, `(1,0)`, `(1,1)`, `(0,1)` and exercising all 8 single-input transitions (`4` rising, `4` falling) at $TV = 2000\,\text{ps}$ (`comp1_xor.sp`, [comp1_xor.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp1_xor.log)).

| Topology | Subcircuit / Source | Transistors | Max Stack | Boolean Check (Neg Test) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{avg}}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|
| **Static CMOS (`nor2 + aoi21`)** *(Ours)* | `xor2` ([xor2.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/gates/xor2.sp)) | 10T | 2 | **PASS** 9/9 (9/9) | 172.37 | 185.30 | 120.54 | **185.30** | 31.39 |
| **Transmission-Gate XOR** | `xor2_tg` ([xor2_tg.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/alternatives/xor2_tg.sp)) | 8T | 1 | **PASS** 9/9 (9/9) | 127.50 | 103.74 | 71.13 | **127.50** | 21.04 |
| **Complementary Static CMOS (`2*inv + aoi22`)** | `xor2_12t` ([lib_xor.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_xor.sp)) | 12T | 2 | **PASS** 9/9 (9/9) | 133.96 | 122.30 | 108.05 | **133.96** | 31.90 |

### Per-Arc Breakdown & Design Choice
- **`xor2` (10T)**: Fast when the static input is `1` (`(1,0)->(1,1)` = `54.60 ps`, `(0,1)->(1,1)` = `59.90 ps`, `(1,1)->(1,0)` = `77.60 ps`, `(1,1)->(0,1)` = `93.40 ps`) because the signal bypasses `nor2` and switches directly through `aoi21`; slower when the static input is `0` (`(0,0)->(1,0)` = `172.37 ps`, `(1,0)->(0,0)` = `185.30 ps`) because the path traverses `nor2 -> tb -> aoi21`.
- **`xor2_tg` (8T)**: Exhibits extreme arc asymmetry (`(0,0)->(0,1)` = `21.80 ps`, `(0,1)->(0,0)` = `27.35 ps` when `b` passes directly through the TG from an ideal voltage source, vs `(1,1)->(1,0)` = `127.50 ps` through `Xib + TG`). Because its output is **non-restoring** and couples input impedance directly to `sum` (`aoi22`), it degrades under chained loading and undervoltage.
- **`xor2_12t` (12T)**: Fully restoring with balanced arcs (`73.10–133.96 ps`, `-27.7%` worst-case delay vs `xor2` at `+2T` and `+1.6%` power).
- **Why `pg`/`pg0` uses `nor2 + aoi21`**: In our CLA, `tb = nor2(a, b)` is already generated for `carry4`. Sharing `tb` makes `p = aoi21(a, b, tb)` cost only **6 marginal transistors** (vs `12T` for `xor2_12t`), saving `24T` across the 4 bits of `cla4`.

---

## 2. Comparison 2 — Carry-Generation Alternatives

Evaluated across a 15-vector sequence covering all 8 `(a0, b0, c0)` combinations and every single-input rising/falling switching arc of $C_1 = a_0 b_0 + c_0(a_0 + b_0)$ (`comp2_carry.sp`, [comp2_carry.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp2_carry.log)).

| Topology | Implementation | Transistors | Max Stack | Boolean Check (Neg Test) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) |
|---|---|---:|---:|---|---:|---:|---:|---:|
| **Mirror `maj` (inverting, `c1b`)** *(Used in `carry4`)* | `maj` ([maj.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/02_spice/gates/maj.sp)) | 10T | 2 | **PASS** 15/15 (15/15) | 118.73 | 84.30 | **118.73** | 19.83 |
| **Mirror `maj` + `inv` (`c1`)** *(Ours, non-inv)* | `maj + inv(5/10)` | 12T | 2 | **PASS** 15/15 (15/15) | 139.70 | 162.57 | **162.57** | 23.41 |
| **Decomposed `oai21` Carry (`c1`)** | `nor2 + nand2 + inv + oai21` ([lib_opt.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_opt.sp)) | 16T | 2 | **PASS** 15/15 (15/15) | 172.72 | 163.00 | **172.72** | 26.19 |
| **NAND2-Only Carry (`c1`)** | `6 * nand2` ([lib_opt.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_opt.sp)) | 24T | 2 | **PASS** 15/15 (15/15) | 238.73 | 193.60 | **238.73** | 29.07 |

**Analysis:** Mirror `maj` merges the two-stage `nor2/nand2 + oai21` carry expression into a single 10T self-dual CMOS stage (stack $\le 2$). Even with an output inverter (`12T`), `maj + inv` is faster (`162.57 ps`), smaller (`-25%` T vs `16T`, `-50%` T vs `24T`), and lower power (`23.41 uW`) than both decomposed `oai21` (`172.72 ps`, `26.19 uW`) and `nand2`-only (`238.73 ps`, `29.07 uW`). Inside `carry4`, `c2 = OAI21(tb1, c1b, gb1)` uses `c1b` directly at `118.73 ps` (1× standalone; 3× upsized in `cla.sp`), saving an entire inverter stage on the critical carry chain.

---

## 3. Comparison 3 — Propagate ($P = A \oplus B$) vs Carry-Transfer ($T = A + B$)

### 3a. Single-Bit Equivalence: $g_i + p_i c_i = g_i + t_i c_i$
Verified across all 8 $(a, b, c)$ states and 15 transition vectors (`comp3_pt_1bit.sp`, [comp3_pt_1bit.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp3_pt_1bit.log)):

| 1-Bit Cell | Transistors | Max Stack | Boolean Check (Neg Test) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---:|---:|
| `carry1_t` ($g + t \cdot c$) *(Ours)* | 16T | 2 | **PASS** 15/15 (15/15) | 172.81 | 156.30 | **172.81** | 26.25 |
| `carry1_p` ($g + p \cdot c$) | 24T | 2 | **PASS** 15/15 (15/15) | 307.15 | 321.40 | **321.40** (`+86.0%`) | 39.41 (`+50.1%`) |

### 3b. Full 4-Bit `pg + carry4 + sum` Comparison (`cla4` vs `cla4_p`)
In `cla4_p` (`pg_p` 22T + `carry4_p` 96T), `pb1..pb3` replace `tb1..tb3` inside `carry4` (keeping `2*inv` for `pb` and `1*nor2` for `tb` in `pg_p`). Both passed **exhaustive 512-vector** verification (**2560/2560**, negative test **2560/2560**; [comp3_cla4_t_func.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp3_cla4_t_func.log), [comp3_cla4_p_func.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp3_cla4_p_func.log)).

| 4-Bit CLA Variant | Transistors | Max Stack | 512-Vec Check | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) & Critical Arc | $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---|---:|
| **`cla4` using $T = A+B$** *(Ours)* | 212T | 2 | **PASS** 2560/2560 | 483.80 | 455.80 | **483.80** (`s3`, `7,A,0->B,3,1`) | 328.02 |
| **`cla4_p` using $P = A \oplus B$** | 206T | 2 | **PASS** 2560/2560 | 661.40 | 647.90 | **661.40** (`s3`, `7,A,0->B,3,1`) | 327.98 |

**Analysis:** Because $p_i$ and $t_i$ differ only when $a_i = b_i = 1$ (where $g_i = 1$ overrides carry propagation), replacing $p_i$ with $t_i$ in `carry4` is Boolean-identical. Using $T$ eliminates **two full gate delays** (`aoi21` + `inv`) before `tb1..tb3` enter `carry4`, improving worst-case 4-bit CLA speed by **`177.60 ps` (`26.9%` faster)** with zero power penalty (`328.02` vs `327.98 uW`).

---

## 4. Comparison 4 — 4-Bit Adder Architectures

Each 4-bit adder drives five $20\lambda/10\lambda$ inverter loads (`s0..s3, c4`). Exhaustive **512-vector** Boolean equivalence was verified at $TV = 3000\,\text{ps}$ (`comp4_*_func`), critical-path timing at $1\,\text{ps}$ resolution (`comp4_*_crit`), and $P_{\text{avg}}$ over the identical 20-vector `HAND + 16 RAND` sequence (`19` cycles at $T = 2500\,\text{ps} / 400\,\text{MHz}$, `comp4_*_pwr`).

| Architecture | Subcircuit | Transistors | Max Stack | 512-Vec Check (Neg) | Handout `F,0,0->F,0,1` (`c4` / `s3`) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) & Arc | $P_{\text{avg}}$ ($\mu$W) | PDP (fJ) |
|---|---|---:|---:|---|---|---:|---:|---|---:|---:|
| **4-Bit Ripple-Carry (`rca4`)** | `pg0 + maj + inv + sum` | 130T | 2 | **PASS** 2560/2560 (2560) | 663.63 / 605.67 ps | 745.80 | 798.50 | **798.50** (`c4`, `F,1,0->F,0,0`) | 197.54 | 157.73 |
| **Expanded Flat CLA (`cla4_exp`)** | Direct OAI stack 2..5 | 152T | **5** | **PASS** 2560/2560 (2560) | 698.81 / 660.48 ps | 698.81 | 660.48 | **698.81** (`c4`, `F,0,0->F,0,1`) | 253.31 | 177.02 |
| **2-Bit Grouped CLA (`cla4`)** *(Ours)* | `02_spice/lib/cla.sp` (D-17) | 212T *(150T 1×)* | **2** | **PASS** 2560/2560 (2560) | **287.61 / 321.97 ps** | 483.90 | 456.20 | **483.90** (`s3`, `7,A,0->B,3,1`) | 288.85 | **139.77** |

**Analysis:**
- `rca4` has the fewest transistors (`130T`) and lowest power (`197.54 uW`), but its 4-stage ripple chain (`4*maj + 4*inv`) hits `798.50 ps` (`+65.0%` slower than `cla4`).
- `cla4_exp` reduces carry logic to one flat OAI stage per carry bit (`152T`), **but its stack-3 (`c2`), stack-4 (`c3`), and stack-5 (`c4`) series chains (`oai_d5`) degrade severely** in 180 nm CMOS (`c4` takes `698.81 ps` on `F,0,0->F,0,1` vs `287.61 ps` in `cla4`), yielding the **worst PDP (`177.02 fJ`)** and making deep sub-nominal $V_{DD}$ scaling unviable.
- Our 2-bit grouped `cla4` enforces **max stack $\le 2$**, delivering the fastest delay (**`483.90 ps`**, `-39.4%` vs `rca4`, `-30.8%` vs `cla4_exp`) and the **best PDP (`139.77 fJ`, `-11.4%` vs `rca4`, `-21.0%` vs `cla4_exp`)**.

---

## 5. Comparison 5 — SIMD Carry-Gating Alternatives

### 5a. Standalone Gate Level (`comp5_gate.sp`)
Verified over all 4 `(c4, mode)` states and all switching transitions driving $20\lambda/10\lambda$ load (`TV = 2000 ps`, [comp5_gate.log](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/comp5_gate.log)):

| Gate Alternative | Transistors | Max Stack | Boolean Check (Neg) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---:|---:|
| `cgate` (`inv + nand2 + inv`) *(Ours)* | 8T | 2 | **PASS** 9/9 (9/9) | 131.20 | 139.24 | **139.24** | 17.29 |
| `cgate_nor2` (`nor2(c4b, mode)`) | 4T | 2 | **PASS** 9/9 (9/9) | 78.98 | 71.30 | **78.98** | 9.60 |
| `cgate_tg` (`inv + tg + MN_pd`) | 5T | 1 | **PASS** 9/9 (9/9) | 38.70 | 34.14 | **38.70** | 4.62 |

### 5b. Full 8-Bit `simd8` System-Level Integration (`comp5_simd8_*`)
Integrated between low `cla4` and high `cla4` with $20\lambda/10\lambda$ loads on all 10 outputs (`s0..s7, c4, c8`). Each variant passed **340/340 (neg 340/340)** functional checks in both `mode=0` and `mode=1`, plus `Pavg` over the 11 seed-7 vectors (`10` cycles at $T = 2000\,\text{ps}$):

| Full 8-Bit SIMD Variant | Total T | Mode 0 (`Cin0->S7`, `FF,00,0->FF,00,1`) | Mode 0 Worst $t_{pd}$ (ps) & Arc | Mode 0 $P_{\text{avg}}$ ($\mu$W) | Mode 1 Worst $t_{pd}$ (ps) | Mode 1 $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---:|
| **`simd8` (`cgate` 8T)** *(Ours)* | 432T | **808.71 ps** | **929.10** (`s7`, `07,0A,0->FB,03,1`) | 766.11 | 486.70 | 666.60 |
| **`simd8_nor2` (`nor2(c4b,mode)` 4T)** | 428T | **797.42 ps** (`-11.29 ps`) | **898.44** (`s7`, `FF,00,1->FF,00,0`) | 762.77 | 486.70 | 667.08 |
| **`simd8_tg` (`cgate_tg` 5T)** | 429T | **894.69 ps** (`+85.98 ps`) | **945.45** (`s7`, `FF,00,1->FF,00,0`) | 765.82 | 486.70 | 666.90 |

**Analysis:**
- **Why `cgate_tg` fails in full `simd8`**: Standalone `cgate_tg` measures `38.70 ps` only because an ideal voltage source drives its transmission gate. Inside `simd8`, `c4` is driven by `carry4`'s weak `5/10` inverter (`Xi4`) and must charge both the `c4` output load and the high-nibble `cin1` input (`3*maj + inv`) through the series TG resistance, degrading `Cin0 -> S7` by **`+85.98 ps` (`+10.6%`)** to `894.69 ps`!
- **`nor2(c4b, mode)` vs `cgate` trade-off**: Using `c4b` directly via `nor2(c4b, mode)` trims `11.29 ps` (`-1.4%`) on `Cin0 -> S7`, `30.66 ps` (`-3.3%`) on Mode 0 worst-case delay, and `4T` (`-0.9%` area), **at the expense of modifying `cla4` to expose internal `c4b`**. Retaining `cgate` (`8T`, `inv + nand2 + inv`) keeps `cla4` an unmodified, buffered macro block in both schematic and Magic layout (`Xlo` and `Xhi` identical), with fully restored rail-to-rail `cin1` drive (`10/20` output inverter).

---

## 6. Deliverables & Verification Artifacts

- Subcircuit libraries: [lib_xor.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_xor.sp), [lib_opt.sp](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/lib_opt.sp)
- Benchmark runner & generated decks: [run_opt.py](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/work/w1_logic_opt/run_opt.py), `work/w1_logic_opt/decks/*.sp`
- NGSPICE logs & structured JSON: [results.json](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-1-spice-opt-3db87f93/logs/w1/results.json) and `logs/w1/*.log`
