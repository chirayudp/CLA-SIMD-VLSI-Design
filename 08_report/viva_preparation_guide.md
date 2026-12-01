# Viva Preparation & Project Status Guide (Honest Audit)

**Student**: Chirayu D P (`2025102013`)  
**Course**: EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Project**: Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180nm CMOS (`VDD = 1.8 V`)  

---

## 1. What Has Been Independently Verified & Executed

1. **SPICE Netlists & NGSPICE Simulations (`ngspice-42`, `TSMC_180nm.txt`)**:
   - All subcircuits in `02_spice/` verified for topology, sizing, connectivity, stack $\le 2$, and transistor counts (`cla4` = 212T, `cla4_reg` = 632T, `cla8` = 424T, `simd8` = 432T).
   - Fixed `02_spice/flipflop/run_dff.py`, `04_postlayout/run_dff_post.py`, and `02_spice/testbenches/tb_xor_comp.sp`.
   - Executed standalone gates (`logs/spice/`), DFF characterization (schematic & post-layout), Part I `cla4_reg` (`Tmin = 751 ps` schematic / `983 ps` post-layout), and Part II `simd8` vs `cla8` (`+2.6%` post-layout delay penalty, `-12.3%` Mode 1 power savings at $T=1400\,\text{ps}$).
2. **MAGIC Physical Verification (`Magic 8.3.105`, `Netgen 1.5.324`)**:
   - **DRC (`SCN6M_DEEP.09.tech27`)**: **0 DRC error groups** across all 20 cells (`03_magic/results/drc_summary_regenerated.txt`).
   - **Extraction**: Freshly re-extracted all 20 cells (`03_magic/extracted/`) and regenerated `04_postlayout/{dff,cla4,cla4_reg,cla8,simd8}_pex.sp`.
   - **LVS**: **20/20 cells MATCH uniquely** in Netgen (`logs/magic_lvs_all.log`).
3. **Verilog RTL & Behavioral HDL (`iverilog 12.0` / `vvp`)**:
   - Rewrote `05_verilog/rtl/carry4.v` and `sum.v` and updated `gates.v`, `pg.v`, `cla4.v`, `simd8.v` for exact 1-to-1 structural equivalence with SPICE.
   - All 4 structural testbenches (`tb_cla4`, `tb_cla4_top`, `tb_simd8`, `tb_simd8_top`) and both behavioral testbenches (`tb_cla`, `tb_simd`) pass with 0 errors (`logs/verilog/`).
4. **Vivado FPGA Synthesis & Implementation (`Vivado 2025.2`, `xc7s50csga324-1`)**:
   - Fixed `06_fpga/scripts/build.tcl`, `06_fpga/constraints/*.xdc`, and added 120 ns GSR reset guard to `tb_cla4_top.v` and `tb_simd8_top.v`.
   - Behavioral `xsim`, synthesis, post-synthesis functional `xsim`, and `route_design` implementation all PASS (`06_fpga/vivado_out/SUMMARY.txt`).

---

## 2. Pending Manual Work (Action Required by Chirayu D P)

1. **Capture Original Figures into `07_figures/`** (replacing `PLACEHOLDER_*.txt` files):
   - **NGSPICE plots**: Run interactive `ngspice` (using `set curplottitle="Chirayu-2025102013-..."` per assignment Instruction 4) and save screenshots of gate, DFF, `cla4_reg`, and `simd8` waveforms.
   - **GTKWave screenshots**: Open `05_verilog/sim/tb_cla4_top.vcd` and `05_verilog/sim/tb_simd8_top.vcd` in `gtkwave` and capture annotated screenshots.
   - **MAGIC layout screenshots**: Open `03_magic/cells/*.mag` with `magic -T ../../01_tech/SCN6M_DEEP.09.tech27 <cell>.mag` and capture layout & floorplan views.
2. **Assemble Final PDF (`Chirayu D P 2025102013.pdf`)**: Insert your original captures into `08_report/TECHNICAL_REPORT.md` / presentation slides.

---

## 3. Blocked Hardware Tasks

- **Physical Spartan-7 FPGA Hardware, Oscilloscope & Logic Analyzer Verification**: Bitstreams (`06_fpga/vivado_out/cla4_top.bit`, `simd8_top.bit`) are generated and DRC-clean via `06_fpga/scripts/gen_bitstream.tcl`. Physical board pin check against the lab master XDC, FPGA programming via Hardware Manager, oscilloscope waveform capture, and 8-channel 24 MHz USB logic analyzer traces (`work/w5_fpga/HARDWARE_VALIDATION_PLAN.md`) remain **BLOCKED** pending physical lab hardware access.

## 3A. Phase 2 Engineering Deep-Dives (`08_report/` & `work/`)

- [`08_report/CLA4_GATE_DIAGRAM.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/CLA4_GATE_DIAGRAM.md): Complete 1-to-1 gate-level diagram and netlist cross-reference of `cla4_reg`.
- [`08_report/OPTIMIZATION_JUSTIFICATION.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/OPTIMIZATION_JUSTIFICATION.md): Consolidated evidence from T1 (`work/w1_logic_opt/`), T2 (`work/w2_timing/`), T3 (`work/w3_undervoltage/`), and T4 (`work/w4_magic/`).
- [`08_report/VIVA_QA_BANK.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/VIVA_QA_BANK.md): Comprehensive 30-question viva Q&A bank grounded in local simulation and physical verification measurements.

---

## 4. Key Architecture Talking Points for Viva

1. **Why Stack $\le 2$?** Series chains of 3+ MOSFETs increase body effect and quadratic RC delay in 180 nm CMOS; factoring 4-bit carry lookahead via 2-bit groups (`G21`, `T21`, `G32`, `T32`) using `maj`, `oai21`, `aoi21`, `nor2` keeps every gate stack $\le 2$.
2. **Why `cgate` (`inv + nand2 + inv`, 8T)?** Forces `Cin1 = C4 & ~SIMD_MODE` cleanly with static rail-to-rail swing and only `+26.3 ps` (`+2.6%`) post-layout delay overhead on the 8-bit carry path.
3. **Why did `simd8` Mode 1 save `12.3%` power?** Gating `Cin1 = 0` prevents spurious carry transitions from CLA0 propagating into CLA1's carry tree and sum XORs.
4. **Why did Vivado post-synthesis `xsim` initially fail on vector 1 before our fix?** Xilinx `glbl.GSR` asserts reset for the first `100 ns`; adding `#120;` before the first pipeline vector resolved it cleanly.
