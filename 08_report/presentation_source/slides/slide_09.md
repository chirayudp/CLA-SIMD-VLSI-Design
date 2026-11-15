# Slide 09: Primitive Gate Results & Input Arc Asymmetry

- **SLIDE NUMBER**: 09
- **SLIDE TITLE**: Primitive Gate Characterization & NOR2 Arc Asymmetry
- **PURPOSE**: Present the transient results of the primitive gates and highlight the discovery of NOR2 pin asymmetry.
- **KEY MESSAGE**: Input B in NOR2 is $22.3\%$ faster than Input A due to internal diffusion precharging; critical signals must map to Pin B.

---

### CONTENT TO INCLUDE
- **Primitive Gate Measurements (Schematic vs. Extracted PEX)**:
  - **Inverter (`inv_10_20`)**: $t_{phl}=33.08\,\text{ps}, t_{plh}=37.01\,\text{ps}, t_{pd}=35.04\,\text{ps}$ (sch) $\to 39.46\,\text{ps}$ (pex). $P_{\text{avg}} = 15.32\,\mu\text{W}$.
  - **NAND2 (`nand2`)**: $t_{phl}=43.39\,\text{ps}, t_{plh}=61.43\,\text{ps}, t_{pd}=52.41\,\text{ps}$ (sch) $\to 58.41\,\text{ps}$ (pex). $P_{\text{avg}} = 15.59\,\mu\text{W}$.
  - **NOR2 (`nor2`)**: Overall average $t_{pd} = 64.46\,\text{ps}$ (sch) $\to 71.58\,\text{ps}$ (pex). $P_{\text{avg}} = 17.26\,\mu\text{W}$.
- **Detailed NOR2 Input Arc Asymmetry Discovery**:
  - In `nor2.sp`, series PMOS MP1 is connected to $V_{DD}$ (gate A), while MP2 is connected to output $Y$ (gate B).
  - **Arc B $\to$ Y (Input A = 0, Input B switching)**:
    - $t_{pd,B} = \mathbf{56.35\,\text{ps}}$ (sch) / $\mathbf{63.90\,\text{ps}}$ (pex).
  - **Arc A $\to$ Y (Input B = 0, Input A switching)**:
    - $t_{pd,A} = \mathbf{72.56\,\text{ps}}$ (sch) / $\mathbf{79.27\,\text{ps}}$ (pex).
  - **Performance Difference**: Arc B is **$16.2\,\text{ps}$ ($22.3\%$) faster**!
  - **Physical Mechanism**: When input B switches, intermediate internal diffusion node $m$ is already fully precharged to $V_{DD}$ through on-state MP1. When input A switches, node $m$ must charge through MP1 simultaneously while $Y$ is discharging.
  - **Layout Implication**: Critical carry signals must connect to Pin B!

---

### MATHEMATICAL EQUATIONS
$$\Delta t_{pd} = t_{pd,A} - t_{pd,B} = 72.56\,\text{ps} - 56.35\,\text{ps} = 16.21\,\text{ps} \quad (+22.3\%)$$

---

### ACTUAL PROJECT RESULTS
- Inverter: $t_{pd} = 35.04\,\text{ps}$ (`02_spice/results/tb_inv.log`).
- NAND2: $t_{pd} = 52.41\,\text{ps}$ (`02_spice/results/tb_nand2.log`).
- NOR2 Arc B: $t_{pd} = 56.35\,\text{ps}$, Arc A: $t_{pd} = 72.56\,\text{ps}$ (`02_spice/results/tb_nor2.log`).

---

### SOURCE FILES
- `02_spice/gates/nor2.sp`
- `02_spice/results/tb_nor2.log`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: NOR2 transient waveform showing Arc A vs Arc B delay difference, path: `07_figures/nor2_waveform.png`]

---

### SPEAKER NOTES
"Slide 9 reveals an important physical design finding: input pin asymmetry in our NOR2 gate. Because PMOS transistors are connected in series, the transistor adjacent to the output (Pin B) evaluates 16.2 picoseconds faster than the transistor connected to VDD (Pin A). This represents a 22.3% timing discrepancy. In physical synthesis and manual layout routing, we intentionally assigned late-arriving carry signals to Pin B, exploiting this internal node precharging to maximize our operational speed."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Primitive Gate Characterization & NOR2 Arc Asymmetry".
Header category: "PART I: TIMING ANALYSIS & CIRCUIT DISCOVERY".
Background: Deep Slate Navy (#0F172A).
Layout: Left 48% data table and physical mechanism explanation, Right 48% waveform frame.
Left Content Card:
- Primitive Gate Delay Summary (FO1 Inverter Load, 50 ps slew):
  * Inverter (inv_10_20): tpd = 35.04 ps (sch) / 39.46 ps (pex) | Pavg = 15.3 uW
  * NAND2 (nand2): tpd = 52.41 ps (sch) / 58.41 ps (pex) | Pavg = 15.6 uW
  * NOR2 (nor2): tpd = 64.46 ps (sch) / 71.58 ps (pex) | Pavg = 17.3 uW
- Critical Discovery: 22.3% Input Arc Asymmetry in NOR2:
  * Arc B -> Y (Pin B adjacent to output Y): tpd = 56.35 ps (sch) / 63.90 ps (pex)
  * Arc A -> Y (Pin A adjacent to VDD rail): tpd = 72.56 ps (sch) / 79.27 ps (pex)
  * Asymmetry: Arc B is 16.2 ps (22.3%) FASTER than Arc A!
- Physical Silicon Mechanism:
  * For Arc B, intermediate diffusion node m is already precharged to VDD.
  * For Arc A, node m must charge through MP1, adding internal RC delay.
- Architectural Action: All late-arriving critical signals wired strictly to Pin B!
Right Image Frame:
[IMAGE PLACEHOLDER: Native NGSPICE transient waveform of NOR2 gate showing input A vs B delay differences, file: 07_figures/nor2_waveform.png, aspect ratio 16:10]
Caption: "NGSPICE transient simulation of NOR2 gate verifying 16.2 ps speed advantage on Pin B."
```
