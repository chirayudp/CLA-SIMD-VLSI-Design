# Slide 02: Project Objectives & Specifications

- **SLIDE NUMBER**: 02
- **SLIDE TITLE**: Project Objectives & Design Specifications
- **PURPOSE**: Outline the assignment requirements, technology constraints, and target specifications for Parts I, II, and III.
- **KEY MESSAGE**: Design a high-speed, registered 4-bit CLA in 180nm CMOS with strict series stack $\le 2$, extend it to a reconfigurable 8-bit SIMD adder, and verify equivalence across SPICE, MAGIC, and Verilog.

---

### CONTENT TO INCLUDE
- **Technology & Operating Envelope**:
  - Technology: TSMC 180nm CMOS model (`01_tech/TSMC_180nm.txt`).
  - Nominal Voltage: $V_{DD} = 1.8\,\text{V}$, Temperature: $27^\circ\text{C}$.
  - Grid Rules: MOSIS SCN6M_DEEP ($\lambda = 0.09\,\mu\text{m}$, $L_{\min} = 2\lambda = 0.18\,\mu\text{m}$).
  - Cell Pitch: Strict standard-cell height of $79\lambda$ ($7.11\,\mu\text{m}$) with continuous power rails.
- **Core Architectural Rules**:
  - **Series Transistor Stack Limit**: Maximum 2 NMOS or 2 PMOS in series ($\text{Stack} \le 2$) in all pull-up and pull-down networks to avoid severe delay degradation from body effect and internal node capacitance.
  - **Full Registering**: All inputs ($A, B, C_0$) and outputs ($S, C_4$) synchronized with D Flip-Flops as per Figure 1(i) of the assignment handout.
- **Assignment Deliverables Overview**:
  - **Part I (40 Marks)**: Gate-level design, sizing, DFF setup/hold characterization, registered CLA SPICE simulation, and DRC/LVS-clean MAGIC layouts.
  - **Part II (30 Marks)**: 8-bit SIMD adder with static carry gating, verifying both 8-bit mode and dual 4-bit mode with delay/power penalty analysis.
  - **Part III (30 Marks)**: Structural Verilog matching SPICE 1-to-1, behavioral models, exhaustive testbenches, and FPGA synthesis.

---

### SPEAKER NOTES
"On Slide 2, we define the scope and specifications from the course assignment. We are targeting the TSMC 180nm CMOS node at 1.8 volts supply. A key requirement across all logic gates is maintaining a maximum series stack of two transistors. This prevents the large propagation delays and body-effect degradation that occur with 3- or 4-transistor series stacks. The project is split into three parts: first, a fully registered 4-bit CLA from transistors to physical layouts; second, an 8-bit SIMD reconfigurable extension; and third, structural Verilog models and FPGA implementation."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why is the series stack limited to 2 transistors?*
- **A**: In CMOS, delay scales quadratically with stack depth ($t_{pd} \propto N^2$) due to internal diffusion capacitances charging and discharging, and body effect increases the threshold voltage ($V_{th}$) of top transistors. Limiting stack depth to $\le 2$ keeps switching speeds high without needing dynamic logic.

---

### GEMINI SLIDE PROMPT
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
       - Full MAGIC standard cell layouts (DRC & LVS status: [TO BE MEASURED])
    2. "Part II: 8-Bit SIMD Architecture (30 Marks)"
       - 8T static carry-gating cell: Cin1 = C4 AND NOT(SIMD_MODE)
       - Mode 0 (8-bit) and Mode 1 (dual 4-bit) SPICE validation
       - PPA overhead comparison against direct 8-bit CLA
    3. "Part III: Verilog RTL & FPGA (30 Marks)"
       - Structural Verilog matching SPICE instances 1-to-1
       - Exhaustive simulation (512 & 262k vectors) in GTKWave
       - Synthesis on Xilinx Spartan-7 XC7S50
```
