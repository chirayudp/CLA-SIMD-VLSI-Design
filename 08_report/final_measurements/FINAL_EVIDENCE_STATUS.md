# Final Evidence Status (`08_report/final_measurements/`)

Generated to close all measurement and documentation gaps before updating `08_report/main.tex` (original `/home/chirayudp/Downloads/main.tex` preserved untouched).

## Priority 1 — Part I.11 (`cla4_reg_pex` Power & Handout $f_{\max}$ Check)
- **Handout-formula period test ($T = 845.74\text{ ps} \approx 1.1824\text{ GHz}$ from $734.30 + 79.14 + 32.30\text{ ps}$):**
  - `post_func_pwrseq_T845.74.sp` (20 vectors, `HAND + RAND`): **FAILED (`13/100` sample errors)**, first failure at vector `2` `(15,0,0)` on `qs3` (`-8.27e-5 V` vs `1.8 V`).
  - `post_func_78vec_T845.74.sp` (78 timing/functional vectors): **FAILED (`41/390` sample errors)**, first failure at vector `1` `(11,3,1)` on `qs3` (`-4.46e-5 V` vs `1.8 V`).
  - **Root cause:** The handout sum omits launching-DFF clock-to-Q delay ($t_{cq,\max} = 187.13\text{ ps}$ on the critical transition; worst `clk-to-out = 921.43 ps > 845.74 ps`). Therefore `845.74 ps` is **not** a valid operating period and no valid dynamic power at `845.74 ps` is claimed.
- **Verified Post-Layout Sequential $f_{\max}$ ($T_{\min,\mathrm{sim}} = 983\text{ ps} \equiv 1017.29\text{ MHz}$):**
  - `logs/m4/post_tmin_fail_T982.log`: `T = 982 ps` fails (`1/390`).
  - `logs/m4/post_tmin_T983.log`: `T = 983 ps` passes (`0/390`).
  - `logs/m4/post_power_T983.log` & `priority1_cla4_fmax/post_power_T983_wave.{sp,log,dat}`: `100/100` outputs pass; over 19 clock cycles (deck `1983..20660 ps`, ngspice `.meas` `1.983000e-09` to `2.066200e-08`), `ivdd = -3.405805e-03 A` at `VDD = 1.8 V` => **$P_{\mathrm{avg}} = 6.130\text{ mW}$**, and **$\mathrm{PDP} = 6.130\text{ mW} \times 734.30\text{ ps} = 4501.6\text{ fJ}$**.
  - Waveform plot: `07_figures/03_registered_timing/P1_cla4_reg_post_power_T983.{png,pdf}`.

## Priority 2 — Part II.4 (Matched 10-Cycle Power & EDP at Common $f_{\max}$)
- **Common Minimum Period Determination:**
  - `simd8_pex` Mode 0 is the slowest configuration across both the 89-vector timing set ($t_{pd,\max} = 1198.5\text{ ps}$) and the 11-vector `seed 7` power set (`T = 1350 ps` failed `109/110`; `T = 1393 ps` failed `109/110`; **`T = 1394 ps` = `717.36 MHz` passes `110/110` on `seed 7` and `890/890` on all 89 vectors across `cla8_pex`, `simd8_pex` m0, and `simd8_pex` m1**).
- **Matched 10-Cycle Results (`T = 1394 ps`, window `2394..16334 ps`, identical `seed 7` vectors, `VDD = 1.8 V`, `20/10` lambda loads, `110/110` correct for all three):**
  - Direct `cla8_pex`: `ivdd = -7.544500e-04 A` => **$P_{\mathrm{avg}} = 1358.01\text{ }\mu\text{W}$** ($1.358\text{ mW}$)
  - `simd8_pex` Mode 0: `ivdd = -7.639463e-04 A` => **$P_{\mathrm{avg}} = 1375.10\text{ }\mu\text{W}$** ($1.375\text{ mW}$) -> **Power penalty $+17.09\text{ }\mu\text{W}$ ($+1.26\%$)**
  - `simd8_pex` Mode 1: `ivdd = -6.614593e-04 A` => **$P_{\mathrm{avg}} = 1190.63\text{ }\mu\text{W}$** ($1.191\text{ mW}$) -> **Power savings $-167.38\text{ }\mu\text{W}$ ($-12.33\%$)**
  - **Delay penalty (`A=FF, B=00, Cin0 0->1` to `S7`, `logs/m4/simd_post_tpd.log`):** `1029.0 vs 1002.6 ps` => **$+26.3\text{ ps}$ ($+2.6\%$)** (`+26.4 ps` from rounded summary values). Worst-case transition delay penalty: `1198.5 vs 1116.2 ps` => **$+82.3\text{ ps}$ ($+7.37\%$)**.
  - **EDP ($P_{\mathrm{avg}} \times t_{pd}^2$, in $10^{-21}\text{ J}\cdot\text{s} = \text{pJ}\cdot\text{ns}$):**
    - Using worst-case $t_{pd}$: Direct CLA8 = **$1.6919$**, SIMD8 Mode 0 = **$1.9752$ ($+16.74\%$)**, SIMD8 Mode 1 = **$0.4322$ ($-74.46\%$)**.
    - Using `A=FF, B=00, Cin0->S7` $t_{pd}$: Direct CLA8 = **$1.3651$**, SIMD8 Mode 0 = **$1.4560$ ($+6.66\%$)**.
  - Summary plot: `07_figures/04_simd8/P2_simd8_matched_power_T1394.{png,pdf}`.

## Priority 3 — Part I.5 (Complete Block-Level PEX Audit)
- All 20 Magic cells in `03_magic/extracted/*.spice` passed `20 MATCH, 0 MISMATCH` LVS (`logs/magic_lvs_all.log`) and `0` DRC errors (`logs/magic_drc_all.log`).
- Original broken references in `02_spice/testbenches/tb_nand2_pex.sp` and `tb_nor2_pex.sp` (pointing to non-existent `magic/extracted/*_pex.sp`) were preserved untouched, while clean paired Schematic-vs-PEX simulations (`VDD = 1.8 V`, `20/10` lambda FO1 loads) were executed in `08_report/final_measurements/priority3_pex_audit/` across **all 14 combinational/leaf cells** (`inv_10_20`, `inv_5_10`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `pg0`, `pg`, `sum`, `carry4`, `cla4`, `cgate`), alongside existing verified runs for `dff`, `cla4_reg`, `cla8`, and `simd8`. See `pex_block_audit.csv` and `07_figures/05_waveforms/P3_block_pex_comparison.{png,pdf}`.

## Priority 4 — Part III.2 (FPGA Implementation & Hardware Validation)
- **Canonical Vivado 2025.2 Builds (`xc7s50csga324-1`, `sys_clk = 100 MHz`):**
  - `4bit_cla` (`top_cla4_scope_direct`): `14` Slice LUTs, `36` Slice Registers, `35` Bonded IOBs; `WNS = +6.668 ns` (`0` failing endpoints, worst `Data Path Delay = 3.207 ns`); Total On-Chip Power `0.090 W` (`0.018 W` dyn, `0.072 W` stat).
  - `simd8` (`top_simd_scope`): `51` Slice LUTs, `130` Slice Registers, `49` Bonded IOBs; `WNS = +5.288 ns` (`0` failing endpoints, worst `Data Path Delay = 4.364 ns`); Total On-Chip Power `0.117 W` (`0.045 W` dyn, `0.072 W` stat).
- **Evidence Photos Audit (`hardware_evidence_table.md`):** `mode1_cin0_fpga.jpeg` (`8+1=9`) and `762 Hz` toggling DSO captures (`cla_dso_1.jpeg`, `mode1_cin1_ds0.jpeg`) verify hardware operation cleanly; discrepancies in `cla4_fpga.jpeg` and `mode0_fpga.jpeg` are explicitly documented without inventing vectors.

## Priority 5 — Report Figures & LaTeX Readiness
- Inspected all figures in `07_figures/` (`B1_*`..`B6_*` and `07_fpga/`) and created `P1_cla4_reg_post_power_T983.{png,pdf}`, `P2_simd8_matched_power_T1394.{png,pdf}`, `P3_block_pex_comparison.{png,pdf}`.
- Fixed misinformation found in `~/Downloads/main.tex` line 384 (Table caption previously labeled `SIMD8 post-layout comparison of carry-gating variants` when the values `929.10 ps / 766.11 uW` are **schematic** W1 results from `B4_SIMD8_data.csv` / `logs/w1/results.json`).
- Note: No TeX compiler (`pdflatex`/`xelatex`/`lualatex`/`tectonic`) is installed on this machine; `08_report/main.tex` will be syntactically and path-verified offline.
