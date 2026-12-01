# Physical Design & MAGIC Layout Audit Report

**Course:** EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Student:** Chirayu D P (`2025102013`)  
**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS ($V_{DD} = 1.8\,\text{V}$)  
**Technology File:** `01_tech/SCN6M_DEEP.09.tech27` (`scmos`, $\lambda = 0.09\,\mu\text{m}$, $L_{\min} = 2\lambda = 0.18\,\mu\text{m}$)  
**Audit Script:** `work/w4_magic/audit_magic.py` (outputs: `work/w4_magic/audit_summary.json`, `work/w4_magic/audit_tables.txt`)

---

## 1. Provenance & Verification Integrity Statement

1. **Reference Layout Provenance (`03_magic/cells/*.mag`)**: All **20 `.mag` geometry files** in `03_magic/cells/` (`10` leaf cells + `10` hierarchical cells) are derived from the reference archive (`archive/reference_project/ref_stck2/VLSI_Course_Project/`, P. Saidarsan `2025102047`), as documented in `PROVENANCE_AUDIT.md`. None of the 20 `.mag` files were altered in this audit.
2. **Independently Re-Executed Physical Verification & Extraction**:
   - **MAGIC Batch DRC (`magic 8.3.105`, `SCN6M_DEEP.09.tech27`)**: Re-executed locally across all 20 cells (`03_magic/scripts/run_drc_all.tcl`) — **0 DRC error groups across 20/20 cells** (`03_magic/results/drc_summary_regenerated.txt`).
   - **MAGIC Parasitic & LVS Extraction**: Re-executed locally (`03_magic/scripts/run_extract_all.tcl`, `ext2spice cthresh 0.01`) to regenerate `03_magic/extracted/*.spice` (20/20 cells) and `04_postlayout/{dff,cla4,cla4_reg,cla8,simd8}_pex.sp`.
   - **Netgen LVS (`Netgen 1.5.324` in `iiith_vlsid_env`)**: Re-executed locally against flattened schematic reference netlists (`03_magic/ref/*_ref.sp`) — **20/20 cells MATCH uniquely** (`03_magic/results/VERIFICATION_STATUS.md`, `03_magic/results/*_lvs.rpt`, `logs/magic_lvs_all.log`).
   - **Layout & Parasitic Audit (`work/w4_magic/audit_magic.py`)**: Executed cleanly (`exit code 0`) against all 20 `.mag` files, `01_tech/SCN6M_DEEP.09.tech27`, `03_magic/extracted/*.spice`, and `04_postlayout/{cla4,cla4_reg,cla8,simd8}_pex.sp`.
   - **Pending Manual Evidence**: Original Magic GUI layout and floorplan screenshots in `07_figures/m4/` and `07_figures/magic_snapshots/` remain blocked on manual capture by Chirayu D P (`PLACEHOLDER_*.txt`).

---

## 2. Technology Stack Audit (`01_tech/SCN6M_DEEP.09.tech27`)

Parsing `01_tech/SCN6M_DEEP.09.tech27` confirms:
- **Process & Scale**: `scmos` technology, extraction style `TSMC0.18um(tsmc18)from:t11b`, `lambda = 9` centimicrons ($\lambda = 0.09\,\mu\text{m}$), `250` defined layer types/aliases, and `336` active DRC rules (`width`, `spacing`, `edge4way`, `area`, `exact_overlap`).
- **Actual Layers Used Across All 20 Cells (`0` Unknown Layers)**:
  - **Well & Active**: `nwell`, `ndiffusion`, `pdiffusion`, `ntransistor`, `ptransistor`, `polysilicon`.
  - **Contacts & Ohmic Ties**: `ndcontact`, `pdcontact`, `nsubstratencontact` (`nsc`), `psubstratepcontact` (`psc`), `pm12contact` (`poly -> M1 -> M2`), `m2contact`, `m3contact`, `m4contact`.
  - **Routing Metals**: `metal1`, `metal2`, `metal3`, `metal4`. (`metal5`, `metal6`, and `metali` are unused, leaving upper levels free for top-level power grids or pads.)

### Extracted Sheet Resistance & Parasitic Capacitance Coefficients (`SCN6M_DEEP.09.tech27`)

| Layer | Sheet $R$ ($\Omega/\square$) | Area Cap ($\text{aF}/\lambda^2$) | Sidewall Cap ($\text{aF}/\lambda$) | Key Overlap to Underlying Layers ($\text{aF}/\lambda^2$) |
|---|---:|---:|---:|---|
| `nwell` | $929.0$ | $1.0044$ | — | Substrate well junction |
| `ndiff` / `pdiff` | $6.7$ / $7.5$ | (BSIM3v3 `AD/PD`) | (BSIM3v3 `AS/PS`) | Handled by BSIM3v3.2 `TSMC_180nm.txt` |
| `poly` | $7.7$ | $0.8250$ | $11.331$ | `0.825` to substrate (`~space/w`) |
| `metal1` | $0.08$ | $0.3159$ | $20.619$ | `0.5265` (poly), `0.4455` (ndiff/pdiff), `0.3159` (sub) |
| `metal2` | $0.08$ | $0.1539$ | $5.220$ | `0.2997` (M1), `0.154` (diff), `0.118` (poly) |
| `metal3` | $0.08$ | $0.1053$ | $4.770$ | `0.3078` (M2), `0.1134` (M1), `0.071` (sub/poly) |
| `metal4` | $0.07$ | $0.0648$ | $3.690$ | `0.3159` (M3), `0.1134` (M2), `0.0729` (M1) |

- **Via / Contact Resistances**: `ndc` = $12.0\,\Omega$, `pdc` = $12.5\,\Omega$, `pc` = $10.8\,\Omega$, `m2c` = $5.68\,\Omega$, `m3c` = $10.69\,\Omega$, `m4c` = $15.58\,\Omega$ (minimum $4\lambda$ cut / $5\lambda$ surround).

---

## 3. Complete 20-Cell Physical Audit (Dimensions, Area, Transistors, Ports, Body Ties)

All 10 leaf cells and 4 row-level hierarchical cells share a uniform **$79\lambda = 7.11\,\mu\text{m}$ standard-cell height pitch**:
- **`metal1` $V_{DD}$ rail**: $y \in [70, 76]\lambda$ with continuous `nsubstratencontact` ($y \in [71, 75]\lambda$) inside `nwell` ($y \in [38, 79]\lambda$).
- **`metal1` $GND$ rail**: $y \in [0, 6]\lambda$ with continuous `psubstratepcontact` ($y \in [1, 5]\lambda$) in `p`-substrate ($y < 38\lambda$).
- **Active regions**: PMOS in $y \in [44, 64]\lambda$ (max $W_p = 20\lambda = 1.80\,\mu\text{m}$); NMOS in $y \in [10, 20]\lambda$ (max $W_n = 10\lambda = 0.90\,\mu\text{m}$).

| Cell | Category | Core Extent ($\lambda$) | Full Extent ($\lambda$) | Core Size ($\mu\text{m} \times \mu\text{m}$) | Core Area ($\mu\text{m}^2$) | Full Area ($\mu\text{m}^2$) | Transistors ($N+P$) | $\sum W_n / \sum W_p$ ($\mu\text{m}$) | Ports (`rlabel`) | Body Ties | DRC / LVS |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---|
| `inv_5_10` | Leaf | `32 x 79` | `32 x 79` | `2.88 x 7.11` | `20.48` | `20.48` | `2 (1+1)` | `0.45 / 0.90` | 4 | **OK** | 0 err / MATCH |
| `inv_10_20` | Leaf | `32 x 79` | `32 x 79` | `2.88 x 7.11` | `20.48` | `20.48` | `2 (1+1)` | `0.90 / 1.80` | 4 | **OK** | 0 err / MATCH |
| `nand2` | Leaf | `48 x 79` | `48 x 79` | `4.32 x 7.11` | `30.71` | `30.71` | `4 (2+2)` | `1.80 / 1.80` | 5 | **OK** | 0 err / MATCH |
| `nor2` | Leaf | `48 x 79` | `48 x 79` | `4.32 x 7.11` | `30.71` | `30.71` | `4 (2+2)` | `0.90 / 3.60` | 5 | **OK** | 0 err / MATCH |
| `aoi21` | Leaf | `64 x 79` | `64 x 79` | `5.76 x 7.11` | `40.95` | `40.95` | `6 (3+3)` | `2.25 / 5.40` | 6 | **OK** | 0 err / MATCH |
| `oai21` | Leaf | `64 x 79` | `64 x 79` | `5.76 x 7.11` | `40.95` | `40.95` | `6 (3+3)` | `2.70 / 4.50` | 6 | **OK** | 0 err / MATCH |
| `aoi22` | Leaf | `80 x 79` | `80 x 79` | `7.20 x 7.11` | `51.19` | `51.19` | `8 (4+4)` | `3.60 / 7.20` | 7 | **OK** | 0 err / MATCH |
| `maj` | Leaf | `96 x 79` | `96 x 79` | `8.64 x 7.11` | `61.43` | `61.43` | `10 (5+5)` | `4.50 / 9.00` | 6 | **OK** | 0 err / MATCH |
| `tg_5_10` | Leaf | `48 x 79` | `48 x 79` | `4.32 x 7.11` | `30.71` | `30.71` | `2 (1+1)` | `0.45 / 0.90` | 6 | **OK** | 0 err / MATCH |
| `tg_10_20` | Leaf | `48 x 79` | `48 x 79` | `4.32 x 7.11` | `30.71` | `30.71` | `2 (1+1)` | `0.90 / 1.80` | 6 | **OK** | 0 err / MATCH |
| `cgate` | Hier | `112 x 79` | `112 x 79` | `10.08 x 7.11` | `71.67` | `71.67` | `8 (4+4)` | `3.15 / 4.50` | 5 | Inherited | 0 err / MATCH |
| `pg0` | Hier | `144 x 79` | `144 x 79` | `12.96 x 7.11` | `92.15` | `92.15` | `12 (6+6)` | `3.60 / 9.90` | 7 | Inherited | 0 err / MATCH |
| `pg` | Hier | `288 x 79` | `288 x 79` | `25.92 x 7.11` | `184.29` | `184.29` | `24 (12+12)` | `9.00 / 18.00` | 8 | Inherited | 0 err / MATCH |
| `sum` | Hier | `80 x 79` | `80 x 79` | `7.20 x 7.11` | `51.19` | `51.19` | `8 (4+4)` | `3.60 / 7.20` | 7 | Inherited | 0 err / MATCH |
| `carry4` | Hier | `1088 x 79` | `1088 x 99` | `97.92 x 7.11` | `696.21` | `872.47` | `96 (48+48)` | `36.90 / 77.40` | 19 | Inherited | 0 err / MATCH |
| `dff` | Hier | `560 x 79` | `560 x 90` | `50.40 x 7.11` | `358.34` | `408.24` | `30 (15+15)` | `10.80 / 21.60` | 5 | Inherited | 0 err / MATCH |
| `cla4` | Hier | `2416 x 99` | `2416 x 181` | `217.44 x 8.91` | `1937.39` | `3542.10` | `212 (106+106)` | `78.75 / 165.60` | 16 | Inherited | 0 err / MATCH |
| `cla4_reg` | Hier | `2800 x 813` | `2824 x 832` | `252.00 x 73.17` | `18438.84` | `19031.50` | `632 (316+316)` | `242.55 / 493.20` | 17 | Inherited | 0 err / MATCH |
| `cla8` | Hier | `2416 x 386` | `2440 x 396` | `217.44 x 34.74` | `7553.87` | `7826.54` | `424 (212+212)` | `157.50 / 331.20` | 29 | Inherited | 0 err / MATCH |
| `simd8` | Hier | `2416 x 479` | `2440 x 489` | `217.44 x 43.11` | `9373.84` | `9674.38` | `432 (216+216)` | `160.65 / 337.50` | 30 | Inherited | 0 err / MATCH |

*(Note: Core area excludes over-the-cell `M3`/`M4` upper routing tracks above $y=79\lambda$ and `M1` side power-strap ears `x=-12..-6` and `+6\lambda` on the right; Full area includes the complete physical bounding box across all layers except `checkpaint`. All leaf transistor lengths verified at $L = 2\lambda = 0.18\,\mu\text{m}$.)*

### Leaf Cell Port & Transistor Sizing Verification
- `inv_5_10`: $W_n=5\lambda, W_p=10\lambda$, ports `['vdd', 'gnd', 'a', 'y']`
- `inv_10_20`: $W_n=10\lambda, W_p=20\lambda$, ports `['vdd', 'gnd', 'a', 'y']`
- `nand2`: $W_n=10\lambda, W_p=10\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'y']`
- `nor2`: $W_n=5\lambda, W_p=20\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'y']`
- `aoi21`: $W_n \in \{5\lambda, 10\lambda\}, W_p=20\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'c', 'y']`
- `oai21`: $W_n=10\lambda, W_p \in \{10\lambda, 20\lambda\}$, ports `['vdd', 'gnd', 'c', 'a', 'b', 'y']`
- `aoi22`: $W_n=10\lambda, W_p=20\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'd', 'c', 'y']`
- `maj`: $W_n=10\lambda, W_p=20\lambda$, ports `['vdd', 'gnd', 'b', 'a', 'c', 'y']`
- `tg_5_10`: $W_n=5\lambda, W_p=10\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'cn', 'cp']`
- `tg_10_20`: $W_n=10\lambda, W_p=20\lambda$, ports `['vdd', 'gnd', 'a', 'b', 'cn', 'cp']`

---

## 4. Macro Floorplans (`cla4`, `cla4_reg`, `cla8`, `simd8`)

### 4.1 `cla4.mag` ($2416 \times 181\,\lambda = 217.44 \times 16.29\,\mu\text{m}$)
Single-row combinational core (`y = 0..79` active silicon, `y = 85..181` `M3` over-cell routing channels):
```text
x: 0    288   368   656   736             1824  2112  2192  2336  2416 (lambda)
   +-----+----+-----+----+-----------------+-----+----+-----+----+
   |xpg2 |xs2 |xpg1 |xs1 |     carry4      |xpg3 |xs3 |xpg0 |xs0 |
   |(288)|(80)|(288)|(80)|     (1088)      |(288)|(80)|(144)|(80)|
   +-----+----+-----+----+-----------------+-----+----+-----+----+
```
**Key Structural Observation**: Bit 3 (`xpg3`, `xs3`) is placed on the **far right** of `carry4` (`x = 1824..2192`), while `carry4`'s `tb3`/`gb3` inputs enter near `x = 880..896` (`x = 736 + 144..160`). That forces `tb3` ($1293\lambda = 116.37\,\mu\text{m}$) and `gb3` ($1183\lambda = 106.47\,\mu\text{m}$) to run across almost the entire width of `carry4` in `M3`.

### 4.2 `cla4_reg.mag` ($2824 \times 832\,\lambda = 254.16 \times 74.88\,\mu\text{m}$ full, $18{,}438.84\,\mu\text{m}^2$ core)
6-row register-combinational-register macro (`x = 0..2800` core, `M1` vertical power straps at `x = -12..-6` and `2806..2812`):
- **Row 5 (`y = 723..813`)**: `xfb3` (`x=0..560`) — *80% empty row (`x=560..2800` unused)*
- **Row 4 (`y = 600..690`)**: `xfa3` (`x=0..560`) — *80% empty row (`x=560..2800` unused)*
- **Row 3 (`y = 477..567`)**: `xfa2` (`0`), `xfc4` (`560`), `xfb1` (`1120`), `xfa0` (`1680`), `xfs0` (`2240`)
- **Row 2 (`y = 255..436`)**: `cla4` combinational core (`x=0..2416`)
- **Row 1 (`y = 123..213`)**: `xfs2` (`0`), `xfs3` (`560`), `xfa1` (`1120`), `xfc0` (`1680`), `xfs1` (`2240`)
- **Row 0 (`y = 0..90`)**: `xfb2` (`0`), `xfb0` (`1680`) — *60% empty row*

**Clock Distribution**: `clk` enters at `(16, 32)` on `M2`, branches horizontally across all 6 rows on `M3` ($8312\lambda = 748.08\,\mu\text{m}$), and connects vertically via a single `M4` trunk at `x = 1126..1129` ($703\lambda = 63.27\,\mu\text{m}$) — total top-level `clk` wirelength = **$9925\lambda = 893.25\,\mu\text{m}$**.

### 4.3 `cla8.mag` vs `simd8.mag`
- **`cla8.mag`** (`2440 x 396` $\lambda$ full, $7{,}553.87\,\mu\text{m}^2$ core): Two stacked `cla4` blocks (`xlo` at `y=0..181`, `xhi` at `y=205..386`), separated by a $24\lambda$ (`2.16 um`) channel where `c4` routes from `(760, 22)` (`xlo`) to `(1552, 235)` (`xhi` `cin`) in `M2 -> M3 -> M4 -> M2` (`1306 lambda = 117.54 um`).
- **`simd8.mag`** (`2440 x 489` $\lambda$ full, $9{,}373.84\,\mu\text{m}^2$ core, **$+24.1\%$ area** vs `cla8`): Inserts `xg` (`cgate`, `112 x 79` $\lambda$) at `(1098, 205)` between `xlo` (`y=0..181`) and `xhi` (`y=298..479`). `c4` routes `668 lambda` (`60.12 um`) into `cgate`, and `cin1` exits `cgate` at `(1202, 275)` for `752 lambda` (`67.68 um`) into `xhi`.

---

## 5. Parasitic Capacitance Breakdown & Critical Loading Hotspots

Using `work/w4_magic/audit_magic.py`, every capacitor in `04_postlayout/{cla4,cla4_reg,cla8,simd8}_pex.sp` was recursively flattened and decomposed into ground (`C_gnd`), supply (`C_vdd`), and inter-signal coupling (`C_cpl`), alongside top-level routing cap (`TopTot`) and connected MOSFET gate fanout.

### 5.1 `cla4_pex` Top Capacitive Hotspots & Critical-Path Nodes

| Net | Hier Total (fF) | Hier Gnd (fF) | Hier Vdd (fF) | Hier Cpl (fF) | Top-Level Route (fF) | Top Wire ($\lambda$ / $\mu\text{m}$) | Gate Fanout ($N$ / $\sum W\,\mu\text{m}$) | Dominant Coupling Partners |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| `tb2` | **14.11** | 5.19 | 2.40 | 6.52 | 6.45 | `991L` (`89.19 um`) | `8` (`9.45 um`) | `gb2:1.41fF`, `gb1:1.11fF`, `b2:0.76fF` |
| `tb1` | **13.12** | 6.20 | 2.45 | 4.47 | 5.00 | `815L` (`73.35 um`) | `8` (`9.90 um`) | `c2:1.02fF`, `b1:0.76fF`, `p1:0.52fF` |
| `b0` | **12.44** | 5.87 | 1.27 | 5.30 | 3.94 | `883L` (`79.47 um`) | `16` (`21.15 um`) | `c3:1.08fF`, `a0:0.83fF`, `gb3:0.61fF` |
| `gb1` | **11.75** | 4.24 | 2.52 | 4.99 | 5.07 | `797L` (`71.73 um`) | `6` (`6.30 um`) | `tb2:1.11fF`, `b1:0.73fF`, `c2b:0.68fF` |
| `c1` | **10.66** | 5.64 | 1.35 | 3.67 | 5.77 | `843L` (`75.87 um`) | `6` (`8.10 um`) | `c1b:1.14fF`, `c3b:0.75fF` |
| **`c1b`** | **10.18** | 2.14 | 2.43 | 5.61 | 2.77 | `681L` (`61.29 um`) + `1057L` in `carry4` | `10` (`10.80 um`) | `c1:1.14fF`, `c3b:0.83fF`, `a0:0.80fF` |
| `c2` | **10.12** | 1.84 | 1.49 | 6.79 | 3.12 | `669L` (`60.21 um`) | `6` (`6.75 um`) | `c2b:1.19fF`, `tb1:1.02fF`, `c1b:0.62fF` |
| `gb2` | **10.09** | 3.90 | 2.00 | 4.19 | 4.74 | `1017L` (`91.53 um`) | `4` (`4.50 um`) | `tb2:1.41fF`, `b2:0.73fF` |
| **`tb3`** | **9.85** | 2.40 | 2.13 | 5.32 | 4.23 | **`1293L` (`116.37 um`)** | `6` (`7.20 um`) | `gb3:1.60fF`, `b3:0.76fF`, `a0:0.74fF` |
| `c0` | **9.65** | 2.20 | 3.37 | 4.08 | 3.60 | `1091L` (`98.19 um`) | `10` (`12.15 um`) | `a0:1.51fF`, `c0b:1.16fF`, `c1b:0.63fF` |
| **`c2b`** | **6.95** | 3.38 | 0.73 | 2.84 | 6.10 | `685L` (`61.65 um`) | `2` (`2.70 um`) | `c2:1.19fF`, `gb1:0.68fF` |
| **`pb3`** | **4.74** | 3.22 | 0.73 | 0.79 | 3.99 | `255L` (`22.95 um`) | `2` (`2.70 um`) | `p3:0.28fF`, `c3b:0.11fF`, `c3:0.11fF` |

*(Total `vdd`-`Gnd` well/supply decoupling capacitance in `cla4_pex`: $105.87\,\text{fF}$.)*

### 5.2 `cla4_reg_pex` Top Capacitive Hotspots (Why $T_{\min}$ Degrades $751\,\text{ps} \to 983\,\text{ps}$)

| Net | Hier Total (fF) | Hier Gnd (fF) | Hier Vdd (fF) | Hier Cpl (fF) | Top-Level Route (fF) | Top Wire ($\lambda$ / $\mu\text{m}$) | Gate Fanout ($N$ / $\sum W\,\mu\text{m}$) | Dominant Coupling Partners |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| **`clk`** | **50.14** | 22.94 | 8.84 | 18.36 | 13.74 | **`9925L` (`893.25 um`)** | **`84` (`113.40 um`)** | `s3:2.45fF`, `ar3:1.22fF`, `br3:1.16fF` |
| `br0` | **17.81** | 8.22 | 2.03 | 7.56 | 7.53 | `1251L` (`112.59 um`) | `18` (`22.50 um`) | `c3:1.15fF`, `s3:1.00fF`, `ar0:0.83fF` |
| `br1` | **16.50** | 5.29 | 1.94 | 9.27 | 9.14 | `1579L` (`142.11 um`) | `12` (`12.15 um`) | `ar1:2.49fF`, `tb3:1.26fF`, `gb1:1.03fF` |
| `ar0` | **15.13** | 6.13 | 2.12 | 6.88 | 7.38 | `1178L` (`106.02 um`) | `18` (`22.50 um`) | `cr:1.63fF`, `br0:0.83fF`, `c1b:0.80fF` |
| **`c1b`** | **14.36** | 5.16 | 2.39 | 6.81 | 6.95 | `717L` (`64.53 um`) + `carry4` | `10` (`10.80 um`) | `s1:1.09fF`, `c3b:0.83fF`, `ar0:0.80fF` |
| `ar1` | **13.84** | 5.12 | 1.78 | 6.94 | 8.15 | `1559L` (`140.31 um`) | `12` (`12.15 um`) | `br1:2.49fF`, `tb2:0.98fF`, `gb1:0.49fF` |
| `br3` | **13.41** | 5.98 | 2.02 | 5.41 | 6.05 | `1983L` (`178.47 um`) | `12` (`12.15 um`) | `clk:1.16fF`, `gb3:0.90fF`, `tb3:0.81fF` |
| `tb2` | **12.69** | 3.28 | 2.40 | 7.01 | 5.03 | `1027L` (`92.43 um`) | `8` (`9.45 um`) | `gb2:1.41fF`, `ar1:0.98fF`, `br2:0.81fF` |
| **`tb3`** | **12.09** | 4.98 | 2.13 | 4.98 | 6.47 | `1329L` (`119.61 um`) | `6` (`7.20 um`) | `br1:1.26fF`, `br3:0.81fF`, `ar0:0.74fF` |
| `cr` | **11.99** | 2.66 | 4.10 | 5.23 | 4.16 | `1401L` (`126.09 um`) | `12` (`13.50 um`) | `ar0:1.63fF`, `c1b:0.63fF` |

*(Total `vdd`-`Gnd` capacitance in `cla4_reg_pex`: $463.97\,\text{fF}$.)*

**Root Causes of Post-Layout Timing Degradation (`+32.3%` DFF $t_{cq}$, `+32.3%` $t_{pd,\max}$)**:
1. **`clk` RC/capacitive load ($50.14\,\text{fF}$)**: Drives 42 `inv_10_20` clock inverters across $893.25\,\mu\text{m}$ of `M3/M4`, pushing `dff` $t_{cq}$ from $144.7\,\text{ps}$ to $191.4\,\text{ps}$ and coupling $2.45\,\text{fF}$ directly into `s3`!
2. **Over-cell DFF bus congestion on `cla4`**: Registered inputs/outputs (`br0`, `br1`, `ar0`, `ar1`, `s1`, `s3`) cross the `cla4` `M3` channel, inflating `c1b` from $10.18\,\text{fF}$ to **$14.36\,\text{fF}$** ($+41\%$) and `tb3` from $9.85\,\text{fF}$ to **$12.09\,\text{fF}$** ($+23\%$).
3. **Anti-phase Miller coupling**: `c1/c1b` ($1.14\,\text{fF}$), `c2/c2b` ($1.24\,\text{fF}$), `c3/c3b` ($1.81\,\text{fF}$), and `tb3/gb3` ($1.60\,\text{fF}$) run adjacent on `M3` at minimum spacing, doubling effective dynamic switching capacitance during simultaneous opposing transitions.

### 5.3 `simd8_pex` vs `cla8_pex` Carry-Bridge Hotspot (`cin1` vs `c4`)

| Macro | Inter-Half Net | Hier Total (fF) | Hier Gnd (fF) | Hier Vdd (fF) | Hier Cpl (fF) | Top-Level Cap (fF) | M1 Rail Overlap ($\mu\text{m}^2$) | Top Coupling Partners |
|---|---|---:|---:|---:|---:|---:|---:|---|
| `cla8_pex` | `c4` | `13.16` | `2.93` | `3.79` | `6.44` | `3.10` | `0.58` | `a4:1.69fF`, `xhi/c0b:1.16fF`, `xhi/c1b:1.12fF` |
| `simd8_pex` | **`cin1`** | **`13.93`** | `2.50` | **`6.15`** | `5.28` | `4.07` | **`5.95`** | `a4:1.69fF`, `xhi/c0b:1.16fF`, `xhi/c1b:1.08fF` |

**Key Physical Discovery in `simd8.mag`**:
In `simd8.mag`, `cin1`'s `M3` horizontal wire (`rect 1205 274 1541 277`, $336\lambda = 30.24\,\mu\text{m}$) runs **directly over the `metal1` $V_{DD}$ rail** (`rect 0 275 2428 281`), creating **$5.95\,\mu\text{m}^2$ of M1-rail overlap** (10× larger than `c4` in `cla8.mag` at $0.58\,\mu\text{m}^2$) and producing `C13 vdd cin1 2.76fF` (`HierVdd = 6.15 fF` vs `3.79 fF` in `cla8_pex`). In contrast, `cla8.mag` routes `c4` (`y = 187..190`) cleanly in the inter-row channel away from both power rails.

---

## 6. Actionable Layout Improvement Recommendations & Estimated Savings

| Priority | Target Cell / Net | Concrete Physical Change | Quantified Capacitive / Area Impact |
|---|---|---|---|
| **1 (High)** | `simd8.mag` / `cin1` | Shift `cin1` `M3` wire from `y=274..277` (directly over `M1` $V_{DD}$ rail `y=275..281`) into the routing gap `y=287..290`, or route `x=1205..1541` on `M4` (`M4-M1` fringe overlap is $0.467\,\text{aF}/\lambda$ vs `M3-M1` $3.24\,\text{aF}/\lambda$, **7× lower**). | Eliminates $\sim 2.3\,\text{fF}$ of `vdd-cin1` overlap cap (`2.76 fF -> ~0.45 fF`), cutting `cin1` total $C$ from $13.93\,\text{fF}$ to **$\sim 11.6\,\text{fF}$ ($-17\%$)** and reducing the $+26.3\,\text{ps}$ post-layout SIMD penalty. |
| **2 (High)** | `cla4.mag` / `tb3`, `gb3`, `c3b`, `pb3` | Reorder bit slices from `[pg2, s2, pg1, s1, carry4, pg3, s3, pg0, s0]` to place `pg3`/`s3` directly adjacent to `carry4`'s `g32/t32/c3` pins (instead of past `s3` and `pg0` on the far right), and move `pb3` into `M3`/`M4` away from `M1` substrate. | Shortens `tb3` ($1293\lambda$) and `gb3` ($1183\lambda$) by $\sim 700\lambda$ ($63\,\mu\text{m}$) each, reducing `tb3` cap by **$\sim 2.5\text{–}3.0\,\text{fF}$ ($-25\text{ to }-30\%$)** and cutting `pb3` ground cap ($3.22\,\text{fF}$). |
| **3 (High)** | `cla4_reg.mag` / `clk`, `s1`, `s3`, `br3`, `ar3` | Compact the 14 DFFs from 5 sparse rows (rows 4 & 5 are 80% empty!) into **3 dense rows** (`5 + 5 + 4` DFFs), aligning each DFF above/below its bit slice and using a balanced `M4` H-tree clock spine. | Shrinks core height from $813\lambda$ to $\sim 540\lambda$ (**$-33\%$ area**, $18{,}439 \to \sim 12{,}250\,\mu\text{m}^2$), removes $\sim 2250\lambda$ of `M3` on `clk` (**$-3\text{ to }-4\,\text{fF}$** top-level `clk` cap), and cuts `s1`/`s3`/`br3`/`ar3` bus lengths by **40–60%** (reducing `s3-clk` $2.45\,\text{fF}$ coupling and `c1b` cross-talk). |
| **4 (Med)** | `carry4.mag` / `c1b`, `c1/c1b`, `c2/c2b`, `c3/c3b` | Co-locate `xi1`/`xi1_2`/`xo2`/`xo2_2` near `xm` (`c1b` currently runs $1057\lambda = 95.13\,\mu\text{m}$ with 7 `m3c` vias), and increase `M3` spacing between complementary pairs (`c1/c1b`, `c2/c2b`, `c3/c3b`, `tb3/gb3`) from $4\lambda$ to $6\text{–}8\lambda$ (or stagger onto `M4`). | Reduces `c1b` internal wirelength by $\sim 450\lambda$ ($\sim 1.8\,\text{fF}$) and cuts Miller-multiplied complementary wire coupling ($1.14\text{–}1.81\,\text{fF}$ pairs) by **$\sim 35\text{–}45\%$**. |
| **5 (Med)** | Leaf cells (`maj`, `aoi22`, `aoi21`, `oai21`) & `cla4_reg` rails | Fold $20\lambda$ PMOS into dual $10\lambda$ fingers with shared `Vdd`/`diff` contacts (reducing `AD/PD` e.g. `maj` `M1001` $AD=3.726\,\text{p}, PD=11.34\,\mu\text{m}$), and add vertical `M4`/`M5` power-grid straps every $\sim 700\lambda$ across `cla4_reg`. | Cuts internal diffusion parasitic junction cap on `a_6_44#` / `a_49_44#` nodes by $\sim 20\text{–}30\%$ and eliminates long $252\,\mu\text{m}$ `M1` $V_{DD}$/$GND$ rail $IR$ drop across `cla4_reg`. |

---

## 7. Reproduction Commands (Verified in Workspace Root)

```bash
# 1. Run this Python physical & PEX parasitic audit (writes work/w4_magic/audit_summary.json & audit_tables.txt)
python3 work/w4_magic/audit_magic.py

# 2. Re-run MAGIC 8.3.105 DRC & extraction across all 20 cells
cd 03_magic/cells
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_drc_all.tcl
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_extract_all.tcl
```
