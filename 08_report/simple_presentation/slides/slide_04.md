# Slide 04: Part I: CMOS Standard Cell Library & Pin Asymmetry

- **SLIDE NUMBER**: 04
- **SLIDE TITLE**: Part I: CMOS Standard Cell Library & Pin Asymmetry
- **PURPOSE**: Present the transistor-level standard cells, their sizing rules, measured SPICE delays, and the critical discovery of input-to-output timing asymmetry.
- **KEY MESSAGE**: We developed a modular, stack $\le 2$ cell library sized with $W_p / W_n \approx 2$ to balance mobility. Rigorous characterization revealed a 22.3% delay asymmetry between NOR2 input pins, which we exploited for critical path routing.

---

### CONTENT TO INCLUDE
- **Transistor Sizing Strategy**:
  - TSMC 180nm carrier mobility ratio: $\mu_n / \mu_p \approx 2.5$.
  - Inverter: $W_n = 10\lambda = 0.9\,\mu\text{m}$, $W_p = 20\lambda = 1.8\,\mu\text{m}$ (balanced $50\%$ switching threshold $V_M = 0.88\,\text{V}$).
  - NAND2: Series NMOS sized to $W_n = 10\lambda$, parallel PMOS $W_p = 10\lambda$.
  - NOR2: Parallel NMOS $W_n = 5\lambda$, series PMOS sized up to $W_p = 20\lambda$ to compensate for poor hole mobility.
  - Complex Gates (AOI21, OAI21, AOI22, MAJ): Series branches doubled in width to maintain uniform pull-up/pull-down drive capability.
- **Library Characterization Table (FO1 Load, 50 ps slew)**:
  - `inv`: 2T, $t_{pd} = 35.04\,\text{ps}$, $P = 15.3\,\mu\text{W}$
  - `nand2`: 4T, $t_{pd} = 52.41\,\text{ps}$, $P = 15.6\,\mu\text{W}$
  - `nor2` (Pin B): 4T, $t_{pd} = 56.35\,\text{ps}$, $P = 17.3\,\mu\text{W}$
  - `nor2` (Pin A): 4T, $t_{pd} = 72.56\,\text{ps}$, $P = 17.3\,\mu\text{W}$
  - `aoi21`: 6T, $t_{pd} = 83.74\,\text{ps}$, $P = 18.4\,\mu\text{W}$
  - `oai21`: 6T, $t_{pd} = 88.58\,\text{ps}$, $P = 19.1\,\mu\text{W}$
  - `aoi22`: 8T, $t_{pd} = 108.35\,\text{ps}$, $P = 22.8\,\mu\text{W}$
  - `maj`: 10T, $t_{pd} = 96.77\,\text{ps}$, $P = 24.2\,\mu\text{W}$
- **NOR2 Pin Asymmetry Discovery**:
  - In NOR2, PMOS transistors MP1 (VDD side) and MP2 (output side) are in series.
  - Switching Pin B is **$16.2\,\text{ps}$ ($22.3\%$) faster** than Pin A because the internal node between MP1 and MP2 is already precharged to $V_{DD}$ before Pin B falls!
  - **Design Application**: Critical-path lookahead signals were mapped to Pin B.

---

### SOURCE FILES & FIGURES
- Simulation Logs: `02_spice/results/tb_inv.log`, `tb_nand2.log`, `tb_nor2.log`, `tb_complex_gates.log`
- Waveform: `07_figures/nor2_waveform.png` or `07_figures/complex_gates_waveform.png`

---

### SPEAKER NOTES
"On Slide 4, we examine our standard cell library. Transistors were sized with a nominal 2:1 PMOS-to-NMOS width ratio to compensate for the lower mobility of holes, keeping rise and fall times balanced. During characterization with a FO1 inverter load, we observed that NOR2 has an inherent 22.3% delay asymmetry: input Pin B exhibits a propagation delay of 56.4 picoseconds, whereas Pin A takes 72.6 picoseconds. This occurs because the internal node between the series PMOS transistors is precharged to VDD when Pin A is already high. In our carry generation circuits, we specifically mapped late-arriving carry signals to Pin B to maximize speed."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why is input B faster than input A in the NOR2 gate?*
- **A**: Pin A controls MP1 connected to VDD, while Pin B controls MP2 connected to output Y. When Pin A is already high, the internal diffusion node between MP1 and MP2 is at VDD. When Pin B transitions low, only the output capacitance needs to charge through MP2. When Pin A transitions low, both the internal diffusion node and the output node must charge through MP1, adding extra RC delay.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, comparative 16:9 widescreen presentation slide.
Title: "Part I: CMOS Standard Cell Library & Pin Asymmetry"
Header Category: "PART I: TRANSISTOR-LEVEL GATE CHARACTERIZATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (52% width): Library Metrics Table & Sizing Rules.
  - Header: "Stack <= 2 Library Sizing & SPICE Measurements"
  - Summary Card: "TSMC 180nm | VDD = 1.8V | FO1 Load | Slew = 50 ps"
  - Data Table:
    Columns: "Gate", "Transistors", "Wn / Wp (lambda)", "tpd (ps)", "Power (uW)"
    Row 1: inv       | 2T  | 10 / 20   | 35.04 ps  | 15.3 uW
    Row 2: nand2     | 4T  | 10 / 10   | 52.41 ps  | 15.6 uW
    Row 3: nor2 (Pin B)| 4T| 5 / 20    | 56.35 ps  | 17.3 uW
    Row 4: nor2 (Pin A)| 4T| 5 / 20    | 72.56 ps  | 17.3 uW
    Row 5: aoi21     | 6T  | 10,5 / 20 | 83.74 ps  | 18.4 uW
    Row 6: oai21     | 6T  | 10 / 20,10| 88.58 ps  | 19.1 uW
    Row 7: aoi22     | 8T  | 10 / 20   | 108.35 ps | 22.8 uW
    Row 8: maj       | 10T | 10 / 20   | 96.77 ps  | 24.2 uW
- Right Column (46% width): NOR2 Pin Asymmetry Focus Card.
  - Header: "NOR2 Pin Asymmetry Analysis (22.3% Faster on Pin B)"
  - Top Card: Explanatory schematic / circuit diagram showing series PMOS with internal node 'm'.
  - Bottom Frame: [IMAGE PLACEHOLDER: NGSPICE transient waveform showing NOR2 Pin A vs Pin B delay, file: 07_figures/nor2_waveform.png, aspect ratio 16:9]
  - Takeaway Banner: "Critical path routing optimization: Late-arriving signals mapped to faster Pin B."
```
