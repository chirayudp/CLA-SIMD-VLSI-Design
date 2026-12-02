# High-Performance Registered 4-Bit CLA & Reconfigurable 8-Bit SIMD Adder in 180nm CMOS

**Course**: EC2.201 VLSI Design — Monsoon 2026  
**Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)  
**Student**: Chirayu D P  
**Roll Number**: `2025102013`  
**Instructor**: Prof. Abhishek Srivastava  

---

## 1. Project Summary & Verified Metrics

This repository contains the transistor-level SPICE design, physical MAGIC layouts, structural & behavioral Verilog HDL, and Vivado FPGA synthesis/implementation for:

1. **Part I: Registered 4-Bit Carry Look-Ahead Adder (`cla4_reg`)**:
   - Pure static CMOS logic, strictly adhering to **maximum series stack $\le 2$**.
   - Input/output registers: 9 positive-edge D flip-flops at input, 5 at output (Handout Fig. 1(i)), driving $20\lambda/10\lambda$ ($L = 2\lambda$) inverter loads (632 transistors total).
   - **Schematic (`ngspice-42`)**: $T_{\min,\text{sim}} = 751\,\text{ps}$ ($f_{\max,\text{sim}} = 1331.6\,\text{MHz}$), worst-case $t_{pd,\max} = 555.2\,\text{ps}$ (`7,A,0 -> B,3,1`, `s3`), $P_{\text{avg}} = 5.802\,\text{mW}$ at $T=751\,\text{ps}$ ($\text{PDP} = 3221.0\,\text{fJ}$).
   - **Post-Layout Fresh PEX (`ngspice-42`)**: $T_{\min,\text{sim}} = 983\,\text{ps}$ ($f_{\max,\text{sim}} = 1017.3\,\text{MHz}$), worst-case $t_{pd,\max} = 734.3\,\text{ps}$ (`7,A,0 -> B,3,1`, `s3`), $P_{\text{avg}} = 6.130\,\text{mW}$ at $T=983\,\text{ps}$ ($\text{PDP} = 4501.6\,\text{fJ}$); handout formula $1/(t_{pd,\max} + t_{su} + t_h) = 1182.4\,\text{MHz}$.
2. **Part II: Reconfigurable 8-Bit SIMD Adder (`simd8`, 432T vs Baseline `cla8`, 424T)**:
   - Dual-mode operation: **Mode 0** (1x 8-bit addition) vs. **Mode 1** (2x independent 4-bit additions).
   - Static carry-gating cell (`cgate`, 8T): $C_{\text{in1}} = C_4 \land \overline{\text{SIMD\_MODE}}$.
   - **Post-Layout Fresh PEX (`A=FF, B=00, Cin0 0->1 -> S7`)**: `cla8` $= 1002.6\,\text{ps}$ vs `simd8` Mode 0 $= 1029.0\,\text{ps}$ (**$+26.3\,\text{ps} / +2.6\%$** delay penalty).
   - **Post-Layout Power @ $T=1400\,\text{ps}$ (10 cycles, 110/110 pass)**: `cla8` $= 1.352\,\text{mW}$, `simd8` Mode 0 $= 1.369\,\text{mW}$ ($+1.3\%$), `simd8` Mode 1 $= 1.186\,\text{mW}$ (**$-12.3\%$**).
3. **Part III: Verilog RTL, Behavioral HDL & Vivado FPGA Flow**:
   - **Structural RTL (`05_verilog/rtl/`)**: 1-to-1 gate-level hierarchy matching SPICE subcircuits instance-for-instance; 512/512 vectors (`tb_cla4`) and 262,144/262,144 vectors (`tb_simd8`) pass (`iverilog 12.0` / `vvp`).
   - **Behavioral Verilog (`05_verilog/behavioral/`)**: 512/512 (`tb_cla`) and exhaustive Mode 0 + Mode 1 (`tb_simd`) pass with 0 errors.
   - **Vivado 2025.2 (`xc7s50csga324-1`)**: Behavioral sim, synthesis, post-synthesis functional sim, `route_design` implementation, and bitstream generation (`cla4_top.bit`, `simd8_top.bit`, `0` DRC) all PASS (`cla4_top`: 6 LUT prims / 4 Slice LUTs, 14 FF, 428.1 MHz; `simd8_top`: 19 LUT prims / 14 Slice LUTs, 28 FF, 218.3 MHz). **Physical FPGA board programming, oscilloscope captures & 24 MHz USB logic analyzer traces remain BLOCKED** (require lab board + instruments; see [`work/w5_fpga/HARDWARE_VALIDATION_PLAN.md`](file:///home/chirayudp/designs/cla_simd_project/work/w5_fpga/HARDWARE_VALIDATION_PLAN.md)).
4. **Undervoltage, Critical-Path & Physical Design Audits (`work/`)**:
   - **Logic Optimization (`work/w1_logic_opt/`)**: Transfer $T = A + B$ beats $P = A \oplus B$ by `26.9%` on `cla4`; 2-level grouped `cla4` (`212T`, stack $\le 2$) beats `rca4` (`130T`, `798.5 ps`) and flat stack-5 `cla4_exp` (`152T`, `698.8 ps`) with `483.9 ps` worst-case $t_{pd}$ and lowest PDP (`139.77 fJ`); modular `8T` `cgate` beats `5T` TG-based gating (`+86.0 ps` slower due to driver resistance).
   - **Critical-Path Audit (`work/w2_timing/`)**: Exhaustive screen distinguishes handout `F,0,0 -> F,0,1` (`321.97 ps` sch / `409.51 ps` post) from true worst-case `7,C,0 -> B,3,1` `s3` LH (`487.20 ps` sch / `603.80 ps` post; `cla4_reg`: `555.2 ps` sch / `734.3 ps` post) and reconciles $T_{\min,\text{sim}}$ (`751 ps` / `983 ps`) vs literal handout $f_{\max}$ formula.
   - **Undervoltage Scaling (`work/w3_undervoltage/`)**: 58-point sweep (`1.80 V -> 0.50 V`) establishes **$V_{DD,\min} = 0.60\,\text{V}$** (`325/325` `cla4_reg` @ `25.86 MHz` post / `420/420` `simd8` pass within 50 ns cap) and minimum EDP at **$1.20\,\text{V}$** (`-31.8%` sch / `-21.2%` post).
5. **Physical Verification (`03_magic/`, `work/w4_magic/`)**:
   - Standard cell height pitch: $79\lambda = 7.11\,\mu\text{m}$ ($\lambda = 0.09\,\mu\text{m}$); `cla4_reg` = $19{,}031.50\,\mu\text{m}^2$, `simd8` = $9{,}674.38\,\mu\text{m}^2$.
   - **MAGIC 8.3.105 DRC (`SCN6M_DEEP.09.tech27`)**: **0 DRC error groups across all 20 cells**.
   - **Netgen 1.5.324 LVS**: **20/20 cells MATCH uniquely** against flattened schematic netlists.
   - **Visual Captures (`07_figures/`)**: Reference-derived images have been quarantined to `archive/quarantined_images/`; `07_figures/` contains placeholders for original screenshots to be captured by Chirayu D P.

---

## 2. Project Directory Structure

```
cla_simd_project/
|-- 01_tech/                  # TSMC 180nm BSIM3v3 SPICE model & SCN6M_DEEP tech file
|-- 02_spice/                 # Transistor-level SPICE subcircuits, testbenches & summaries
|   |-- gates/                # Primitive gates (inv, nand2, nor2, aoi21, oai21, aoi22, maj, cgate, xor2)
|   |-- flipflop/             # Master-slave transmission-gate DFF (dff.sp) & bisection scripts
|   |-- cla/                  # 4-bit CLA blocks (pg, pg0, carry4, sum, cla4) & verification scripts
|   |-- integration/          # Macro netlists (cla4_reg.sp, simd8.sp, cla8.sp)
|   |-- alternatives/         # Topology alternatives (xor2_tg.sp vs xor2.sp)
|   |-- testbenches/          # Standalone gate testbenches (tb_inv, tb_nor2, tb_complex_gates, tb_xor_comp)
|   |-- results/              # Verification summary (spice_verification_summary.md)
|   `-- lib/                  # Top-level library includes (common.sp, dff.sp, cla.sp, simd.sp)
|-- 03_magic/                 # Physical layout database
|   |-- cells/                # All 20 layout geometry files (.mag)
|   |-- scripts/              # Batch DRC, extraction & LVS scripts (.tcl)
|   |-- results/              # Regenerated DRC & Netgen LVS reports + VERIFICATION_STATUS.md
|   |-- extracted/            # Freshly extracted SPICE & LVS netlists
|   |-- ref/                  # Flattened real-unit schematic LVS reference netlists
|   `-- lvs_prep/             # Netgen-formatted extracted LVS netlists (CMOSN/CMOSP)
|-- 04_postlayout/            # Freshly regenerated PEX netlists (*_pex.sp) & Part I/II runners
|-- 05_verilog/               # Digital HDL modeling & simulation
|   |-- rtl/                  # Structural gate-level Verilog matching SPICE 1-to-1
|   |-- behavioral/           # Behavioral CLA4 & SIMD8 Verilog + exhaustive testbenches
|   |-- tb/                   # Exhaustive structural & registered testbenches
|   |-- sim/                  # Compiled .vvp binaries & .vcd waveform dumps
|   `-- VERILOG_VERIFICATION.md
|-- 06_fpga/                  # Vivado synthesis, implementation & bitstream flow for Spartan-7
|   |-- constraints/          # Pin & timing constraints (cla4_top.xdc, simd8_top.xdc)
|   |-- scripts/              # Vivado batch flows (build.tcl, gen_bitstream.tcl)
|   |-- vivado_out/           # Vivado 2025.2 SUMMARY.txt, BITSTREAM_SUMMARY.txt, .bit, timing/util/power reports
|   `-- FPGA_STATUS.md
|-- 07_figures/               # Placeholders for Chirayu's original captures (reference figures quarantined)
|-- 08_report/                # TECHNICAL_REPORT.md, CLA4_GATE_DIAGRAM.md, OPTIMIZATION_JUSTIFICATION.md, VIVA_QA_BANK.md & slides
|-- work/                     # Phase 2 specialized engineering studies (w1..w6 scripts, CSV/JSON & reports)
|-- tasks/                    # Multi-worker coordination logs (MASTER_PLAN, WORKER_STATUS, INTEGRATION_LOG, FINAL_VERIFICATION)
|-- logs/                     # Fresh NGSPICE, Icarus Verilog, Magic, Netgen, Vivado & w1 logs
|-- archive/                  # Quarantined reference project, images & pre-recovery outputs
|-- PROVENANCE_AUDIT.md       # File-by-file provenance audit against reference archive
|-- Course_project_vlsid2026_Due1Dec2026.pdf
`-- README.md                 # This guide
```

---

## 3. Exact Commands to Reproduce All Verification

Run all commands from the workspace root: `cd /home/chirayudp/designs/cla_simd_project`.

### A. NGSPICE Schematic & Post-Layout Simulations
```bash
# 1. Standalone gates
ngspice -b 02_spice/testbenches/tb_inv.sp
ngspice -b 02_spice/testbenches/tb_nand2.sp
ngspice -b 02_spice/testbenches/tb_nor2.sp
ngspice -b 02_spice/testbenches/tb_complex_gates.sp
ngspice -b 02_spice/testbenches/tb_xor_comp.sp

# 2. D Flip-Flop characterization (schematic & post-layout)
python3 02_spice/flipflop/run_dff.py func
python3 02_spice/flipflop/run_dff.py tcq
python3 02_spice/flipflop/run_dff.py setup
python3 02_spice/flipflop/run_dff.py hold
python3 04_postlayout/run_dff_post.py

# 3. Part I: Registered 4-bit CLA (schematic & post-layout)
python3 02_spice/cla/run_cla.py func 1000
python3 02_spice/cla/run_cla.py crit 751
python3 02_spice/cla/run_cla.py power 751 555.2
python3 04_postlayout/run_post.py func 1000
python3 04_postlayout/run_post.py fmax 900 1100
python3 04_postlayout/run_post.py crit 983
python3 04_postlayout/run_post.py power 983 734.3

# 4. Part II: 8-bit SIMD vs Baseline CLA8 (schematic & post-layout)
python3 04_postlayout/run_simd.py tpd sch
python3 04_postlayout/run_simd.py power sch 2000
python3 04_postlayout/run_simd.py tpd post
python3 04_postlayout/run_simd.py power post 1400
```

### B. Verilog Simulation (Icarus Verilog & GTKWave)
```bash
# Structural RTL
iverilog -o 05_verilog/sim/tb_cla4.vvp 05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v 05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/tb/tb_cla4.v && vvp 05_verilog/sim/tb_cla4.vvp
iverilog -o 05_verilog/sim/tb_cla4_top.vvp 05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v 05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/rtl/dff.v 05_verilog/rtl/cla4_top.v 05_verilog/tb/tb_cla4_top.v && vvp 05_verilog/sim/tb_cla4_top.vvp
iverilog -o 05_verilog/sim/tb_simd8.vvp 05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v 05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/rtl/simd8.v 05_verilog/tb/tb_simd8.v && vvp 05_verilog/sim/tb_simd8.vvp
iverilog -o 05_verilog/sim/tb_simd8_top.vvp 05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v 05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/rtl/dff.v 05_verilog/rtl/simd8.v 05_verilog/rtl/simd8_top.v 05_verilog/tb/tb_simd8_top.v && vvp 05_verilog/sim/tb_simd8_top.vvp

# Behavioral Verilog
iverilog -o 05_verilog/sim/beh_tb_cla.vvp 05_verilog/behavioral/cla_4bit.v 05_verilog/behavioral/tb_cla.v && vvp 05_verilog/sim/beh_tb_cla.vvp
iverilog -o 05_verilog/sim/beh_tb_simd.vvp 05_verilog/behavioral/cla_4bit.v 05_verilog/behavioral/carry_gate.v 05_verilog/behavioral/simd_adder_8bit.v 05_verilog/behavioral/tb_simd.v && vvp 05_verilog/sim/beh_tb_simd.vvp

# Inspect VCD waveforms in GTKWave
gtkwave 05_verilog/sim/tb_cla4_top.vcd &
gtkwave 05_verilog/sim/tb_simd8_top.vcd &
```

### C. MAGIC DRC, Extraction & Netgen LVS
```bash
cd 03_magic/cells
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_drc_all.tcl
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_extract_all.tcl
magic -dnull -noconsole -T ../../01_tech/SCN6M_DEEP.09.tech27 ../scripts/run_lvs_extract_all.tcl

# Netgen LVS (inside iiith_vlsid_env container)
docker exec iiith_vlsid_env bash -c 'cd /foss/designs/cla_simd_project && for ref in 03_magic/ref/*_ref.sp; do cell=$(basename "$ref" _ref.sp); /foss/tools/netgen/bin/netgen -batch lvs "03_magic/lvs_prep/${cell}_lvs.spice $cell" "$ref $cell" 03_magic/scripts/netgen_setup.tcl "03_magic/results/${cell}_lvs.rpt"; done'
```

### D. Vivado FPGA Synthesis, Implementation & Bitstream Generation
```bash
cd 06_fpga
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source scripts/build.tcl -log logs/vivado.log -journal logs/vivado.jou
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source scripts/gen_bitstream.tcl -log logs/bitstream.log -journal logs/bitstream.jou
```

### E. Phase 2 Engineering Audits (`work/`)
```bash
python3 work/w1_logic_opt/run_opt.py
python3 work/w2_timing/run_timing_audit.py
python3 -u work/w3_undervoltage/run_vdd_sweep.py && python3 work/w3_undervoltage/plot_vdd_sweep.py
python3 work/w4_magic/audit_magic.py
```

---

## 4. Supporting Documentation

- [`08_report/TECHNICAL_REPORT.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/TECHNICAL_REPORT.md): Complete technical report containing only verified results and placeholders for manual captures.
- [`08_report/CLA4_GATE_DIAGRAM.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/CLA4_GATE_DIAGRAM.md): Complete 1-to-1 gate-level diagram and structural cross-reference of `cla4_reg`.
- [`08_report/OPTIMIZATION_JUSTIFICATION.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/OPTIMIZATION_JUSTIFICATION.md): Consolidated trade-off justification across SPICE optimization, timing, undervoltage, and layout PEX.
- [`08_report/VIVA_QA_BANK.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/VIVA_QA_BANK.md) & [`08_report/viva_preparation_guide.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/viva_preparation_guide.md): 30-question viva Q&A bank, verified highlights, pending captures, and hardware blockers.
- [`work/w5_fpga/HARDWARE_VALIDATION_PLAN.md`](file:///home/chirayudp/designs/cla_simd_project/work/w5_fpga/HARDWARE_VALIDATION_PLAN.md): Boolean board demo sequence and 8-channel 24 MHz PulseView/sigrok logic analyzer setup.
- [`PROVENANCE_AUDIT.md`](file:///home/chirayudp/designs/cla_simd_project/PROVENANCE_AUDIT.md): Provenance audit and final recovery checklist.
- [`08_report/simple_presentation/`](file:///home/chirayudp/designs/cla_simd_project/08_report/simple_presentation/) & [`08_report/presentation_source/`](file:///home/chirayudp/designs/cla_simd_project/08_report/presentation_source/): Cleaned slide blueprints with `[PLACEHOLDER: ...]` markers for Chirayu's screenshots.
