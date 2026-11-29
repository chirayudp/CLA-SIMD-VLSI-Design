# Slide 03: Official Assignment Scope & Marks Distribution

- **SLIDE NUMBER**: 03
- **SLIDE TITLE**: Assignment Scope, Marks Distribution, & Deliverables
- **PURPOSE**: Align project deliverables with the course 100-mark evaluation scheme.
- **KEY MESSAGE**: End-to-end scope spanning SPICE netlists, MAGIC physical layout, structural/behavioral Verilog, and FPGA target scripts.

---

### CONTENT TO INCLUDE
- **Course Assignment Breakdown (100 Marks Total)**:
  - **Part I: 4-Bit Carry Lookahead Adder (40 Marks)**: Architecture, gate topologies & SPICE simulations, DFF characterization, MAGIC layouts & extraction, critical path, $f_{\max}$, and power/PDP.
  - **Part II: SIMD-Reconfigurable 8-Bit Adder (30 Marks)**: Dual-mode operation, carry-gating cell, post-layout delay/power/EDP comparisons vs. baseline CLA8.
  - **Part III: Verilog HDL & FPGA Implementation (30 Marks)**: Behavioral & structural Verilog, exhaustive simulation, and FPGA synthesis/hardware validation.

---

### MATHEMATICAL EQUATIONS
- Total Grade: $\text{Part I} (40) + \text{Part II} (30) + \text{Part III} (30) = 100\,\text{Marks}$.

---

### CURRENT VERIFICATION STATUS
- Part I: SPICE & `.mag` static inspection complete; live NGSPICE/DRC/LVS runs: **[TO BE MEASURED]**.
- Part II: Carry-gating netlist (`432T` vs `424T`) verified statically; live SIMD runs: **[TO BE MEASURED]**.
- Part III: Structural RTL aligned 1-to-1 with SPICE; `iverilog` runs: **[TO BE MEASURED]**; Vivado/FPGA board: **BLOCKED**.

---

### SOURCE FILES
- `Course_project_vlsid2026_Due1Dec2026.pdf`
- `PROVENANCE_AUDIT.md`

---

### GEMINI SLIDE PROMPT
```text
Create a structured 16:9 widescreen academic slide titled "Assignment Scope, Marks Distribution, & Deliverables".
Header category: "COURSE EVALUATION CRITERIA".
Background: Deep Slate Navy (#0F172A).
Layout: Three distinct vertical cards:
Card 1: "Part I: 4-Bit CLA (40 Marks)" - SPICE, DFF, MAGIC layouts, critical path, fmax, PDP (Static verified; live runs: [TO BE MEASURED])
Card 2: "Part II: 8-Bit SIMD (30 Marks)" - Dual-mode carry gating Cin1 = C4 . ~MODE, delay/power/EDP vs CLA8 (Static verified; live runs: [TO BE MEASURED])
Card 3: "Part III: Verilog & FPGA (30 Marks)" - Structural & behavioral Verilog, exhaustive sim ([TO BE MEASURED]), Spartan-7 Vivado/HW (BLOCKED)
```
