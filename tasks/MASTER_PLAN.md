# Master Project Plan — EC2.201 VLSI Design

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder (180 nm CMOS, $V_{DD}=1.8\,\text{V}$)  
**Owner:** Chirayu D P (`2025102013`), IIIT Hyderabad  
**Project Manager / Chief Integrator:** Coordinator  

---

## 1. Team Roster & Isolated Workspaces

| Worker ID | Specialization | Git Worktree Branch | Isolated Output Directory | Priority |
|---|---|---|---|---|
| `worker-1-spice-opt` | SPICE & Logic Optimization Engineer | `swarm-worker-1-spice-opt-*` | `work/w1_logic_opt/` | VERY HIGH |
| `worker-2-timing` | Critical-Path & Timing Engineer | `swarm-worker-2-timing-*` | `work/w2_timing/` | VERY HIGH |
| `worker-3-undervoltage` | Undervoltage & Power Optimization Engineer | `swarm-worker-3-undervoltage-*` | `work/w3_undervoltage/` | VERY HIGH |
| `worker-4-magic` | MAGIC & Physical Design Engineer | `swarm-worker-4-magic-*` | `work/w4_magic/` | HIGH |
| `worker-5-fpga` | FPGA & Hardware Validation Engineer | `swarm-worker-5-fpga-*` | `work/w5_fpga/` | HIGH |
| `worker-6-report` | Report, Presentation & Viva Engineer | `swarm-worker-6-report-*` | `work/w6_report/` | HIGH |

**Conflict-Prevention Policy:**
- Workers write ONLY inside their isolated `work/w<N>_*/` directory (and update their assigned rows in `tasks/WORKER_STATUS.md` only if asked; coordinator maintains canonical `tasks/` and merges into `02_spice/`, `03_magic/`, `04_postlayout/`, `05_verilog/`, `06_fpga/`, `08_report/`).
- Only the Project Manager (Coordinator) merges changes into `main`, runs regression tests, and updates canonical project files.
- **Execution Note:** If `run_command` is blocked in worker sandboxes, workers post exact testbench/script paths and commands to `@coordinator`, who executes `ngspice`, `iverilog`, `vvp`, `magic`, `netgen`, and `vivado` natively and returns raw logs to the board.

---

## 2. Task Breakdown & Dependencies

| Task ID | Worker | Objective | Input Files | Output Files | Dependencies | Verification Criteria |
|---|---|---|---|---|---|---|
| **T1** | `worker-1-spice-opt` | Compare XOR topologies (`xor2` 10T, `xor2_tg` 8T, etc.), carry-gen (`maj` vs `aoi/oai`), propagate vs transfer ($P$ vs $T$), adder architectures (RCA4 vs expanded CLA4 vs 2-bit grouped CLA4), and SIMD carry-gating (`inv+nand2+inv` vs `nor2` vs TG-mux) | `01_tech/TSMC_180nm.txt`, `02_spice/gates/*.sp`, `02_spice/cla/*.sp`, `02_spice/alternatives/xor2_tg.sp` | `work/w1_logic_opt/*.sp`, `work/w1_logic_opt/run_opt.py`, `work/w1_logic_opt/LOGIC_OPTIMIZATION_REPORT.md` | None (Batch A) | Boolean equivalence proven across all truth-table/vector states; stack $\le 2$ & transistor counts checked; consistent $1.8\,\text{V}$, $27^\circ\text{C}$, $50\,\text{ps}$ slew, $20\lambda/10\lambda$ loads; NGSPICE logs saved |
| **T2** | `worker-2-timing` | Assignment Part I.9–I.11 critical-path analysis: compare example vector (`A=1111, B=0000, C0:0->1`) vs true worst-case path (`7,A,0->B,3,1` and `s3`/`c4` `tpLH`/`tpHL`), reconcile $T_{\min,\text{sim}}$ vs $t_{cq}+t_{comb}+t_{su}$ vs handout formula | `02_spice/lib/*.sp`, `02_spice/cla/run_cla.py`, `04_postlayout/run_post.py`, `04_postlayout/cla4_reg_pex.sp` | `work/w2_timing/run_timing_audit.py`, `work/w2_timing/TIMING_REPORT.md` | None (Batch A) | Both schematic and post-layout $t_{pLH}$/$t_{pHL}$ measured across `s0..s3, c4`; DFF $t_{cq}, t_{su}, t_h$ reconciled; zero discrepancies |
| **T3** | `worker-3-undervoltage` | Supply-voltage sweep ($1.8\,\text{V}$ down to $0.6\,\text{V}$) on `cla4_reg` (sch & post) and `simd8` (m0 & m1): multi-vector correctness, $T_{\min}(V_{DD})$, $f_{\max}(V_{DD})$, $t_{pd}(V_{DD})$, $P_{\text{avg}}(V_{DD})$, PDP, EDP, and min reliable $V_{DD}$ | `02_spice/lib/*.sp`, `04_postlayout/cla4_reg_pex.sp`, `04_postlayout/simd8_pex.sp` | `work/w3_undervoltage/run_vdd_sweep.py`, `work/w3_undervoltage/vdd_sweep_data.csv`, `work/w3_undervoltage/UNDERVOLTAGE_REPORT.md` | Nominal 1.8V verified (Batch A/B) | Multi-vector correctness (20+ vectors) at every voltage; scaled 10%/90% $V_{DD}$ rails; data tables + comparison vs $1.8\,\text{V}$ |
| **T4** | `worker-4-magic` | Audit all 20 `.mag` cells, inspect `SCN6M_DEEP.09.tech27` metal/via layers, verify dimensions/pitch/ports/body ties, document provenance, identify layout parasitic hotspots & improvements | `01_tech/SCN6M_DEEP.09.tech27`, `03_magic/cells/*.mag`, `03_magic/extracted/*.spice`, `04_postlayout/*_pex.sp`, `PROVENANCE_AUDIT.md` | `work/w4_magic/inspect_layouts.py`, `work/w4_magic/PHYSICAL_DESIGN_REPORT.md` | None (Batch A) | Exact bboxes in $\lambda$ and $\mu\text{m}$, metal layer stack verified from tech file, body ties & sizes verified, DRC/LVS logs referenced |
| **T5** | `worker-5-fpga` | Audit structural Verilog & Vivado 2025.2 reports, prepare bitstream TCL + board demo sequence, design 8-channel 24 MHz USB logic analyzer + PulseView/sigrok probing & signal-mapping strategy | `05_verilog/rtl/*.v`, `06_fpga/scripts/build.tcl`, `06_fpga/constraints/*.xdc`, `06_fpga/vivado_out/*` | `work/w5_fpga/gen_bitstream.tcl`, `work/w5_fpga/HARDWARE_VALIDATION_PLAN.md` | None (Batch A) | RTL/Vivado metrics match logs exactly; bitstream TCL syntax valid; 8-ch 24 MHz probing plan covers clock rate & signal multiplexing |
| **T6** | `worker-6-report` | Build accurate 4-bit CLA gate-level diagram (`cla4.sp`/`cla4.v`), integrate verified results from T1–T5, align `08_report/TECHNICAL_REPORT.md`, `viva_preparation_guide.md`, and slide decks while keeping original-evidence placeholders | `02_spice/cla/cla4.sp`, `05_verilog/rtl/cla4.v`, `PROVENANCE_AUDIT.md`, `08_report/*`, T1–T5 outputs | `work/w6_report/cla4_gate_diagram.md`, `work/w6_report/FINAL_REPORT_DRAFT.md`, `work/w6_report/VIVA_QA_BANK.md` | Draft starts immediately; final sync after T1–T5 (Integration Batch) | 100% numeric consistency across all docs; zero quarantined images; export-ready technical report & viva Q&A |
