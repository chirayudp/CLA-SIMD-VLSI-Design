# Slide 11: D Flip-Flop Design & Bisection Characterization

- **SLIDE NUMBER**: 11
- **SLIDE TITLE**: D Flip-Flop Design & Setup/Hold Bisection Characterization
- **PURPOSE**: Detail the DFF topology, bisection search methodology, and dynamic timing parameters.
- **KEY MESSAGE**: Positive-edge master-slave transmission-gate DFF (30T in active D-17 netlist; 20T base, stack 1); $t_{cq}, t_{\text{setup}}, t_{\text{hold}}$ are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **DFF Circuit Architecture (`02_spice/flipflop/dff.sp`)**:
  - Positive-edge master-slave transmission-gate D flip-flop with local clock inverters (`tg.sp` + inverters).
  - Sizing: 30T in active D-17 netlist (20T in base v1).
- **Bisection Search Methodology (`02_spice/flipflop/run_dff.py`)**:
  - Binary bisection sweeps data-to-clock offset using the $+10\%~t_{cq}$ degradation threshold.
- **Timing Parameters (Schematic vs. Post-Layout PEX)**:
  - **Clock-to-Q Delay ($t_{cq,r}, t_{cq,f}$)**: **[TO BE MEASURED]**
  - **Setup Time ($t_{\text{setup}}$)**: **[TO BE MEASURED]**
  - **Hold Time ($t_{\text{hold}}$)**: **[TO BE MEASURED]**
  - **Functional & Glitch Test (`run_dff.py func`)**: **[TO BE MEASURED]**

---

### MATHEMATICAL EQUATIONS
$$t_{\text{setup}} = t(\text{Data Transition}) - t(\text{Clock 50\% Edge}) \quad \text{at } t_{cq} \le 1.10 \times t_{cq,\text{nominal}}$$
$$t_{\text{hold}} = t(\text{Clock 50\% Edge}) - t(\text{Data Transition}) \quad \text{at } t_{cq} \le 1.10 \times t_{cq,\text{nominal}}$$

---

### SOURCE FILES
- `02_spice/flipflop/dff.sp`, `02_spice/flipflop/run_dff.py`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen technical slide titled "D Flip-Flop Design & Setup/Hold Bisection Characterization".
Header category: "PART I: SEQUENTIAL ELEMENT CHARACTERIZATION".
Background: Deep Slate Navy (#0F172A).
Left Content Card:
- Master-Slave TG DFF: 30T (active D-17 netlist), stack 1, local clock inversion
- Binary Bisection Methodology (run_dff.py): +10% tcq degradation knee
- Timing Parameters: tcq, tsetup, thold, functional check = [TO BE MEASURED]
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
