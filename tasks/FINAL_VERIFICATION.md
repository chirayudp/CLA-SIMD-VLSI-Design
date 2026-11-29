# Final Acceptance & Regression Verification Checklist

| # | Acceptance Criterion | Status | Evidence / Log |
|---|---|---|---|
| 1 | Verified transistor-level standard-cell library | `VERIFIED` (Phase 1) | `02_spice/results/spice_verification_summary.md`, `logs/spice/*.log` |
| 2 | Multiple logic-implementation comparisons | `IN PROGRESS` (T1) | `work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md` |
| 3 | Selected final static CMOS implementation justified | `IN PROGRESS` (T1 + T6) | `work/w1_logic_opt/`, `08_report/TECHNICAL_REPORT.md` |
| 4 | Complete registered 4-bit CLA | `VERIFIED` (Phase 1) | `02_spice/integration/cla4_reg.sp`, `logs/m2/`, `logs/m4/` |
| 5 | Complete 8-bit SIMD adder | `VERIFIED` (Phase 1) | `02_spice/integration/simd8.sp`, `logs/m4/run_simd_*` |
| 6 | Assignment-compliant critical-path analysis | `IN PROGRESS` (T2) | `work/w2_timing/TIMING_REPORT.md` |
| 7 | Undervoltage and power characterization | `IN PROGRESS` (T3) | `work/w3_undervoltage/UNDERVOLTAGE_REPORT.md` |
| 8 | MAGIC DRC/LVS and post-layout evidence | `VERIFIED` (Phase 1) + Audit `IN PROGRESS` (T4) | `03_magic/results/drc_summary_regenerated.txt`, `logs/magic_lvs_all.log`, `work/w4_magic/` |
| 9 | Structural Verilog and exhaustive simulation reports | `VERIFIED` (Phase 1) | `05_verilog/VERILOG_VERIFICATION.md`, `logs/verilog/*.log` |
| 10 | Vivado synthesis and implementation reports | `VERIFIED` (Phase 1) + Bitstream/LA Plan `IN PROGRESS` (T5) | `06_fpga/vivado_out/SUMMARY.txt`, `work/w5_fpga/` |
| 11 | Actual gate-level diagram of the 4-bit CLA | `IN PROGRESS` (T6) | `work/w6_report/cla4_gate_diagram.md` |
| 12 | Technical report and presentation | `IN PROGRESS` (T6) | `08_report/TECHNICAL_REPORT.md`, `08_report/*presentation*` |
| 13 | Original screenshot placeholders for manual capture | `VERIFIED` (Phase 1) | `07_figures/**/PLACEHOLDER_*.txt` |
| 14 | Complete viva preparation document | `IN PROGRESS` (T6) | `08_report/viva_preparation_guide.md`, `work/w6_report/VIVA_QA_BANK.md` |
