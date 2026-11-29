# Slide 01: Project Title & Metadata

- **SLIDE NUMBER**: 01
- **SLIDE TITLE**: High-Performance Registered 4-Bit CLA & Reconfigurable 8-Bit SIMD Adder in 180nm CMOS
- **PURPOSE**: Introduce the project, student identity, course context, and scope.
- **KEY MESSAGE**: Transistor-level SPICE design, MAGIC physical layout, and structural/behavioral Verilog RTL targeting strict series stack $\le 2$ in 180nm CMOS.

---

### CONTENT TO INCLUDE
- **Course**: EC2.201 VLSI Design — Monsoon 2026
- **Institution**: International Institute of Information Technology, Hyderabad (IIIT-H)
- **Student Name**: Chirayu D P
- **Roll Number**: `2025102013`
- **Instructor**: Prof. Abhishek Srivastava (Center for VLSI and Embedded Systems Technologies — CVEST)
- **Project Scope**:
  - Part I: Registered 4-bit CLA in 180nm CMOS, stack $\le 2$, $f_{\max} =$ **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (post-layout).
  - Part II: 8-bit SIMD adder with carry gating ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$).
  - Part III: Structural gate-level Verilog matched 1-to-1 to SPICE + behavioral models + Spartan-7 target scripts.

---

### MATHEMATICAL EQUATIONS
None (Title Slide).

---

### VERIFIED STRUCTURAL COUNTS
- Core transistor count: 150T base (212T with D-17 sizing).
- Registered chip count: 632T (active D-17 netlist).
- DRC / LVS status: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `README.md`
- `PROVENANCE_AUDIT.md`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Good morning, Professor and evaluators. I am Chirayu D P, roll number 2025102013. Today I am presenting the EC2.201 VLSI Design course project: a registered 4-bit carry look-ahead adder and a reconfigurable 8-bit SIMD adder in TSMC 180nm CMOS technology, adhering strictly to a maximum series transistor stack of 2."

---

### GEMINI SLIDE PROMPT
```text
Create a clean, highly professional academic title slide for a university VLSI design presentation.
Layout: 16:9 widescreen. Background: Deep navy (#101A2C).
Header Tag: "EC2.201 VLSI DESIGN • COURSE PROJECT"
Title: "High-Performance Registered 4-Bit CLA and Reconfigurable 8-Bit SIMD Adder in 180nm CMOS"
Subtitle: "Transistor-Level SPICE Netlists, SCMOS Layouts, Structural Verilog, and FPGA Target"
Metadata Block (Bottom-left):
- Student: Chirayu D P (Roll: 2025102013)
- Instructor: Prof. Abhishek Srivastava | CVEST
- Institution: International Institute of Information Technology, Hyderabad (IIIT-H)
- Date: Monsoon 2026
Key Scope Card (Bottom-right):
- Part I Registered CLA: 632T, fmax = [TO BE MEASURED], Stack <= 2
- Part II SIMD8 Adder: Dual-mode reconfigurability, Cin1 = C4 AND NOT(SIMD_MODE)
- Part III Verilog: Structural RTL matching SPICE 1-to-1, behavioral reference, Spartan-7 target
- Physical Design: SCN6M_DEEP rules, 79 lambda pitch, DRC & LVS: [TO BE MEASURED]
```
