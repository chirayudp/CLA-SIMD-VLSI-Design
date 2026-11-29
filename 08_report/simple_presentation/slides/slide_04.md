# Slide 04: Part I: CMOS Standard Cell Library & Pin Asymmetry

- **SLIDE NUMBER**: 04
- **SLIDE TITLE**: Part I: CMOS Standard Cell Library & Pin Asymmetry
- **PURPOSE**: Present the transistor-level standard cells, their sizing rules, SPICE delay characterization plan, and input-to-output timing asymmetry.
- **KEY MESSAGE**: We verified a modular, stack $\le 2$ cell library sized with $W_p / W_n \approx 2$ to balance mobility, and analyze NOR2 input pin asymmetry for critical-path pin ordering.

---

### CONTENT TO INCLUDE
- **Transistor Sizing Strategy**:
  - Inverter: $W_n = 10\lambda = 0.9\,\mu\text{m}$, $W_p = 20\lambda = 1.8\,\mu\text{m}$.
  - NAND2: Series NMOS sized to $W_n = 10\lambda$, parallel PMOS $W_p = 10\lambda$.
  - NOR2: Parallel NMOS $W_n = 5\lambda$, series PMOS sized up to $W_p = 20\lambda$ to compensate for lower hole mobility.
  - Complex Gates (AOI21, OAI21, AOI22, MAJ): Stack $\le 2$ pull-up/pull-down networks.
- **Library Characterization Table (FO1 Load)**:
  - `inv`: 2T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `nand2`: 4T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `nor2` (Pin B): 4T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `nor2` (Pin A): 4T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `aoi21`: 6T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `oai21`: 6T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `aoi22`: 8T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
  - `maj`: 10T, $t_{pd} =$ **[TO BE MEASURED]**, $P =$ **[TO BE MEASURED]**
- **NOR2 Pin Asymmetry Analysis**:
  - In NOR2, PMOS transistors MP1 (VDD side) and MP2 (output side) are in series.
  - Switching Pin B (output-side PMOS) avoids charging the intermediate node when Pin A is already high; measured Pin B vs Pin A speedup: **[TO BE MEASURED]**.
  - **Design Application**: Late-arriving signals are mapped to the faster inner PMOS pin.

---

### SOURCE FILES & FIGURES
- Testbenches: `02_spice/testbenches/tb_inv.sp`, `tb_nand2.sp`, `tb_nor2.sp`, `tb_complex_gates.sp`
- Waveform: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"On Slide 4, we examine our standard cell library. Transistors were sized with a nominal 2:1 PMOS-to-NMOS width ratio to compensate for the lower mobility of holes. During FO1 characterization, we also evaluate NOR2 input pin asymmetry: input Pin B controls the PMOS closest to the output node, while Pin A controls the PMOS tied to VDD. Mapping late-arriving signals to the faster pin optimizes critical path timing."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why is input B faster than input A in the NOR2 gate?*
- **A**: Pin A controls the PMOS connected to VDD, while Pin B controls the PMOS connected to output Y. When Pin A is already high, the internal diffusion node between the two PMOS devices is precharged to VDD, so when Pin B transitions low, only the output capacitance needs to charge through the output-side PMOS.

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
  - Summary Card: "TSMC 180nm | VDD = 1.8V | FO1 Load"
  - Data Table:
    Columns: "Gate", "Transistors", "Stack", "tpd (ps)", "Power (uW)"
    Row 1: inv   | 2T  | 1 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 2: nand2 | 4T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: nor2  | 4T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: aoi21 | 6T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: oai21 | 6T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 6: aoi22 | 8T  | 2 | [TO BE MEASURED] | [TO BE MEASURED]
    Row 7: maj   | 10T | 2 | [TO BE MEASURED] | [TO BE MEASURED]
- Right Column (46% width): NOR2 Pin Asymmetry Focus Card.
  - Header: "NOR2 Pin Asymmetry Analysis"
  - Top Card: Explanatory schematic / circuit diagram showing series PMOS with internal node 'm'.
  - Bottom Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Takeaway Banner: "Critical path routing optimization: Late-arriving signals mapped to faster Pin B."
```
