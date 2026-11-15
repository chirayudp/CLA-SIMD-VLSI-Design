# High-Performance Registered 4-Bit CLA & Reconfigurable 8-Bit SIMD Adder in 180nm CMOS

**Course**: EC2.201 VLSI Design — Monsoon 2026  
**Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)  
**Student**: Chirayu D P  
**Roll Number**: `2025102013`  
**Instructor**: Prof. Abhishek Srivastava  

---

## 1. Project Summary & Performance Highlights

This repository contains the complete transistor-level SPICE design, physical MAGIC layout, structural Verilog RTL, and FPGA implementation for:
1. **Part I: Registered 4-Bit Carry Look-Ahead Adder (CLA4)**:
   - Pure static CMOS logic, strictly adhering to **maximum series stack $\le 2$**.
   - Input/output registers: 9 positive-edge D flip-flops at input, 5 at output (Handout Fig. 1(i)).
   - **Performance**: Schematic $f_{\max} = \mathbf{1332\,\text{MHz}}$ ($T_{\min} = 751\,\text{ps}$), Post-Layout $f_{\max} = \mathbf{1017\,\text{MHz}}$ ($T_{\min} = 983\,\text{ps}$, exceeding 1 GHz in 180nm CMOS!).
2. **Part II: Reconfigurable 8-Bit SIMD Adder**:
   - Dual-mode operation: **Mode 0** (1x 8-bit addition) vs. **Mode 1** (2x independent 4-bit additions).
   - Zero-glitch static carry-gating cell: $\mathbf{Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)}$.
   - Low overhead vs direct baseline CLA8: delay penalty **$+2.8\%$** ($+22.3\,\text{ps}$), dynamic power savings in Mode 1: **$-12.3\%$** ($1.19\,\text{mW}$ vs $1.37\,\text{mW}$).
3. **Part III: Structural Verilog & FPGA Synthesis**:
   - 1-to-1 gate-level hierarchy matching SPICE subcircuits instance-for-instance.
   - 512 exhaustive vectors (CLA4) and 262,144 vectors (SIMD8) verified with 0 errors.
   - Targeted for Xilinx Spartan-7 (`XC7S50-CSGA324-1`).
4. **Physical Verification**:
   - Standard cell height pitch: $79\lambda = 7.11\,\mu\text{m}$.
   - Continuous $V_{DD}$ and $GND$ power rails for direct side-by-side cell abutment.
   - **DRC = 0 errors**, **LVS = 100% Match** across all standard cells and top-level macros.

---

## 2. Clean Project Directory Structure

```
cla_simd_project/
|-- 01_tech/                  # TSMC 180nm BSIM3v3 SPICE model & SCN6M_DEEP tech file
|-- 02_spice/                 # Complete transistor-level SPICE subcircuits & testbenches
|   |-- gates/                # Primitive gates (inv, nand2, nor2, aoi21, oai21, aoi22, maj, cgate)
|   |-- flipflop/             # Master-slave transmission-gate DFF (dff.sp) & bisection scripts
|   |-- cla/                  # 4-bit CLA blocks (pg, pg0, carry4, sum, cla4) & verification scripts
|   |-- integration/          # Macro netlists (cla4_reg.sp, simd8.sp, cla8.sp)
|   |-- alternatives/         # Topology alternatives (xor2_tg.sp vs xor2.sp)
|   |-- testbenches/          # Standalone verification testbenches (tb_inv, tb_nor2, tb_complex_gates)
|   |-- results/              # Live NGSPICE simulation measurement logs (.log)
|   `-- lib/                  # Top-level library includes (common.sp, cla.sp, simd.sp)
|-- 03_magic/                 # Physical layout database
|   |-- cells/                # All 20 active layout geometry files (.mag)
|   |-- scripts/              # Layout generation & DRC validation scripts (.tcl)
|   |-- results/              # Official DRC reports, LVS reports & flow summaries
|   `-- extracted/            # Extracted post-layout SPICE netlists
|-- 04_postlayout/            # Parasitic extraction (PEX) netlists (*_pex.sp) & SIMD runners
|-- 05_verilog/               # Digital RTL modeling & simulation
|   |-- rtl/                  # Structural gate-level Verilog code matching SPICE 1-to-1
|   |-- behavioral/           # Golden algorithmic addition models
|   |-- tb/                   # Exhaustive self-checking testbenches (tb_cla4.v, tb_simd8.v)
|   |-- figures/              # Static visual captures of GTKWave simulation waveforms
|   |-- sim/                  # Compiled simulation binary objects (.vvp)
|   `-- *.vcd                 # VCD waveform dumps for GTKWave inspection
|-- 06_fpga/                  # FPGA synthesis & implementation
|   |-- constraints/          # Pin and timing constraints (cla4_top.xdc, simd8_top.xdc)
|   `-- scripts/              # Vivado batch synthesis script (build.tcl)
|-- 07_figures/               # Verified schematics, layout screenshots & waveform plots
|   |-- magic_snapshots/      # All 21 high-res layout & verification PNG snapshots + README.md
|   |-- m1/                   # DFF characterization plots (setup, hold, clock-to-q)
|   |-- m2/                   # CLA4 schematics and waveforms (carry4, sum, reg_crit)
|   `-- m4/                   # Chip floorplans and standard-cell layouts
|-- 08_report/                # Presentation packages & viva defense documentation
|   |-- simple_presentation/  # 13-slide student presentation blueprints & Gemini prompts
|   |-- viva_preparation_guide.md # Comprehensive 10-minute demo script & open-file defense manual
|   |-- presentation_source/  # Detailed 25-slide reference package
|   `-- mid_evaluation_presentation.pptx # Widescreen PowerPoint slide deck
|-- logs/                     # Audit logs grounding all reported project metrics
|-- archive/                  # Historical reference project, superseded drafts & large dumps
|-- CLEANUP_LOG.md            # Complete audit trail of cleanup and verification commands
|-- Course_project_vlsid2026_Due1Dec2026.pdf # Official course assignment handout
|-- course_assignment_text.txt
`-- README.md                 # This guide
```

---

## 3. Which Files to Open During Evaluation

If the instructor asks you to open a file, open the corresponding primary file:

| Domain | File to Open | Why Open This File | Key Talking Point to Defend |
|---|---|---|---|
| **SPICE Gate** | [`02_spice/gates/nor2.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/gates/nor2.sp) | 2-input NOR subcircuit | Pin B is $22.3\%$ faster than Pin A ($56.4\,\text{ps}$ vs $72.6\,\text{ps}$) due to internal node $m$ precharging. |
| **SPICE Gating** | [`02_spice/gates/cgate.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/gates/cgate.sp) | Carry-gating cell | 8T static CMOS implementation of $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$. |
| **SPICE DFF** | [`02_spice/flipflop/dff.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/flipflop/dff.sp) | Master-slave TG DFF | Bisection characterization: $t_{cq}=144.7\,\text{ps}$, $t_{su}=58.3\,\text{ps}$, $t_h=24.5\,\text{ps}$. |
| **SPICE Carry Core**| [`02_spice/cla/carry4.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/cla/carry4.sp) | 4-bit lookahead logic | 2-bit group factoring ($G_{21}, T_{21}$) guarantees series stack $\le 2$. |
| **SPICE Macro** | [`02_spice/integration/cla4_reg.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/integration/cla4_reg.sp) | Registered 4-bit CLA | Handout Fig. 1(i) integration: 9 input DFFs, CLA core, 5 output DFFs (632T). |
| **SPICE SIMD** | [`02_spice/integration/simd8.sp`](file:///home/chirayudp/designs/cla_simd_project/02_spice/integration/simd8.sp) | 8-bit SIMD top-level | Connects dual 4-bit CLAs with carry gating cell; 432 transistors total. |
| **Verilog RTL** | [`05_verilog/rtl/cla4.v`](file:///home/chirayudp/designs/cla_simd_project/05_verilog/rtl/cla4.v) | Structural 4-bit CLA | All 30 gate instances match `02_spice/cla/cla4.sp` 1-to-1 without behavioral shortcuts. |
| **Verilog SIMD**| [`05_verilog/rtl/simd8.v`](file:///home/chirayudp/designs/cla_simd_project/05_verilog/rtl/simd8.v) | Structural 8-bit SIMD | Reconfigurable architecture with carry gating: `assign cin1 = c4 & (~simd_mode);`. |
| **MAGIC Layout**| [`03_magic/cells/cla4_reg.mag`](file:///home/chirayudp/designs/cla_simd_project/03_magic/cells/cla4_reg.mag) | Full registered chip layout | $220 \times 44\,\mu\text{m}$ ($9,680\,\mu\text{m}^2$), 4 standard-cell rows, DRC: 0 errors, LVS: MATCH. |
| **MAGIC Tech** | [`01_tech/SCN6M_DEEP.09.tech27`](file:///home/chirayudp/designs/cla_simd_project/01_tech/SCN6M_DEEP.09.tech27) | MOSIS rules file | Enforces $\lambda = 0.09\,\mu\text{m}$, minimum gate length $0.18\,\mu\text{m}$, well spacings. |

---

## 4. How to Run Important Simulations

Run all commands from the workspace root: `cd ~/designs/cla_simd_project`.

### A. NGSPICE Simulations

#### 1. Gate Timing & Power Verification (Standalone Decks)
```bash
# Characterize primitive gates (INV, NOR2, NAND2)
ngspice -b 02_spice/testbenches/tb_inv.sp
ngspice -b 02_spice/testbenches/tb_nor2.sp
ngspice -b 02_spice/testbenches/tb_nand2.sp

# Characterize complex gates (AOI21, OAI21, AOI22, MAJ)
ngspice -b 02_spice/testbenches/tb_complex_gates.sp

# Compare Static CMOS XOR (10T) vs Transmission-Gate XOR (8T)
ngspice -b 02_spice/testbenches/tb_xor_comp.sp
```

#### 2. D Flip-Flop Dynamic Characterization
```bash
# Verify 16 functional states with glitch injection
python3 02_spice/flipflop/run_dff.py func

# Measure clock-to-Q, setup time, and hold time via binary bisection
python3 02_spice/flipflop/run_dff.py tcq
python3 02_spice/flipflop/run_dff.py setup
python3 02_spice/flipflop/run_dff.py hold
```

#### 3. Full Registered 4-Bit CLA Simulation
```bash
# Exhaustive 512-vector functional check at 1 GHz (1000 ps period)
python3 02_spice/cla/run_cla.py func 1000

# Critical path transition simulation at maximum frequency (751 ps period / 1.33 GHz)
python3 02_spice/cla/run_cla.py func 751
```

#### 4. Part II 8-Bit SIMD Functional & Performance Benchmarks
```bash
# Functional check over 890 vectors in Mode 0 and Mode 1
python3 04_postlayout/run_simd.py func sch

# Worst-case propagation delay comparison between baseline CLA8 and SIMD8
python3 04_postlayout/run_simd.py tpd sch

# Average dynamic power and Energy-Delay Product (EDP) calculation
python3 04_postlayout/run_simd.py power sch 2000
```

---

### B. Verilog Simulation & Waveforms (Icarus Verilog & GTKWave)

#### 1. 4-Bit CLA Exhaustive Functional Simulation (512 Vectors)
```bash
iverilog -o 05_verilog/sim/tb_cla4.vvp \
  05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v \
  05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/tb/tb_cla4.v

vvp 05_verilog/sim/tb_cla4.vvp
# Output: [PASS] All 512 combinations correct.
```

#### 2. 8-Bit SIMD Exhaustive Simulation (262,144 Vectors)
```bash
iverilog -o 05_verilog/sim/tb_simd8.vvp \
  05_verilog/rtl/gates.v 05_verilog/rtl/pg.v 05_verilog/rtl/carry4.v \
  05_verilog/rtl/sum.v 05_verilog/rtl/cla4.v 05_verilog/rtl/simd8.v \
  05_verilog/tb/tb_simd8.v

vvp 05_verilog/sim/tb_simd8.vvp
# Output: [PASS] Mode 0: All 131072 combinations correct.
# Output: [PASS] Mode 1: All 131072 combinations correct.
```

#### 3. Inspect Waveforms in GTKWave
```bash
gtkwave 05_verilog/tb_cla4.vcd &
gtkwave 05_verilog/tb_simd8_top.vcd &
```

---

### C. How to Open and Inspect MAGIC Layouts

To open any layout with the correct technology file and display settings:
```bash
# Open the registered 4-bit CLA macro layout
cd 03_magic/cells && magic -T ../../01_tech/SCN6M_DEEP.09.tech27 cla4_reg.mag

# Open individual gates
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 nor2.mag
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 cgate.mag
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 dff.mag
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 simd8.mag
```

To run a headless DRC check script on the inverter:
```bash
magic -dnull -noconsole 03_magic/scripts/validate_inv_drc.tcl
# Output: Total DRC errors found: 0
```

---

## 5. Summary of Supporting Documentation

- [`08_report/simple_presentation/`](file:///home/chirayudp/designs/cla_simd_project/08_report/simple_presentation/): The recommended **13-slide presentation blueprint** with copy-paste Gemini prompts for widescreen PowerPoint generation.
- [`08_report/viva_preparation_guide.md`](file:///home/chirayudp/designs/cla_simd_project/08_report/viva_preparation_guide.md): The **authoritative viva manual**, including:
  1. 5–7 minute walkthrough script.
  2. 10-point open-file defense analysis for all 20 core project files.
  3. Honest optimization analysis (what was actually optimized vs standard choices).
  4. Audited 10-point error register and honest roadmap to the Dec 1 submission.
- [`07_figures/magic_snapshots/`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/): 21 high-resolution ($1200 \times 825$) PNG snapshots of all layouts, floorplans, and DRC/LVS/PEX terminal outputs.
- [`CLEANUP_LOG.md`](file:///home/chirayudp/designs/cla_simd_project/CLEANUP_LOG.md): Complete audit log of all files moved to `archive/` or removed, along with post-cleanup test execution logs.
