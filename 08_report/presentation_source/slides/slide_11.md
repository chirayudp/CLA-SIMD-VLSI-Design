# Slide 11: D Flip-Flop Design & Bisection Characterization

- **SLIDE NUMBER**: 11
- **SLIDE TITLE**: D Flip-Flop Design & Setup/Hold Bisection Characterization
- **PURPOSE**: Detail the DFF topology, bisection search methodology, and exact dynamic timing parameters.
- **KEY MESSAGE**: True single-phase clock DFF achieving $t_{\text{setup}} = 58.3\,\text{ps}, t_{\text{hold}} = 24.5\,\text{ps}, t_{cq} = 144.7\,\text{ps}$ with zero metastability failures.

---

### CONTENT TO INCLUDE
- **DFF Circuit Architecture (`dff.sp`)**:
  - Master-Slave Transmission Gate D Flip-Flop with local clock inverters.
  - Sizing: 20 base transistors + sized buffer stages (30T total, D-17).
  - Single external clock input (`clk`) generates internal complementary clock signals locally, completely eliminating external clock skew.
- **Bisection Search Methodology (`run_dff.py`)**:
  - Setup and Hold times cannot be accurately measured by manual inspection; automated binary bisection sweeps data-to-clock offset down to $0.1\,\text{ps}$ resolution.
  - Threshold Criterion: Industry standard $+10\%~t_{cq}$ delay degradation knee.
- **Measured Timing Parameters (Schematic vs. Post-Layout PEX)**:
  - **Clock-to-Q Delay (Q rise)**: $144.69\,\text{ps}$ (sch) $\to 191.50\,\text{ps}$ (pex).
  - **Clock-to-Q Delay (Q fall)**: $124.66\,\text{ps}$ (sch) $\to 158.00\,\text{ps}$ (pex).
  - **Setup Time ($t_{\text{setup}}$, worst D fall)**: $\mathbf{58.29\,\text{ps}}$ (sch) $\to \mathbf{79.10\,\text{ps}}$ (pex).
  - **Hold Time ($t_{\text{hold}}$, worst 0 captured)**: $\mathbf{24.46\,\text{ps}}$ (sch) $\to \mathbf{32.30\,\text{ps}}$ (pex).
- **Glitch & Race Immunity**:
  - Functional test: 16 clock transitions with asynchronous glitch injection during both clock high and low phases $\implies$ 0 errors (`glitch_free=True`).
  - Earliest output change in CLA adder is $212.0\,\text{ps}$, which is far greater than $t_{\text{hold}} = 24.5\,\text{ps}$. Zero hold race condition risk!

---

### MATHEMATICAL EQUATIONS
$$t_{\text{setup}} = t(\text{Data Transition}) - t(\text{Clock 50\% Edge}) \quad \text{at } t_{cq} \le 1.10 \times t_{cq,\text{nominal}}$$
$$t_{\text{hold}} = t(\text{Clock 50\% Edge}) - t(\text{Data Transition}) \quad \text{at } t_{cq} \le 1.10 \times t_{cq,\text{nominal}}$$

---

### ACTUAL PROJECT RESULTS
- $t_{cq,r} = 144.7\,\text{ps}, t_{cq,f} = 124.7\,\text{ps}$ (`logs/m1/dff_tcq_r.log`).
- $t_{\text{setup}} = 58.3\,\text{ps}$ (`logs/m1/dff_setup_f.log`).
- $t_{\text{hold}} = 24.5\,\text{ps}$ (`logs/m1/dff_hold_f.log`).

---

### SOURCE FILES
- `02_spice/flipflop/dff.sp`
- `02_spice/flipflop/run_dff.py`
- `02_spice/flipflop/fig_setup_sweep.sp`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: $t_{cq}$ vs. $t_{\text{setup}}$ bisection curve showing metastability knee, path: `07_figures/m1/fig_M1_dff_setup.png`]

---

### SPEAKER NOTES
"Slide 11 presents our D flip-flop characterization. Following course Question 4, we determined clock-to-Q, setup, and hold times using an automated 0.1 picosecond binary bisection search in NGSPICE. The metastability knee defines our setup time at 58.3 picoseconds and hold time at 24.5 picoseconds. Furthermore, the earliest output transition from our CLA adder is 212 picoseconds after the clock, providing an ample 187 picosecond safety margin above hold time, guaranteeing that no hold race conditions can occur."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen technical slide titled "D Flip-Flop Design & Setup/Hold Bisection Characterization".
Header category: "PART I: SEQUENTIAL ELEMENT CHARACTERIZATION".
Background: Deep Slate Navy (#0F172A).
Layout: Left 48% technical data card & bisection method, Right 48% setup bisection plot frame.
Left Content Card:
- Master-Slave Transmission Gate Architecture:
  * 30 Transistors total (20 base + sized buffer stages, D-17 sizing)
  * Local clock generation: single clk pin generates internal clk/clk_b locally
- Binary Bisection Methodology (run_dff.py):
  * Sweeps data-to-clock timing down to 0.1 ps numerical precision
  * Failure criterion: tcq increases by > 10% above nominal (metastability knee)
- Exact Timing Characterization Results:
  Metric                      | Schematic | Post-Layout (PEX)
  Clock-to-Q Delay (Q rise)   | 144.7 ps  | 191.5 ps
  Clock-to-Q Delay (Q fall)   | 124.7 ps  | 158.0 ps
  Setup Time (D fall)         | 58.3 ps   | 79.1 ps
  Hold Time (0 captured)      | 24.5 ps   | 32.3 ps
  Functional Error Count      | 0 / 16    | Glitch-Free (True)
- Hold Race Immunity: Earliest output change is 212 ps >> 24.5 ps hold time!
Right Image Frame:
[IMAGE PLACEHOLDER: NGSPICE plot of tcq vs data-to-clock offset showing sharp metastability knee, file: 07_figures/m1/fig_M1_dff_setup.png, aspect ratio 16:10]
Caption: "NGSPICE setup time bisection curve: sharp +10% knee defines tsetup = 58.3 ps."
```
