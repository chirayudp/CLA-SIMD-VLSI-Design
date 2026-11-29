# Slide 12: Complete Registered CLA4 Integration

- **SLIDE NUMBER**: 12
- **SLIDE TITLE**: Full Registered 4-Bit CLA Integration & Exhaustive SPICE
- **PURPOSE**: Present the registered top-level netlist and exhaustive SPICE functional verification plan.
- **KEY MESSAGE**: 632T registered CLA4 macro (9 input DFFs + 212T core + 5 output DFFs); exhaustive 512-vector verification results are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Full Circuit Integration (`02_spice/integration/cla4_reg.sp`)**:
  - Direct translation of Handout Figure 1(i).
  - 9 input DFFs + 4-bit CLA core (PG blocks, 2-level carry lookahead, sum gates) + 5 output DFFs + FO1 loads.
  - Transistor Count: 632T (active D-17 netlist) / 430T (base netlist).
- **Exhaustive Simulation Protocol (`02_spice/cla/run_cla.py`)**:
  - Sweeps all $2^9 = 512$ input vectors $(A, B, C_0)$ with automated checking and negative assertion option.
- **Verification Results**:
  - Normal Check & Negative Test: **[TO BE MEASURED]**.

---

### MATHEMATICAL EQUATIONS
$$\text{Input State Space} = 2^{N_A} \times 2^{N_B} \times 2^{N_{C_0}} = 16 \times 16 \times 2 = 512 \text{ Vectors}$$

---

### SOURCE FILES
- `02_spice/integration/cla4_reg.sp`, `02_spice/cla/run_cla.py`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Full Registered 4-Bit CLA Integration & Exhaustive SPICE".
Header category: "PART I: SYSTEM-LEVEL VERIFICATION".
Background: Deep Navy (#0F172A).
Left Content Card:
- Top-Level System Composition: 9 Input DFFs + CLA Core + 5 Output DFFs (632T D-17 / 430T base)
- Exhaustive SPICE Verification (512 vectors): [TO BE MEASURED]
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
