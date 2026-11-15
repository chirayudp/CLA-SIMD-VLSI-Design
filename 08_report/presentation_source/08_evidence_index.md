# Evidence Index: Slide-to-Asset Mapping

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

This index explicitly maps each of the 25 presentation slides to its underlying SPICE netlists, layout files, Verilog modules, simulation logs, and image assets.

---

| Slide # | Slide Title | Primary Source File(s) | Associated Simulation Log | Image / Waveform Asset Path | Code Snippet Reference |
|---|---|---|---|---|---|
| **01** | Title & Project Metadata | `README.md`<br>`08_report/mid_evaluation_presentation.pptx` | None | None (Title banner layout) | Course metadata |
| **02** | Project Objective & Deliverables | `Course_project_vlsid2026_Due1Dec2026.pdf` | None | None | Assignment handout specs |
| **03** | Official Assignment Scope & Marks Distribution | `Course_project_vlsid2026_Due1Dec2026.pdf` | None | None | 40 / 30 / 30 Marks breakdown |
| **04** | Overall Registered Architecture | `02_spice/integration/cla4_reg.sp`<br>`08_report/architecture.md` | `logs/m2/reg_func_T1000.log` | `07_figures/m2/sch_cla4_reg.png` | Handout Fig. 1(i) composition |
| **05** | Literature Review & Architecture Selection | `08_report/presentation_source/05_literature_review.md` | `logs/m5/papers_read.log` | None (Structured comparative table) | Brent-Kung, Nagendra, Zimmermann citations |
| **06** | CLA Mathematical Foundation & Stack $\le 2$ Logic | `08_report/equations.md`<br>`02_spice/cla/carry4.sp` | None | `07_figures/m2/sch_carry4.png` | $g_i, t_i, G_{21}, T_{21}, c_1..c_4$ equations |
| **07** | Transistor-Level Gate Library (Stack $\le 2$) | `02_spice/gates/*.sp`<br>`02_spice/lib/cla.sp` | `02_spice/results/tb_complex_gates.log` | `07_figures/m2/sch_aoi21.png`<br>`07_figures/m2/sch_oai21.png` | AOI21, OAI21, AOI22, MAJ subcircuits |
| **08** | SPICE Simulation Methodology & Testbench Design | `02_spice/testbenches/*.sp`<br>`02_spice/cla/run_cla.py` | `logs/m2/gates_func.log` | `07_figures/m2/fig_M2_pg.png` | FO1 loading, 50 ps slew, negative testing |
| **09** | Primitive Gate Results & Input Arc Asymmetry | `02_spice/gates/inv.sp`<br>`nand2.sp`<br>`nor2.sp` | `02_spice/results/tb_inv.log`<br>`tb_nand2.log`<br>`tb_nor2.log` | `07_figures/inv_waveform.png`<br>`07_figures/nand2_waveform.png`<br>`07_figures/nor2_waveform.png` | NOR2 $22.3\%$ faster Arc B demonstration |
| **10** | Alternative Topology Comparison (Static vs TG XOR) | `02_spice/gates/xor2.sp`<br>`02_spice/alternatives/xor2_tg.sp` | `02_spice/results/tb_xor_comp.log` | `07_figures/xor_comp_waveform.png` | 10T Static vs 8T TG comparison |
| **11** | D Flip-Flop Design & Bisection Characterization | `02_spice/flipflop/dff.sp`<br>`02_spice/flipflop/run_dff.py` | `logs/m1/dff_tcq_r.log`<br>`logs/m1/dff_setup_f.log`<br>`logs/m1/dff_hold_f.log` | `07_figures/m1/fig_M1_dff_tcq.png`<br>`07_figures/m1/fig_M1_dff_setup.png` | Bisection method, setup ($58.3\,\text{ps}$), hold ($24.5\,\text{ps}$) |
| **12** | Complete CLA4 Integration & Exhaustive SPICE | `02_spice/cla/cla4.sp`<br>`02_spice/integration/cla4_reg.sp` | `logs/m2/cla4_func.log`<br>`logs/m2/reg_func_T1000.log` | `07_figures/m2/fig_M2_reg_func.png` | 512 exhaustive vectors (10,240 points), 0 errors |
| **13** | Critical Path Analysis & Maximum Frequency | `02_spice/cla/reg_crit_T751.sp`<br>`02_spice/cla/run_cla.py` | `logs/m2/reg_crit_T751.log` | `07_figures/m2/fig_M2_reg_crit.png` | Transition $A=15, B=0, C_0: 0\to 1$, $f_{\max}=1332\,\text{MHz}$ |
| **14** | MAGIC Technology & Layout Methodology | `01_tech/SCN6M_DEEP.09.tech27`<br>`03_magic/` | `03_magic/results/*_flow_report.txt` | `07_figures/m4/lay_inv_10_20.png` | SCMOS Deep rules, $79\lambda$ pitch, continuous rails |
| **15** | Individual Cell Layouts (INV, NAND2, NOR2, DFF) | `03_magic/cells/*.mag` | `logs/stage_b_drc_validation.log` | `07_figures/m4/lay_nand2.png`<br>`07_figures/m4/lay_nor2.png`<br>`07_figures/m4/lay_dff.png` | DRC = 0 errors across all 11 library cells |
| **16** | Layout vs. Schematic (LVS) & Parasitic Extraction | `03_magic/results/*_lvs.rpt`<br>`04_postlayout/*_pex.sp` | `03_magic/results/*_lvs.rpt` | `03_magic/results/nor2_lvs.rpt` | Bijective pin mapping, device counts, extracted caps |
| **17** | Complete Registered CLA Chip Floorplan | `03_magic/cells/cla4_reg.mag` | `03_magic/cells/cla4_reg.mag` | `07_figures/m4/floorplan_cla4_reg.png` | $220 \times 44\,\mu\text{m}$, 9 input DFFs, CLA, 5 output DFFs |
| **18** | 8-Bit SIMD Reconfigurable Architecture | `02_spice/integration/simd8.sp`<br>`02_spice/gates/cgate.sp` | `02_spice/lib/simd.sp` | `07_figures/m4/floorplan_simd8.png` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$, 8T gating cell |
| **19** | SIMD Mode 0 and Mode 1 Functional Verification | `04_postlayout/run_simd.py`<br>`simd_tpd_sch_*.sp` | `logs/m4/simd_sch_simd8_m0.log`<br>`logs/m4/simd_sch_simd8_m1.log` | `07_figures/m4/floorplan_simd8.png` | 890 vectors verified per mode, Mode 1 isolated |
| **20** | SIMD Performance Overhead & PPA Analysis | `04_postlayout/run_simd.py` | `logs/m4/simd_sch_tpd.log`<br>`logs/m4/simd_sch_power.log` | `07_figures/m4/floorplan_simd8.png` | Delay penalty $+2.8\%$, power $+1.3\%$, Mode 1 saves $-12.3\%$ |
| **21** | Structural & Behavioral Verilog Implementation | `05_verilog/rtl/*.v`<br>`05_verilog/behavioral/*.v` | Terminal stdout | `05_verilog/rtl/cla4.v` | 1-to-1 gate mapping with SPICE subcircuits |
| **22** | Verilog Simulation & Waveform Verification | `05_verilog/tb/tb_cla4.v`<br>`05_verilog/tb/tb_simd8.v` | `05_verilog/logs/cla4.log`<br>`05_verilog/logs/simd8.log` | `05_verilog/figures/fig_M3_simd8_top.png` | Exhaustive 512 (CLA) and 262k (SIMD) vectors, 0 errors |
| **23** | Synthesis & FPGA Implementation Status | `06_fpga/scripts/build.tcl`<br>`06_fpga/constraints/*.xdc` | `06_fpga/` | `06_fpga/constraints/simd8_top.xdc` | Spartan-7 `XC7S50` target, pending lab hardware |
| **24** | Error Register, Corrections & Known Limitations | `08_report/presentation_source/04_error_register.md` | `logs/` | Error tracking table | 10 resolved errors, PVT & FPGA hardware roadmap |
| **25** | Roadmap to Final Submission & Conclusion | `08_report/presentation_source/06_future_work.md` | None | Milestone Gantt / schedule table | Milestones from 16 Nov to 1 Dec final submission |
