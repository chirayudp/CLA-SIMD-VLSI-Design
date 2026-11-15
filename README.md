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
   - Zero-glitch carry gating cell ($c_{in1} = C_{out0} \cdot \overline{\text{mode}}$).
   - Low overhead vs direct baseline CLA8: delay penalty **$+2.6\%$**, power penalty **$+1.3\%$**, with **$-12.3\%$** power reduction in Mode 1.
3. **Part III: Structural Verilog & FPGA Synthesis**:
   - 1-to-1 gate-level hierarchy matching SPICE subcircuits.
   - 512 exhaustive vectors (CLA4) and 262,144 vectors (SIMD8) verified with 0 errors.
   - Targeted for Xilinx Spartan-7 (`XC7S50-1CSGA324C`).
4. **Physical Verification**:
   - Standard cell height pitch: $79\lambda = 7.11\,\mu\text{m}$.
   - Continuous $V_{DD}$ and $GND$ power rails for direct side-by-side cell abutment.
   - **DRC = 0 errors**, **LVS = 100% Match** across all 17 subcircuits and top-level chips.

---

## 2. Canonical Directory Structure

```
cla_simd_project/
├── 00_admin/               # Administrative documents, specs, and design decision logs
├── 01_tech/                # Technology files (TSMC 180nm BSIM3v3 model & SCN6M_DEEP.09.tech27)
├── 02_spice/               # Complete SPICE netlist library and testbenches
│   ├── gates/              # Primitive gates (inv, nand2, nor2, aoi21, oai21, aoi22, maj, xor2, cgate)
│   ├── flipflop/           # D flip-flop (dff, tg) and dynamic bisection testbenches
│   ├── cla/                # CLA core blocks (pg, pg0, carry4, sum, cla4) and test decks
│   ├── integration/        # Top-level circuits (cla4_reg, simd8, cla8)
│   ├── alternatives/       # Topology alternatives (xor2_tg)
│   ├── testbenches/        # Verification testbenches (tb_inv, tb_nand2, tb_nor2, tb_complex_gates, tb_xor_comp)
│   ├── results/            # Live NGSPICE simulation logs (.log)
│   ├── lib/                # Modular library includes (common.sp, cla.sp, dff.sp, simd.sp)
│   └── dff -> flipflop     # Symbolic link for automated scripts
├── 03_magic/               # MAGIC physical layout database
│   ├── cells/              # Layout files (.mag), extraction (.ext), and LVS decks (.spice)
│   ├── extracted/          # Extracted post-layout SPICE netlists
│   └── scripts/            # Non-interactive layout & extraction flow scripts
├── 04_postlayout/          # Parasitic extraction (PEX) verification and delay/power benchmarks
├── 05_verilog/             # Verilog RTL and simulation testbenches
│   ├── rtl/                # Structural gate-level Verilog code matching SPICE
│   ├── tb/                 # Exhaustive self-checking testbenches
│   └── sim/                # Compiled simulation binaries (.vvp)
├── 06_fpga/                # Vivado synthesis scripts, timing constraints (.xdc), and reports
├── 07_figures/             # Native NGSPICE hardcopy waveforms (.eps, .pdf, .png), schematics, layouts
│   ├── m1/                 # DFF characterization figures (setup, hold, tcq)
│   ├── m2/                 # CLA4 schematics and waveforms (carry, sum, reg_crit, reg_func)
│   └── m4/                 # Layout screenshots and chip floorplans
├── 08_report/              # Evaluation deliverables and defense documentation
│   ├── mid_evaluation_presentation.pptx  # 14-slide academic slide deck
│   ├── generate_presentation.py          # Automated PPTX presentation generator
│   ├── viva_preparation_guide.md         # Comprehensive viva manual & 10-minute demo script
│   └── viva_cheat_sheet.md               # Quick-recall reference card
└── logs/                   # Simulation, tool execution, and verification logs
```

---

## 3. Prerequisites & Environment Setup

Run all commands from the repository root (`~/designs/cla_simd_project`).

### Required Tools
- **NGSPICE** (`ngspice` v38+): Circuit simulation and native waveform generation
- **MAGIC** (`magic` v8.3+): VLSI physical layout, DRC, and parasitic extraction
- **Icarus Verilog** (`iverilog`, `vvp`): Verilog simulation
- **Ghostscript & Poppler** (`ps2pdf`, `pdftoppm`): PostScript to PDF/PNG conversion
- **Python 3** with `python-pptx`: Presentation generation and test runner orchestration

### Environment Setup
Set OpenMP threads to 1 for consistent, reproducible NGSPICE batch simulations:
```bash
export OMP_NUM_THREADS=1
```

---

## 4. How to Run Live SPICE Simulations

Every number reported in this project comes directly from actual `.meas` lines in live simulation logs.

### A. Primitive Gate & Complex Gate Verification
Simulate all primitive gates (INV, NAND2, NOR2, AOI21, OAI21, AOI22, MAJ) under $50\,\text{ps}$ slew and FO1 load:
```bash
# 1. Run all 7 primitive gate types across all 16 input combinations (112 samples)
python3 02_spice/cla/run_cla.py gates
# Expected: GATES_FUNC samples=112 errors=0 negative_test_errors=112 PASS

# 2. Run sensitized timing & power characterization for complex gates (AOI21, OAI21, AOI22, MAJ)
ngspice -b 02_spice/testbenches/tb_complex_gates.sp > 02_spice/results/tb_complex_gates.log 2>&1
cat 02_spice/results/tb_complex_gates.log | grep -E "tphl|tplh|tpd|pavg"

# 3. Run Static CMOS XOR (10T) vs Transmission Gate XOR (8T) comparison
ngspice -b 02_spice/testbenches/tb_xor_comp.sp > 02_spice/results/tb_xor_comp.log 2>&1
cat 02_spice/results/tb_xor_comp.log | grep -E "tplh|tphl|tpd|pavg"
```

### B. D Flip-Flop Functional & Dynamic Bisection Characterization
Measure clock-to-Q, setup time, and hold time via binary bisection down to 0.1 ps precision:
```bash
# 1. Functional test across 16 clock transitions with asynchronous glitch injection (<1 sec)
python3 02_spice/dff/run_dff.py func
# Expected: FUNC errors=0/16 negative_test_errors=16/16 glitch_free=True PASS

# 2. Dynamic characterization (bisection to 0.1 ps using +10% tcq degradation criterion)
python3 02_spice/dff/run_dff.py char
# Expected output:
# tcq_r = 144.7 ps, tcq_f = 124.7 ps
# tsetup (worst, D fall) = 58.3 ps
# thold (worst, 0 captured) = 24.5 ps
```

### C. 4-Bit CLA Functional, Exhaustive & Critical-Path Simulations
Verify the full 4-bit CLA core and registered top circuit (Handout Fig. 1(i)):
```bash
# 1. Verify P/G module (all combinations)
python3 02_spice/cla/run_cla.py pg
# Expected: PG_FUNC samples=63 errors=0 PASS

# 2. Verify Sum module
python3 02_spice/cla/run_cla.py sum
# Expected: SUM_FUNC samples=9 errors=0 PASS

# 3. Exhaustive verification of Carry Generator across all 512 (A, B, C0) vectors (6,656 points)
python3 02_spice/cla/run_cla.py carry
# Expected: CARRY_FUNC samples=6656 errors=0 PASS

# 4. Exhaustive verification of complete CLA4 core across all 512 vectors (10,240 points)
python3 02_spice/cla/run_cla.py cla4
# Expected: CLA4_FUNC samples=10240 errors=0 PASS

# 5. Registered circuit simulation at 1 GHz (T = 1000 ps)
python3 02_spice/cla/run_cla.py func 1000
# Expected: FUNC T=1000 ps errors=0/100 PASS

# 6. Registered circuit simulation at the schematic maximum frequency limit (T = 751 ps, 1332 MHz)
python3 02_spice/cla/run_cla.py func 751
# Expected: FUNC T=751 ps errors=0/100 PASS

# 7. Critical path analysis across 390 transitions at T = 751 ps
python3 02_spice/cla/run_cla.py crit 751
# Measures worst-case clock-to-output = 696.4 ps (A=15, B=0, C0: 0->1), tpd = 555.2 ps
```

### D. Part II: 8-Bit Reconfigurable SIMD Adder Simulations
Test dual-mode operation and compare against baseline direct 8-bit CLA:
```bash
# 1. Functional check of Mode 0, Mode 1, and baseline CLA8
python3 04_postlayout/run_simd.py func sch
# Expected: All 890 outputs correct per mode, 0 errors, negative test 100% passed

# 2. Critical path delay penalty check (Part II.4a)
# Measures baseline CLA8 delay (786.4 ps) vs SIMD Mode 0 delay (808.7 ps) -> penalty = +2.8%
# Measures SIMD Mode 1 isolated delay = 486.5 ps
```

---

## 5. How to Generate Native NGSPICE Waveforms

Per course policy, **no external Python/Matplotlib plotting is used** for waveform evidence. All plots are rendered by NGSPICE using `hardcopy` PostScript drivers and converted via Ghostscript:

```bash
# 1. Generate CLA waveforms (pg, sum, carry, reg_func, reg_crit)
sh 02_spice/cla/make_figs.sh

# 2. Generate DFF waveforms (func, tcq, setup, hold)
for f in func tcq setup hold; do
  ngspice -p < 02_spice/flipflop/fig_$f.cmd > logs/m1/fig_$f.log 2>&1
  ps2pdf -dEPSCrop 07_figures/m1/fig_M1_dff_$f.eps 07_figures/m1/fig_M1_dff_$f.pdf
done

# 3. Convert all generated vector PDFs to high-resolution PNGs (150 DPI)
for f in 07_figures/m1/*.pdf 07_figures/m2/*.pdf; do
  base="${f%.pdf}"
  pdftoppm -png -r 150 -singlefile "$f" "$base"
done
```
Waveforms are saved to `07_figures/` and carry student attribution in the plot title: `Chirayu.D.P-2025102013-`.

---

## 6. How to Run MAGIC Layout, DRC, and LVS

### A. Inspecting Layouts Interactively
Open any layout using the supplied technology file:
```bash
cd 03_magic/cells

# 1. Open Registered 4-bit CLA Chip
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 cla4_reg

# 2. Open 8-bit SIMD Reconfigurable Adder
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 simd8

# 3. Open Primitive Cells
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 dff
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 inv_10_20
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 nand2
magic -T ../../01_tech/SCN6M_DEEP.09.tech27 nor2
```

### B. In the MAGIC Interactive Console
Run these commands to verify layout geometry:
```tcl
expand              ;# Expand subcells to reveal transistor geometries
drc check           ;# Trigger full design rule check
drc count total     ;# Must return: "0" (Zero DRC errors!)
box values          ;# Check bounding box dimensions
select top cell     ;# Select top cell boundary
```

### C. Running Extraction and LVS
To re-extract any cell to SPICE and audit netlist equivalence:
```bash
cd 03_magic/cells
magic -dnull -noconsole << EOF
tech load ../../01_tech/SCN6M_DEEP.09.tech27
load cla4_reg
extract all
ext2spice lvs
ext2spice -o cla4_reg_extracted.sp
quit -noprompt
EOF
```

---

## 7. How to Run Structural Verilog RTL Testbenches

Exhaustively verify structural Verilog RTL against behavioral assertions:
```bash
cd 05_verilog

# 1. Run 4-Bit CLA Exhaustive Testbench (512 vectors)
iverilog -o sim/tb_cla4.vvp tb/tb_cla4.v rtl/gates.v rtl/pg.v rtl/carry4.v rtl/sum.v rtl/cla4.v
vvp sim/tb_cla4.vvp
# Expected: "CLA4: 512 / 512 vectors passed. 0 errors."

# 2. Run Registered 4-Bit CLA Testbench (520 vectors)
iverilog -o sim/tb_cla4_top.vvp tb/tb_cla4_top.v rtl/gates.v rtl/pg.v rtl/carry4.v rtl/sum.v rtl/cla4.v rtl/dff.v rtl/cla4_top.v
vvp sim/tb_cla4_top.vvp
# Expected: "CLA4_TOP: 520 / 520 vectors passed. 0 errors."

# 3. Run 8-Bit SIMD Exhaustive Testbench (262,144 vectors across Mode 0 and Mode 1)
iverilog -o sim/tb_simd8.vvp tb/tb_simd8.v rtl/gates.v rtl/pg.v rtl/carry4.v rtl/sum.v rtl/cla4.v rtl/cgate.v rtl/simd8.v
vvp sim/tb_simd8.vvp
# Expected: "SIMD8: 262144 / 262144 vectors passed. 0 errors."
```

---

## 8. How to Present the Project (10-Minute Live Demo Script)

During the evaluation, open the PowerPoint presentation [08_report/mid_evaluation_presentation.pptx](file:///home/chirayudp/designs/cla_simd_project/08_report/mid_evaluation_presentation.pptx) side-by-side with your terminal. Follow this minute-by-minute timeline:

```
+-----------------------------------------------------------------------------+
| MINUTE | SLIDE   | LIVE ACTION / COMMAND             | KEY TALKING POINT     |
+--------+---------+-----------------------------------+-----------------------+
| 0:00   | Slide 1 | Show title & summary card         | State name, roll no,  |
| - 1:30 |         |                                   | Part I, II, III scope |
+--------+---------+-----------------------------------+-----------------------+
| 1:30   | Slide 2 | Explain stack <= 2 logic:         | "ti saves 6T vs pi;   |
| - 3:00 | & 3     | c1 (MAJ), c2 (OAI21), c3 (AOI21), | Cin1 = C4 AND NOT(SIMD_MODE)     |
|        |         | c4 (OAI21), s = AOI22             | isolates halves"      |
+--------+---------+-----------------------------------+-----------------------+
| 3:00   | Slide 8 | Run live in terminal:             | "Glitch free, 0.1 ps  |
| - 4:30 |         | python3 02_spice/dff/run_dff.py   | bisection: setup 58ps |
|        |         | func && char                      | hold 24ps, tcq 141ps" |
+--------+---------+-----------------------------------+-----------------------+
| 4:30   | Slide 11| Run live in terminal:             | "390 transitions:     |
| - 6:00 |         | python3 02_spice/cla/run_cla.py   | worst clk-out 696ps;  |
|        |         | crit 751                          | fmax = 1332 MHz"      |
+--------+---------+-----------------------------------+-----------------------+
| 6:00   | Slide 10| Open MAGIC:                       | "Point at 79 lambda   |
| - 7:30 |         | cd 03_magic/cells &&              | pitch, continuous VDD |
|        |         | magic -T ../../01_tech/... cla4_reg| rails, DRC = 0"      |
+--------+---------+-----------------------------------+-----------------------+
| 7:30   | Slide 13| Run live in terminal:             | "Mode 0 delay penalty |
| - 8:45 |         | python3 04_postlayout/run_simd.py | +2.6%, power +1.3%;   |
|        |         | func sch                          | Mode 1 saves -12.3%"  |
+--------+---------+-----------------------------------+-----------------------+
| 8:45   | Slide 14| Show milestone roadmap & plan     | FPGA implementation,  |
| - 10:00|         |                                   | PVT corners, report   |
+-----------------------------------------------------------------------------+
```

---

## 9. Top 5 Viva Questions & Defense Answers

### Q1: Why is the maximum series stack restricted to $\le 2$?
> **Answer**: In 180nm CMOS ($V_{DD} = 1.8\,\text{V}$), stacking 3 or more series transistors severely degrades saturation current ($I_{D,\text{sat}} \propto 1/K_{\text{stack}}$), increases intermediate diffusion node parasitic capacitances, and worsens the body effect ($V_{th}$ increase). By decomposing carry and sum logic into AOI21, OAI21, and AOI22 gates, we maintain single- or two-stage logic depth while restricting all series paths to at most 2 devices.

### Q2: Why did you use $t_i = a_i + b_i$ in the carry logic instead of $p_i = a_i \oplus b_i$?
> **Answer**: The Boolean identity $g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$ holds because $p_i$ and $t_i$ differ only when $a_i = b_i = 1$, where $g_i = 1$ already dominates the carry expression. Computing $t_i = a_i + b_i$ requires only a single 4T NOR2 gate (plus inversion), whereas $p_i$ requires a 10T XOR gate. This eliminates 6 transistors per bit, halves input loading, and removes XOR delay from the carry chain.

### Q3: Why did you choose Static CMOS XOR over Transmission Gate XOR?
> **Answer**: Static CMOS XOR ($\text{NOR2} + \text{AOI21}$, 10T) provides full rail-to-rail swing ($0\,\text{V} \leftrightarrow 1.8\,\text{V}$), zero static leakage, robust noise margins ($NM_L = 0.72\,\text{V}, NM_H = 0.76\,\text{V}$), and inherent drive capability. Transmission-gate XOR (8T) suffers from threshold drops ($V_{th}$ loss), floating nodes during switching transitions, and lacks the drive strength to switch subsequent sum gates without extra buffers.

### Q4: Explain the input arc asymmetry in NOR2.
> **Answer**: In a static CMOS NOR2, series PMOS MP1 is connected to $V_{DD}$ and MP2 is connected to output $Y$. When input B (gate of MP2) switches, intermediate node $m$ is already charged to $V_{DD}$, so Arc $B \to Y$ is **$22.3\%$ faster** ($56.35\,\text{ps}$ vs $72.56\,\text{ps}$). When input A switches, node $m$ must charge through MP1 simultaneously. We deliberately map late-arriving critical signals to Pin B.

### Q5: How does the carry-gating cell operate in SIMD Mode 1?
> **Answer**: The carry-gating cell implements $c_{in1} = C_{out0} \cdot \overline{\text{mode}}$ using an 8T $\text{INV} + \text{NAND2} + \text{INV}$ structure. When $\text{mode} = 1$, $c_{in1}$ is clamped firmly to $0\,\text{V}$. This severs ripple carry propagation into the upper 4-bit adder, allowing CLA0 and CLA1 to execute independent 4-bit additions simultaneously while saving **$12.3\%$ dynamic power** in the upper half.

---

## 10. Deliverables & Documentation Reference

- **Presentation**: [08_report/mid_evaluation_presentation.pptx](file:///home/chirayudp/designs/cla_simd_project/08_report/mid_evaluation_presentation.pptx)
- **Detailed Viva Manual**: [08_report/viva_preparation_guide.md](file:///home/chirayudp/designs/cla_simd_project/08_report/viva_preparation_guide.md)
- **Quick Viva Cheat Sheet**: [08_report/viva_cheat_sheet.md](file:///home/chirayudp/designs/cla_simd_project/08_report/viva_cheat_sheet.md)
- **Project Backup Archive**: `/home/chirayudp/designs/cla_simd_project_backup_precleanup.tar.gz` (55 MB)
