# Slide 08: SPICE Simulation Methodology & Testbench Design

- **SLIDE NUMBER**: 08
- **SLIDE TITLE**: Simulation Rigor, Measurement Rules, & Negative Testing
- **PURPOSE**: Explain the measurement methodology, realistic stimulus conditions, and assertion checking.
- **KEY MESSAGE**: Automated NGSPICE `.meas` statements, FO1 inverter loading, and negative assertion testing; live testbench counts are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Operating Conditions**:
  - Model: `01_tech/TSMC_180nm.txt` (BSIM3v3.2 `LEVEL=8`), $V_{DD} = 1.8\,\text{V}$, $T = 27^\circ\text{C}$.
  - Loading: Standard FO1 inverter load ($W_p/W_n = 20\lambda/10\lambda, L = 2\lambda$).
- **Measurement Definitions**:
  - Propagation delay $t_{pd} = (t_{phl} + t_{plh}) / 2$ at $50\%~V_{DD}$ ($0.9\,\text{V}$).
  - Average power via supply current integration: $P_{\text{avg}} = \frac{1}{T} \int_0^T (-V_{DD} \cdot I(V_{dd}))\,dt$.
- **Negative Testing**:
  - Self-checking scripts also support inverted expected-vector checks to confirm assertion checks are active.

---

### SIMULATION RESULTS
- Standalone gates, carry4, and registered CLA4 live simulation counts: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/cla/run_cla.py`, `02_spice/testbenches/*.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Simulation Rigor, Measurement Rules, & Negative Testing".
Header category: "PART I: VERIFICATION METHODOLOGY".
Background: Deep Navy (#0F172A).
Left Content Card:
- Standardized Operating Environment: TSMC 180nm Level 8 BSIM3v3.2, VDD = 1.8 V, Temp = 27 deg C, FO1 inverter loads
- Mathematical Formulations: 50% VDD (0.9V) delay crossings, 10%-90% transitions, supply-current power integration
- Negative Assertion Testing: Normal vs inverted expected vector verification ([TO BE MEASURED])
Right Image Card:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
