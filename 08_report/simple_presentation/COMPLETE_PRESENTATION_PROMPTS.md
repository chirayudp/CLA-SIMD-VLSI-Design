# Complete 13-Slide Presentation Prompts for Gemini / ChatGPT

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  
**Target Format**: 16:9 Widescreen Presentation  

Copy and paste each slide prompt into Google Gemini, ChatGPT, or your preferred presentation generator. Populate `[TO BE MEASURED]` fields from verified NGSPICE/MAGIC/Icarus logs and insert Chirayu's original captures at `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`.

---

## SLIDE 1 PROMPT: TITLE & METADATA
```text
Create a clean, professional 16:9 widescreen title slide.
Style: Authentic engineering student presentation. Clean, uncluttered, professional aesthetic.
Background: Dark Navy Blue (#0F172A) with crisp white text and emerald green (#10B981) / light blue (#38BDF8) accents.
Layout:
- Top / Center:
  - Course Tag (Light Blue pill badge): "EC2.201 VLSI DESIGN — COURSE PROJECT"
  - Main Title (Bold, 38pt): "Design and Physical Implementation of a Registered 4-Bit CLA with 8-Bit SIMD Reconfigurability"
  - Subtitle (20pt, Light Gray #94A3B8): "Transistor-Level SPICE Design, MAGIC Layout, and Verilog RTL Implementation in TSMC 180nm CMOS"
- Middle Section (3-card horizontal grid representing the 3 assignment parts):
  - Card 1: "PART I: 4-Bit Registered CLA" -> SPICE Transistor Sizing, Stack <= 2 Logic, MAGIC Layouts
  - Card 2: "PART II: 8-Bit SIMD Reconfigurable" -> 8T Carry-Gating Cell, Dual 4-bit / Single 8-bit Modes, PPA Comparison
  - Card 3: "PART III: Verilog & FPGA" -> Structural Verilog (1:1 with SPICE), Exhaustive Testbenches, Spartan-7 Target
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
    * Process: TSMC 180nm CMOS (BSIM3v3.2, VDD = 1.8V, T = 27 C)
    * Layout Rules: SCN6M_DEEP (lambda = 0.09 um, Lmin = 0.18 um)
    * Standard-Cell Pitch: Uniform 79 lambda (7.11 um) cell height
    * Primary Rule: Series Transistor Stack <= 2 (NMOS and PMOS)
    * Registered Architecture: Handout Figure 1(i) with input & output DFFs
- Right Column (50% width): Assignment Breakdown & Deliverables Card.
  - Section Header: "Official Assignment Scope"
  - 3 Distinct Colored Cards:
    1. "Part I: 4-Bit Registered CLA"
       - SPICE transistor sizing & characterization
       - DFF setup/hold measurement via bisection
       - Full MAGIC standard cell layouts (DRC & LVS status: [TO BE MEASURED])
    2. "Part II: 8-Bit SIMD Architecture"
       - 8T static carry-gating cell: Cin1 = C4 AND NOT(SIMD_MODE)
       - Mode 0 (8-bit) and Mode 1 (dual 4-bit) SPICE validation
       - PPA overhead comparison against direct 8-bit CLA
    3. "Part III: Verilog RTL & FPGA"
       - Structural Verilog matching SPICE instances 1-to-1
       - Exhaustive simulation (512 & 262k vectors) + Behavioral golden model
       - Target: Xilinx Spartan-7 XC7S50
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
    * 2-Bit Group Factoring: Eliminates deep 4-transistor series stacks.
  - Equations Card (Navy background #1E293B with white/gold text):
    "Bitwise: gi = ai * bi,  ti = ai + bi
     Group:   G21 = g2 + t2*g1,  T21 = t2*t1
     Carry 1: c1 = INV(MAJ(a0, b0, c0))
     Carry 2: c2 = OAI21(~G21, ~T21, ~c0)
     Carry 3: c3 = INV(AOI21(G21, T21, c0))
     Carry 4: c4 = OAI21(~G32, ~T32, ~c2)"
- Right Column (52% width): Architectural Schematic Showcase.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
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
  - Summary Card: "TSMC 180nm | VDD = 1.8V | FO1 Load"
  - Data Table:
    Columns: "Gate", "Transistors", "Stack", "tpd (ps)", "Power (uW)"
    Row 1: inv   | 2T  | 1 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 2: nand2 | 4T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: nor2  | 4T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: aoi21 | 6T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: oai21 | 6T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 6: aoi22 | 8T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 7: maj   | 10T | 2 | [TO BE MEASURED] | [TO BE MEASURED]
- Right Column (46% width): NOR2 Pin Asymmetry Focus Card.
  - Header: "NOR2 Pin Asymmetry Analysis"
  - Top Card: Explanatory circuit diagram showing series PMOS with internal node 'm' (Pin A vs Pin B delay delta: [TO BE MEASURED]).
  - Bottom Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Takeaway Banner: "Critical path routing optimization: Late-arriving signals mapped to the faster inner PMOS pin."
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
    * Topology: Positive-edge master-slave TG DFF (30 transistors in active D-17 netlist).
    * Method: Binary bisection search at +10% tcq degradation threshold.
    * Hold-Race Margin: [TO BE MEASURED].
  - Characterization Table:
    Columns: "Timing Parameter", "Schematic", "Post-Layout", "Condition"
    Row 1: Clock-to-Q (tcq, rising)  | [TO BE MEASURED] | [TO BE MEASURED] | CLK -> Q rise
    Row 2: Clock-to-Q (tcq, falling) | [TO BE MEASURED] | [TO BE MEASURED] | CLK -> Q fall
    Row 3: Setup Time (tsetup)       | [TO BE MEASURED] | [TO BE MEASURED] | D edge vs CLK
    Row 4: Hold Time (thold)         | [TO BE MEASURED] | [TO BE MEASURED] | D hold after CLK
- Right Column (50% width): Waveform Showcase (2 stacked images).
  - Top Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Bottom Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Setup/hold and clock-to-Q characterization curves from NGSPICE."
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
    * Exhaustive Verification: 512 input vectors @ 1 GHz -> [TO BE MEASURED].
    * Worst-Case Transition: A = 15 (1111), B = 0 (0000), C0: 0 -> 1 (path C0 -> S3).
    * Combinational Delay: tpd = [TO BE MEASURED] (sch) / [TO BE MEASURED] (post-layout).
    * Power & PDP at fmax: [TO BE MEASURED].
  - Frequency Metric Card (Emerald green accent container):
    "Synchronous Period: Tmin = tcq + tpd + tsetup = [TO BE MEASURED]
     -> fmax,sync = [TO BE MEASURED] (Schematic) / [TO BE MEASURED] (Post-Layout)
     Handout Formula (Q10): 1 / (tpd + tsetup + thold) = [TO BE MEASURED]"
- Right Column (50% width): Critical Path Waveform Card.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Critical path transient waveform showing clock, input registers, C0 toggle, and S3 transition."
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
    Columns: "Cell", "Transistors", "DRC", "LVS"
    Row 1: inv_10_20 | 2T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 2: nand2     | 4T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: nor2      | 4T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: aoi21     | 6T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: maj       | 10T | [TO BE MEASURED] | [TO BE MEASURED]
    Row 6: dff       | 30T | [TO BE MEASURED] | [TO BE MEASURED]
  - Verification Banner:
    "Audit Result: DRC and NetGen LVS verification across 20 cells: [TO BE MEASURED]"
- Right Column (52% width): Standard-Cell Layout Showcase.
  - Triple Image Grid:
    * Card 1: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
    * Card 2: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
    * Card 3: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Standard-cell physical layouts in MAGIC with uniform 79 lambda pitch and abutting power rails."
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
    * Macro Area: [TO BE MEASURED]
    * Transistor Count: 632 Transistors (active netlist)
    * Physical Density: [TO BE MEASURED]
  - Row Distribution Breakdown:
    * Row 4 (Top): 5 Output DFFs + Sum Generation (S[3:0], C4)
    * Row 3: Carry Look-Ahead Matrix (carry4.mag)
    * Row 2: Bit Transmit/Generate Blocks (pg.mag)
    * Row 1 (Bottom): 9 Input DFFs (A[3:0], B[3:0], Cin)
  - Features Banner:
    "Metal 1 abutting rails + vertical M2 power straps | Clock skew: [TO BE MEASURED] | DRC: [TO BE MEASURED]"
- Right Column (56% width): Dual Floorplan & Layout Visual Showcase.
  - Top Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Bottom Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Complete physical floorplan and MAGIC layout of the registered CLA adder."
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
    Row 3: 1 | 0 | 0 | Dual SIMD  | Upper CLA evaluates with Cin1 = 0
    Row 4: 1 | 1 | 0 | Dual SIMD  | C4 blocked from upper CLA
  - Hardware Overhead:
    "Direct CLA8: 424T vs SIMD8: 432T (Overhead = +8 Transistors, +1.89%)"
- Right Column (50% width): Floorplan & Carry-Gate Layout Card.
  - Top Card (50% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Bottom Card (46% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: SIMD-8 block diagram with 8T carry-gating cell layout in MAGIC."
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
    Row 1: Transistor Count        | 424T             | 432T             | 432T             | +8T (+1.89%)
    Row 2: Propagation Delay (sch) | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: Propagation Delay (pex) | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: Dynamic Power           | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: Energy-Delay Product    | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
  - Key Insights Box:
    "Mode 0 Delay & Power Penalty: [TO BE MEASURED]
     Mode 1 Power Savings vs Mode 0: [TO BE MEASURED]"
- Right Column (46% width): Physical SIMD8 Layout & Verification Card.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Complete physical layout of the 432-transistor 8-bit SIMD adder in MAGIC."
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
      - gates.v: Primitive cell models (inv, nand2, nor2, aoi21, oai21, aoi22, maj, cgate)
      - pg.v: Bitwise transmit/generate (pg and pg0)
      - carry4.v: 2-level CLA carry generator matching carry4.sp
      - sum.v: Single-stage AOI22 sum generator matching sum.sp
      - simd8.v: Top-level 8-bit SIMD module with cgate
    * Golden Behavioral Model (05_verilog/behavioral/):
      - Algorithmic reference used for self-checking automated verification.
- Right Column (50% width): Side-by-Side Code Comparison Card.
  - Header: "SPICE Subcircuit vs. Structural Verilog (carry4)"
  - Top Code Container (SPICE .sp):
    "Xaoi_c3 G21 T21 c0 c3_bar aoi21
     Xinv_c3 c3_bar c3 inv
     Xoai_c4 G32_bar T32_bar c2_bar c4 oai21"
  - Bottom Code Container (Verilog .v):
    "aoi21 u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
     inv   u_inv_c3 (.a(c3_bar), .y(c3));
     oai21 u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));"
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
  - Header: "Icarus Verilog Verification & Spartan-7 Target"
  - Key Bullets:
    * CLA4 Verification (tb_cla4.v): 512 vectors -> [TO BE MEASURED].
    * SIMD8 Verification (tb_simd8.v): 262,144 vectors across Mode 0 & Mode 1 -> [TO BE MEASURED].
    * Waveform Inspection: [TO BE CAPTURED in GTKWave].
    * FPGA Target: Xilinx Spartan-7 (XC7S50-CSGA324-1), 100 MHz constraint.
    * Constraints & Build Script: 06_fpga/constraints/*.xdc & 06_fpga/scripts/build.tcl verified.
  - Transparent Status Banner:
    "Vivado Synthesis & Physical Hardware Demo: BLOCKED (requires Vivado & physical Spartan-7 board)"
- Right Column (50% width): Waveform Showcase.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: GTKWave digital simulation waveform showing Mode 0 and Mode 1 addition."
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
  - Header: "Honest Verification Status"
  - Status Checklist Card:
    * [VERIFIED STATIC] Part I/II SPICE Netlists: Stack <= 2, sizing, counts & testbench fixes verified
    * [VERIFIED STATIC] Part III Verilog & XDC/Tcl: 1-to-1 SPICE equivalence & port mappings fixed
    * [PENDING EXEC] NGSPICE, Icarus Verilog, MAGIC DRC/Extract/LVS runs: [TO BE MEASURED]
    * [BLOCKED] Original Screenshots/Waveforms: To be captured manually by Chirayu D P
    * [BLOCKED] Vivado Synthesis & Spartan-7 Board Demo: Requires Vivado & lab FPGA hardware
- Right Column (48% width): Roadmap & Milestone Timeline Card.
  - Header: "Remaining Actions for Final Submission"
  - Milestone Timeline:
    * Action 1: Run NGSPICE, Icarus Verilog, and MAGIC DRC/LVS batch scripts and record logs.
    * Action 2: Capture original NGSPICE, GTKWave, and MAGIC layout screenshots into 07_figures/.
    * Action 3: Run Vivado synthesis and Spartan-7 hardware demo in lab when hardware is available.
```
