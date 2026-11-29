# Slide 09: Primitive Gate Results & Input Arc Asymmetry

- **SLIDE NUMBER**: 09
- **SLIDE TITLE**: Primitive Gate Characterization & NOR2 Arc Asymmetry
- **PURPOSE**: Present the characterization framework for primitive gates and explain NOR2 pin asymmetry.
- **KEY MESSAGE**: Pin B (output-side PMOS) vs Pin A (VDD-side PMOS) asymmetry in NOR2 due to internal diffusion precharging; exact delays are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Primitive Gate Measurements (Schematic vs. Extracted PEX)**:
  - **Inverter (`inv`)**: **[TO BE MEASURED]**
  - **NAND2 (`nand2`)**: **[TO BE MEASURED]**
  - **NOR2 (`nor2`, Arc B vs. Arc A)**: **[TO BE MEASURED]**
- **NOR2 Input Arc Asymmetry Mechanism**:
  - Series PMOS transistors consist of a VDD-side device (Input A) and an output-side device (Input B) separated by internal node $m$.
  - When Input A is already high/steady in the appropriate state and Input B switches, internal node $m$ precharging avoids extra internal RC delay compared to switching the VDD-side PMOS.
  - **Measured Speedup ($\Delta t_{pd}$)**: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/gates/nor2.sp`, `02_spice/testbenches/tb_nor2.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Primitive Gate Characterization & NOR2 Arc Asymmetry".
Header category: "PART I: TIMING ANALYSIS & CIRCUIT DISCOVERY".
Background: Deep Slate Navy (#0F172A).
Left Content Card:
- Primitive Gate Delay Summary (FO1 Inverter Load):
  * inv: tpd = [TO BE MEASURED] | Pavg = [TO BE MEASURED]
  * nand2: tpd = [TO BE MEASURED] | Pavg = [TO BE MEASURED]
  * nor2 (Arc B vs Arc A): tpd = [TO BE MEASURED] | Delta = [TO BE MEASURED]
- Physical Mechanism:
  * Series PMOS internal diffusion node 'm' between VDD-side PMOS (Pin A) and output-side PMOS (Pin B).
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
