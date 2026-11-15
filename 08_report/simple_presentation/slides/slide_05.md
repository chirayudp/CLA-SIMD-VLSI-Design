# Slide 05: Part I: D Flip-Flop Design & Characterization

- **SLIDE NUMBER**: 05
- **SLIDE TITLE**: Part I: D Flip-Flop Design & Characterization
- **PURPOSE**: Present the transmission-gate D flip-flop topology and the setup/hold time characterization methodology using binary bisection search.
- **KEY MESSAGE**: The master-slave transmission-gate DFF was characterized down to 0.1 ps precision, achieving $t_{cq} = 144.7\,\text{ps}$, $t_{\text{setup}} = 58.3\,\text{ps}$, and $t_{\text{hold}} = 24.5\,\text{ps}$, with guaranteed hold-race safety ($212\,\text{ps} \gg 24.5\,\text{ps}$).

---

### CONTENT TO INCLUDE
- **Circuit Architecture (`dff.sp`)**:
  - Positive edge-triggered master-slave CMOS transmission-gate DFF (30 transistors).
  - Composed of transmission-gate switches, cross-coupled inverter storage loops, and output driving inverters to isolate internal nodes from external load capacitance.
- **Characterization Methodology**:
  - **Automated Binary Bisection Search**: Swept data-to-clock delay in Python/SPICE down to $0.1\,\text{ps}$ resolution.
  - **Failure Criterion**: The $+10\%~t_{cq}$ degradation threshold where clock-to-Q increases by 10% beyond its nominal value, standard in modern standard-cell library characterization.
- **Measured Dynamic Parameters**:
  - Clock-to-Q Delay ($t_{cq}$, Rising): **$144.69\,\text{ps}$** (sch) / **$191.50\,\text{ps}$** (pex).
  - Clock-to-Q Delay ($t_{cq}$, Falling): **$124.66\,\text{ps}$** (sch) / **$158.00\,\text{ps}$** (pex).
  - Worst-Case Setup Time ($t_{\text{setup}}$): **$58.29\,\text{ps}$** (sch) / **$79.10\,\text{ps}$** (pex).
  - Worst-Case Hold Time ($t_{\text{hold}}$): **$24.46\,\text{ps}$** (sch) / **$32.30\,\text{ps}$** (pex).
- **Hold-Time Margin & Safety**:
  - Minimum path delay through combinational CLA is $212.0\,\text{ps}$.
  - Since $t_{\text{min\_path}} (212.0\,\text{ps}) \gg t_{\text{hold}} (24.5\,\text{ps})$, the circuit is inherently immune to hold race conditions across clock edges.

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `02_spice/flipflop/dff.sp`, `02_spice/flipflop/run_dff.py`
- Simulation Logs: `logs/m1/dff_tcq_r.log`, `logs/m1/dff_setup_f.log`, `logs/m1/dff_hold_f.log`
- Waveforms: `07_figures/m1/fig_M1_dff_tcq.png`, `07_figures/m1/fig_M1_dff_setup.png`

---

### SPEAKER NOTES
"Slide 5 covers the sequential storage element: our positive edge-triggered transmission-gate D flip-flop. Because hand-calculating setup and hold times from waveforms can be imprecise, we used a binary bisection search script in NGSPICE to locate the exact point where clock-to-Q delay degrades by 10%. This yielded a nominal clock-to-Q of 144.7 picoseconds, a worst-case setup time of 58.3 picoseconds, and a hold time of 24.5 picoseconds. Importantly, the earliest possible transition through our 4-bit adder is 212 picoseconds, which completely guarantees that output registers will never suffer hold-time race violations."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why did you use the +10% $t_{cq}$ threshold for setup and hold time rather than total failure?*
- **A**: Modern standard-cell libraries (such as Liberty .lib models) define setup and hold time as the data-to-clock displacement that causes $t_{cq}$ to degrade by 10% from nominal. Measuring up to complete functional failure is unsafe because metastability causes exponential delay spikes near the failure point.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, technical 16:9 widescreen presentation slide.
Title: "Part I: D Flip-Flop Design & Characterization"
Header Category: "PART I: SEQUENTIAL TIMING & CHARACTERIZATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Architecture & Characterization Table Card.
  - Header: "Transmission-Gate DFF & Bisection Metrics"
  - Key Bullets:
    * Topology: Positive-edge master-slave TG DFF (30 transistors).
    * Method: Binary bisection search to 0.1 ps resolution at +10% tcq degradation threshold.
    * Hold-Race Safety: Earliest CLA delay = 212.0 ps >> thold (24.5 ps).
  - Characterization Table:
    Columns: "Timing Parameter", "Schematic", "Post-Layout", "Condition"
    Row 1: Clock-to-Q (tcq, rising)| 144.69 ps | 191.50 ps | CLK -> Q rise
    Row 2: Clock-to-Q (tcq, falling)| 124.66 ps | 158.00 ps | CLK -> Q fall
    Row 3: Setup Time (tsetup)     | 58.29 ps  | 79.10 ps  | D fall edge
    Row 4: Hold Time (thold)       | 24.46 ps  | 32.30 ps  | 0 captured
- Right Column (50% width): Waveform Showcase (2 stacked images).
  - Top Card (48% height): [IMAGE PLACEHOLDER: NGSPICE transient waveform of Clock-to-Q delay measurement, file: 07_figures/m1/fig_M1_dff_tcq.png, aspect ratio 16:8]
  - Bottom Card (48% height): [IMAGE PLACEHOLDER: NGSPICE waveform showing setup time bisection search and Q degradation curve, file: 07_figures/m1/fig_M1_dff_setup.png, aspect ratio 16:8]
  - Caption: "Figure: Automated setup/hold characterization curves extracted via NGSPICE."
```
