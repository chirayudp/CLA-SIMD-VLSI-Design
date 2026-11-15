# Slide 13: Critical Path Analysis & Maximum Frequency

- **SLIDE NUMBER**: 13
- **SLIDE TITLE**: Critical Path Identification, Delay, & Maximum Operating Speed
- **PURPOSE**: Show the exact critical transition, measured delays, and maximum clock frequency calculations.
- **KEY MESSAGE**: Transition $A=15, B=0, C_0: 0\to 1$ defines critical path delay of $555.2\,\text{ps}$; registered circuit operates reliably at $1332\,\text{MHz}$ (sch) and $1017\,\text{MHz}$ (post-layout).

---

### CONTENT TO INCLUDE
- **Critical Path Identification**:
  - The worst-case timing arc occurs when the carry ripples through every bit position of the lookahead generator and sum logic:
    $$A = 1111_2~(15), \quad B = 0000_2~(0), \quad C_0: 0 \to 1$$
  - S flips from $1111_2 \to 0000_2$, and $C_4$ flips $0 \to 1$.
  - Combinational path delay: $t_{pd,\max} = \mathbf{555.2\,\text{ps}}$ (slowest transitioning bit is $S_3$).
- **Clock-to-Output Breakdown (Across 390 Transitions)**:
  - Input DFF launch delay: $t_{cq} = 141.2\,\text{ps}$.
  - Core combinational delay: $t_{pd,\max} = 555.2\,\text{ps}$.
  - Total clock-to-output: $t_{cq} + t_{pd} = \mathbf{696.4\,\text{ps}}$.
  - Output DFF setup time: $t_{\text{setup}} = 54.8\,\text{ps}$.
  - Minimum Synchronous Clock Period:
    $$T_{\min} = 696.4\,\text{ps} + 54.8\,\text{ps} = \mathbf{751.2\,\text{ps}} \approx 751\,\text{ps}$$
  - Maximum Clock Frequency ($f_{\max}$):
    $$\mathbf{f_{\max} = \frac{1}{751\,\text{ps}} = 1331.6\,\text{MHz} \approx 1332\,\text{MHz}}$$
- **Comparison with Handout Formula 10**:
  - Formula: $f_{\max} = \frac{1}{t_{pd,\max} + t_{\text{setup}} + t_{\text{hold}}} = \frac{1}{555.2 + 58.3 + 24.5} = \frac{1}{638.0\,\text{ps}} = \mathbf{1567.4\,\text{MHz}}$.
  - Both formulas confirm operation well above the 1 GHz target!

---

### MATHEMATICAL EQUATIONS
$$T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}} = 141.2 + 555.2 + 54.8 = 751.2\,\text{ps}$$
$$f_{\max} = \frac{1}{T_{\min}} = 1332\,\text{MHz} \quad (\text{Schematic})$$
$$f_{\max,\text{post}} = \frac{1}{983\,\text{ps}} = 1017\,\text{MHz} \quad (\text{Post-Layout})$$

---

### ACTUAL PROJECT RESULTS
- Worst clock-to-output: $696.4\,\text{ps}$ at transition $7,A,0 \to B,3,1$ (`logs/m2/reg_crit_T751.log`).
- Worst combinational $t_{pd} = 555.2\,\text{ps}$ (`logs/m2/reg_crit_T751.log`).
- Verified 390 transitions at $T=751\,\text{ps}$: 0 errors.

---

### SOURCE FILES
- `02_spice/cla/reg_crit_T751.sp`
- `logs/m2/reg_crit_T751.log`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: NGSPICE waveform of critical path at 751 ps period, path: `07_figures/m2/fig_M2_reg_crit.png`]

---

### SPEAKER NOTES
"Slide 13 identifies our critical timing path. When A is all ones, B is all zeros, and C0 toggles from zero to one, every bit must propagate the carry. This produces our worst-case combinational delay of 555.2 picoseconds. Adding the 141.2 picosecond clock-to-Q delay of the input registers and the 54.8 picosecond setup time of the output registers yields a minimum clock period of 751 picoseconds, which equates to 1.33 GHz in schematic simulation and 1.02 GHz after layout extraction."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Critical Path Identification, Delay, & Maximum Operating Speed".
Header category: "PART I: TIMING CLOSURE & FMAX".
Background: Deep Slate Navy (#0F172A).
Layout: Left 48% timing budget card and calculation, Right 48% critical path waveform.
Left Content Card:
- Worst-Case Input Vector Transition (Handout Q9):
  * Sequence: A = 1111_2 (15), B = 0000_2 (0), with C0 toggling 0 -> 1
  * Behavior: Carry propagates through all 4 bit levels (C0 -> C1 -> C2 -> C3 -> C4 -> S3)
  * Sum flips 1111_2 -> 0000_2 with C4 = 1
- Detailed Delay Budget (Across 390 Screened Transitions):
  * Input Register Launch Delay (t_cq): 141.2 ps
  * Core Combinational Critical Path (t_pd,max): 555.2 ps
  * Clock-to-Output before Capture: 141.2 + 555.2 = 696.4 ps
  * Output Register Setup Time (t_setup): 54.8 ps
  * Total Minimum Clock Period: Tmin = 751.2 ps (~751 ps)
- Maximum Operating Frequency (fmax):
  * Synchronous Limit: fmax = 1 / 751 ps = 1332 MHz (Schematic)
  * Post-Layout Limit: fmax = 1 / 983 ps = 1017 MHz (Post-Layout PEX)
  * Handout Formula 10: 1 / (tpd + tsu + th) = 1 / 638 ps = 1567 MHz
- Safety Margin: Earliest output change is 212 ps >> 24.5 ps thold (0 race condition risk)
Right Image Frame:
[IMAGE PLACEHOLDER: Native NGSPICE waveform showing critical path operation at T = 751 ps (1.33 GHz), file: 07_figures/m2/fig_M2_reg_crit.png, aspect ratio 16:10]
Caption: "NGSPICE critical path simulation at T = 751 ps: clean rail-to-rail capture with 0 errors."
```
