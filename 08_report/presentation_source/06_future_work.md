# Current Limitations, Open Issues & Final Submission Action Plan

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  
**Final Submission**: 1 December 2026, 18:00 hrs | Final Viva: 3–4 December 2026  

---

## 1. Technical Audit of Open Items & Blockers

### A. Live NGSPICE & Icarus Verilog Executions (`Pending`)
- **Status**: Static netlists, testbench fixes (`run_dff.py`, `tb_xor_comp.sp`, `tb_complex_gates.sp`), and structural Verilog 1-to-1 rewrites (`carry4.v`, `sum.v`, `pg.v`, `gates.v`, `cla4.v`, `simd8.v`) are complete, but live batch runs remain `[TO BE MEASURED]` until executed in an unblocked shell.
- **Action**: Run all NGSPICE decks (`tb_*.sp`, `run_dff.py`, `run_cla.py`, `run_simd.py`) and `iverilog`/`vvp` testbenches (`tb_cla4`, `tb_cla4_top`, `tb_simd8`, `tb_simd8_top`, plus `05_verilog/behavioral/`) and archive actual logs in `logs/`.

### B. MAGIC DRC, Fresh Parasitic Extraction & NetGen LVS (`Pending`)
- **Status**: Pre-existing reference results and extracted netlists were quarantined; batch scripts `03_magic/scripts/run_drc_all.tcl` and `03_magic/scripts/run_extract_all.tcl` are prepared for all 20 cells.
- **Action**: Run headless MAGIC DRC and `ext2spice` extraction across all 20 cells, run NetGen LVS comparing extracted netlists against SPICE schematics, and re-run post-layout SIMD/CLA4 SPICE simulations using the freshly extracted PEX netlists.

### C. Original Waveform & Layout Screenshots (`Blocked — Manual GUI Capture`)
- **Status**: All 95 reference-derived figures and `.pptx` files have been quarantined to `archive/quarantined_images/`. Placeholder files exist in `07_figures/` (`PLACEHOLDER_*.txt`).
- **Action**: Chirayu D P must personally launch NGSPICE/Python plotting, GTKWave, and Magic GUI to capture original screenshots into `07_figures/`.

### D. FPGA Synthesis & Physical Hardware Testing (`Blocked — Vivado & Lab Hardware`)
- **Status**: `06_fpga/scripts/build.tcl` and `06_fpga/constraints/{cla4_top,simd8_top}.xdc` have been corrected for `xc7s50csga324-1`, but Vivado is unavailable here and physical board testing requires the Spartan-7 hardware in lab.
- **Action**: Run `vivado -mode batch -source 06_fpga/scripts/build.tcl`, inspect LUT/FF utilization and 100 MHz WNS/WHS slack, program the Spartan-7 board, and capture hardware verification evidence.

### E. Multi-Corner PVT & Temperature Analysis (`Pending`)
- **Status**: Baseline testbenches target nominal TT ($1.8\,\text{V}, 27^\circ\text{C}$).
- **Action**: Add FF and SS corner sweeps across supply and temperature variations once nominal simulations are logged.
