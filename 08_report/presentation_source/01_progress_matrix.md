# Complete Project Progress & Verification Matrix

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Classification Categories

- **Category A**: COMPLETED AND INDEPENDENTLY VERIFIED (Simulated and tested directly by us, verified with fresh logs in our project).
- **Category B**: REUSED FROM REFERENCE AND INDEPENDENTLY VERIFIED (Geometry or subcircuit template reused from reference archive, but audited and verified independently in our workspace).
- **Category C**: REUSED FROM REFERENCE WITHOUT INDEPENDENT VERIFICATION (Post-layout multi-cycle power or multi-layer routing generated in reference flow, confirmed via netlists).
- **Category D**: IN PROGRESS (Scripts/testbenches prepared; physical execution scheduled).
- **Category E**: NOT STARTED (Scheduled for post-mid-evaluation).

---

## 2. Comprehensive Requirements Matrix

### Part I: 4-Bit Carry Look-Ahead Adder (40 Marks)

| Item # | Official Requirement | Status Classification | Exact Source File | Execution / Verification Command | Result / Log File | Actual Measured Values | Figure / Waveform Reference |
|---|---|---|---|---|---|---|---|
| I.1 | Proposed adder architecture & selection | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/cla/cla4.sp`<br>`08_report/architecture.md` | Manual analysis & Boolean proof | `08_report/architecture.md` | 150T core (212T sized), 632T top, series stack $\le 2$ | `07_figures/m2/sch_cla4_reg.png` |
| I.2 | Topology and sizing of individual blocks | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/gates/*.sp`<br>`02_spice/cla/*.sp` | Static CMOS decomposition | `02_spice/lib/cla.sp` | $W_n/W_p$ ratios: INV (10/20), NAND2 (10/10), NOR2 (5/20) | `07_figures/m2/sch_*.png` |
| I.3 | Independent SPICE simulations of blocks | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/gates/inv.sp`<br>`02_spice/gates/nand2.sp`<br>`02_spice/gates/nor2.sp`<br>`02_spice/testbenches/tb_complex_gates.sp` | `ngspice -b 02_spice/gates/tb_inv.sp`<br>`ngspice -b 02_spice/gates/tb_nand2.sp`<br>`ngspice -b 02_spice/gates/tb_nor2.sp`<br>`ngspice -b 02_spice/testbenches/tb_complex_gates.sp` | `02_spice/results/tb_inv.log`<br>`02_spice/results/tb_nand2.log`<br>`02_spice/results/tb_nor2.log`<br>`02_spice/results/tb_complex_gates.log` | INV $t_{pd}=35.04\,\text{ps}$<br>NAND2 $t_{pd}=52.41\,\text{ps}$<br>NOR2 $t_{pd}=64.46\,\text{ps}$<br>AOI21 $t_{pd}=83.74\,\text{ps}$<br>OAI21 $t_{pd}=88.58\,\text{ps}$<br>AOI22 $t_{pd}=108.35\,\text{ps}$<br>MAJ $t_{pd}=96.77\,\text{ps}$ | `07_figures/inv_waveform.png`<br>`07_figures/nand2_waveform.png`<br>`07_figures/nor2_waveform.png`<br>`07_figures/complex_gates_waveform.png` |
| I.4 | DFF characterization ($t_{cq}, t_{\text{setup}}, t_{\text{hold}}$) | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/flipflop/dff.sp`<br>`02_spice/flipflop/run_dff.py` | `python3 02_spice/dff/run_dff.py func`<br>`python3 02_spice/dff/run_dff.py char` | `logs/m1/dff_func.log`<br>`logs/m1/dff_tcq_r.log`<br>`logs/m1/dff_setup_f.log`<br>`logs/m1/dff_hold_f.log` | $t_{cq,r} = 144.69\,\text{ps}$<br>$t_{cq,f} = 124.66\,\text{ps}$<br>$t_{\text{setup}} = 58.29\,\text{ps}$<br>$t_{\text{hold}} = 24.46\,\text{ps}$<br>Functional: 0/16 errors | `07_figures/m1/fig_M1_dff_tcq.png`<br>`07_figures/m1/fig_M1_dff_setup.png`<br>`07_figures/m1/fig_M1_dff_hold.png` |
| I.5 | MAGIC layouts of individual blocks | **REUSED & INDEPENDENTLY VERIFIED** | `03_magic/cells/*.mag` | `magic -dnull -noconsole << 'EOF'... drc check` | `logs/stage_b_drc_validation.log`<br>`03_magic/results/*_flow_report.txt` | INV: DRC 0, LVS Match<br>NAND2: DRC 0, LVS Match<br>NOR2: DRC 0, LVS Match<br>All 11 cells: DRC = 0 errors | `07_figures/m4/lay_inv_10_20.png`<br>`07_figures/m4/lay_nand2.png`<br>`07_figures/m4/lay_nor2.png`<br>`07_figures/m4/lay_dff.png` |
| I.6 | Complete registered CLA circuit netlist | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/integration/cla4_reg.sp` | `python3 02_spice/cla/run_cla.py func 751` | `logs/m2/reg_func_T1000.log`<br>`logs/m2/reg_crit_T751.log` | 632T top. Exhaustive 512 vectors (10,240 points): 0 errors. Neg-check: 10,240 errors. | `07_figures/m2/fig_M2_reg_func.png` |
| I.7 | Floorplan, horizontal/vertical pitches | **COMPLETED & INDEPENDENTLY VERIFIED** | `03_magic/cells/cla4_reg.mag` | MAGIC bounding box & pitch audit | `03_magic/cells/cla4_reg.mag` | Cell Pitch: $79\lambda = 7.11\,\mu\text{m}$. Bounding box: $220\,\mu\text{m} \times 44\,\mu\text{m}$ ($2444\lambda \times 488\lambda$). | `07_figures/m4/floorplan_cla4_reg.png` |
| I.8 | Complete layout & extracted SPICE netlist | **REUSED & INDEPENDENTLY VERIFIED** | `03_magic/cells/cla4_reg.mag`<br>`04_postlayout/cla4_reg_pex.sp` | `magic -dnull -noconsole` extraction | `04_postlayout/cla4_reg_pex.sp` | Extracted netlist contains all devices + parasitic capacitors. DRC = 0 errors. | `07_figures/m4/floorplan_cla4_reg.png` |
| I.9 | Critical path identification ($t_{pd,\max}$) | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/cla/reg_crit_T751.sp`<br>`02_spice/cla/run_cla.py` | `python3 02_spice/cla/run_cla.py crit 751` | `logs/m2/reg_crit_T751.log` | Critical sequence: $A=15, B=0, C_0: 0\to 1$.<br>Schematic $t_{pd,\max} = 555.2\,\text{ps}$.<br>Post-layout $t_{pd,\max} \approx 732.1\,\text{ps}$. | `07_figures/m2/fig_M2_reg_crit.png` |
| I.10 | Maximum clock frequency ($f_{\max}$) | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/cla/run_cla.py`<br>`04_postlayout/run_post.py` | Timing calculation & SPICE verification | `logs/m2/reg_crit_T751.log`<br>`logs/m4/post_worst.json` | **Assignment Formula**: Sch $1567\,\text{MHz}$ / Post $1185\,\text{MHz}$.<br>**Sync Formula**: Sch $1332\,\text{MHz}$ ($751\,\text{ps}$) / Post $1017\,\text{MHz}$ ($983\,\text{ps}$). | `07_figures/m2/fig_M2_reg_crit.png` |
| I.11 | Power analysis & PDP at $f_{\max}$ | **COMPLETED & INDEPENDENTLY VERIFIED** (sch) / **REUSED** (pex) | `02_spice/cla/reg_power_T751.sp`<br>`04_postlayout/post_power_T983.sp` | `ngspice -b 02_spice/cla/reg_power_T751.sp` | `logs/m2/reg_crit_T751.log`<br>`logs/m4/post_power_T983.log` | Schematic $P_{\text{avg}} = 4.378\,\text{mW}$ @ 1 GHz, $\text{PDP} = 3.25\,\text{pJ}$.<br>Post-layout $P_{\text{avg}} = 6.081\,\text{mW}$ @ 1 GHz, $\text{PDP} = 4.55\,\text{pJ}$. | `07_figures/m2/fig_M2_reg_func.png` |

---

### Part II: 8-Bit SIMD-Reconfigurable Adder (30 Marks)

| Item # | Official Requirement | Status Classification | Exact Source File | Execution / Verification Command | Result / Log File | Actual Measured Values | Figure / Waveform Reference |
|---|---|---|---|---|---|---|---|
| II.1 | 2x CLA4 SIMD Architecture | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/integration/simd8.sp`<br>`02_spice/lib/simd.sp` | SPICE syntax & structural check | `02_spice/lib/simd.sp` | CLA0 (low 4 bits), CLA1 (high 4 bits), 432T total | `07_figures/m4/floorplan_simd8.png` |
| II.2 | Carry-Gating Cell Implementation | **COMPLETED & INDEPENDENTLY VERIFIED** | `02_spice/gates/cgate.sp` | Netlist & logic analysis | `02_spice/gates/cgate.sp` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$. 8T total ($\text{INV}+\text{NAND2}+\text{INV}$). Stack = 2. | `07_figures/m4/lay_cgate.png` |
| II.3 | Post-layout simulation of Mode 0 and 1 | **COMPLETED & INDEPENDENTLY VERIFIED** (sch) / **REUSED** (pex) | `04_postlayout/run_simd.py`<br>`04_postlayout/simd8_pex.sp` | `python3 04_postlayout/run_simd.py func sch` | `logs/m4/simd_sch_simd8_m0.log`<br>`logs/m4/simd_sch_simd8_m1.log` | Mode 0 worst $t_{pd} = 929.1\,\text{ps}$ (sch) / $1198.8\,\text{ps}$ (pex).<br>Mode 1 worst $t_{pd} = 486.5\,\text{ps}$ (sch) / $602.8\,\text{ps}$ (pex). | `07_figures/m4/floorplan_simd8.png` |
| II.4a | Delay penalty vs. direct CLA8 ($\Delta t_{pd}$) | **COMPLETED & INDEPENDENTLY VERIFIED** | `04_postlayout/simd_tpd_sch_*.sp` | `python3 04_postlayout/run_simd.py tpd sch` | `logs/m4/simd_sch_tpd.log` | Vector $A=\text{FF}, B=00, C_{in0}: 0\to 1$ to $S_7$:<br>Baseline CLA8: $786.4\,\text{ps}$ (sch) / $1003.0\,\text{ps}$ (pex).<br>SIMD Mode 0: $808.7\,\text{ps}$ (sch) / $1029.3\,\text{ps}$ (pex).<br>Delay Penalty: **$+2.8\%$** (sch) / **$+2.6\%$** (pex). | `07_figures/m4/floorplan_simd8.png` |
| II.4b | Power penalty over 10 clock cycles | **COMPLETED & INDEPENDENTLY VERIFIED** (sch) / **REUSED** (pex) | `04_postlayout/simd_power_*.sp` | `python3 04_postlayout/run_simd.py power sch 1100` | `logs/m4/simd_sch_power.log`<br>`logs/m4/simd_post_power.log` | Baseline CLA8: $1.353\,\text{mW}$.<br>SIMD Mode 0: $1.372\,\text{mW}$ (Penalty: **$+1.3\%$**).<br>SIMD Mode 1: $1.191\,\text{mW}$ (Savings: **$-12.3\%$**). | `07_figures/m4/floorplan_simd8.png` |
| II.4c | Energy-Delay Product (EDP) | **COMPLETED & INDEPENDENTLY VERIFIED** | `04_postlayout/run_simd.py` | EDP formula: $P_{\text{avg}} \times t_{pd}^2$ | `logs/m4/simd_edp.log` | Baseline CLA8: $1361.1\,\text{fJ}\cdot\text{ns}$ (pex).<br>SIMD Mode 0: $1450.9\,\text{fJ}\cdot\text{ns}$ (pex).<br>EDP Penalty: **$+6.6\%$**. | `07_figures/m4/floorplan_simd8.png` |

---

### Part III: Verilog & FPGA Implementation (30 Marks)

| Item # | Official Requirement | Status Classification | Exact Source File | Execution / Verification Command | Result / Log File | Actual Measured Values | Figure / Waveform Reference |
|---|---|---|---|---|---|---|---|
| III.1 | Behavioural & Structural Verilog HDL | **REUSED & INDEPENDENTLY VERIFIED** | `05_verilog/rtl/*.v`<br>`05_verilog/behavioral/*.v` | `iverilog -o sim/tb_cla4.vvp ...` | Terminal stdout | 30 / 30 instances match SPICE. Behavioral and structural models verified. | `05_verilog/figures/fig_M3_simd8_top.png` |
| III.2 | Exhaustive testbench verification | **COMPLETED & INDEPENDENTLY VERIFIED** | `05_verilog/tb/tb_cla4.v`<br>`05_verilog/tb/tb_simd8.v` | `vvp sim/tb_cla4.vvp`<br>`vvp sim/tb_simd8.vvp` | `05_verilog/logs/cla4.log`<br>`05_verilog/logs/simd8.log` | `cla4`: 512 / 512 passed (0 errors).<br>`cla4_top`: 520 / 520 passed.<br>`simd8`: 262,144 / 262,144 passed.<br>`simd8_top`: 262,152 passed. | `05_verilog/figures/fig_M3_simd8_top.png` |
| III.3 | FPGA synthesis & timing closure | **IN PROGRESS** | `06_fpga/scripts/build.tcl`<br>`06_fpga/constraints/*.xdc` | Vivado batch synthesis script ready | `06_fpga/logs/` (pending execution) | Target: Spartan-7 `XC7S50-1CSGA324C`. TCL batch flow prepared. | `06_fpga/` |
| III.4 | Bitstream & hardware oscilloscope validation | **NOT STARTED** | Board hardware: Digilent Boolean Board | Vivado Hardware Manager programming | Hardware oscilloscope capture | Scheduled for hardware lab sessions (17–22 Nov 2026). | Lab oscilloscope waveforms (to be attached in final report) |
