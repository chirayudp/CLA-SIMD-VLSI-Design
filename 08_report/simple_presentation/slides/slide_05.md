# Slide 05: Part I: D Flip-Flop Design & Characterization

- **SLIDE NUMBER**: 05
- **SLIDE TITLE**: Part I: D Flip-Flop Design & Characterization
- **PURPOSE**: Present the transmission-gate D flip-flop topology and the setup/hold time characterization methodology using binary bisection search.
- **KEY MESSAGE**: The master-slave transmission-gate DFF (30T in the active netlist) is characterized via binary bisection at the $+10\%~t_{cq}$ threshold; timing parameters are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Circuit Architecture (`dff.sp`)**:
  - Positive edge-triggered master-slave CMOS transmission-gate DFF (30 transistors in active D-17 netlist; stack 1).
  - Composed of transmission-gate switches, cross-coupled inverter storage loops, and output driving inverters to isolate internal nodes from external load capacitance.
- **Characterization Methodology**:
  - **Automated Binary Bisection Search**: Sweeps data-to-clock delay in Python/SPICE (`02_spice/flipflop/run_dff.py`).
  - **Failure Criterion**: The $+10\%~t_{cq}$ degradation threshold where clock-to-Q increases by 10% beyond its nominal value.
- **Dynamic Parameters**:
  - Clock-to-Q Delay ($t_{cq}$, Rising): **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
  - Clock-to-Q Delay ($t_{cq}$, Falling): **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
  - Worst-Case Setup Time ($t_{\text{setup}}$): **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
  - Worst-Case Hold Time ($t_{\text{hold}}$): **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
- **Hold-Time Margin & Safety**:
  - Minimum path delay through combinational CLA vs $t_{\text{hold}}$: **[TO BE MEASURED]**.

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `02_spice/flipflop/dff.sp`, `02_spice/flipflop/run_dff.py`
- Waveforms: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Slide 5 covers the sequential storage element: our positive edge-triggered transmission-gate D flip-flop. Rather than estimating setup and hold times by eye, our script uses binary bisection search in NGSPICE to locate the exact point where clock-to-Q delay degrades by 10%. We also check the minimum combinational CLA path delay against the measured hold time to verify hold-race immunity."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why use the +10% $t_{cq}$ threshold for setup and hold time rather than total failure?*
- **A**: Standard-cell libraries define setup and hold time as the data-to-clock displacement that causes $t_{cq}$ to degrade by 10% from nominal, avoiding the exponential metastability region near total functional failure.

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
    * Method: Binary bisection search at +10% tcq degradation threshold.
    * Hold-Race Margin: [TO BE MEASURED].
  - Characterization Table:
    Columns: "Timing Parameter", "Schematic", "Post-Layout", "Condition"
    Row 1: Clock-to-Q (tcq, rising)  | [TO BE MEASURED] | [TO BE MEASURED] | CLK -> Q rise
    Row 2: Clock-to-Q (tcq, falling) | [TO BE MEASURED] | [TO BE MEASURED] | CLK -> Q fall
    Row 3: Setup Time (tsetup)       | [TO BE MEASURED] | [TO BE MEASURED] | D edge vs CLK
    Row 4: Hold Time (thold)         | [TO BE MEASURED] | [TO BE MEASURED] | D hold after CLK
- Right Column (50% width): Waveform Showcase (2 stacked images).
  - Top Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Bottom Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Setup/hold and clock-to-Q characterization curves from NGSPICE."
```
