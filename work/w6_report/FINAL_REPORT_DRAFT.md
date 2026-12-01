---
title: "EC2.201 VLSI Design Course Project: High-Performance Registered 4-Bit CLA & Reconfigurable 8-Bit SIMD Adder in 180 nm CMOS"
subtitle: "Schematic Design, Logic Optimization, Critical-Path Audit, Undervoltage Scaling, Magic/Netgen Verification & Spartan-7 FPGA Flow"
author: "Chirayu D P (Roll No: 2025102013)"
date: "Monsoon 2026 — IIIT Hyderabad (Instructor: Prof. Abhishek Srivastava, CVEST)"
geometry: margin=0.8in
fontsize: 10pt
colorlinks: true
---

# EC2.201 VLSI Design Course Project Report

**Student:** Chirayu D P  
**Roll Number:** `2025102013`  
**Course:** EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Instructor:** Prof. Abhishek Srivastava (CVEST)  
**Target Submission PDF:** `Chirayu D P 2025102013.pdf`  
**Technology:** TSMC 180 nm CMOS (`01_tech/TSMC_180nm.txt`, BSIM3v3.2 `LEVEL=8`), Magic `SCN6M_DEEP.09.tech27` ($\lambda = 0.09\,\mu\text{m}$, $L_n = L_p = 2\lambda = 0.18\,\mu\text{m}$, nominal $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$)

> **Data Integrity & Provenance Notice:** Every simulation, DRC, LVS, synthesis, implementation, and bitstream result in this report was directly executed and logged locally (`logs/`, `03_magic/results/`, `06_fpga/vivado_out/`, and `work/w1..w5`). Post-layout results use PEX netlists (`04_postlayout/*_pex.sp`) freshly regenerated from local Magic extraction (`03_magic/extracted/*.spice`, `ext2spice cthresh 0.01`). Pre-existing third-party/reference images and slide decks were quarantined (`archive/quarantined_images/`, `PROVENANCE_AUDIT.md`). Manual GUI captures (NGSPICE `curplottitle` plots, GTKWave, Magic GUI) and physical FPGA lab hardware captures remain clearly marked `[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: ...]`.

---

## Executive Summary

| Design / Flow Stage | Verified Key Metrics | Verification Status |
|---|---|---|
| **Part I: `cla4` Core (212T)** | Static CMOS, max stack $\le 2$, 2-level group CLA (`G21/T21`, `G32/T32`), `pg0`+3×`pg`+`carry4`+4×`sum`; **39.4% faster** than `rca4` and **30.8% faster** than flat stack-5 `cla4_exp` | **VERIFIED** (`ngspice-42`, 512/512) |
| **Part I: `cla4_reg` (632T)** | Sch: $T_{\min}=751\,\text{ps}$ ($1331.56\,\text{MHz}$), $t_{pd,\max}=555.2\,\text{ps}$, $P_{\text{avg}}=5.802\,\text{mW}$ ($\text{PDP}=3.221\,\text{pJ}$); Post: $T_{\min}=983\,\text{ps}$ ($1017.29\,\text{MHz}$), $t_{pd,\max}=734.3\,\text{ps}$, $P_{\text{avg}}=6.130\,\text{mW}$ ($\text{PDP}=4.502\,\text{pJ}$) | **VERIFIED** (`logs/m2`, `logs/m4`, T2) |
| **Part II: `simd8` (432T) vs `cla8` (424T)** | Post-layout `Cin0->S7`: `cla8` $1002.6\,\text{ps}$ vs `simd8 m0` $1029.0\,\text{ps}$ (**$+26.3\,\text{ps} / +2.6\%$**); Power @$1400\,\text{ps}$: `m0` $+1.3\%$, `m1` **$-12.3\%$**; Worst-case EDP `m1` **$-74.4\%$** | **VERIFIED** (`logs/m4`, 890/890) |
| **Undervoltage Scaling ($1.8\,\text{V} \to 0.5\,\text{V}$)** | $V_{DD,\min} = 0.60\,\text{V}$ ($\approx 1.55\,|V_{th}|$, 325/325 `cla4_reg` & 420/420 `simd8` pass; $0.55\,\text{V}$ fails $50\,\text{ns}$ cap); Minimum EDP at **$1.20\,\text{V}$** (`-31.8%` sch / `-21.2%` post) | **VERIFIED** (T3, 58 operating pts) |
| **Physical Design (`03_magic/`)** | `Magic 8.3.105` DRC: **0 errors (20/20)**; `Netgen 1.5.324` LVS: **20/20 MATCH uniquely**; $79\lambda$ ($7.11\,\mu\text{m}$) cell pitch; `cla4_reg` = $19{,}031.50\,\mu\text{m}^2$, `simd8` = $9{,}674.38\,\mu\text{m}^2$ | **VERIFIED** (`03_magic/results/`, T4) |
| **Part III: Verilog & Vivado (`xc7s50csga324-1`)** | `iverilog 12.0`: 512/512 (`cla4`) & 262,144/262,144 (`simd8`); `Vivado 2025.2`: Impl MET (`cla4_top`: 4 Slice LUTs / 6 LUT prims, 14 FF, `428.1 MHz`; `simd8_top`: 14 Slice LUTs / 19 LUT prims, 28 FF, `218.3 MHz`); compressed `.bit` files generated (`0` DRC) | **RTL, IMPL & `.bit` VERIFIED**; Physical Board/Scope/LA **BLOCKED** |

---

## 1. Part I: Registered 4-Bit Carry Look-Ahead Adder (`cla4_reg`)

### 1.1 Proposed Architecture (Part I.1)

Per Handout Fig. 1(i)–(iii), `cla4_reg` implements a synchronous register-to-register 4-bit adder pipeline:
- **Input Registers (9× `dff`, 270T):** Positive-edge master-slave transmission-gate D flip-flops (`Xfa0..3`, `Xfb0..3`, `Xfc0`) register `a[3:0]`, `b[3:0]`, and `c0` into `ar[3:0]`, `br[3:0]`, and `cr`.
- **Combinational Core (`cla4`, 212T):**
  1. **P/G Stage (`pg0` 12T + 3× `pg` 24T = 84T):** Computes active-low transfer $tb_i = \overline{a_i + b_i}$ (`nor2`), active-low generate $gb_i = \overline{a_i b_i}$ (`nand2`, bits 1..3 only), propagate $p_i = \overline{a_i b_i + tb_i} = a_i \oplus b_i$ (`aoi21`), and $\overline{p_i}$ (`inv`). Bit 0 omits $gb_0$ because `carry4` evaluates `c1b` directly via `maj(a0, b0, c0)`.
  2. **Two-Level Carry Look-Ahead (`carry4`, 96T):** Strictly limits series transistor stack height to **$\le 2$** via 2-bit group factoring ($G_{21}, T_{21}$ and $G_{32}, T_{32}$) using `maj`, `oai21`, `nor2`, `aoi21`, and `inv`.
  3. **Sum Stage (4× `sum`, 32T):** Single-stage `aoi22(pb_i, cb_i, p_i, c_i, s_i)` computes $s_i = p_i \oplus c_i$ in 8T per bit.
- **Output Registers & Standard Loads (5× `dff`, 150T + 5× `inv 20λ/10λ`):** Registers `s[3:0]` and `c4` into `qs[3:0]` and `qc4`, each driving a $W_p/W_n = 20\lambda/10\lambda$ ($L=2\lambda$) inverter load.
- **Total Transistor Count:** $14 \times 30 + 212 = 632\,\text{T}$ (430T base before D-17 parallel unit-cell sizing).

*(Complete Mermaid gate-level schematic and ASCII structural netlist map are provided in `cla4_gate_diagram.md`.)*

### 1.2 Topology, Sizing & Logic Optimization Justification (Part I.2)

- **Technology Parameters (`TSMC_180nm.txt`):** BSIM3v3.2 `LEVEL=8`, $T_{\text{ox}} = 4.1\,\text{nm}$, $V_{TH0,n} = 0.3823\,\text{V}$, $V_{TH0,p} = -0.3939\,\text{V}$, $\mu_n = 280.63\,\text{cm}^2/(\text{V}\cdot\text{s})$, $\mu_p = 115.69\,\text{cm}^2/(\text{V}\cdot\text{s})$ ($\mu_n/\mu_p \approx 2.43 \Rightarrow W_p/W_n = 2:1$).
- **Diffusion Geometry Convention:** $L_n = L_p = 2\lambda = 0.18\,\mu\text{m}$; $\text{AS}=\text{AD}=5W\lambda$, $\text{PS}=\text{PD}=10\lambda+2W$.

| Cell | Function | Stack | Base / D-17 T | Sizing ($\lambda$) & D-17 Parallel Copies |
|---|---|---:|---:|---|
| `inv` | $y = \overline{a}$ | 1 | 2T / 2T | `5/10` inside logic; `10/20` for DFF & standard loads |
| `tg` | Pass gate | 1 | 2T / 2T | `10/20` forward path; `5/10` feedback keeper |
| `nand2` | $y = \overline{ab}$ | 2 (N) | 4T / 4T | Parallel PMOS `10`, series NMOS `10` (`b` at output) |
| `nor2` | $y = \overline{a+b}$ | 2 (P) | 4T / 4T | Series PMOS `20` (`b` at output), parallel NMOS `5` |
| `aoi21` | $y = \overline{ab+c}$ | 2 | 6T / 6T | PMOS `20`; NMOS `10` (series `a,b`), `5` (`c`) |
| `oai21` | $y = \overline{(a+b)c}$ | 2 | 6T / 6T | PMOS `20` (series `a,b`), `10` (`c`); NMOS `10` |
| `aoi22` | $y = \overline{ab+cd}$ | 2 | 8T / 8T | PMOS `20`; NMOS `10` (`b,d` at output) |
| `maj` | $y = \overline{ab+c(a+b)}$ | 2 | 10T / 10T | Self-dual mirror carry; PMOS `20`, NMOS `10` |
| `cgate` | $C_{\text{in1}}=C_4\cdot\overline{\text{mode}}$ | 2 | 8T / 8T | `inv(5/10)` + `nand2` + `inv(10/20)` |
| `dff` | Pos-edge MS TG DFF | 1 | 20T / 30T | D-17: `Xck1`×3, `Xi1`×2, `Xt3`×2, `Xi3`×2 |
| `pg0` / `pg` | Bit PG slices | 2 | 12T / 12T; 16T / 24T | D-17 in `pg`: `Xg`×2, `Xt`×2 |
| `carry4` | 2-level CLA carry | 2 | 58T / 96T | D-17: `Xm`×3, `Xi1`×2, `Xo2`×2, `Xa3`×2, `Xi3`×3 |
| `sum` | $s_i = p_i \oplus c_i$ | 2 | 8T / 8T | Single `aoi22(pb, cb, p, c)` |

#### Verified Topological & Architectural Tradeoffs (Task T1, $1.8\,\text{V}$, $27^\circ\text{C}$, $50\,\text{ps}$ slew, $20\lambda/10\lambda$ loads)

Every candidate passed Boolean equivalence + negative-rail checks (`9/9`, `15/15`, or `2560/2560` across all 512 4-bit vectors) prior to performance comparison (`work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md`):

1. **XOR Alternatives (`comp1_xor`):**
   - `xor2` (`nor2 + aoi21`, 10T, stack 2): $t_{pd,\text{worst}}=185.30\,\text{ps}$, $P_{\text{avg}}=31.39\,\mu\text{W}$.
   - `xor2_tg` (8T TG, stack 1): $t_{pd,\text{worst}}=127.50\,\text{ps}$, $P_{\text{avg}}=21.04\,\mu\text{W}$ (non-restoring; `21.80 ps` only when ideal source drives pass path).
   - `xor2_12t` (`2*inv + aoi22`, 12T, stack 2): $t_{pd,\text{worst}}=133.96\,\text{ps}$, $P_{\text{avg}}=31.90\,\mu\text{W}$.
   - **Selection:** Inside `pg`, `tb = nor2(a, b)` is already computed for `carry4`; sharing `tb` makes `p = aoi21(a, b, tb)` cost **6 marginal transistors** (saving `24T` over 4 bits) with full static restoration, while `sum` uses a single 8T `aoi22`.
2. **Carry-Generation Alternatives (`comp2_carry`, 15/15 PASS):**
   - Mirror `maj` (`10T`, `c1b`): $t_{pd,\text{worst}} = 118.73\,\text{ps}$, $P_{\text{avg}} = 19.83\,\mu\text{W}$.
   - Mirror `maj + inv` (`12T`, `c1`): $t_{pd,\text{worst}} = 162.57\,\text{ps}$, $P_{\text{avg}} = 23.41\,\mu\text{W}$.
   - Decomposed `oai21` (`16T`, `c1`): $t_{pd,\text{worst}} = 172.72\,\text{ps}$, $P_{\text{avg}} = 26.19\,\mu\text{W}$.
   - `nand2`-only (`24T`, `c1`): $t_{pd,\text{worst}} = 238.73\,\text{ps}$, $P_{\text{avg}} = 29.07\,\mu\text{W}$.
   - **Selection:** Mirror `maj` dominates on area, speed, and power, and `carry4` taps `c1b` directly in `c2 = oai21(tb1, c1b, gb1)`.
3. **Propagate ($P = A \oplus B$) vs Transfer ($T = A + B$) (`comp3`):**
   - On 1-bit carry (`15/15` PASS): `carry1_t` (16T) achieves $172.81\,\text{ps}$ / $26.25\,\mu\text{W}$ vs `carry1_p` (24T) $321.40\,\text{ps}$ ($+86.0\%$) / $39.41\,\mu\text{W}$ ($+50.1\%$).
   - On full 4-bit `cla4` (`2560/2560` PASS): Transfer $T$ (`212T`) achieves **$483.80\,\text{ps}$** vs Propagate $P$ (`206T`) **$661.40\,\text{ps}$** (**$26.9\%$ faster**) at identical power ($328.02\,\mu\text{W}$ vs $327.98\,\mu\text{W}$) because `tb` is ready in 1 `nor2` stage vs 3 stages (`nor2 -> aoi21 -> inv`) for `pb`.
4. **4-Bit Adder Architectures (`comp4`, `2560/2560` PASS, $P_{\text{avg}}$ @ $400\,\text{MHz}$):**

| Architecture | Transistors | Max Stack | Handout `F,0,0->F,0,1` (`c4`/`s3`) | Worst $t_{pd}$ (ps) & Arc | $P_{\text{avg}}$ ($\mu$W) | PDP (fJ) |
|---|---:|---:|---|---|---:|---:|
| `rca4` (Ripple-Carry) | 130T | 2 | 663.63 / 605.67 ps | 798.50 (`c4`, `F,1,0->F,0,0`) | 197.54 | 157.73 |
| `cla4_exp` (Expanded Flat OAI) | 152T | **5** | 698.81 / 660.48 ps | 698.81 (`c4`, `F,0,0->F,0,1`) | 253.31 | 177.02 |
| **`cla4` (2-Bit Grouped, Ours)** | **212T** | **2** | **287.61 / 321.97 ps** | **483.90** (`s3`, `7,A,0->B,3,1`) | 288.85 | **139.77** |

### 1.3 Standalone Gate & Block Characterization (Part I.3)

| Subcircuit / Testbench | Measured Schematic Performance (`logs/spice/`) | Check |
|---|---|---|
| `inv` (`tb_inv.log`) | $t_{pHL}=33.08\,\text{ps}$, $t_{pLH}=37.01\,\text{ps}$, $t_{pd}=35.04\,\text{ps}$, $t_r=59.07\,\text{ps}$, $t_f=41.01\,\text{ps}$, $P_{\text{avg}}=15.32\,\mu\text{W}$ | PASS |
| `nand2` (`tb_nand2.log`) | $t_{pHL}=43.39\,\text{ps}$, $t_{pLH}=61.43\,\text{ps}$, $t_{pd}=52.41\,\text{ps}$, $t_r=104.92\,\text{ps}$, $t_f=74.94\,\text{ps}$, $P_{\text{avg}}=15.59\,\mu\text{W}$ | PASS |
| `nor2` (`tb_nor2.log`) | $t_{pd,\text{avg}}=64.46\,\text{ps}$ (Pin B faster than Pin A), $P_{\text{avg}}=17.26\,\mu\text{W}$ | PASS |
| `aoi21 / oai21 / aoi22 / maj` (`tb_complex_gates.log`) | $t_{pd} = 83.74 / 88.58 / 108.35 / 96.77\,\text{ps}$, $P_{\text{total}}=64.59\,\mu\text{W}$ | PASS |
| `xor2` (10T) vs `xor2_tg` (8T) (`tb_xor_comp.log`) | Static: $t_{pd}=183.23\,\text{ps}$ ($P=43.64\,\mu\text{W}$); TG: $t_{pd}=104.45\,\text{ps}$ ($P=29.17\,\mu\text{W}$) | PASS |
| Combinational `cla4` (`512` vectors) | All 512 combinations verified (`0` errors, negative test `100%` fail) | PASS |

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: NGSPICE standalone gate waveforms with curplottitle]`

### 1.4 D Flip-Flop Characterization (Part I.4)

Setup ($t_{su}$) and hold ($t_h$) are bisected to $0.1\,\text{ps}$ resolution using the **10% $t_{cq}$ degradation criterion** ($t_{cq} \le 1.10\,t_{cq,0}$ with valid rail $>1.62\,\text{V}$ / $<0.18\,\text{V}$):

| DFF Metric (`wo=1, nl=1`) | Schematic (`logs/m1/`, T2) | Post-Layout Fresh PEX (`logs/m4/`, T2) |
|---|---:|---:|
| Functional + Glitch Injection (16 checks) | **PASS** (`0/16` err, `16/16` neg, glitch-free) | Verified in `cla4_reg_pex` (`100/100`) |
| $t_{cq}$ (Q rising / Q falling, `tdc=800p`) | $144.69\,\text{ps}$ / $124.66\,\text{ps}$ | $191.42\,\text{ps}$ / $157.98\,\text{ps}$ |
| $t_{\text{setup}}$ (D rising / D falling, $50\,\text{ps}$ slew) | $14.88\,\text{ps}$ / $58.29\,\text{ps}$ | $22.49\,\text{ps}$ / $79.14\,\text{ps}$ |
| $t_{\text{setup}}$ at **$200\,\text{ps}$ D slew** (D rising / falling) | $42.09\,\text{ps}$ / $86.82\,\text{ps}$ | $46.78\,\text{ps}$ / $104.79\,\text{ps}$ |
| $t_{\text{hold}}$ (`1` captured / `0` captured) | $-7.03\,\text{ps}$ / $+24.46\,\text{ps}$ | $-8.64\,\text{ps}$ / $+32.30\,\text{ps}$ |

**Polarity Asymmetry:** Local clock inverters `Xck1` (`clk -> cb`) and `Xck2` (`cb -> ci`) delay `ci` rising by one inverter (~$35\,\text{ps}$) after `cb` falls. `Xt1`'s NMOS turns off first while its PMOS stays ON one extra inverter delay—charging `m1` easily for rising `D` (small $t_{su,r}$, negative $t_{h,r}$) while requiring earlier/longer low setup/hold for falling `D` ($t_{su,f} \gg t_{su,r}$, $t_{h,f} > 0$).

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: NGSPICE DFF func, tcq, setup, hold waveforms]`

### 1.5 Physical Layout, Floorplan & Parasitic Audit (Part I.5, I.7)

- **DRC (`Magic 8.3.105`, `SCN6M_DEEP.09.tech27`):** **0 DRC error groups** across all 20 cells (`03_magic/results/drc_summary_regenerated.txt`).
- **LVS (`Netgen 1.5.324`):** **20/20 cells MATCH uniquely** (`logs/magic_lvs_all.log`, `03_magic/results/*_lvs.rpt`).
- **Technology Layers (`01_tech/SCN6M_DEEP.09.tech27`):** Uses `nwell`, `ndiff/pdiff`, `poly`, contacts/ohmic ties (`ndc`, `pdc`, `nsc`, `psc`, `pm12c`, `m2c`, `m3c`, `m4c`), and `metal1`–`metal4` (`metal5`–`metal6` unused).
- **Standard-Cell Pitch ($79\lambda = 7.11\,\mu\text{m}$):** All 10 leaf cells align horizontal `M1` $V_{DD}$ (`y=70..76L`, `nsc` ties) and `M1` $GND$ (`y=0..6L`, `psc` ties) rails for seamless abutment:

| Cell Class | Cell Name(s) | Full Size ($\lambda$) | Full Size ($\mu\text{m}$) | Full Area ($\mu\text{m}^2$) | Transistors ($N+P$) | DRC / LVS |
|---|---|---:|---:|---:|---:|---|
| Leaf | `inv_5_10`, `inv_10_20` | `32 x 79` | `2.88 x 7.11` | `20.48` | `2 (1+1)` | 0 err / MATCH |
| Leaf | `nand2`, `nor2`, `tg_5_10`, `tg_10_20` | `48 x 79` | `4.32 x 7.11` | `30.71` | `4` (`2` for `tg`) | 0 err / MATCH |
| Leaf | `aoi21`, `oai21` | `64 x 79` | `5.76 x 7.11` | `40.95` | `6 (3+3)` | 0 err / MATCH |
| Leaf | `aoi22`, `maj` | `80 x 79`, `96 x 79` | `7.20`, `8.64 x 7.11` | `51.19`, `61.43` | `8`, `10` | 0 err / MATCH |
| Row Hier | `cgate`, `pg0`, `pg`, `sum` | `112/144/288/80 x 79` | `10.08..25.92 x 7.11` | `71.67..184.29` | `8 / 12 / 24 / 8` | 0 err / MATCH |
| Hier | `carry4`, `dff` | `1088 x 99`, `560 x 90` | `97.92 x 8.91`, `50.40 x 8.10` | `872.47`, `408.24` | `96`, `30` | 0 err / MATCH |
| Macro | `cla4` | `2416 x 181` | `217.44 x 16.29` | `3542.10` | `212 (106+106)` | 0 err / MATCH |
| Macro | **`cla4_reg`** (6-row macro) | `2824 x 832` | `254.16 x 74.88` | **`19031.50`** | `632 (316+316)` | 0 err / MATCH |
| Macro | `cla8` / **`simd8`** | `2440 x 396` / `2440 x 489` | `219.60 x 35.64` / `44.01` | `7826.54` / **`9674.38`** | `424` / `432` | 0 err / MATCH |

- **PEX Hotspots & Actionable Layout Improvements (`work/w4_magic/PHYSICAL_DESIGN_REPORT.md`):**
  1. `clk` in `cla4_reg_pex` carries **$50.14\,\text{fF}$** ($9925\lambda = 893.25\,\mu\text{m}$ `M3/M4`, 84 gate connections), raising `dff` $t_{cq}$ by $+32.3\%$ and coupling $2.45\,\text{fF}$ into `s3`; compacting the 5 sparse DFF rows (rows 4 & 5 are 80% empty) into 3 dense rows saves $\sim 33\%$ area and $\sim 2250\lambda$ of `clk` wire.
  2. In `cla4.mag`, bit 3 (`xpg3`, `xs3`) sits far right of `carry4`, forcing `tb3` ($1293\lambda$) and `gb3` ($1183\lambda$) across `carry4`; reordering `pg3/s3` adjacent to `carry4` cuts `tb3` cap by $\sim 25\text{--}30\%$.
  3. In `simd8.mag`, `cin1` (`M3` `y=274..277`) runs directly over `xhi`'s `M1` $V_{DD}$ rail (`y=275..281`, $5.95\,\mu\text{m}^2$ overlap vs `cla8` `c4` $0.58\,\mu\text{m}^2$), adding $2.76\,\text{fF}$ (`cin1` $= 13.93\,\text{fF}$). Moving `cin1` into the routing gap or onto `M4` cuts $\sim 2.3\,\text{fF}$ ($-17\%$).

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: Magic GUI layout & floorplan screenshots for leaf cells, cla4, cla4_reg, and simd8]`

### 1.6 Full-Circuit Schematic vs Post-Layout Timing, Critical Path & Power (Part I.6, I.8–I.11)

| Part I Metric (`cla4_reg`, 632T) | Schematic (`logs/m2/`, T2) | Post-Layout Fresh PEX (`logs/m4/`, T2) |
|---|---:|---:|
| Functional Verification (`T = 1000 ps`) | `100/100` PASS (neg: `100/100`) | `100/100` PASS (neg: `100/100`) |
| Minimum Passing Clock Period ($T_{\min,\text{sim}}$) | $751\,\text{ps}$ ($f_{\max,\text{sim}} = 1331.56\,\text{MHz}$) | $983\,\text{ps}$ ($f_{\max,\text{sim}} = 1017.29\,\text{MHz}$; `982 ps` fails `1/390`) |
| **True Worst-Case $t_{pd,\max}$ (`7,A,0 -> B,3,1`, `s3` LH)** | $555.2\,\text{ps}$ (`clk-to-out` $696.4\,\text{ps}$, `tcq` $141.2\,\text{ps}$) | $734.3\,\text{ps}$ (`clk-to-out` $921.4\,\text{ps}$, `tcq` $187.1\,\text{ps}$) |
| **Handout Example Vector (`F,0,0 -> F,0,1`, `c4` LH)** | $366.5\,\text{ps}$ (`clk-to-out` $533.9\,\text{ps}$) | $483.6\,\text{ps}$ (`clk-to-out` $709.5\,\text{ps}$) |
| Handout Formula $f_{\max} = \frac{1}{t_{pd,\max}+t_{su}+t_h}$ | $1567.55\,\text{MHz}$ ($637.94\,\text{ps}$) | $1182.40\,\text{MHz}$ ($845.74\,\text{ps}$) |
| Average Power $P_{\text{avg}}$ @ $T_{\min,\text{sim}}$ (19 cycles) | $5.802\,\text{mW}$ ($T=751\,\text{ps}$) | $6.130\,\text{mW}$ ($T=983\,\text{ps}$) |
| $\text{PDP} = P_{\text{avg}} \times t_{pd,\max}$ @ $T_{\min,\text{sim}}$ | $3221.0\,\text{fJ}$ ($3.221\,\text{pJ}$) | $4501.6\,\text{fJ}$ ($4.502\,\text{pJ}$) |
| Average Power @ $1\,\text{GHz}$ ($T = 1000\,\text{ps}$) | $4.341\,\text{mW}$ ($\text{PDP}=2410.3\,\text{fJ}$) | $6.024\,\text{mW}$ ($\text{PDP}=4423.6\,\text{fJ}$) |

#### Critical-Path Audit (`s0..s3, c4` `tpLH`/`tpHL`) & $T_{\min,\text{sim}}$ Reconciliation (Part I.9–I.10, Task T2)

In combinational `cla4` / `cla4_pex` (`485/485` samples PASS across 97 vectors):
- **Handout Vector (`F,0,0 -> F,0,1`)** keeps `A` and `B` fixed so `pg` (`tb, gb, p, pb`) and `G21/T21/G32/T32` never switch; only `c0` traverses `carry4` (`c4` LH = `287.61 ps` sch / `347.58 ps` post; `s3` HL = `321.97 ps` sch / `409.51 ps` post).
- **True Worst-Case Path (`a2/b2 -> tb2[LH] -> G21/T21[HL] -> c3b[LH] -> c3[HL] -> s3[LH]`):** Traverses 6 stages including **three slow 2-series-PMOS pull-ups** (`nor2`, `aoi21`, `aoi22`):

| Output | Sch Max $t_{pLH}$ (ps) & Vector | Sch Max $t_{pHL}$ (ps) & Vector | Post Max $t_{pLH}$ (ps) & Vector | Post Max $t_{pHL}$ (ps) & Vector |
|---|---:|---:|---:|---:|
| `s0` | 351.70 (`6,A,0->7,C,0`) | 377.76 (`F,0,0->0,0,0`) | 426.80 (`6,A,0->7,C,0`) | 459.16 (`F,0,0->0,0,0`) |
| `s1` | 376.00 (`4,4,0->B,8,0`) | 410.95 (`F,0,0->0,0,0`) | 458.10 (`0,0,1->F,0,0`) | 506.59 (`F,0,0->0,0,0`) |
| `s2` | 372.90 (`0,0,1->F,0,0`) | 413.47 (`F,0,0->0,0,0`) | 465.00 (`B,8,0->2,D,0`) | 518.87 (`F,0,0->0,0,0`) |
| **`s3`** | **487.20** (`7,C,0->B,3,1`) | **455.80** (`3,B,1->6,A,0`) | **603.80** (`7,C,0->B,3,1`) | **578.40** (`3,B,1->6,A,0`) |
| `c4` | 332.90 (`0,0,0->F,1,0`) | 335.00 (`F,1,0->F,0,0`) | 410.00 (`0,0,0->F,1,0`) | 415.70 (`7,C,0->B,3,1`) |

- **Why $T_{\min,\text{sim}}$ (`751 ps` / `983 ps`) differs from Handout $f_{\max}$ (`637.94 ps` / `845.74 ps`):** The literal handout formula omits launching $t_{cq}$ (`141.2 ps` sch / `187.1 ps` post) and substitutes $t_h$ (`24.5–32.3 ps`), underestimating $T_{\min}$ by $16\text{--}18\%$. Standard STA ($\text{clk-to-out} + t_{su,r}$) gives `711.30 ps` / `943.92 ps` with $50\,\text{ps}$ ramp $t_{su,r}$, and closes to `738.51 ps` / `968.21 ps` once realistic `s3` slew ($>200\,\text{ps}$), transparent master-latch `Xt1` keeper contention ($T/2 < t_{\text{arrival}}(s_3)$ adds `+65.33 ps` pushout), and setup-induced `Xfs3` `tcq` pushout (`2.20×` / `2.30×` nominal before failure at `750` / `982 ps`) are included.

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: NGSPICE cla4_reg functional, critical-path, and power waveforms]`

---

## 2. Part II: SIMD-Reconfigurable 8-Bit Adder (`simd8` vs Baseline `cla8`)

### 2.1 Architecture & Carry-Gating Cell Alternatives (`cgate`)

Two `cla4` blocks (`212T × 2 = 424T`) connect either directly (`cla8`, 424T) or through the 8T static carry-gating cell `cgate` (`simd8`, 432T: `inv(5/10)` on `mode`, `nand2(c4, mb)`, `inv(10/20)`):
$$C_{\text{in1}} = C_4 \land \overline{\text{SIMD\_MODE}}$$
- **8-Bit Mode (`SIMD_MODE = 0`):** $\{c_8, s[7:0]\} = A[7:0] + B[7:0] + C_{\text{in},0}$.
- **Dual 4-Bit Mode (`SIMD_MODE = 1`):** $C_{\text{in1}} = 0$; two independent 4-bit additions execute in parallel.

Task T1 (`comp5_simd8`, `340/340` PASS) evaluated `cgate` (`inv+nand2+inv`, 8T) against `cgate_nor2` (`nor2(c4b, mode)`, 4T) and `cgate_tg` (`inv+tg+MN_pd`, 5T): although `cgate_tg` measures `38.70 ps` standalone under ideal sources, inside `simd8` it **slows `Cin0 -> S7` down by $+85.98\,\text{ps}$ ($+10.6\%$)** (`894.69 ps` vs `808.71 ps`) due to weak `Xi4` (`5/10`) driving through TG resistance. `cgate_nor2` trims `11.29 ps` (`797.42 ps`) but breaks `cla4` black-box modularity by tapping internal `c4b`. Thus `cgate` (`8T`) is optimal for modular rail-to-rail reuse.

### 2.2 Post-Layout Delay, Power & EDP Overhead Comparison

| Metric | Schematic (`logs/m4/*_sch.log`) | Post-Layout Fresh PEX (`logs/m4/*_post*.log`) |
|---|---|---|
| Functional Verification (`890` vectors × 10 pins) | `890/890` PASS (`cla8`, `simd8 m0`, `simd8 m1`) | `890/890` PASS (`cla8`, `simd8 m0`, `simd8 m1`) |
| **Handout Carry Vector `A=FF, B=00, Cin0 0->1` (`Cin0 -> S7`)** | `cla8`: $786.4\,\text{ps}$, `simd8 m0`: $808.7\,\text{ps}$ (**$+22.3\,\text{ps} / +2.8\%$**) | `cla8`: $1002.6\,\text{ps}$, `simd8 m0`: $1029.0\,\text{ps}$ (**$+26.3\,\text{ps} / +2.6\%$**) |
| Worst-Case $t_{pd}$ (all screened vectors) | `cla8`: $866.0\,\text{ps}$, `m0`: $935.0\,\text{ps}$, `m1`: $486.5\,\text{ps}$ | `cla8`: $1116.2\,\text{ps}$, `m0`: $1198.5\,\text{ps}$, `m1`: $602.5\,\text{ps}$ |
| $P_{\text{avg}}$ @ $T=2000\,\text{ps}$ (`500 MHz`, 10 cycles) | `cla8`: $0.756\,\text{mW}$, `m0`: $0.766\,\text{mW}$ ($+1.3\%$), `m1`: $0.667\,\text{mW}$ ($-11.8\%$) | `cla8`: $0.948\,\text{mW}$, `m0`: $0.960\,\text{mW}$ ($+1.3\%$), `m1`: $0.831\,\text{mW}$ ($-12.3\%$) |
| $P_{\text{avg}}$ @ $T=1400\,\text{ps}$ (`714 MHz`, 10 cycles) | — | `cla8`: $1.352\,\text{mW}$, `m0`: $1.369\,\text{mW}$ (**$+1.3\%$**), `m1`: $1.186\,\text{mW}$ (**$-12.3\%$**) |
| $\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$ (`Cin0->S7` @ $1400\,\text{ps}$ post) | — | `cla8`: $1.359\times 10^{-21}\,\text{J}\cdot\text{s}$, `m0`: $1.450\times 10^{-21}\,\text{J}\cdot\text{s}$ (**$+6.66\%$**) |
| $\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$ (worst $t_{pd}$ @ $1400\,\text{ps}$ post) | — | `cla8`: $1.685\times 10^{-21}\,\text{J}\cdot\text{s}$, `m0`: $1.966\times 10^{-21}\,\text{J}\cdot\text{s}$ ($+16.7\%$), `m1`: $0.431\times 10^{-21}\,\text{J}\cdot\text{s}$ (**$-74.4\%$**) |

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: NGSPICE simd8 vs cla8 waveforms & Magic simd8 layout view]`

---

## 3. Supply Voltage Scaling & Low-Power Optimization ($1.80\,\text{V} \to 0.50\,\text{V}$)

A 58-point $V_{DD}$-scaled sweep (`work/w3_undervoltage/UNDERVOLTAGE_REPORT.md`, `vdd_sweep_data.csv`) tested `cla4_reg` (65 vectors, `325/325` pass + negative test) and `simd8` (42 vectors, `420/420` pass + negative test) with $V_{DD}$-scaled inputs and $0.1\,V_{DD}/0.9\,V_{DD}$ output rails ($T_{\text{cap}} = 50\,\text{ns} / 20\,\text{MHz}$):

### 3.1 Post-Layout `cla4_reg_post` Voltage Scaling Summary

| $V_{DD}$ (V) | Pass | $T_{\min}$ (ps) | $f_{\max}$ (MHz) | $t_{pd,\max}$ (ps) | $P_{\text{avg}}@f_{\max}$ (mW) | $\text{PDP}@f_{\max}$ (fJ) | $\text{EDP}@f_{\max}$ ($10^{-21}\,\text{J}\cdot\text{s}$) | $E_{\text{cyc}}$ (fJ) | $P_{\text{avg}}@100\text{MHz}$ (mW) |
|---:|:---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **1.80** | 325/325 | 980 | 1020.41 | 731.67 | 6.1497 | 4499.5 | 3.2922 | 6026.7 | 0.6058 |
| **1.50** | 325/325 | 1264 | 791.14 | 935.28 | 3.2803 | 3068.0 | 2.8694 | 4146.3 | 0.4168 |
| **1.20** | 325/325 | 1947 | 513.61 | 1379.90 | 1.3630 | 1880.8 | **2.5953** (`-21.2%`) | 2653.8 | 0.2664 |
| **1.00** | 325/325 | 3002 | 333.11 | 2097.80 | 0.6163 | 1292.9 | 2.7123 | 1850.2 | 0.1857 |
| **0.90** | 325/325 | 4181 | 239.18 | 2857.90 | 0.3606 | 1030.5 | 2.9450 | 1507.5 | 0.1511 |
| **0.80** | 325/325 | 6618 | 151.10 | 4412.00 | 0.1788 | 788.8 | 3.4801 | 1183.2 | 0.1185 (`-80.4%`) |
| **0.70** | 325/325 | 13149 | 76.05 | 8518.70 | 0.0686 | 584.5 | 4.9791 | 902.2 | — |
| **0.65** | 325/325 | 21198 | 47.17 | 13572.00 | 0.0365 | 495.4 | 6.7237 | 773.8 | — |
| **0.60** | 325/325 | 38668 | 25.86 | 24573.00 | 0.0170 | **416.9** | 10.2442 | **656.0** (`-89.1%`) | — |
| **0.55 / 0.50** | FAIL | $>50000$ | $<20.0$ | — | — | — | — | — | — |

*(Note: T3's 65-vector sweep subset gives $T_{\min}(1.80\,\text{V}) = 748\,\text{ps}$ sch / $980\,\text{ps}$ post vs $751\,\text{ps}$ / $983\,\text{ps}$ on the 78-vector `run_cla.py` suite due to prior-vector state.)*

### 3.2 Key Undervoltage & `simd8` Scaling Findings

1. **Minimum Reliable $V_{DD}$ (`50 ns` cap):** **$0.60\,\text{V}$** ($\approx 1.55\,|V_{th}|$, given $V_{TH0,n}=0.3823\,\text{V}, |V_{TH0,p}|=0.3939\,\text{V}$) for both schematic ($T_{\min}=28.44\,\text{ns}$, $35.16\,\text{MHz}$, $E_{\text{cyc}}=465.3\,\text{fJ}$) and post-layout ($T_{\min}=38.67\,\text{ns}$, $25.86\,\text{MHz}$, $E_{\text{cyc}}=656.0\,\text{fJ}$, **$-89.1\%$** energy). Both fail at $0.55\,\text{V}$ (`33/325` err sch, `114/325` err post) as $(V_{DD} - |V_{th}|) \approx 0.16\,\text{V}$ causes super-exponential delay growth past $50\,\text{ns}$.
2. **Minimum EDP Optimum ($V_{DD} = 1.20\,\text{V}$):** $\text{EDP}@f_{\max}$ minimizes at **$1.20\,\text{V}$** (`cla4_reg_sch`: $-31.8\%$ to $1.213\times 10^{-21}\,\text{J}\cdot\text{s}$ @ $591.4\,\text{MHz}$; `cla4_reg_post`: $-21.2\%$ to $2.595\times 10^{-21}\,\text{J}\cdot\text{s}$ @ $513.6\,\text{MHz}$, $-77.8\%$ power; `simd8_post` Mode 0 `@T_eff`: $-17.6\%$ to $1.621\times 10^{-21}\,\text{J}\cdot\text{s}$).
3. **Iso-Frequency $100\,\text{MHz}$ Strong-Inversion Floor:** **$0.80\,\text{V}$** ($>2|V_{th}|$) runs `cla4_reg_post` at $151.1\,\text{MHz}$ ($-80.4\%$ $P@100\,\text{MHz}$) and `simd8_post` Mode 0 at $7.139\,\text{ns}$ ($0.0349\,\text{mW}$), while `simd8_post` Mode 1 ($3.688\,\text{ns}$ @ $0.80\,\text{V}$, $7.168\,\text{ns}$ @ $0.70\,\text{V}$) maintains $100\,\text{MHz}$ down to **$0.70\,\text{V}$** with $47.6\text{--}49.7\%$ lower $t_{pd}$ and $12.5\text{--}13.3\%$ lower $P@100\,\text{MHz}$ across the sweep.

*(Generated scaling plots available in `work/w3_undervoltage/plots/vdd_vs_{delay,frequency,power,edp_pdp}.{png,svg}`.)*

---

## 4. Part III: Verilog HDL & Spartan-7 FPGA Implementation

### 4.1 Icarus Verilog Verification (`iverilog 12.0` / `vvp`)

Both **1-to-1 structural RTL** (`05_verilog/rtl/`) and **behavioral Verilog** (`05_verilog/behavioral/`) pass exhaustively (`logs/verilog/`):
- `tb_cla4` & `beh_tb_cla`: **512/512** combinations PASS + negative test PASS.
- `tb_simd8` & `beh_tb_simd`: **131,072/131,072** Mode 0 PASS + **131,072/131,072** Mode 1 PASS + carry-gate & mode-switch tests PASS (`0` errors).
- `tb_cla4_top` & `tb_simd8_top`: Registered pipeline tests PASS (including `#120;` guard for Xilinx `glbl.GSR` 100 ns reset).

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: GTKWave screenshots from 05_verilog/sim/*.vcd]`

### 4.2 Vivado 2025.2 Synthesis, Implementation & Bitstream Generation (`xc7s50csga324-1`)

Target: **RealDigital Boolean Board** (`xc7s50csga324-1`, `100 MHz` / `10.0 ns` clock on `F14`, `06_fpga/vivado_out/SUMMARY.txt` & `BITSTREAM_SUMMARY.txt`):

| Design | Behav / Post-Synth `xsim` | Impl WNS / WHS (`10 ns`) | Impl Critical Path & $f_{\max}$ | Utilization (`CARRY4=0`) | On-Chip Power | Bitstream (`0` DRC) |
|---|---|---|---|---|---|---|
| `cla4_top` | PASS / PASS | `7.664 ns` / `0.280 ns` (MET) | `reg_b/q_reg[0]/C -> reg_s/q_reg[1]/D` (`2.049 ns`, 1 level), **`428.1 MHz`** | `4` Slice LUTs (`6` prims), `14` FDRE, `15` IOB | `0.081 W` (`0.009 W` dyn / `0.072 W` stat) | `cla4_top.bit` (`239,874 B`) |
| `simd8_top` | PASS / PASS | `5.419 ns` / `0.206 ns` (MET) | `reg_b/q_reg[2]/C -> reg_s/q_reg[6]/D` (`4.271 ns`, 3 levels), **`218.3 MHz`** | `14` Slice LUTs (`19` prims), `28` FDRE, `29` IOB | `0.090 W` (`0.018 W` dyn / `0.072 W` stat) | `simd8_top.bit` (`256,183 B`) |

### 4.3 Physical Board & 24 MHz Logic Analyzer Validation Plan (Hardware-Blocked)

- **Status:** Physical FPGA programming, oscilloscope captures, and 24 MHz USB logic analyzer traces remain **BLOCKED** until Chirayu connects the physical RealDigital Boolean (`xc7s50csga324-1`) board and lab instruments (`work/w5_fpga/HARDWARE_VALIDATION_PLAN.md`):
  1. **Board Switch/LED Demo:** Execute 5-step `cla4_top` (`sw[8:0] -> led[4:0]`) and 6-step `simd8_top` (`sw[15:0], btn[1:0] -> led[9:0]`) vectors, verifying Mode 0 ripple (`0xFF + 0x00 + 1 -> 0x100`) and Mode 1 carry-gate isolation (`0xAB + 0xCD -> c4=1, s=0x68, c8=1`; `0x0F + 0x01 -> c4=1, s=0x00, c8=0`).
  2. **8-Channel, 24 MHz FX2LA USB Logic Analyzer + PulseView/sigrok:** Because `24 MS/s` (`41.67 ns` sample period) requires $\ge 4\text{--}6\times$ oversampling ($\le 4\text{--}6\,\text{MHz}$ max clock), an optional `1 MHz` divided-clock (`BUFG`) debug wrapper (`work/w5_fpga/dbg_wrapper_note.md`) routes `clk_dbg` to `D0` (rising-edge trigger), capturing `cla4_top` in 1 pass and `simd8_top` via either `btn2` nibble-muxing or 2-pass anchored capture (`D0=clk_dbg, D1=mode, D2=c4`).

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: Vivado hardware manager programming, Boolean board LED photos, and oscilloscope/PulseView captures]`

---

## 5. Limitations, Provenance & Submission Checklist

1. **Capacitive-Only PEX:** `04_postlayout/*_pex.sp` extracts Magic node/coupling capacitances (`ext2spice cthresh 0.01`) and real diffusion areas/perimeters without distributed wire resistance (`R`).
2. **Reference Layout Provenance:** All 20 `.mag` geometries (`03_magic/cells/`) originate from the attributed reference cell library (`PROVENANCE_AUDIT.md`); all DRC, LVS, extraction, post-layout SPICE, undervoltage sweeps, RTL, Vivado synthesis/impl, and `.bit` generation were independently executed locally.
3. **Final PDF Export (`Chirayu D P 2025102013.pdf`):** Replace `[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU]` placeholders with original NGSPICE (`set curplottitle`), GTKWave, Magic GUI, and board/oscilloscope/PulseView captures, then compile via Pandoc (`pandoc FINAL_REPORT.md -o "Chirayu D P 2025102013.pdf" --pdf-engine=xelatex`).
