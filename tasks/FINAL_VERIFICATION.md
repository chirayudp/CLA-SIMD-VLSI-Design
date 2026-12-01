# Final Acceptance & Regression Verification Checklist

| # | Acceptance Criterion | Status | Evidence / Log |
|---|---|---|---|
| 1 | Verified transistor-level standard-cell library | `VERIFIED` (Phase 1) | `02_spice/results/spice_verification_summary.md`, `logs/spice/*.log` |
| 2 | Multiple logic-implementation comparisons | `VERIFIED` (T1) | `work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md`, `logs/w1/results.json` |
| 3 | Selected final static CMOS implementation justified | `VERIFIED` (T1 + T6) | `work/w1_logic_opt/`, `08_report/OPTIMIZATION_JUSTIFICATION.md` |
| 4 | Complete registered 4-bit CLA | `VERIFIED` (Phase 1) | `02_spice/integration/cla4_reg.sp`, `logs/m2/`, `logs/m4/` |
| 5 | Complete 8-bit SIMD adder | `VERIFIED` (Phase 1 + T1) | `02_spice/integration/simd8.sp`, `logs/m4/run_simd_*`, `logs/w1/results.json` |
| 6 | Assignment-compliant critical-path analysis | `VERIFIED` (T2) | `work/w2_timing/TIMING_REPORT.md`, `work/w2_timing/timing_audit_results.json` |
| 7 | Undervoltage and power characterization | `VERIFIED` (T3) | `work/w3_undervoltage/UNDERVOLTAGE_REPORT.md`, `vdd_sweep_data.csv` |
| 8 | MAGIC DRC/LVS and post-layout evidence | `VERIFIED` (Phase 1 + T4) | `03_magic/results/drc_summary_regenerated.txt`, `logs/magic_lvs_all.log`, `work/w4_magic/` |
| 9 | Structural Verilog and exhaustive simulation reports | `VERIFIED` (Phase 1) | `05_verilog/VERILOG_VERIFICATION.md`, `logs/verilog/*.log` |
| 10 | Vivado synthesis, implementation & `.bit` generation | `VERIFIED` (Phase 1 + T5) *(Board/Scope/LA `BLOCKED`)* | `06_fpga/vivado_out/SUMMARY.txt`, `BITSTREAM_SUMMARY.txt`, `work/w5_fpga/` |
| 11 | Actual gate-level diagram of the 4-bit CLA | `VERIFIED` (T6) | `08_report/CLA4_GATE_DIAGRAM.md` |
| 12 | Technical report and presentation blueprints | `VERIFIED` (T6) *(Manual captures & final PDF export pending Chirayu)* | `08_report/TECHNICAL_REPORT.md`, `08_report/*presentation*` |
| 13 | Original screenshot placeholders for manual capture | `VERIFIED` (Phase 1) | `07_figures/**/PLACEHOLDER_*.txt` |
| 14 | Complete viva preparation document | `VERIFIED` (T6) | `08_report/viva_preparation_guide.md`, `08_report/VIVA_QA_BANK.md` |
