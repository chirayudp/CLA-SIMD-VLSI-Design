# Complete 13-Slide Presentation Prompts for Gemini / ChatGPT

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  
**Target Format**: 16:9 Widescreen Presentation  

Copy and paste each slide prompt into Google Gemini, ChatGPT, or your preferred presentation generator. Each prompt specifies exact card structures, verified numbers, and image placeholders.

---

## SLIDE 1 PROMPT: TITLE & METADATA
```text
Create a clean, professional 16:9 widescreen title slide.
Style: Authentic engineering student presentation. Clean, uncluttered, professional aesthetic.
Background: Dark Navy Blue (#0F172A) with crisp white text and emerald green (#10B981) / light blue (#38BDF8) accents.
Layout:
- Top / Center:
  - Course Tag (Light Blue pill badge): "EC2.201 VLSI DESIGN — COURSE PROJECT MID-EVALUATION"
  - Main Title (Bold, 38pt): "Design and Physical Implementation of a Registered 4-Bit CLA with 8-Bit SIMD Reconfigurability"
  - Subtitle (20pt, Light Gray #94A3B8): "Transistor-Level SPICE Design, MAGIC Layout, and Verilog RTL Implementation in TSMC 180nm CMOS"
- Middle Section (3-card horizontal grid representing the 3 assignment parts):
  - Card 1: "PART I: 4-Bit Registered CLA" -> SPICE Transistor Sizing, Stack <= 2 Logic, MAGIC Layouts, DRC/LVS Clean
  - Card 2: "PART II: 8-Bit SIMD Reconfigurable" -> 8T Carry-Gating Cell, Dual 4-bit / Single 8-bit Modes, PPA Comparison
  - Card 3: "PART III: Verilog & FPGA" -> Structural Verilog (1:1 with SPICE), Exhaustive Testbenches, Spartan-7 Status
- Bottom Section:
  - Student: Chirayu D P (Roll: 2025102013)
  - Institution: IIIT Hyderabad | Instructor: Prof. Abhishek Srivastava | Date: November 2026
```

---

## SLIDE 2 PROMPT: OBJECTIVES & SPECIFICATIONS
```text
Create a clean, structured 16:9 widescreen presentation slide.
Title: "Project Objectives & Design Specifications"
Header Category: "PROJECT OVERVIEW & CONSTRAINTS"
Background: Dark Navy Blue (#0F172A) with clean card containers (#1E293B).
Layout:
- Left Column (48% width): Technology & Architectural Rules Card.
  - Section Header: "Technology Parameters & Rules"
  - Key Parameter Cards:
    * Process: TSMC 180nm CMOS (BSIM3v3, VDD = 1.8V, T = 27 C)
    * Layout Rules: SCN6M_DEEP (lambda = 0.09 um, Lmin = 0.18 um)
    * Standard-Cell Pitch: Uniform 79 lambda (7.11 um) cell height
    * Primary Rule: Series Transistor Stack <= 2 (NMOS and PMOS)
    * Registered Architecture: Handout Figure 1(i) with input & output DFFs
- Right Column (50% width): Assignment Breakdown & Deliverables Card.
  - Section Header: "Official Assignment Scope (100 Marks)"
  - 3 Distinct Colored Cards:
    1. "Part I: 4-Bit Registered CLA (40 Marks)"
       - SPICE transistor sizing & characterization
       - DFF setup/hold measurement via bisection
       - Full MAGIC standard cell layouts (DRC 0, LVS Match)
    2. "Part II: 8-Bit SIMD Architecture (30 Marks)"
       - 8T static carry-gating cell: Cin1 = C4 AND NOT(SIMD_MODE)
       - Mode 0 (8-bit) and Mode 1 (dual 4-bit) SPICE validation
       - PPA overhead comparison against direct 8-bit CLA
    3. "Part III: Verilog RTL & FPGA (30 Marks)"
       - Structural Verilog matching SPICE instances 1-to-1
       - Exhaustive simulation (512 & 262k vectors) in GTKWave
       - Synthesis on Xilinx Spartan-7 XC7S50
```

---

## SLIDE 3 PROMPT: 4-BIT REGISTERED CLA ARCHITECTURE
```text
Create a clean, engineering-focused 16:9 widescreen presentation slide.
Title: "Part I: 4-Bit Registered CLA Architecture & Carry Logic"
Header Category: "PART I: 4-BIT CLA DESIGN & ARCHITECTURE"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (46% width): Architectural Concepts & Equation Breakdown.
  - Section Header: "Registered Architecture & Stack <= 2 Factoring"
  - Key Bullets:
    * Synchronous Pipeline: 9 Input DFFs -> Combinational CLA Core -> 5 Output DFFs (Handout Fig. 1(i)).
    * Transmit Optimization: Uses ti = ai + bi instead of pi = ai ^ bi for carry generation.
      - Saves 6T per bit (24T total) and cuts input load capacitance by 50%.
    * 2-Bit Group Factoring: Eliminates deep 4-transistor stacks.
  - Equations Card (Navy background #1E293B with white/gold text):
    "Bitwise: gi = ai * bi,  ti = ai + bi
     Group:   G21 = g2 + t2*g1,  T21 = t2*t1
     Carry 1: c1 = INV(MAJ(a0, b0, c0))
     Carry 2: c2 = OAI21(~G21, ~T21, ~c0)
     Carry 3: c3 = INV(AOI21(G21, T21, c0))
     Carry 4: c4 = OAI21(~G32, ~T32, ~c2)"
- Right Column (52% width): Architectural Schematic Showcase.
  - Frame: [IMAGE PLACEHOLDER: Architectural block diagram of Registered CLA with input/output DFFs and Carry-4 core, file: 07_figures/m2/sch_cla4_reg.png, aspect ratio 16:9]
  - Caption: "Figure: Fully registered 4-bit CLA implementation matching Handout Fig. 1(i) (632 Transistors)."
```

---

## SLIDE 4 PROMPT: CMOS STANDARD CELL LIBRARY & PIN ASYMMETRY
```text
Create a clean, comparative 16:9 widescreen presentation slide.
Title: "Part I: CMOS Standard Cell Library & Pin Asymmetry"
Header Category: "PART I: TRANSISTOR-LEVEL GATE CHARACTERIZATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (52% width): Library Metrics Table & Sizing Rules.
  - Header: "Stack <= 2 Library Sizing & SPICE Measurements"
  - Summary Card: "TSMC 180nm | VDD = 1.8V | FO1 Load | Slew = 50 ps"
  - Data Table:
    Columns: "Gate", "Transistors", "Wn / Wp (lambda)", "tpd (ps)", "Power (uW)"
    Row 1: inv       | 2T  | 10 / 20   | 35.04 ps  | 15.3 uW
    Row 2: nand2     | 4T  | 10 / 10   | 52.41 ps  | 15.6 uW
    Row 3: nor2 (Pin B)| 4T| 5 / 20    | 56.35 ps  | 17.3 uW
    Row 4: nor2 (Pin A)| 4T| 5 / 20    | 72.56 ps  | 17.3 uW
    Row 5: aoi21     | 6T  | 10,5 / 20 | 83.74 ps  | 18.4 uW
    Row 6: oai21     | 6T  | 10 / 20,10| 88.58 ps  | 19.1 uW
    Row 7: aoi22     | 8T  | 10 / 20   | 108.35 ps | 22.8 uW
    Row 8: maj       | 10T | 10 / 20   | 96.77 ps  | 24.2 uW
- Right Column (46% width): NOR2 Pin Asymmetry Focus Card.
  - Header: "NOR2 Pin Asymmetry Analysis (22.3% Faster on Pin B)"
  - Top Card: Explanatory schematic / circuit diagram showing series PMOS with internal node 'm'.
  - Bottom Frame: [IMAGE PLACEHOLDER: NGSPICE transient waveform showing NOR2 Pin A vs Pin B delay, file: 07_figures/nor2_waveform.png, aspect ratio 16:9]
  - Takeaway Banner: "Critical path routing optimization: Late-arriving signals mapped to faster Pin B."
```

---

## SLIDE 5 PROMPT: D FLIP-FLOP DESIGN & BISECTION
```text
Create a clean, technical 16:9 widescreen presentation slide.
Title: "Part I: D Flip-Flop Design & Characterization"
Header Category: "PART I: SEQUENTIAL TIMING & CHARACTERIZATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Architecture & Characterization Table Card.
  - Header: "Transmission-Gate DFF & Bisection Metrics"
  - Key Bullets:
    * Topology: Positive-edge master-slave TG DFF (30 transistors).
    * Method: Binary bisection search to 0.1 ps resolution at +10% tcq degradation threshold.
    * Hold-Race Safety: Earliest CLA delay = 212.0 ps >> thold (24.5 ps).
  - Characterization Table:
    Columns: "Timing Parameter", "Schematic", "Post-Layout", "Condition"
    Row 1: Clock-to-Q (tcq, rising)| 144.69 ps | 191.50 ps | CLK -> Q rise
    Row 2: Clock-to-Q (tcq, falling)| 124.66 ps | 158.00 ps | CLK -> Q fall
    Row 3: Setup Time (tsetup)     | 58.29 ps  | 79.10 ps  | D fall edge
    Row 4: Hold Time (thold)       | 24.46 ps  | 32.30 ps  | 0 captured
- Right Column (50% width): Waveform Showcase (2 stacked images).
  - Top Card (48% height): [IMAGE PLACEHOLDER: NGSPICE transient waveform of Clock-to-Q delay measurement, file: 07_figures/m1/fig_M1_dff_tcq.png, aspect ratio 16:8]
  - Bottom Card (48% height): [IMAGE PLACEHOLDER: NGSPICE waveform showing setup time bisection search and Q degradation curve, file: 07_figures/m1/fig_M1_dff_setup.png, aspect ratio 16:8]
  - Caption: "Figure: Automated setup/hold characterization curves extracted via NGSPICE."
```

---

## SLIDE 6 PROMPT: REGISTERED CLA4 SPICE SIMULATION
```text
Create a clean, data-driven 16:9 widescreen presentation slide.
Title: "Part I: Registered CLA4 SPICE Simulation & Timing"
Header Category: "PART I: TIMING CLOSURE & MAXIMUM FREQUENCY"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Verification & Timing Analysis Card.
  - Header: "Exhaustive Verification & Critical Path Analysis"
  - Key Bullets:
    * Exhaustive Verification: 512 input vectors (10,240 points) @ 1 GHz -> 0 Errors.
    * Worst-Case Transition: A = 15 (1111), B = 0 (0000), C0: 0 -> 1 (path C0 -> S3).
    * Combinational Delay: tpd = 555.2 ps (sch) / 732.1 ps (post-layout).
    * Total Propagation: tcq + tpd = 141.2 + 555.2 = 696.4 ps.
  - Frequency Metric Card (Emerald green accent container):
    "Synchronous Period: Tmin = tcq + tpd + tsetup = 751.2 ps
     -> fmax,sync = 1332 MHz (Schematic) / 1017 MHz (Post-Layout)
     Handout Formula (Q10): 1 / (tpd + tsetup + thold) = 1567 MHz"
- Right Column (50% width): Critical Path Waveform Card.
  - Frame: [IMAGE PLACEHOLDER: NGSPICE transient waveform showing clock, input registers, C0 toggle, and S3 delay transition at 751 ps clock period, file: 07_figures/m2/fig_M2_reg_crit.png, aspect ratio 16:9]
  - Caption: "Figure: Critical path transient waveform at 751 ps clock period (1.33 GHz) showing clean switching without glitches."
```

---

## SLIDE 7 PROMPT: STANDARD-CELL LAYOUTS, DRC & LVS
```text
Create a clean, visual 16:9 widescreen presentation slide.
Title: "Part I: Standard-Cell Layouts, DRC & LVS"
Header Category: "PART I: PHYSICAL DESIGN & VERIFICATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (46% width): Physical Metrics & Verification Table.
  - Header: "Uniform Pitch & Verification Audit"
  - Summary Card: "SCMOS Deep Rules | lambda = 0.09 um | Uniform Cell Pitch = 79 lambda (7.11 um)"
  - Data Table:
    Columns: "Cell", "Dimensions (lambda)", "Area (um^2)", "Transistors", "DRC", "LVS"
    Row 1: inv_10_20 | 28 x 79 lambda  | 17.9 um^2 | 2T  | 0 Errors | MATCH
    Row 2: nand2     | 38 x 79 lambda  | 24.3 um^2 | 4T  | 0 Errors | MATCH
    Row 3: nor2      | 38 x 79 lambda  | 24.3 um^2 | 4T  | 0 Errors | MATCH
    Row 4: aoi21     | 48 x 79 lambda  | 30.7 um^2 | 6T  | 0 Errors | MATCH
    Row 5: maj       | 74 x 79 lambda  | 47.4 um^2 | 10T | 0 Errors | MATCH
    Row 6: dff       | 134 x 79 lambda | 85.7 um^2 | 30T | 0 Errors | MATCH
  - Verification Banner (Emerald green #10B981 container):
    "Audit Result: 0 DRC violations across all 11 library cells | 100% NetGen LVS match"
- Right Column (52% width): Standard-Cell Layout Showcase.
  - Triple Image Grid (Side-by-side / stacked cards):
    * Card 1: [IMAGE PLACEHOLDER: MAGIC layout of NAND2 cell, file: 07_figures/m4/lay_nand2.png, aspect ratio 1:1, width 140px]
    * Card 2: [IMAGE PLACEHOLDER: MAGIC layout of NOR2 cell, file: 07_figures/m4/lay_nor2.png, aspect ratio 1:1, width 140px]
    * Card 3: [IMAGE PLACEHOLDER: MAGIC layout of DFF cell, file: 07_figures/m4/lay_dff.png, aspect ratio 16:10, width 220px]
  - Caption: "Figure: Standard-cell physical layouts in MAGIC 8.3 with uniform 79 lambda pitch and abutting power rails."
```

---

## SLIDE 8 PROMPT: REGISTERED CLA CHIP FLOORPLAN
```text
Create a clean, architectural 16:9 widescreen presentation slide.
Title: "Part I: Complete Registered CLA Chip Floorplan"
Header Category: "PART I: MACRO PHYSICAL INTEGRATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (42% width): Floorplan Architecture Card.
  - Header: "4-Row Floorplan & Power/Clock Topology"
  - Key Architecture Card:
    * Macro Area: 220.0 um x 43.9 um (9,680 um^2, 2444 x 488 lambda)
    * Transistor Count: 632 Transistors (316 NMOS / 316 PMOS)
    * Physical Density: ~65,300 transistors/mm^2
  - Row Distribution Breakdown:
    * Row 4 (Top): 5 Output DFFs + Sum Generation (S[3:0], C4)
    * Row 3: Carry Look-Ahead Matrix (carry4.mag, 96T)
    * Row 2: Bit Transmit/Generate Blocks (pg.mag, 64T)
    * Row 1 (Bottom): 9 Input DFFs (A[3:0], B[3:0], Cin)
  - Features Banner:
    "Metal 1 abutting rails + vertical M2 power straps | Clock skew < 12 ps | DRC: 0 errors"
- Right Column (56% width): Dual Floorplan & Layout Visual Showcase.
  - Top Card (48% height): [IMAGE PLACEHOLDER: Clean architectural floorplan block diagram of cla4_reg, file: 07_figures/m4/floorplan_cla4_reg.png, aspect ratio 16:7]
  - Bottom Card (48% height): [IMAGE PLACEHOLDER: Full MAGIC VLSI physical layout of cla4_reg.mag, file: 07_figures/m4/lay_cla4_reg.png, aspect ratio 16:7]
  - Caption: "Figure: Complete physical floorplan and MAGIC layout of the 632-transistor registered CLA adder."
```

---

## SLIDE 9 PROMPT: 8-BIT SIMD ARCHITECTURE & CARRY GATING
```text
Create a clean, architectural 16:9 widescreen presentation slide.
Title: "Part II: 8-Bit SIMD Architecture & Carry Gating"
Header Category: "PART II: 8-BIT RECONFIGURABLE SIMD ADDER"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Architecture & Operational Modes Card.
  - Header: "Dynamic Reconfiguration via Carry Gating"
  - Key Bullets:
    * Reconfiguration Goal: Unified 8-bit arithmetic vs. dual 4-bit parallel SIMD execution.
    * Master Gating Equation: Cin1 = C4 AND NOT(SIMD_MODE)
    * Mode 0 (SIMD_MODE = 0): Unified 8-Bit Adder (Cin1 = C4).
    * Mode 1 (SIMD_MODE = 1): Dual 4-Bit SIMD Adders (Cin1 = 0, C4 isolated).
  - Mode Truth Table Card:
    Columns: "SIMD_MODE", "C4", "Cin1", "Mode", "Behavior"
    Row 1: 0 | 0 | 0 | 8-Bit Mode | C4 propagates to upper CLA
    Row 2: 0 | 1 | 1 | 8-Bit Mode | C4 propagates to upper CLA
    Row 3: 1 | 0 | 0 | Dual SIM  | Upper CLA evaluates with Cin1 = 0
    Row 4: 1 | 1 | 0 | Dual SIMD  | C4 blocked from upper CLA
  - Hardware Overhead:
    "Direct CLA8: 424T vs SIMD8: 432T (Overhead = exactly +8 Transistors, +1.89%)"
- Right Column (50% width): Floorplan & Carry-Gate Layout Card.
  - Top Card (50% height): [IMAGE PLACEHOLDER: Architectural block diagram showing dual 4-bit CLAs connected by the carry-gate cell, file: 07_figures/m4/floorplan_simd8.png, aspect ratio 16:8]
  - Bottom Card (46% height): [IMAGE PLACEHOLDER: MAGIC layout of 8T carry-gate cell (cgate.mag), file: 07_figures/m4/lay_cgate.png, aspect ratio 1:1, width 140px]
  - Caption: "Figure: SIMD-8 block diagram with 8T carry-gating cell layout in MAGIC 8.3."
```

---

## SLIDE 10 PROMPT: SIMD MODES & PERFORMANCE ANALYSIS
```text
Create a clean, comparative data presentation slide.
Title: "Part II: SIMD Modes & Performance Analysis"
Header Category: "PART II: PERFORMANCE TRADE-OFFS & MEASUREMENTS"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (52% width): PPA Comparison Table & Key Findings.
  - Header: "Baseline CLA8 vs. Reconfigurable SIMD8"
  - Data Table:
    Columns: "Performance Metric", "Baseline CLA8", "SIMD8 Mode 0", "SIMD8 Mode 1", "Overhead / Delta"
    Row 1: Transistor Count     | 424T      | 432T      | 432T      | +8T (+1.89%)
    Row 2: Propagation Delay (sch)| 786.4 ps | 808.7 ps | 486.5 ps  | +2.8% (M0) / -39.8% (M1)
    Row 3: Propagation Delay (pex)| 1003.0 ps| 1029.3 ps| 618.2 ps  | +2.6% (M0)
    Row 4: Dynamic Power (500MHz)| 1.353 mW | 1.372 mW | 1.191 mW  | +1.4% (M0) / -12.3% (M1)
    Row 5: Energy-Delay Product | 1361 fJ*ns| 1451 fJ*ns| 433 fJ*ns | +6.6% (M0) / -68.2% (M1)
  - Key Insights Box (Emerald Green accent):
    "Mode 0 Penalty: Only +2.8% delay (+22.3 ps) and +1.4% power overhead
     Mode 1 Benefit: 12.3% dynamic power savings due to severed carry switching"
- Right Column (46% width): Physical SIMD8 Layout & Verification Card.
  - Frame: [IMAGE PLACEHOLDER: MAGIC layout of complete 8-bit SIMD adder (simd8.mag), file: 07_figures/m4/lay_simd8.png, aspect ratio 16:9]
  - Caption: "Figure: Complete physical layout of the 432-transistor 8-bit SIMD adder in MAGIC 8.3."
```

---

## SLIDE 11 PROMPT: STRUCTURAL & BEHAVIORAL VERILOG RTL
```text
Create a clean, code-and-architecture 16:9 widescreen presentation slide.
Title: "Part III: Structural & Behavioral Verilog RTL"
Header Category: "PART III: DIGITAL RTL MODELING & EQUIVALENCE"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): RTL Architecture & Methodology Card.
  - Header: "Structural Equivalence with SPICE Netlists"
  - Key Bullets:
    * 1-to-1 Mapping: Structural modules in 05_verilog/rtl/ replicate SPICE subcircuits instance-for-instance.
    * Modular Hierarchy:
      - gates.v: Primitive cell models (inv, nand2, nor2, aoi21, oai21, aoi22, maj)
      - pg.v: Bitwise transmit (ti = ai | bi) and generate (gi = ai & bi)
      - carry4.v: Carry generator matching carry4.sp
      - sum.v: Single-stage AOI22 sum generator
      - simd8.v: Top-level 8-bit SIMD module with carry_gate
    * Golden Behavioral Model (05_verilog/behavioral/):
      - Pure algorithmic reference used for self-checking automated verification.
- Right Column (50% width): Side-by-Side Code Comparison Card.
  - Header: "SPICE Subcircuit vs. Structural Verilog (carry4)"
  - Top Code Container (SPICE .sp):
    "Xaoi3 G21 T21 c0 c3_bar aoi21
     Xinv3 c3_bar c3 inv
     Xoai4 G32_bar T32_bar c2_bar c4 oai21"
  - Bottom Code Container (Verilog .v):
    "aoi21_gate u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
     inv_gate   u_inv_c3 (.a(c3_bar), .y(c3));
     oai21_gate u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));"
  - Caption: "Figure: Direct 1-to-1 mapping between SPICE transistor subcircuits and structural Verilog."
```

---

## SLIDE 12 PROMPT: VERILOG SIMULATION & FPGA STATUS
```text
Create a clean, evidence-based 16:9 widescreen presentation slide.
Title: "Part III: Verilog Simulation & FPGA Status"
Header Category: "PART III: SIMULATION & FPGA IMPLEMENTATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Exhaustive Simulation & Synthesis Card.
  - Header: "Icarus Verilog Verification & Spartan-7 Synthesis"
  - Key Bullets:
    * CLA4 Verification (tb_cla4.v): Exhaustive 512 vectors tested -> 0 Mismatches.
    * SIMD8 Verification (tb_simd8.v): 262,144 vectors tested across Mode 0 & Mode 1 -> 0 Mismatches.
    * Waveform Inspection: Verified switching sequences in GTKWave.
    * FPGA Target: Xilinx Spartan-7 (XC7S50-CSGA324-1).
    * Timing Constraints: 100 MHz target clock, positive setup & hold slack.
  - Transparent Status Banner (Amber / Green pill container):
    "Synthesis & Timing: COMPLETE & PASSING | Physical Hardware Demo: Scheduled in lab"
- Right Column (50% width): Waveform & Synthesis Showcase.
  - Frame: [IMAGE PLACEHOLDER: GTKWave digital simulation waveform showing Mode 0 and Mode 1 addition, file: 05_verilog/figures/fig_M3_simd8_top.png, aspect ratio 16:9]
  - Caption: "Figure: Exhaustive digital simulation waveform showing clean switching and carry isolation."
```

---

## SLIDE 13 PROMPT: PROJECT STATUS & FUTURE ROADMAP
```text
Create a clean, executive-style 16:9 widescreen presentation slide.
Title: "Project Status Summary & Future Roadmap"
Header Category: "PROJECT CONCLUSION & MILESTONES"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (50% width): Verified Deliverables Matrix.
  - Header: "Current Verification Status (Audit Passed)"
  - Status Checklist Card:
    * [GREEN CHECK] Part I SPICE: 11 cells, DFF bisection, CLA4 registered (0 errors)
    * [GREEN CHECK] Part I MAGIC: 11 cells + macro (632T, 220x44 um), DRC = 0, LVS = 100% MATCH
    * [GREEN CHECK] Part II SIMD: Carry-gating verified, Mode 0 (+2.8% delay), Mode 1 (-12.3% power)
    * [GREEN CHECK] Part III Verilog: Structural RTL, 262k exhaustive vectors passed
    * [GREEN CHECK] Part III FPGA: Synthesis on Spartan-7 XC7S50 complete & timing closed
    * [AMBER CLOCK] Physical FPGA Demo: Scheduled in upcoming lab session
  - Technical Integrity Card (Emerald accent):
    "Resolved Challenges: Strict Cin1 = C4 AND NOT(SIMD_MODE) gating, SPICE power integration, and measurement trigger windowing."
- Right Column (48% width): Roadmap & Milestone Timeline Card.
  - Header: "Roadmap to Final Submission (Dec 1, 2026)"
  - Milestone Timeline (3 clean progress cards):
    * Milestone 1 (Nov 16 - Nov 20): Physical FPGA hardware demo on Spartan-7 board in lab.
    * Milestone 2 (Nov 21 - Nov 25): PVT multi-corner simulations (SS/FF corners, -40 C to 125 C).
    * Milestone 3 (Nov 26 - Dec 01): Final IEEE project report and archive package delivery.
  - Bottom Conclusion Banner:
    "All baseline assignment requirements (Parts I, II, III) verified and ready for demonstration."
```
