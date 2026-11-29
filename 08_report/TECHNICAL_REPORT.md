# EC2.201 VLSI Design Project — Technical Report

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS  
**Student:** Chirayu D P  
**Roll Number:** `2025102013`  
**Course:** EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Instructor:** Prof. Abhishek Srivastava  
**Technology:** TSMC 180 nm CMOS (`01_tech/TSMC_180nm.txt`, BSIM3v3.2), MAGIC `SCN6M_DEEP.09.tech27` ($\lambda = 0.09\,\mu\text{m}$, $L_n = L_p = 2\lambda = 0.18\,\mu\text{m}$, $V_{DD} = 1.8\,\text{V}$)  

> **Data Integrity Notice:** Every measurement reported below was directly executed and logged in this session (`logs/`, `03_magic/results/`, `06_fpga/vivado_out/`). Post-layout results use PEX netlists (`04_postlayout/*_pex.sp`) freshly regenerated from local Magic extraction (`03_magic/extracted/*.spice`). All pre-existing third-party/unverified images were quarantined (`archive/quarantined_images/`), and figure slots are marked as placeholders for Chirayu D P's original captures.

---

## 1. Part I: Registered 4-Bit Carry Look-Ahead Adder (`cla4_reg`)

### 1.1 Architecture & Sizing Constraints
- **Register-to-Register Pipeline (Handout Fig. 1(i))**: 9 positive-edge master-slave transmission-gate D flip-flops (`dff`, 30T each) register inputs `a[3:0]`, `b[3:0]`, `c0`; 5 output `dff` instances register `s[3:0]` and `c4`, each driving a $W_p/W_n = 20\lambda/10\lambda$ ($1.8\,\mu\text{m}/0.9\,\mu\text{m}$, $L=0.18\,\mu\text{m}$) inverter load.
- **Stack $\le 2$ Two-Level CLA Core (`cla4`, 212T)**:
  - `pg0` (12T) & `pg` (24T): compute $t_i = a_i + b_i$, $g_i = a_i b_i$, $p_i = a_i \oplus b_i$ and complements without series stacks $> 2$.
  - `carry4` (96T): uses 2-bit group factoring ($G_{21} = g_2 + t_2 g_1$, $T_{21} = t_2 t_1$, $G_{32} = g_3 + t_3 g_2$, $T_{32} = t_3 t_2$) via `maj`, `oai21`, `aoi21`, `nor2`, and `inv`.
  - `sum` (8T): single `aoi22(pb, cb, p, c, s)`.
- **Total Transistor Count**: `cla4_reg` $= 14 \times 30 + 212 = 632\,\text{T}$ (verified in both `02_spice/integration/cla4_reg.sp` and Netgen LVS).

### 1.2 Standalone Gates & D Flip-Flop Characterization (`ngspice-42`)

| Cell | Topology / Notes | Measured Schematic Timing & Power | Log Reference |
|---|---|---|---|
| `inv` ($10\lambda/20\lambda$) | 2T static CMOS | $t_{phl}=33.08\,\text{ps}$, $t_{plh}=37.01\,\text{ps}$, $t_{pd}=35.04\,\text{ps}$, $P_{\text{avg}}=15.32\,\mu\text{W}$ | `logs/spice/tb_inv.log` |
| `nand2` | 4T static CMOS | $t_{phl}=43.39\,\text{ps}$, $t_{plh}=61.43\,\text{ps}$, $t_{pd}=52.41\,\text{ps}$, $P_{\text{avg}}=15.59\,\mu\text{W}$ | `logs/spice/tb_nand2.log` |
| `nor2` | 4T static CMOS | $t_{pd,\text{avg}}=64.46\,\text{ps}$ (Pin B faster than Pin A), $P_{\text{avg}}=17.26\,\mu\text{W}$ | `logs/spice/tb_nor2.log` |
| `aoi21` / `oai21` / `aoi22` / `maj` | 6T / 6T / 8T / 10T | $t_{pd} = 83.74 / 88.58 / 108.35 / 96.77\,\text{ps}$, $P_{\text{total}}=64.59\,\mu\text{W}$ | `logs/spice/tb_complex_gates.log` |
| `xor2` (10T static) vs `xor2_tg` (8T TG) | `nor2+aoi21` vs TG | Static: $t_{pd}=183.23\,\text{ps}$, $P=43.64\,\mu\text{W}$; TG: $t_{pd}=104.45\,\text{ps}$, $P=29.17\,\mu\text{W}$ | `logs/spice/tb_xor_comp.log` |

| DFF Metric (10% $t_{cq}$ criterion) | Schematic (`logs/m1/`) | Post-Layout Fresh PEX (`logs/m4/`) |
|---|---:|---:|
| Functional + Glitch Injection (16 checks) | **PASS** (0/16 errors, 16/16 neg-test, glitch-free) | Verified in `cla4_reg_pex` |
| $t_{cq}$ (Q rising / Q falling) | $144.69\,\text{ps}$ / $124.66\,\text{ps}$ | $191.4\,\text{ps}$ / $158.0\,\text{ps}$ |
| $t_{\text{setup}}$ (D rising / D falling) | $14.88\,\text{ps}$ / $58.29\,\text{ps}$ | $22.49\,\text{ps}$ / $79.14\,\text{ps}$ |
| $t_{\text{hold}}$ (1 captured / 0 captured) | $-7.03\,\text{ps}$ / $24.46\,\text{ps}$ | $-8.64\,\text{ps}$ / $32.30\,\text{ps}$ |

### 1.3 Part I Schematic vs Post-Layout Comparison (`cla4_reg`)

| Metric | Schematic | Post-Layout (Fresh PEX) | Notes / Log Source |
|---|---:|---:|---|
| Functional Verification (`T=1000 ps`) | 100/100 PASS (neg: 100/100) | 100/100 PASS (neg: 100/100) | `logs/m2/`, `logs/m4/run_post_func_1000.log` |
| Minimum Passing Clock Period ($T_{\min,\text{sim}}$) | $751\,\text{ps}$ ($1331.6\,\text{MHz}$) | $983\,\text{ps}$ ($1017.3\,\text{MHz}$) | `982 ps` fails 1/390 (`logs/m4/run_post_fmax.log`) |
| Worst-Case $t_{pd,\max}$ (`7,A,0 -> B,3,1`, `s3`) | $555.2\,\text{ps}$ (`clk-to-out` $696.4\,\text{ps}$) | $734.3\,\text{ps}$ (`clk-to-out` $921.4\,\text{ps}$) | `logs/m2/run_cla_crit_751.log`, `logs/m4/run_post_crit_983.log` |
| Handout Vector (`F,0,0 -> F,0,1`, `c4`) | $366.5\,\text{ps}$ (`clk-to-out` $533.9\,\text{ps}$) | $483.6\,\text{ps}$ (`clk-to-out` $709.5\,\text{ps}$) | Same critical runs |
| Handout Formula $f_{\max} = \frac{1}{t_{pd,\max}+t_{su}+t_h}$ | $1567.5\,\text{MHz}$ ($638.0\,\text{ps}$) | $1182.4\,\text{MHz}$ ($845.7\,\text{ps}$) | Uses worst $t_{su,f}, t_{h,f}$ |
| $P_{\text{avg}}$ @ $T_{\min,\text{sim}}$ (19 cycles, 14 DFFs + loads) | $5.802\,\text{mW}$ ($T=751\,\text{ps}$) | $6.130\,\text{mW}$ ($T=983\,\text{ps}$) | `logs/m2/run_cla_power_751.log`, `logs/m4/run_post_power_983.log` |
| $\text{PDP} = P_{\text{avg}} \times t_{pd,\max}$ @ $T_{\min,\text{sim}}$ | $3221.0\,\text{fJ}$ ($3.221\,\text{pJ}$) | $4501.6\,\text{fJ}$ ($4.502\,\text{pJ}$) | Full registered macro |
| $P_{\text{avg}}$ @ $1\,\text{GHz}$ ($T=1000\,\text{ps}$) | $4.341\,\text{mW}$ ($\text{PDP}=2410.3\,\text{fJ}$) | $6.024\,\text{mW}$ ($\text{PDP}=4423.6\,\text{fJ}$) | `logs/m2/run_cla_power_1000.log`, `logs/m4/run_post_power_1000.log` |

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: NGSPICE waveforms for DFF characterization and cla4_reg critical path]`

---

## 2. Part II: Reconfigurable 8-Bit SIMD Adder (`simd8` vs Baseline `cla8`)

- **Architecture**: Two `cla4` blocks (`212T × 2 = 424T`) connected either directly (`cla8`, 424T) or via the 8T static carry-gating cell `cgate` (`simd8`, 432T) implementing $C_{\text{in1}} = C_4 \land \overline{\text{mode}}$, driving $20\lambda/10\lambda$ inverter loads on all 10 outputs (`s0..s7, c4, c8`).
- **Modes**: `SIMD_MODE = 0` performs one 8-bit addition; `SIMD_MODE = 1` forces $C_{\text{in1}} = 0$ for two independent 4-bit additions.

| Metric | Schematic (`logs/m4/run_simd_*_sch.log`) | Post-Layout Fresh PEX (`logs/m4/run_simd_*_post*.log`) |
|---|---|---|
| Functional Correctness (890 vecs × 10 pins) | 890/890 PASS (`cla8`, `simd8 m0`, `simd8 m1`) | 890/890 PASS (`cla8`, `simd8 m0`, `simd8 m1`) |
| Delay `A=FF, B=00, Cin0 0->1` (`Cin0 -> S7`) | `cla8`: $786.4\,\text{ps}$, `simd8 m0`: $808.7\,\text{ps}$ (**$+22.3\,\text{ps} / +2.8\%$**) | `cla8`: $1002.6\,\text{ps}$, `simd8 m0`: $1029.0\,\text{ps}$ (**$+26.3\,\text{ps} / +2.6\%$**) |
| Worst-Case $t_{pd}$ (all screened vectors) | `cla8`: $866.0\,\text{ps}$, `simd8 m0`: $935.0\,\text{ps}$, `m1`: $486.5\,\text{ps}$ | `cla8`: $1116.2\,\text{ps}$, `simd8 m0`: $1198.5\,\text{ps}$, `m1`: $602.5\,\text{ps}$ |
| $P_{\text{avg}}$ @ $T=2000\,\text{ps}$ (10 cycles, 110/110 pass) | `cla8`: $0.756\,\text{mW}$, `m0`: $0.766\,\text{mW}$ ($+1.3\%$), `m1`: $0.667\,\text{mW}$ ($-11.8\%$) | `cla8`: $0.948\,\text{mW}$, `m0`: $0.960\,\text{mW}$ ($+1.3\%$), `m1`: $0.831\,\text{mW}$ ($-12.3\%$) |
| $P_{\text{avg}}$ @ $T=1400\,\text{ps}$ (10 cycles, 110/110 pass) | — | `cla8`: $1.352\,\text{mW}$, `m0`: $1.369\,\text{mW}$ ($+1.3\%$), `m1`: $1.186\,\text{mW}$ ($-12.3\%$) |
| $\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$ (`Cin0->S7`, $T=1400\,\text{ps}$ post) | — | `cla8`: $1.359\times 10^{-21}\,\text{J}\cdot\text{s}$, `simd8 m0`: $1.450\times 10^{-21}\,\text{J}\cdot\text{s}$ (**$+6.66\%$**) |
| $\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$ (worst $t_{pd}$, $T=1400\,\text{ps}$ post) | — | `cla8`: $1.685\times 10^{-21}\,\text{J}\cdot\text{s}$, `m0`: $1.966\times 10^{-21}\,\text{J}\cdot\text{s}$ ($+16.7\%$), `m1`: $0.431\times 10^{-21}\,\text{J}\cdot\text{s}$ ($-74.4\%$) |

---

## 3. Physical Design Verification (`03_magic/`)

- **DRC (`Magic 8.3.105`, `SCN6M_DEEP.09.tech27`)**: **0 DRC error groups** across all 20 cells (`03_magic/results/drc_summary_regenerated.txt`).
- **LVS (`Netgen 1.5.324`)**: **20/20 cells MATCH uniquely** (`logs/magic_lvs_all.log`, `03_magic/results/*_lvs.rpt`).
- **Cell Pitch & Macro Floorplan**: Standard-cell height $79\lambda = 7.11\,\mu\text{m}$ with continuous horizontal $V_{DD}$ / $GND$ rails.

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: MAGIC GUI layout and floorplan screenshots for standard cells, cla4_reg, and simd8]`

---

## 4. Part III: Verilog HDL & FPGA Synthesis/Implementation (`05_verilog/`, `06_fpga/`)

### 4.1 Icarus Verilog Verification (`iverilog 12.0` / `vvp`)
- **Structural RTL (`05_verilog/rtl/`)**: Rewritten/verified 1-to-1 with SPICE (`carry4.v`, `sum.v`, `pg.v`, `gates.v`, `cla4.v`, `simd8.v`, `cla4_top.v`, `simd8_top.v`).
  - `tb_cla4`: **512/512 PASS** + Negative test PASS (`logs/verilog/tb_cla4.log`)
  - `tb_cla4_top`: **PASS** (`logs/verilog/tb_cla4_top.log`)
  - `tb_simd8`: **131,072/131,072 Mode 0 PASS**, **131,072/131,072 Mode 1 PASS** + Negative test PASS (`logs/verilog/tb_simd8.log`)
  - `tb_simd8_top`: **PASS** (`logs/verilog/tb_simd8_top.log`)
- **Behavioral Verilog (`05_verilog/behavioral/`)**:
  - `tb_cla`: **512/512 PASS** + Negative test PASS (`logs/verilog/beh_tb_cla.log`)
  - `tb_simd`: **PASS** — Mode 0 (131,072), Mode 1 Lo/Hi (131,072 each), Carry gate, Mode switch, 0 errors (`logs/verilog/beh_tb_simd.log`)

`[ORIGINAL EVIDENCE TO BE CAPTURED BY CHIRAYU: GTKWave screenshots from 05_verilog/sim/*.vcd]`

### 4.2 Vivado 2025.2 FPGA Synthesis & Implementation (`xc7s50csga324-1`)

| Design | Behav `xsim` | Post-Synth `xsim` | Impl WNS / WHS (10 ns clk) | Impl $f_{\max}$ | Utilization |
|---|---|---|---|---:|---|
| `cla4_top` | **PASS** | **PASS** | `7.664 ns` / `0.280 ns` (MET) | `428.1 MHz` | 6 LUT, 14 FF, 15 IO |
| `simd8_top` | **PASS** | **PASS** | `5.419 ns` / `0.206 ns` (MET) | `218.3 MHz` | 19 LUT, 28 FF, 29 IO |

---

## 5. Assumptions, Limitations & Remaining Blocked Work

1. **Schematic vs Post-Layout Separation**: All schematic and post-layout metrics are reported separately; post-layout `04_postlayout/*_pex.sp` captures capacitive parasitics (`C`) extracted by Magic (`ext2spice cthresh 0.01`) without distributed wire resistance (`R`).
2. **Reference Layout Provenance**: The `.mag` geometry files in `03_magic/cells/` remain derived from the reference archive (`PROVENANCE_AUDIT.md`) and are attributed accordingly; all DRC, LVS, extraction, and post-layout simulations were re-executed locally.
3. **Blocked Manual Tasks**:
   - **Visual Screenshots (`07_figures/`)**: Chirayu D P must capture original NGSPICE plots (with `set curplottitle`), GTKWave waveforms, and MAGIC layout screenshots.
   - **FPGA Physical Hardware Testing**: Bitstream generation, RealDigital Boolean (`xc7s50csga324-1`) board programming, and oscilloscope waveform captures require physical lab hardware.
