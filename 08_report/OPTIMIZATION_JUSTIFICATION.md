# Logic Alternatives & Optimization Justification

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS (`VDD = 1.8 V`, $27^\circ\text{C}$)  
**Student:** Chirayu D P (`2025102013`), EC2.201 VLSI Design, IIIT Hyderabad  
**Verified Data Sources:** `logs/spice/`, `logs/m4/`, [`work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md), and [`work/w4_magic/PHYSICAL_DESIGN_REPORT.md`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-6-report-4e07d47e/work/w4_magic/PHYSICAL_DESIGN_REPORT.md).

---

## 1. Design Constraints & Optimization Objectives

1. **Technology & Grid (`01_tech/TSMC_180nm.txt`, `02_spice/lib/common.sp`):** TSMC 180 nm BSIM3v3.2 (`LEVEL=8`, $V_{DD}=1.8\,\text{V}$, $T=27^\circ\text{C}$, $L_n=L_p=2\lambda=0.18\,\mu\text{m}$, $\lambda=0.09\,\mu\text{m}$). Mobility ratio $\mu_n/\mu_p \approx 280.63/115.69 \approx 2.43$ sets the $W_p/W_n = 2:1$ inverter ratio ($20\lambda/10\lambda$ standard load).
2. **Series Stack Height $\le 2$:** No gate may have $>2$ series MOSFETs in either pull-up or pull-down network, avoiding quadratic Elmore delay growth ($R_{\text{stack}} \propto N$), elevated body-effect $V_{th}$ degradation, and excessive transistor widening.
3. **Standard-Cell Pitch Compatibility (`03_magic/cells/`):** All 10 leaf cells share a $79\lambda$ ($7.11\,\mu\text{m}$) vertical pitch. Rather than creating custom non-standard layout widths for critical-path gates, **Design Decision D-17** boosts critical-path drive strength via parallel instantiation of unit cells (expanding `cla4` from 150T base to 212T, `dff` from 20T to 30T, `cla4_reg` from 430T to 632T).
4. **Benchmark Conditions (T1 Suite):** Identical $1.8\,\text{V}$, $27^\circ\text{C}$, $50\,\text{ps}$ input rise/fall slew, and $20\lambda/10\lambda$ (`inv wn=10 wp=20`) output loads on every output pin; every alternative passed Boolean equivalence + negative-rail verification before timing/power comparison.

---

## 2. Comparison 1 — XOR & Sum Topology Alternatives

Evaluated across a 9-vector sequence visiting all 4 `(a, b)` states and all 8 single-input switching arcs (`4` rising, `4` falling) at $TV=2000\,\text{ps}$ (`comp1_xor.log`), alongside `sum.sp` (`aoi22` in `tb_complex_gates.log`):

| Topology | Implementation | Transistors | Max Stack | Boolean Check (Neg) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{avg}}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) | Verdict |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|---|
| **Static `xor2` (`02_spice/gates/xor2.sp`)** *(Selected in `pg`)* | `nor2(a,b)->tb` + `aoi21(a,b,tb)->p` | 10T *(6T marginal in `pg`)* | 2 | **PASS** 9/9 (9/9) | 172.37 | 185.30 | 120.54 | **185.30** | 31.39 | **Selected**: reuses `tb` already needed by `carry4`, saving `24T` across 4 bits |
| **Transmission-Gate `xor2_tg` (`02_spice/alternatives/xor2_tg.sp`)** | 2× `inv(5/10)` + 2× `tg(10/20)` | 8T | 1 | **PASS** 9/9 (9/9) | 127.50 | 103.74 | 71.13 | **127.50** | 21.04 | Rejected: non-restoring pass path (`21.80 ps` ideal-source arc vs `127.50 ps` `Xib+TG`) degrades under chained loading & low $V_{DD}$ |
| **Complementary Static `xor2_12t` (`lib_xor.sp`)** | 2× `inv(5/10)` + `aoi22` | 12T | 2 | **PASS** 9/9 (9/9) | 133.96 | 122.30 | 108.05 | **133.96** | 31.90 | `-27.7%` faster than standalone `xor2`, but costs `12T` per bit vs `6T` marginal in `pg` |
| **Static `aoi22` Sum (`02_spice/cla/sum.sp`)** *(Selected for `sum`)* | `aoi22(pb, cb, p, c)->s` (single stage) | 8T | 2 | **PASS** | — | — | `108.35` (`tb_complex_gates.log`) | — | — | **Selected for `s0..s3`**: 1-stage dual-rail XOR using existing `(p, pb)` and `(c, cb)` |

**Key Engineering Justification:**
- Although `xor2_tg` (8T) looks fastest standalone (`127.50 ps` worst arc, `21.04 uW`) when driven by ideal voltage sources, it is non-restoring and exposes input drive impedance directly to downstream `sum` gates.
- Between restoring static gates, `xor2_12t` (`133.96 ps`) beats standalone `xor2` (`185.30 ps`), **but inside `pg`, `tb_i = nor2(a_i, b_i)` is already computed for `carry4`**. Reusing `tb_i` reduces `p_i = aoi21(a_i, b_i, tb_i)` to just **6 marginal transistors** (vs `12T` for `xor2_12t`), saving `24T` across 4 bits while maintaining full static rail-to-rail restoration.
- At the `sum` stage, both `(p_i, pb_i)` and `(c_i, cb_i)` are already generated, so a single 8T `aoi22` gate computes $s_i = \overline{\overline{p_i}\,\overline{c_i} + p_i c_i} = p_i \oplus c_i$ in **one inverting stage** with stack $= 2$.

---

## 3. Comparison 2 — Carry-Generation Cell Alternatives

Evaluated across a 15-vector sequence covering all 8 `(a0, b0, c0)` combinations and every single-input rising/falling switching arc of $C_1 = a_0 b_0 + c_0(a_0 + b_0)$ (`comp2_carry.log`):

| Carry Cell Option | Implementation | Transistors | Max Stack | Boolean Check (Neg) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) | Selection Decision |
|---|---|---:|---:|---|---:|---:|---:|---:|---|
| **Mirror `maj` (inverting, `c1b`)** *(Used directly in `carry4`)* | `maj` (`02_spice/gates/maj.sp`) | 10T | 2 | **PASS** 15/15 (15/15) | 118.73 | 84.30 | **118.73** | 19.83 | **Selected for Bit 0 (`c1b`)**: `c2 = OAI21(tb1, c1b, gb1)` taps `c1b` directly without an inverter |
| **Mirror `maj` + `inv` (`c1`)** *(Selected non-inv)* | `maj + inv(5/10)` | 12T | 2 | **PASS** 15/15 (15/15) | 139.70 | 162.57 | **162.57** | 23.41 | **Selected (`c1`)**: fastest, smallest (`-25%` vs 16T, `-50%` vs 24T), lowest power |
| **Decomposed `oai21` Carry (`c1`)** | `nor2 + nand2 + inv + oai21` | 16T | 2 | **PASS** 15/15 (15/15) | 172.72 | 163.00 | **172.72** | 26.19 | Rejected: `+33%` transistors, `+6.2%` slower, `+11.9%` power vs `maj+inv` |
| **NAND2-Only Carry (`c1`)** | `6 * nand2` | 24T | 2 | **PASS** 15/15 (15/15) | 238.73 | 193.60 | **238.73** | 29.07 | Rejected: `2×` transistor count, `+46.8%` slower, `+24.2%` power |

**Polarity Alternation (`maj` -> `oai21` -> `aoi21` -> `inv`):**
Static CMOS gates are naturally inverting. By pairing active-low `(gb, tb)` from `pg` with `oai21` (producing active-high `c2, g21, g32`), then feeding active-high `(t21, c1, g21)` and `(t32, c2, g32)` into `aoi21` (producing active-low `c3b, c4b`), the carry network avoids redundant double-inversions while strictly maintaining stack $\le 2$.

---

## 4. Comparison 3 — Propagate ($P = A \oplus B$) vs Transfer ($T = A + B$)

Mathematically, $g_i + p_i c_i = a_i b_i + (a_i \oplus b_i) c_i = a_i b_i + (a_i + b_i) c_i = g_i + t_i c_i$ because $g_i \subseteq t_i$.

### 4.1 Single-Bit Comparison (`comp3_pt_1bit.log`, 15/15 PASS)

| 1-Bit Cell | Transistors | Max Stack | Boolean Check (Neg) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) | $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---:|---:|
| **`carry1_t` ($g + t \cdot c$)** *(Ours)* | 16T | 2 | **PASS** 15/15 (15/15) | 172.81 | 156.30 | **172.81** | 26.25 |
| **`carry1_p` ($g + p \cdot c$)** | 24T | 2 | **PASS** 15/15 (15/15) | 307.15 | 321.40 | **321.40** (`+86.0%`) | 39.41 (`+50.1%`) |

### 4.2 Full 4-Bit `cla4` ($T$) vs `cla4_p` ($P$) (`comp3_cla4_{t,p}_func.log`, Exhaustive 512 Vectors)

| 4-Bit CLA Variant | Transistors | Max Stack | 512-Vec Check (Neg) | $t_{pLH,\max}$ (ps) | $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) & Critical Arc | $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---|---:|---:|---|---:|
| **`cla4` using $T = A+B$** *(Ours)* | 212T | 2 | **PASS** 2560/2560 (2560) | 483.80 | 455.80 | **483.80** (`s3`, `7,A,0->B,3,1`) | 328.02 |
| **`cla4_p` using $P = A \oplus B$** | 206T | 2 | **PASS** 2560/2560 (2560) | 661.40 | 647.90 | **661.40** (`s3`, `7,A,0->B,3,1`) | 327.98 |

**Impact:** Replacing $P$ with $T$ in `carry4` cuts **two full gate stages** (`aoi21` + `inv`) before `tb1..tb3` enter `carry4`, improving worst-case 4-bit CLA speed by **`177.60 ps` (`26.9%` faster)** at identical power (`328.02` vs `327.98 uW`).

---

## 5. Comparison 4 — 4-Bit Adder Architecture (`rca4` vs `cla4_exp` vs `cla4`)

Each 4-bit adder drives five $20\lambda/10\lambda$ inverter loads (`s0..s3, c4`). Exhaustive **512-vector** Boolean equivalence was verified (`TV=3000 ps`), critical-path delay measured at `1 ps` resolution, and $P_{\text{avg}}$ measured over 19 cycles (`HAND + 16 RAND` at $T=2500\,\text{ps} / 400\,\text{MHz}$):

| Architecture | Implementation | Transistors | Max Stack | 512-Vec Check (Neg) | Handout `F,0,0->F,0,1` (`c4` / `s3`) | $t_{pLH,\max}$ / $t_{pHL,\max}$ (ps) | $t_{pd,\text{worst}}$ (ps) & Arc | $P_{\text{avg}}$ ($\mu$W) | PDP (fJ) |
|---|---|---:|---:|---|---|---:|---|---:|---:|
| **4-Bit Ripple-Carry (`rca4`)** | `pg0 + maj + inv + sum` | 130T | 2 | **PASS** 2560/2560 (2560) | 663.63 / 605.67 ps | 745.80 / 798.50 | **798.50** (`c4`, `F,1,0->F,0,0`) | 197.54 | 157.73 |
| **Expanded Flat CLA (`cla4_exp`)** | Direct OAI stack 2..5 | 152T | **5** | **PASS** 2560/2560 (2560) | 698.81 / 660.48 ps | 698.81 / 660.48 | **698.81** (`c4`, `F,0,0->F,0,1`) | 253.31 | 177.02 |
| **2-Bit Grouped CLA (`cla4`)** *(Ours)* | `02_spice/lib/cla.sp` (D-17) | **212T** *(150T 1×)* | **2** | **PASS** 2560/2560 (2560) | **287.61 / 321.97 ps** | 483.90 / 456.20 | **483.90** (`s3`, `7,A,0->B,3,1`) | 288.85 | **139.77** |

**Key Takeaways:**
- **`rca4`** has the smallest area (`130T`) and power (`197.54 uW`), but its 4-stage ripple carry is `+65.0%` slower (`798.50 ps` vs `483.90 ps`).
- **`cla4_exp`** violates the stack $\le 2$ constraint with stack-3 (`c2`), stack-4 (`c3`), and stack-5 (`c4`) series MOSFET chains (`oai_d5`), collapsing drive strength (`c4 = 698.81 ps` vs `287.61 ps` in `cla4`) and producing the **worst PDP (`177.02 fJ`)**.
- **2-Bit Grouped `cla4`** strictly enforces **max stack $\le 2$**, achieves **`483.90 ps`** (`39.4%` faster than `rca4`, `30.8%` faster than `cla4_exp`), and delivers the **lowest PDP (`139.77 fJ`, `-11.4%` vs `rca4`, `-21.0%` vs `cla4_exp`)**.

---

## 6. D-17 Critical-Path Sizing Tradeoff (Base vs Parallel Unit Copies)

In **Design Decision D-17**, parallel unit-cell instances boost critical-path drive strength while keeping every `.mag` leaf cell unmodified at $79\lambda$ pitch:

| Subcircuit | Base Count | D-17 Count | Parallel Copies Added | Engineering Purpose |
|---|---:|---:|---|---|
| `dff` | 20T | 30T | `Xck1`×3, `Xi1`×2, `Xt3`×2, `Xi3`×2 | Reduces clock-buffer rise/fall slew, internal latch delay, and output drive `tcq` |
| `pg` | 16T | 24T | `Xg`×2, `Xt`×2 | Drives multi-gate fanout (`gb_i, tb_i` into `carry4` and `Xp`) |
| `carry4` | 58T | 96T | `Xm`×3, `Xi1`×2, `Xo2`×2, `Xa3`×2, `Xi3`×3 | Cuts critical carry chain delay (`c1b, c1, c2, c3b, c3`) into `sum` and lookahead gates |
| `cla4` / `cla4_reg` | 150T / 430T | 212T / 632T | Sum of above (`+41.3%` / `+47.0%` T) | Achieves `751 ps` sch (`1331.6 MHz`) and `983 ps` post-layout (`1017.3 MHz`) |

---

## 7. Comparison 5 — SIMD Carry-Gating Cell Alternatives (`cgate`)

### 7.1 Standalone Gate Level (`comp5_gate.log`) vs Integrated 8-Bit `simd8` (`comp5_simd8_*`, `340/340` PASS)

| Carry-Gate Variant | Gate T / Stack | Gate $t_{pd,\text{worst}}$ (ps) | Gate $P_{\text{avg}}$ ($\mu$W) | `simd8` Total T | `simd8` Mode 0 `Cin0->S7` (ps) | `simd8` Mode 0 Worst $t_{pd}$ (ps) | Mode 0 / Mode 1 $P_{\text{avg}}$ ($\mu$W) |
|---|---:|---:|---:|---:|---:|---:|---|
| **`cgate` (`inv+nand2+inv`)** *(Ours)* | 8T / 2 | 139.24 | 17.29 | **432T** | **808.71** | **929.10** (`s7`) | `766.11` / `666.60` |
| **`cgate_nor2` (`nor2(c4b, mode)`)** | 4T / 2 | 78.98 | 9.60 | 428T | 797.42 (`-11.29 ps`) | 898.44 (`s7`) | `762.77` / `667.08` |
| **`cgate_tg` (`inv + tg + MN_pd`)** | 5T / 1 | 38.70 | 4.62 | 429T | **894.69** (`+85.98 ps`) | 945.45 (`s7`) | `765.82` / `666.90` |

### 7.2 Post-Layout Fresh PEX Impact (`simd8_pex` vs `cla8_pex`, `logs/m4/`)

- **Delay Penalty (`Cin0 -> S7`, `A=FF, B=00, Cin0: 0->1`):** `cla8` = $1002.6\,\text{ps}$ vs `simd8` Mode 0 = $1029.0\,\text{ps}$ (**$+26.3\,\text{ps} / +2.6\%$**).
- **Power @ $T=1400\,\text{ps}$:** `cla8` = $1.352\,\text{mW}$, `simd8` Mode 0 = $1.369\,\text{mW}$ (**$+1.3\%$**), `simd8` Mode 1 = $1.186\,\text{mW}$ (**$-12.3\%$**).
- **Why `cgate` (8T) is selected over `cgate_tg` and `cgate_nor2`:**
  1. Standalone `cgate_tg` (`38.70 ps`) is misleading because an ideal voltage source drives its TG; in `simd8`, `c4` is driven by `carry4`'s `5/10` inverter (`Xi4`) through the series TG resistance into `CLA1`, **degrading `Cin0 -> S7` by $+85.98\,\text{ps}$ ($+10.6\%$)**!
  2. `cgate_nor2` saves `11.29 ps` (`-1.4%`) and `4T` (`428T` vs `432T`), **but breaks `cla4` black-box modularity** by requiring an internal `c4b` tap inside `carry4`.
  3. Static `cgate` (`8T`) preserves identical unmodified `cla4` macro reuse (`Xlo` and `Xhi`) with fully buffered rail-to-rail `10/20` drive into `CLA1` (and T4 physical audit shows ~`2.3 fF` of `simd8`'s post-layout `cin1` cap can be eliminated simply by moving `cin1` `M3` off the `M1` $V_{DD}$ rail!).
