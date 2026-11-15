# Slide 01: Title & Project Metadata

- **SLIDE NUMBER**: 01
- **SLIDE TITLE**: Design and Implementation of a Registered 4-Bit Carry Look-Ahead Adder with 8-Bit SIMD Reconfigurability
- **PURPOSE**: Introduce the project, student identity, course details, and outline the three main parts of the assignment.
- **KEY MESSAGE**: Complete implementation of a 180nm CMOS Registered 4-Bit CLA (Part I), an 8-Bit SIMD Reconfigurable Adder (Part II), and Structural Verilog / FPGA implementation (Part III).

---

### CONTENT TO INCLUDE
- **Project Title**: Design & Physical Implementation of a High-Speed Registered 4-Bit Carry Look-Ahead Adder with 8-Bit SIMD Reconfigurability
- **Course**: EC2.201 VLSI Design (Monsoon 2026)
- **Institution**: International Institute of Information Technology Hyderabad (IIIT Hyderabad)
- **Student Details**:
  - Name: **Chirayu D P**
  - Roll Number: **2025102013**
  - Instructor: **Prof. Abhishek Srivastava**
- **Project Scope (3 Core Modules)**:
  - **Part I**: Transistor-level design, sizing, SPICE simulation, and MAGIC physical layout of a 4-bit Registered CLA adder.
  - **Part II**: Extension to an 8-bit SIMD reconfigurable adder with static carry gating ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$).
  - **Part III**: Verilog RTL structural modeling, exhaustive testbench verification, and FPGA synthesis on Xilinx Spartan-7.

---

### SPEAKER NOTES
"Good morning Professor. Today I am presenting my mid-evaluation work for EC2.201 VLSI Design: the design and physical implementation of a registered 4-bit carry look-ahead adder, extended to an 8-bit SIMD-reconfigurable architecture. My presentation is structured strictly around the three parts of the course assignment: Part I covers our transistor-level design, SPICE characterization, and MAGIC layouts in 180nm CMOS; Part II covers our 8-bit SIMD reconfigurable adder with carry gating; and Part III covers our structural Verilog modeling, exhaustive simulation, and FPGA implementation status."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *What technology node and design rules did you use?*
- **A**: We used the TSMC 180nm CMOS model (`01_tech/TSMC_180nm.txt`) with $V_{DD} = 1.8\,\text{V}$ and MOSIS SCN6M_DEEP submicron rules with $\lambda = 0.09\,\mu\text{m}$.

---

### GEMINI SLIDE PROMPT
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
