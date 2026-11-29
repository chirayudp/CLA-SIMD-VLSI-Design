# Evidence Index: Slide-to-Asset Mapping

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

This index maps presentation slides to their underlying SPICE netlists, layout files, Verilog modules, simulation logs (`[TO BE MEASURED]` until executed), and original figure placeholders.

---

| Slide # | Slide Title | Primary Source File(s) | Associated Simulation / Audit Log | Image / Waveform Placeholder | Code / Equation Reference |
|---|---|---|---|---|---|
| **01** | Title & Project Metadata | `README.md` | None | None (Title banner layout) | Course metadata |
| **02** | Project Objective & Deliverables | `Course_project_vlsid2026_Due1Dec2026.pdf` | None | None | Assignment handout specs |
| **03** | Official Assignment Scope & Marks Distribution | `Course_project_vlsid2026_Due1Dec2026.pdf` | None | None | 40 / 30 / 30 Marks breakdown |
| **04** | Overall Registered Architecture | `02_spice/integration/cla4_reg.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Handout Fig. 1(i) composition |
| **05** | Literature Review & Architecture Selection | `08_report/presentation_source/05_literature_review.md` | None | None (Comparative table) | CLA, prefix grouping, carry-gating citations |
| **06** | CLA Mathematical Foundation & Stack $\le 2$ Logic | `02_spice/cla/carry4.sp` | None | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | $g_i, t_i, G_{21}, T_{21}, c_1..c_4$ equations |
| **07** | Transistor-Level Gate Library (Stack $\le 2$) | `02_spice/gates/*.sp`<br>`02_spice/lib/cla.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | AOI21, OAI21, AOI22, MAJ subcircuits |
| **08** | SPICE Simulation Methodology & Testbench Design | `02_spice/testbenches/*.sp`<br>`02_spice/cla/run_cla.py` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | FO1 loading, negative testing |
| **09** | Primitive Gate Results & Input Arc Asymmetry | `02_spice/gates/inv.sp`<br>`nand2.sp`<br>`nor2.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | NOR2 Pin B vs Pin A asymmetry |
| **10** | Alternative Topology Comparison (Static vs TG XOR) | `02_spice/gates/xor2.sp`<br>`02_spice/alternatives/xor2_tg.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 10T Static vs 8T TG comparison |
| **11** | D Flip-Flop Design & Bisection Characterization | `02_spice/flipflop/dff.sp`<br>`02_spice/flipflop/run_dff.py` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | $+10\%~t_{cq}$ bisection method |
| **12** | Complete CLA4 Integration & Exhaustive SPICE | `02_spice/cla/cla4.sp`<br>`02_spice/integration/cla4_reg.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 512-vector exhaustive check |
| **13** | Critical Path Analysis & Maximum Frequency | `02_spice/cla/reg_crit_T751.sp`<br>`02_spice/cla/run_cla.py` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Transition $A=15, B=0, C_0: 0\to 1$ |
| **14** | MAGIC Technology & Layout Methodology | `01_tech/SCN6M_DEEP.09.tech27`<br>`03_magic/` | `03_magic/results/VERIFICATION_STATUS.md` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | SCMOS Deep rules, $79\lambda$ pitch |
| **15** | Individual Cell Layouts (INV, NAND2, NOR2, DFF) | `03_magic/cells/*.mag` | `03_magic/scripts/run_drc_all.tcl` (`[TO BE MEASURED]`) | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Leaf & DFF layouts |
| **16** | Layout vs. Schematic (LVS) & Parasitic Extraction | `03_magic/scripts/run_extract_all.tcl` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Fresh `ext2spice` & NetGen LVS |
| **17** | Complete Registered CLA Chip Floorplan | `03_magic/cells/cla4_reg.mag` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 4-row floorplan, 9 input DFFs, CLA, 5 output DFFs |
| **18** | 8-Bit SIMD Reconfigurable Architecture | `02_spice/integration/simd8.sp`<br>`02_spice/gates/cgate.sp` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$ |
| **19** | SIMD Mode 0 and Mode 1 Functional Verification | `04_postlayout/run_simd.py` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Mode 0 vs Mode 1 verification |
| **20** | SIMD Performance Overhead & PPA Analysis | `04_postlayout/run_simd.py` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Delay/power/EDP overhead |
| **21** | Structural & Behavioral Verilog Implementation | `05_verilog/rtl/*.v`<br>`05_verilog/behavioral/*.v` | `05_verilog/VERILOG_VERIFICATION.md` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 1-to-1 gate mapping with SPICE |
| **22** | Verilog Simulation & Waveform Verification | `05_verilog/tb/tb_cla4.v`<br>`05_verilog/tb/tb_simd8.v` | `[TO BE MEASURED]` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | 512 (CLA4) and 262k (SIMD8) vectors |
| **23** | Synthesis & FPGA Implementation Status | `06_fpga/scripts/build.tcl`<br>`06_fpga/constraints/*.xdc` | `06_fpga/FPGA_STATUS.md` | `[PLACEHOLDER: Original figure to be captured by Chirayu D P]` | Spartan-7 `xc7s50csga324-1` (Vivado/HW blocked) |
| **24** | Error Register, Corrections & Known Limitations | `08_report/presentation_source/04_error_register.md` | `PROVENANCE_AUDIT.md` | Error tracking table | Fixed bugs & blocked items |
| **25** | Roadmap & Conclusion | `08_report/presentation_source/06_future_work.md` | None | Honest status table | Verified vs pending vs blocked |
