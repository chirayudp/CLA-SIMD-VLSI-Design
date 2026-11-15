# Slide 12: Complete Registered CLA4 Integration

- **SLIDE NUMBER**: 12
- **SLIDE TITLE**: Full Registered 4-Bit CLA Integration & Exhaustive SPICE
- **PURPOSE**: Present the complete registered top-level netlist and exhaustive SPICE functional verification.
- **KEY MESSAGE**: All 512 input combinations exhaustively simulated across 10,240 sampled points with 0 errors and 100% negative test detection.

---

### CONTENT TO INCLUDE
- **Full Circuit Integration (`cla4_reg.sp`)**:
  - Direct translation of Handout Figure 1(i).
  - 9 input DFFs + 4-bit CLA core (PG blocks, 2-level carry lookahead, sum gates) + 5 output DFFs + FO1 loads.
  - Sizing Evolution:
    - Base set ($\times 1$): 430 Transistors, $T_{\min} = 813\,\text{ps}$.
    - Uniform Scaled ($\times 0.5$): 430 Transistors, $T_{\min} = 756\,\text{ps}$ (reduced self-loading).
    - Selective Parallel Copies (D-17): 632 Transistors, $T_{\min} = 751\,\text{ps}$ ($f_{\max} = 1332\,\text{MHz}$).
- **Exhaustive Simulation Protocol (`run_cla.py cla4`)**:
  - All $2^9 = 512$ input vectors $(A, B, C_0)$ applied sequentially.
  - 10,240 total output and internal nodes sampled at $0.95 \times T$.
  - Output threshold: Voltage must be within $0.18\,\text{V}$ of rail ($>1.62\,\text{V}$ for 1, $<0.18\,\text{V}$ for 0).
- **Verification Results**:
  - Normal Check: **0 / 10,240 errors** (100% PASS).
  - Negative Test (all expected bits inverted): **10,240 / 10,240 errors detected** (Proof of active checking!).

---

### MATHEMATICAL EQUATIONS
$$\text{Input State Space} = 2^{N_A} \times 2^{N_B} \times 2^{N_{C_0}} = 16 \times 16 \times 2 = 512 \text{ Vectors}$$
$$\text{Verification Samples} = 512 \text{ Vectors} \times 20 \text{ Sample Nodes} = 10,240 \text{ Points}$$

---

### ACTUAL PROJECT RESULTS
- `CLA4_FUNC`: 10,240 samples, 0 errors (`logs/m2/cla4_func.log`).
- `FUNC T=1000ps`: 100 vectors, 0 errors (`logs/m2/reg_func_T1000.log`).
- `FUNC T=751ps`: 100 vectors, 0 errors (`logs/m2/reg_crit_T751.log`).

---

### SOURCE FILES
- `02_spice/integration/cla4_reg.sp`
- `02_spice/cla/run_cla.py`
- `logs/m2/cla4_func.log`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: 100-cycle transient functional waveform of registered CLA at 1 GHz, path: `07_figures/m2/fig_M2_reg_func.png`]

---

### SPEAKER NOTES
"Slide 12 demonstrates our full registered integration. We simulated all 512 possible input vectors in SPICE, sampling 10,240 nodes across the circuit. Every single output bit met our strict 10% rail voltage threshold. Furthermore, we verified the circuit under continuous clock switching at 1 GHz and at our maximum clock speed of 1.33 GHz over 100 consecutive cycles without a single glitch or timing violation."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Full Registered 4-Bit CLA Integration & Exhaustive SPICE".
Header category: "PART I: SYSTEM-LEVEL VERIFICATION".
Background: Deep Navy (#0F172A).
Layout: Left 48% verification metrics & sizing evolution, Right 48% 100-cycle transient waveform.
Left Content Card:
- Top-Level System Composition (632 Transistors):
  * 9 Input DFFs (A[3:0], B[3:0], C0) + CLA Core + 5 Output DFFs (S[3:0], C4)
- Sizing Progression (Path to 1.33 GHz):
  * Baseline (k=1.0): 430T, Tmin = 813 ps (1230 MHz)
  * Scaled (k=0.5): 430T, Tmin = 756 ps (1322 MHz) - reduced self-loading
  * Selective Sizing (D-17): 632T, Tmin = 751 ps (1332 MHz) - parallel copies
- Exhaustive SPICE Functional Verification (cla4_func.sp):
  * Total Input Vectors: All 2^9 = 512 combinations of (A, B, C0)
  * Total Monitored Samples: 10,240 nodes sampled at 0.95*T
  * Rail Threshold: > 1.62 V for logic 1, < 0.18 V for logic 0
  * Normal Run Errors: 0 / 10,240 (100% PASS)
  * Inverted Negative Test: 10,240 / 10,240 caught (100% Assertion Enforcement)
Right Image Frame:
[IMAGE PLACEHOLDER: Native NGSPICE transient waveform across multiple clock cycles at 1 GHz, file: 07_figures/m2/fig_M2_reg_func.png, aspect ratio 16:10]
Caption: "Registered CLA4 functional simulation at 1 GHz in NGSPICE: 0 errors across 100 cycles."
```
