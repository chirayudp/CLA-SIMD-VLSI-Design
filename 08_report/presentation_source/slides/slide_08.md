# Slide 08: SPICE Simulation Methodology & Testbench Design

- **SLIDE NUMBER**: 08
- **SLIDE TITLE**: Simulation Rigor, Measurement Rules, & Negative Testing
- **PURPOSE**: Explain the measurement methodology, realistic stimulus conditions, and assertion checking.
- **KEY MESSAGE**: Zero reliance on manual waveform inspection; all results verified via automated NGSPICE `.meas` statements and negative assertion testing.

---

### CONTENT TO INCLUDE
- **Realistic Operating Conditions**:
  - Input slew rate: $50\,\text{ps}$ rise/fall times ($10\% \to 90\%$) generated via `.PWL` sources.
  - Realistic loading: Every measured gate and output pin drives a standard FO1 inverter load ($W_n = 10\lambda, W_p = 20\lambda$).
  - Interpolation option: `.options interp` enabled to eliminate numerical timestep artifacts.
- **Exact Measurement Definitions**:
  - Propagation delay $t_{pd} = (t_{phl} + t_{plh}) / 2$, measured at the $50\%~V_{DD}$ ($0.9\,\text{V}$) crossing between input trigger and output target.
  - Slew / transition times ($t_{\text{rise}}, t_{\text{fall}}$) measured between $10\%$ ($0.18\,\text{V}$) and $90\%$ ($1.62\,\text{V}$).
  - Average power ($P_{\text{avg}}$) measured via integration of total supply rail current: $P_{\text{avg}} = \frac{1}{T} \int_{0}^{T} V_{DD} \cdot I_{DD}(t)\,dt$.
- **Negative Testing Methodology**:
  - To prove assertion checkers are live and not trivial passes, every self-checking testbench is re-run with *all expected bit vectors inverted*.
  - A test is certified as PASS only if the normal run gives 0 errors AND the negative test flags $100\%$ of vectors as errors!

---

### MATHEMATICAL EQUATIONS
$$t_{phl} = t(V_{\text{out}} = 0.5V_{DD}\downarrow) - t(V_{\text{in}} = 0.5V_{DD}\uparrow)$$
$$t_{plh} = t(V_{\text{out}} = 0.5V_{DD}\uparrow) - t(V_{\text{in}} = 0.5V_{DD}\downarrow)$$
$$P_{\text{avg}} = \frac{V_{DD}}{T} \int_0^T I_{DD}(t)\,dt$$

---

### ACTUAL PROJECT RESULTS
- Gates testbench: 112 normal samples (0 errors) | 112 negative samples (112 errors).
- Carry testbench: 6,656 normal samples (0 errors) | 6,656 negative samples (6,656 errors).
- Registered CLA: 10,240 normal samples (0 errors) | 10,240 negative samples (10,240 errors).

---

### SOURCE FILES
- `02_spice/cla/run_cla.py`
- `02_spice/cla/gates_func.sp`

---

### EVIDENCE TO ATTACH
- [CODE PLACEHOLDER: 8 lines showing .meas tran tphl trig v(in) val=0.9 fall=1 targ v(out) val=0.9 rise=1]
- [IMAGE PLACEHOLDER: P/G block functional verification waveform, path: `07_figures/m2/fig_M2_pg.png`]

---

### SPEAKER NOTES
"Slide 8 outlines our simulation methodology. We avoid visual approximations by codifying all checks into NGSPICE measure statements. All signals have realistic 50 picosecond transition edges and drive standard fanout-of-1 inverter loads. Most importantly, we implemented negative testing: every automated checker was also executed with inverted expected values. In every case, exactly 100% of the inverted vectors were caught as errors, proving that our testbenches enforce true electrical correctness."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Simulation Rigor, Measurement Rules, & Negative Testing".
Header category: "PART I: VERIFICATION METHODOLOGY".
Background: Deep Navy (#0F172A).
Layout: Left 48% verification protocol cards, Right 48% waveform and code box.
Left Content Card:
- Standardized Operating Environment:
  * TSMC 180nm Level 8 BSIM3v3.2 model, VDD = 1.8 V, Temp = 27 deg C
  * Realistic input slew: 50 ps rise/fall edges on all inputs
  * Standard loading: Every output drives FO1 inverter (Wp/Wn = 20/10 lambda)
- Rigorous Mathematical Formulations:
  * Delay: tpd = (tphl + tplh)/2 measured at exact 50% VDD (0.9 V) crossing
  * Transition: trise and tfall measured between 10% (0.18 V) and 90% (1.62 V)
  * Dynamic Power: Integrated over exact integer clock cycles via supply current
- Negative Assertion Testing (Proof of Active Checking):
  * Normal run: Tests output against Boolean truth table (Must be 0 errors)
  * Negative run: Re-runs check with inverted expected bits (Must catch 100% errors)
  * Results: 10,240/10,240 caught in CLA4; 6,656/6,656 caught in Carry unit!
Right Top Code Card:
```spice
meas tran tphl trig v(a) val=0.9 rise=1 targ v(y) val=0.9 fall=1 td=0.95n
meas tran tplh trig v(a) val=0.9 fall=1 targ v(y) val=0.9 rise=1 td=2.95n
let tpd = (tphl + tplh)/2
meas tran pavg avg -v(vdd)*i(Vdd) from=0n to=8n
```
Right Bottom Image Card:
[IMAGE PLACEHOLDER: NGSPICE transient waveform of P/G generator, file: 07_figures/m2/fig_M2_pg.png, aspect ratio 16:9]
Caption: "Native NGSPICE waveform verifying P/G outputs under 50 ps edge stimulus."
```
