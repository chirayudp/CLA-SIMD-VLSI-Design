# Slide 03: Official Assignment Scope & Marks Distribution

- **SLIDE NUMBER**: 03
- **SLIDE TITLE**: Assignment Scope, Marks Distribution, & Deliverables
- **PURPOSE**: Align project progress directly with the professor's formal 100-mark evaluation scheme.
- **KEY MESSAGE**: Balanced progression across transistor-level SPICE, physical MAGIC layout, and structural Verilog/FPGA implementation.

---

### CONTENT TO INCLUDE
- **Course Assignment Breakdown (100 Marks Total)**:
  - **Part I: 4-Bit Carry Lookahead Adder (40 Marks)**:
    - Q1–Q3: Proposed architecture, block topologies, and independent SPICE simulations (10 Marks).
    - Q4: DFF characterization ($t_{cq}, t_{\text{setup}}, t_{\text{hold}}$ via bisection) (5 Marks).
    - Q5–Q8: MAGIC physical layouts, cell pitch, floorplan, extraction, and schematic vs. post-layout comparisons (15 Marks).
    - Q9–Q11: Critical path analysis, maximum operating frequency ($f_{\max}$), and post-layout power analysis / PDP (10 Marks).
  - **Part II: SIMD-Reconfigurable 8-Bit Adder (30 Marks)**:
    - Dual-mode operation (8-bit Mode 0 vs. Dual 4-bit Mode 1) (10 Marks).
    - CMOS carry-gating cell netlist and physical layout (5 Marks).
    - Post-layout delay, power, and Energy-Delay Product (EDP) penalty benchmarking vs direct CLA8 (15 Marks).
  - **Part III: Verilog HDL & FPGA Implementation (30 Marks)**:
    - Behavioral & structural Verilog matching SPICE subcircuits (10 Marks).
    - Exhaustive simulation & GTKWave waveform validation (10 Marks).
    - Vivado synthesis, resource utilization, and hardware validation on FPGA board (10 Marks).

---

### MATHEMATICAL EQUATIONS
- Total Grade: $\text{Part I} (40) + \text{Part II} (30) + \text{Part III} (30) = 100\,\text{Marks}$.

---

### ACTUAL PROJECT RESULTS
- Part I Readiness: 100% SPICE verified, 100% layout DRC verified.
- Part II Readiness: 100% SPICE verified, $+2.8\%$ delay penalty characterized.
- Part III Readiness: 100% structural Verilog verified (262k vectors 0 errors), synthesis script ready.

---

### SOURCE FILES
- `Course_project_vlsid2026_Due1Dec2026.pdf`
- `00_admin/STATE.md`

---

### SPEAKER NOTES
"Here we map our deliverables directly to the course rubric. Part I accounts for 40 marks covering the registered 4-bit CLA in SPICE and MAGIC. Part II contributes 30 marks for the reconfigurable 8-bit SIMD adder and penalty evaluation against a direct 8-bit baseline. Part III contributes 30 marks for Verilog RTL, exhaustive testbenches, and Spartan-7 FPGA synthesis. Our mid-evaluation status shows completed SPICE and layout milestones, with FPGA hardware lab work scheduled for next week."

---

### GEMINI SLIDE PROMPT
```text
Create a structured 16:9 widescreen academic slide titled "Assignment Scope, Marks Distribution, & Deliverables".
Header category: "COURSE EVALUATION CRITERIA".
Background: Deep Slate Navy (#0F172A).
Layout: Three distinct vertical cards representing the 3 parts of the project:
Card 1 (Left, width 31%, border #3B82F6): "Part I: 4-Bit CLA (40 Marks)"
- Block design & independent SPICE simulation (Q1-Q3)
- DFF setup, hold, and clk-to-Q characterization (Q4)
- MAGIC layouts, DRC=0, LVS, and extraction (Q5-Q8)
- Critical path delay (tpd,max) & fmax verification (Q9-Q10)
- Power dissipation and Power-Delay Product (PDP) (Q11)
- Status: SPICE & Layout 100% Complete & Verified
Card 2 (Center, width 31%, border #8B5CF6): "Part II: 8-Bit SIMD (30 Marks)"
- Dual-mode architecture (1x 8-bit vs 2x 4-bit) (II.1)
- CMOS carry-gating cell (Cin1 = C4 . ~MODE) (II.2)
- Post-layout delay & power in both modes (II.3)
- Overhead vs direct CLA8: Delay, Power, EDP (II.4)
- Status: Complete in SPICE & Layout, Verified
Card 3 (Right, width 31%, border #10B981): "Part III: Verilog & FPGA (30 Marks)"
- Structural gate-level Verilog matching SPICE (III.1)
- Exhaustive simulation (512 & 262k vectors) (III.1)
- Vivado synthesis, resource utilization, & timing (III.2)
- Hardware FPGA programming & oscilloscope demo (III.2)
- Status: RTL Verified; Hardware lab pending
Bottom Summary Box:
"Comprehensive coverage across all 11 sub-questions in Part I, 4 sections in Part II, and 2 major sections in Part III."
```
