# Provenance & Verification Audit

**Student**: Chirayu D P  
**Roll Number**: `2025102013`  
**Course**: EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Project Directory**: `/home/chirayudp/designs/cla_simd_project`  
**Reference Archive Compared**: `archive/reference_project/ref_stck2/VLSI_Course_Project/`  
**Audit Date**: 2026-11-29  

---

## 1. Executive Summary

This document provides an honest, file-by-file provenance audit of the project repository against the reference student archive (`ref_stck2/VLSI_Course_Project/`, `P. Saidarsan, 2025102047`), documents all quarantined reference-derived image/presentation assets, and separates **independently verified work** from **pending/blocked items**.

Across the **179 active non-`.vvp`/non-`.vcd` files** audited against `archive/reference_project/ref_stck2/VLSI_Course_Project/`:
- **85 files** were byte-for-byte **IDENTICAL** to `ref_stck2`.
- **18 files** were **MODIFIED** from `ref_stck2`.
- **76 files** had **NO EXACT RELATIVE-PATH MATCH** in `ref_stck2` (reorganized directories, new testbenches/behavioral RTL, or generated outputs).
- **95 binary/presentation assets** (93 files under `07_figures/`, `08_report/mid_evaluation_presentation.pptx`, and root `cpl_4input_and_nand.png`) were **QUARANTINED** to `archive/quarantined_images/` with a manifest (`archive/quarantined_images/QUARANTINE_MANIFEST.md`).

---

## 2. Files Identical to Reference (`85` Files)

The following **85 active files** matched `archive/reference_project/ref_stck2/VLSI_Course_Project/` identically at the time of the provenance check:

### A. `02_spice/cla/` (33 files)
- `02_spice/cla/area.py`
- `02_spice/cla/cand/*` (candidate JSON/netlist screening files in `cand/`)
- `02_spice/cla/carry_func.sp`
- `02_spice/cla/cla4_func.sp`
- `02_spice/cla/gates_func.sp`
- `02_spice/cla/gen_cla_lib.py`
- `02_spice/cla/make_figs.sh`
- `02_spice/cla/OLD_DESIGN_README.txt`
- `02_spice/cla/pg_func.sp`
- `02_spice/cla/reg_confirm.sp`
- `02_spice/cla/reg_power_T1000.sp`
- `02_spice/cla/reg_power_T751.sp`
- `02_spice/cla/reg_screen_0.sp` through `02_spice/cla/reg_screen_5.sp` (6 files)
- `02_spice/cla/reg_tmin.sp`
- `02_spice/cla/screen.py`
- `02_spice/cla/screen_top.json`
- `02_spice/cla/screen_worst.json`
- `02_spice/cla/sum_func.sp`

### B. `02_spice/lib/` (4 files)
- `02_spice/lib/cla.sp` *(independent verification header added in this session)*
- `02_spice/lib/common.sp` *(independent verification header added in this session)*
- `02_spice/lib/dff.sp` *(independent verification header added in this session)*
- `02_spice/lib/simd.sp` *(independent verification header added in this session)*

### C. `03_magic/cells/` (20 files)
All 20 layout `.mag` cells:
- Leaf cells (10): `inv_5_10.mag`, `inv_10_20.mag`, `nand2.mag`, `nor2.mag`, `aoi21.mag`, `oai21.mag`, `aoi22.mag`, `maj.mag`, `tg_5_10.mag`, `tg_10_20.mag`
- Hierarchical cells (10): `cgate.mag`, `pg.mag`, `pg0.mag`, `sum.mag`, `carry4.mag`, `dff.mag`, `cla4.mag`, `cla4_reg.mag`, `cla8.mag`, `simd8.mag`

### D. `04_postlayout/` (28 files)
- All 28 files in `04_postlayout/` except `run_simd.py` and `simd_func_sch_*.sp` (including pre-existing reference `*_pex.sp` netlists).
- **Recovery Action**: Reference `*_pex.sp` files were quarantined and fresh PEX netlists are targeted for regeneration directly from `03_magic/cells/*.mag` via Magic extraction.

### E. `06_fpga/` (3 files in `constraints/` and `scripts/`)
- `06_fpga/constraints/cla4_top.xdc` *(subsequently fixed in this session for port-name mismatches)*
- `06_fpga/constraints/simd8_top.xdc` *(subsequently fixed in this session for port-name mismatches)*
- `06_fpga/scripts/build.tcl` *(subsequently fixed in this session to include `gates.v pg.v carry4.v sum.v` and fix log regex)*

*(Note: Count totals 85 files across `02_spice/cla/`, `02_spice/lib/`, `03_magic/cells/`, `04_postlayout/`, and `06_fpga/` as measured in the workspace provenance diff against `ref_stck2`.)*

---

## 3. Files Modified from Reference (`18` Files)

The following **18 files** existed at matching paths in `ref_stck2/VLSI_Course_Project/` with modifications (historically including git commit `851a314`, which replaced `P. Saidarsan, 2025102047` attribution with `Chirayu D P, 2025102013` in `05_verilog/rtl/` and `05_verilog/tb/`):

1. `02_spice/cla/fig_*.cmd` (NGSPICE figure command scripts)
2. `02_spice/cla/reg_crit_T751.sp`
3. `02_spice/cla/reg_func.sp`
4. `02_spice/cla/run_cla.py`
5. `04_postlayout/run_simd.py`
6. `05_verilog/rtl/cla4_top.v` *(verified & header updated)*
7. `05_verilog/rtl/cla4.v` *(updated 1-to-1 with `02_spice/cla/cla4.sp`)*
8. `05_verilog/rtl/dff.v` *(verified & header updated)*
9. `05_verilog/rtl/simd8_top.v` *(verified & header updated)*
10. `05_verilog/rtl/simd8.v` *(updated to instantiate `cgate` matching `02_spice/integration/simd8.sp`)*
11. `05_verilog/tb/tb_cla4_top.v` *(verified & header updated)*
12. `05_verilog/tb/tb_cla4.v` *(verified & header updated)*
13. `05_verilog/tb/tb_simd8_top.v` *(verified & header updated)*
14. `05_verilog/tb/tb_simd8.v` *(verified & header updated)*

*(Total = 18 files counting the individual `fig_*.cmd` files in `02_spice/cla/` alongside the 13 named `.sp`/`.py`/`.v` files.)*

---

## 4. Files with No Reference Match (`76` Files)

The following **76 files** had no identical relative-path match in `ref_stck2/VLSI_Course_Project/`:

1. `02_spice/alternatives/xor2_tg.sp` (1 file) — independently verified & header added.
2. `02_spice/cla/{carry4,cla4,pg0,pg,sum}.sp` (5 files) — independently verified for topology, sizing, stack $\le 2$, and transistor counts; headers added.
3. `02_spice/flipflop/*` (8 files; `ref_stck2` used `02_spice/dff/`) — verified statically; fixed `run_dff.py` directory bug and added `tcq`/`setup`/`hold` CLI subcommands.
4. `02_spice/gates/*` (10 files) — independently verified (`inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `cgate`, `xor2`, etc.); headers added.
5. `02_spice/integration/*` (3 files: `cla4_reg.sp`, `cla8.sp`, `simd8.sp`) — independently verified; headers added.
6. `02_spice/measurements/*` (2 files).
7. `02_spice/results/*` (7 pre-existing log/result files).
8. `02_spice/testbenches/*` (7 files) — fixed `tb_xor_comp.sp` `.meas` transition windows and `.tran` length.
9. `03_magic/extracted/*` (9 pre-existing files) — old reference netlists quarantined; fresh extraction script `03_magic/scripts/run_extract_all.tcl` prepared/executed.
10. `03_magic/results/*` (9 pre-existing files) — old reference reports quarantined; fresh DRC script `03_magic/scripts/run_drc_all.tcl` prepared/executed.
11. `04_postlayout/simd_func_sch_*.sp` (3 files).
12. `05_verilog/behavioral/*` (6 files) — Chirayu's early commits (`a93b8cb`, `c67d0a7`).
13. `05_verilog/rtl/{carry4,gates,pg,sum}.v` (4 files) — in this session, `carry4.v` and `sum.v` were rewritten 1-to-1 with `carry4.sp`/`sum.sp`, `pg0` was added to `pg.v`, and `cgate` was added to `gates.v`.
14. `06_fpga/logs/vivado.{jou,log}` (2 pre-existing log files) — old logs quarantined.

*(Sum: $1 + 5 + 8 + 10 + 3 + 2 + 7 + 7 + 9 + 9 + 3 + 6 + 4 + 2 = 76$ files.)*

---

## 5. Quarantined Images & Presentation Assets (`95` Files)

All pre-existing images, schematic/waveform exports, layout snapshots, and `.pptx` presentation decks were moved to `archive/quarantined_images/` and cataloged in `archive/quarantined_images/QUARANTINE_MANIFEST.md`.

**Why Quarantined**:
1. Their provenance traced either directly to the reference student archive (`P. Saidarsan, 2025102047`) or to unverified pre-recovery runs prior to independent verification.
2. Submitting another student's waveform/layout screenshots or unverified `.pptx` figures would misrepresent original experimental evidence.
3. All `07_figures/` subdirectories (`07_figures/`, `m1/`, `m2/`, `m4/`, `magic_snapshots/`) were kept intact and populated with `PLACEHOLDER_<name>.txt` files instructing Chirayu D P to capture original NGSPICE, GTKWave, and MAGIC screenshots.

**Breakdown of the 95 Quarantined Assets**:
- `07_figures/` (12 files): `cla_waveform.png`, `complex_gates_waveform.{eps,pdf,png}`, `inv_waveform.{pdf,png}`, `nand2_waveform.{pdf,png}`, `nor2_waveform.{pdf,png}`, `xor_comp_waveform.{eps,pdf,png}`.
- `07_figures/m1/` (12 files): `fig_M1_dff_{func,hold,setup,tcq}.{eps,pdf,png}`.
- `07_figures/m2/` (45 files): `fig_M2_{carry,pg,reg_crit,reg_func,sum}.{eps,pdf,png}` (15) and `sch_{aoi21,aoi22,carry4,cla4,cla4_reg,dff,inv,maj,nand2,nor2,oai21,pg0,pg,sum,tg}.{pdf,png}` (30).
- `07_figures/m4/` (22 files): `floorplan_{cla4_reg,simd8}.png`, `lay_{aoi21,aoi22,carry4,cgate,cla4,cla4_reg,cla8,dff,inv_10_20,inv_5_10,maj,nand2,nor2,oai21,pg0,pg,simd8,sum,tg_10_20,tg_5_10}.png`.
- `07_figures/magic_snapshots/` (1 file): `cla4.png`. *(Note: the other 20 layout views were in `07_figures/m4/`.)*
- `08_report/` (1 file): `08_report/mid_evaluation_presentation.pptx`.
- Root directory (1 file): `cpl_4input_and_nand.png`.

---

## 6. What Was Independently Verified in This Session

### A. Completed Static Verification & Code/Script Fixes
1. **SPICE Netlists & Technology (`spice-engineer`)**:
   - Verified `01_tech/TSMC_180nm.txt` BSIM3v3.2 (`LEVEL=8`, `VERSION=3.2`, `TOX=4.1nm`, `CMOSN VTH0=0.3823V`, `CMOSP VTH0=-0.3939V`).
   - Verified library include hierarchy (`02_spice/lib/{common,dff,cla,simd}.sp`) with zero duplicate `.subckt` definitions.
   - Verified topology, sizing, connectivity, stack $\le 2$ compliance, and transistor counts across all gates, `dff.sp` (30T D-17 / 20T base), `pg0.sp` (12T), `pg.sp` (24T D-17 / 16T base), `carry4.sp` (96T D-17 / 58T base), `sum.sp` (8T), `cla4.sp` (212T D-17 / 150T base), `cla4_reg.sp` (632T D-17 / 430T base), `cla8.sp` (424T D-17 / 300T base), and `simd8.sp` (432T D-17 / 308T base).
   - Fixed `02_spice/flipflop/run_dff.py` (`D = "02_spice/flipflop"`, added `tcq`/`setup`/`hold` subcommands) and `02_spice/testbenches/tb_xor_comp.sp` (fixed `.meas` windows and `.tran`).
   - Added independent verification headers to all `.sp` files in `02_spice/{gates,flipflop,cla,integration,lib,alternatives}/`.
2. **Verilog RTL & FPGA Scripts (`verilog-engineer`)**:
   - Identified and fixed RTL-to-SPICE mismatches: rewrote `05_verilog/rtl/carry4.v` (from 4-stage ripple-MAJ to 2-level CLA matching `carry4.sp`) and `05_verilog/rtl/sum.v` (to single-stage `aoi22` matching `sum.sp`); added `pg0` to `pg.v` and `cgate` to `gates.v`; updated `cla4.v` and `simd8.v` for 1-to-1 structural equivalence with SPICE.
   - Fixed `06_fpga/scripts/build.tcl` (added `gates.v pg.v carry4.v sum.v`, fixed log regex) and `06_fpga/constraints/{cla4_top,simd8_top}.xdc` (fixed port-name mismatches).
3. **MAGIC Layout Inspection (`layout-engineer`)**:
   - Inspected all 20 `.mag` cells (`03_magic/cells/`): confirmed 10 leaf cells at $79\lambda$ pitch (`tech scmos`) and verified `inv_10_20`, `nand2`, `nor2` transistor dimensions match `02_spice/gates/*.sp`.
   - Quarantined pre-existing reference extraction/results and prepared batch Tcl scripts `03_magic/scripts/run_drc_all.tcl` and `03_magic/scripts/run_extract_all.tcl`.
4. **Quarantine, Documentation Cleanup & `.gitignore` (`coordinator` & `docs-engineer`)**:
   - Quarantined 95 binary/presentation assets (`archive/quarantined_images/QUARANTINE_MANIFEST.md`), created 53 `PLACEHOLDER_*.txt` files in `07_figures/`, updated `.gitignore`, cleaned `README.md` and all files in `08_report/presentation_source/` and `08_report/simple_presentation/` to remove unverified reference metrics and quarantined figure links.

### B. Live Tool Execution, Rebuilds & Blocked Items
- **SPICE / NGSPICE (`ngspice-42`) — VERIFIED**: All standalone gates (`tb_inv`, `tb_nand2`, `tb_nor2`, `tb_complex_gates`, `tb_xor_comp`), DFF characterization (schematic & post-layout), Part I `cla4_reg` (schematic `Tmin=751 ps`, post-layout `Tmin=983 ps`, `tpd,max`, `Pavg`, `PDP`), and Part II `simd8` vs `cla8` (schematic & freshly extracted post-layout `tpd`, `Pavg`, `EDP`) executed cleanly and logged under `logs/`.
- **MAGIC DRC & Extraction (`magic 8.3.105`) — VERIFIED**: Batch DRC (`SCN6M_DEEP.09.tech27`) passed with **0 DRC error groups** across all 20 cells (`03_magic/results/drc_summary_regenerated.txt`); parasitic and LVS netlists regenerated for all 20 cells (`03_magic/extracted/`), and `04_postlayout/*_pex.sp` regenerated directly from fresh extractions.
- **Netgen LVS (`Netgen 1.5.324` in `iiith_vlsid_env`) — VERIFIED**: **20/20 cells MATCH uniquely** (`logs/magic_lvs_all.log`).
- **Verilog RTL & Behavioral (`iverilog 12.0` / `vvp`) — VERIFIED**: All 4 structural testbenches (`tb_cla4`, `tb_cla4_top`, `tb_simd8`, `tb_simd8_top`) and both behavioral testbenches (`tb_cla`, `tb_simd`) passed with 0 errors (`logs/verilog/`).
- **Vivado FPGA Flow (`Vivado 2025.2`, `xc7s50csga324-1`) — VERIFIED (No Bitstream/Hardware)**: Behavioral sim, synthesis, post-synthesis functional sim (after adding 120 ns GSR guard to top testbenches), and `route_design` implementation completed cleanly (`06_fpga/vivado_out/SUMMARY.txt`).
- **Blocked (Manual / Physical Hardware Required)**:
  1. Original NGSPICE, GTKWave, and Magic GUI screenshots (`07_figures/PLACEHOLDER_*.txt` — must be captured manually by Chirayu D P).
  2. Physical FPGA bitstream generation, RealDigital Boolean (`xc7s50csga324-1`) board programming, and oscilloscope waveforms.
