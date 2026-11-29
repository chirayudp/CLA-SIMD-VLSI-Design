# MAGIC Layout & Physical Verification Status

**Student**: Chirayu D P (`2025102013`)  
**Project**: Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS  
**Tech File**: `01_tech/SCN6M_DEEP.09.tech27` (`scmos`, lambda = 0.09 um)  

---

## 1. Verification Summary (All Checks Executed Locally)

Pre-existing reference outputs in `03_magic/results/`, `03_magic/extracted/`, and `04_postlayout/*_pex.sp` were moved to `archive/quarantined_outputs/` and regenerated from scratch using local tools:

- **MAGIC DRC (`magic 8.3.105 -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27`)**: **PASS — 0 DRC error groups across all 20 cells** (`03_magic/results/drc_summary_regenerated.txt`, `logs/magic_drc_all.log`).
- **MAGIC Parasitic & LVS Extraction**: **PASS — 20/20 cells extracted** (`03_magic/extracted/*.spice` with parasitic capacitances, `03_magic/extracted/*_lvs.spice` for LVS).
- **Netgen LVS (`Netgen 1.5.324` in `iiith_vlsid_env`)**: **PASS — 20/20 cells MATCH uniquely (`SUMMARY: 20 MATCH, 0 MISMATCH`)** against flattened real-unit schematics generated from `02_spice/lib/{dff,cla,simd}.sp` (`logs/magic_lvs_all.log`, `03_magic/results/*_lvs.rpt`).
- **Post-Layout PEX Simulations (`ngspice-42`)**: Regenerated `04_postlayout/{dff,cla4,cla4_reg,cla8,simd8}_pex.sp` directly from our freshly extracted `03_magic/extracted/*.spice` netlists and verified all Part I & Part II post-layout simulations (`logs/m4/`).
- **Layout GUI Screenshots**: **BLOCKED (Manual Action Required)** — Chirayu D P must open layouts in Magic GUI and capture original screenshots into `07_figures/m4/` and `07_figures/magic_snapshots/`.

---

## 2. Provenance Note

All 20 `.mag` layout files in `03_magic/cells/` remain derived from the reference layout cell library (`archive/reference_project/ref_stck2/`) and are explicitly attributed in `PROVENANCE_AUDIT.md`. Every DRC report, LVS netlist/report, parasitic extraction, and post-layout simulation log in active directories was regenerated and verified locally in this session.

---

## 3. Cell Library DRC, Extraction & LVS Table (All 20 Cells Verified)

| Category | Cell | DRC (`SCN6M_DEEP.09.tech27`) | LVS (`Netgen 1.5.324`) | Extracted Netlists |
|---|---|---|---|---|
| Leaf | `inv_5_10` | **0 errors** (`inv_5_10_drc.txt`) | **MATCH** (2 devs) | `inv_5_10.spice`, `inv_5_10_lvs.spice` |
| Leaf | `inv_10_20` | **0 errors** (`inv_10_20_drc.txt`) | **MATCH** (2 devs) | `inv_10_20.spice`, `inv_10_20_lvs.spice` |
| Leaf | `nand2` | **0 errors** (`nand2_drc.txt`) | **MATCH** (4 devs) | `nand2.spice`, `nand2_lvs.spice` |
| Leaf | `nor2` | **0 errors** (`nor2_drc.txt`) | **MATCH** (4 devs) | `nor2.spice`, `nor2_lvs.spice` |
| Leaf | `aoi21` | **0 errors** (`aoi21_drc.txt`) | **MATCH** (6 devs) | `aoi21.spice`, `aoi21_lvs.spice` |
| Leaf | `oai21` | **0 errors** (`oai21_drc.txt`) | **MATCH** (6 devs) | `oai21.spice`, `oai21_lvs.spice` |
| Leaf | `aoi22` | **0 errors** (`aoi22_drc.txt`) | **MATCH** (8 devs) | `aoi22.spice`, `aoi22_lvs.spice` |
| Leaf | `maj` | **0 errors** (`maj_drc.txt`) | **MATCH** (10 devs) | `maj.spice`, `maj_lvs.spice` |
| Leaf | `tg_5_10` | **0 errors** (`tg_5_10_drc.txt`) | **MATCH** (2 devs) | `tg_5_10.spice`, `tg_5_10_lvs.spice` |
| Leaf | `tg_10_20` | **0 errors** (`tg_10_20_drc.txt`) | **MATCH** (2 devs) | `tg_10_20.spice`, `tg_10_20_lvs.spice` |
| Hier | `cgate` | **0 errors** (`cgate_drc.txt`) | **MATCH** (8 devs) | `cgate.spice`, `cgate_lvs.spice` |
| Hier | `pg` | **0 errors** (`pg_drc.txt`) | **MATCH** (24 devs) | `pg.spice`, `pg_lvs.spice` |
| Hier | `pg0` | **0 errors** (`pg0_drc.txt`) | **MATCH** (12 devs) | `pg0.spice`, `pg0_lvs.spice` |
| Hier | `sum` | **0 errors** (`sum_drc.txt`) | **MATCH** (8 devs) | `sum.spice`, `sum_lvs.spice` |
| Hier | `carry4` | **0 errors** (`carry4_drc.txt`) | **MATCH** (96 devs) | `carry4.spice`, `carry4_lvs.spice` |
| Hier | `dff` | **0 errors** (`dff_drc.txt`) | **MATCH** (30 devs) | `dff.spice`, `dff_lvs.spice` |
| Hier | `cla4` | **0 errors** (`cla4_drc.txt`) | **MATCH** (212 devs) | `cla4.spice`, `cla4_lvs.spice` |
| Hier | `cla4_reg` | **0 errors** (`cla4_reg_drc.txt`) | **MATCH** (632 devs) | `cla4_reg.spice`, `cla4_reg_lvs.spice` |
| Hier | `cla8` | **0 errors** (`cla8_drc.txt`) | **MATCH** (424 devs) | `cla8.spice`, `cla8_lvs.spice` |
| Hier | `simd8` | **0 errors** (`simd8_drc.txt`) | **MATCH** (432 devs) | `simd8.spice`, `simd8_lvs.spice` |

---

## 4. Exact Reproduction Commands

```bash
# 1. Batch DRC across all 20 cells
cd 03_magic/cells
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_drc_all.tcl

# 2. Batch parasitic + LVS extraction
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_extract_all.tcl
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_lvs_extract_all.tcl

# 3. Netgen LVS (inside iiith_vlsid_env container)
docker exec iiith_vlsid_env bash -c 'cd /foss/designs/cla_simd_project && for ref in 03_magic/ref/*_ref.sp; do cell=$(basename "$ref" _ref.sp); /foss/tools/netgen/bin/netgen -batch lvs "03_magic/lvs_prep/${cell}_lvs.spice $cell" "$ref $cell" 03_magic/scripts/netgen_setup.tcl "03_magic/results/${cell}_lvs.rpt"; done'
```
