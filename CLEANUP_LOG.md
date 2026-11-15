# Workspace Cleanup Log & Verification Report

**Date**: 2026-11-15  
**Project**: Registered 4-Bit CLA Adder with 8-Bit SIMD Reconfigurability  
**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

---

## 1. Pre-Cleanup Backup Verification

Before any modification or cleanup, a full, non-destructive compressed archive of the entire repository was created:
- **Backup File**: `/home/chirayudp/designs/cla_simd_project_backup_fresh_20261115.tar.gz`
- **Backup Size**: 43 MB (uncompressed: ~160 MB)
- **Status**: Verified intact and readable.

---

## 2. Inventory of Changes: Files Moved to Archive

To preserve all historical work and reference material without cluttering the active project workspace, non-active assets were moved into `archive/`:

| Source Path | Archived Destination Path | Reason for Archiving |
|---|---|---|
| `ref_stck2/` (50 MB) | `archive/reference_project/` | External reference archive extracted during initial audit. Not part of active source tree; retained for historical reference. |
| `tasks/` | `archive/tasks/` | Early scratchpad task lists (`design_decisions.md`, `todo.md`) replaced by `viva_preparation_guide.md`. |
| `00_admin/` | `archive/admin/` | Internal agent rule files (`DESIGN_RULES.md`, `STATE.md`, `MASTER_PROMPT.md`). Not required for project demonstration. |
| `tools/` | `archive/tools/` | Automated batch helper utilities (`magic_flow.py`, `layoutlib.py`, `lvs.py`). Core verification scripts are now self-contained in `03_magic/scripts/`. |
| `04_postlayout/vlsz1_postlayout/` | `archive/vlsz1_postlayout/` | Historical "one-row" baseline layout experiment used for floorplan comparison. Active design uses the folded 4-row layout. |
| `04_postlayout/post_screen_*.sp/.json` | `archive/postlayout_screen/` | Intermediate sweep and screening decks generated during transistor sizing search. |
| `02_spice/plots/` | `archive/spice_plots/` | Duplicate copies of transient waveform plots. Canonical figures are consolidated in `07_figures/`. |
| `05_verilog/tb_simd8.vcd` (62 MB) | `archive/verilog_vcd/tb_simd8.vcd.gz` | Gzip-compressed from 62 MB down to 1.8 MB. Active VCD waveforms for CLA and SIMD top are retained in `05_verilog/`. |
| `08_report/architecture.md`, `equations.md`, `viva_notes.md`, `viva_cheat_sheet.md`, `HOW_TO_PRESENT.md`, `generate_presentation.py` | `archive/report_drafts/` | Superseded draft notes unified into the comprehensive `08_report/viva_preparation_guide.md`. |

---

## 3. Inventory of Changes: Files & Directories Safely Removed

| Path | Reason for Removal |
|---|---|
| `02_spice/tb/` | Empty directory from legacy directory structure. |
| `02_spice/logs/` | Empty directory; canonical logs are stored in `02_spice/results/` and `logs/`. |
| `02_spice/dff` | Redundant symlink pointing to canonical folder `02_spice/flipflop/`. |
| `02_spice/gates/tb_*.sp` | Duplicate copies of testbenches that already exist in `02_spice/testbenches/`. |
| `05_verilog/sim/cla_test` | Obsolete Linux ELF binary from early simulation tests. |
| `08_report/docs/` | Exact byte-for-byte duplicate of files in `08_report/`. |

---

## 4. Files Deliberately Retained Despite Looking Unnecessary

| File / Directory | Location | Engineering Reason for Retention |
|---|---|---|
| `01_tech/SCN6M_DEEP.09.tech27` | `01_tech/` | Mandatory MOSIS SCMOS Deep Submicron technology file required by MAGIC for DRC, extraction, and wire routing. |
| `01_tech/TSMC_180nm.txt` | `01_tech/` | Mandatory Level 49 BSIM3v3 SPICE transistor model card required for all NGSPICE simulations. |
| `03_magic/cells/*.mag` (20 files) | `03_magic/cells/` | The physical layout source geometry for all primitive cells, complex gates, flip-flops, and registered macros. |
| `03_magic/scripts/*.tcl` (21 files) | `03_magic/scripts/` | Self-contained layout generation and DRC validation scripts, patched with portable relative paths for live evaluation. |
| `03_magic/results/*_drc.rpt`, `*_lvs.rpt` | `03_magic/results/` | Audit evidence proving 0 DRC violations and 100% NetGen LVS equivalence. |
| `04_postlayout/*_pex.sp` | `04_postlayout/` | Extracted SPICE netlists with real parasitic capacitances for post-layout timing closure. |
| `05_verilog/figures/*.png` | `05_verilog/figures/` | Static visual captures of GTKWave waveforms showing clean digital switching sequences. |
| `06_fpga/constraints/*.xdc` | `06_fpga/constraints/` | Pin and timing constraints for Xilinx Spartan-7 `XC7S50` board demonstration. |
| `07_figures/magic_snapshots/` (21 PNGs) | `07_figures/magic_snapshots/` | Required high-resolution snapshots of every layout cell and verification terminal output for the mid-evaluation presentation. |
| `08_report/simple_presentation/` | `08_report/` | The 13-slide student presentation package and copy-paste ready Gemini prompts. |
| `08_report/viva_preparation_guide.md` | `08_report/` | Authoritative viva manual covering open-file questions, honest optimization explanations, and presentation walkthrough. |

---

## 5. Post-Cleanup Verification Audit & Results

Every core tool and simulation was executed post-cleanup to confirm zero broken paths or missing dependencies.

| # | Test Executed | Command | Result | Measured Output / Verdict |
|---|---|---|---|---|
| **1** | **Gate Testbenches (NGSPICE)** | `ngspice -b 02_spice/testbenches/tb_nor2.sp` | **PASS** | Pin B: $56.35\,\text{ps}$, Pin A: $72.56\,\text{ps}$ ($22.3\%$ faster) |
| **2** | **Complex Gates (NGSPICE)** | `ngspice -b 02_spice/testbenches/tb_complex_gates.sp` | **PASS** | AOI21: $83.74\,\text{ps}$, OAI21: $88.58\,\text{ps}$, AOI22: $108.35\,\text{ps}$, MAJ: $96.77\,\text{ps}$ |
| **3** | **DFF Functional & Bisection** | `python3 02_spice/flipflop/run_dff.py func` | **PASS** | `0 errors / 16 states, glitch_free=True` |
| **4** | **Registered CLA4 (NGSPICE)** | `python3 02_spice/cla/run_cla.py func 751` | **PASS** | `T=751 ps, errors=0/100, fmax = 1332 MHz` |
| **5** | **SIMD8 Modes & PPA (NGSPICE)** | `python3 04_postlayout/run_simd.py func sch` | **PASS** | Mode 0 (890/890 correct, $+2.8\%$ penalty), Mode 1 (890/890 correct, $486.5\,\text{ps}$ delay, $-12.3\%$ power) |
| **6** | **MAGIC Layout Loading & DRC** | `magic -dnull -noconsole 03_magic/scripts/validate_inv_drc.tcl` | **PASS** | `Technology: scmos, Total DRC errors found: 0` |
| **7** | **Verilog CLA4 (Icarus Verilog)** | `iverilog ... tb_cla4.v && vvp ...` | **PASS** | `All 512 combinations correct (0 mismatches)` |
| **8** | **Verilog SIMD8 (Icarus Verilog)** | `iverilog ... tb_simd8.v && vvp ...` | **PASS** | `262,144 combinations correct (0 mismatches)` |
| **9** | **Image Snapshots Integrity** | Python PIL verification script on 21 images | **PASS** | All 21 PNG files verified valid, readable, uncorrupted |

---

## 6. Final Workspace Structure

```
cla_simd_project/
|-- 01_tech/                  # TSMC 180nm SPICE models & SCN6M_DEEP tech file
|-- 02_spice/                 # Gates, CLA, DFF, testbenches & simulation results
|-- 03_magic/                 # Physical .mag layouts, generation scripts & DRC/LVS reports
|-- 04_postlayout/            # Extracted PEX netlists & post-layout timing decks
|-- 05_verilog/               # Structural RTL, behavioral models, testbenches & VCDs
|-- 06_fpga/                  # Vivado synthesis scripts & Spartan-7 XDC constraints
|-- 07_figures/               # High-res layout snapshots, schematics & simulation plots
|-- 08_report/                # 13-slide presentation, PowerPoint & Viva defense guide
|-- logs/                     # Historical simulation logs grounding all project numbers
|-- archive/                  # Cleanly preserved historical drafts and reference project
|-- README.md                 # Complete project guide and evaluation manual
|-- CLEANUP_LOG.md            # This audit report
|-- Course_project_vlsid2026_Due1Dec2026.pdf
|-- course_assignment_text.txt
`-- docker-compose.yml
```
