# Slide 06: Part I: Registered CLA4 SPICE Simulation & Timing

- **SLIDE NUMBER**: 06
- **SLIDE TITLE**: Part I: Registered CLA4 SPICE Simulation & Timing
- **PURPOSE**: Demonstrate 100% functional verification of the registered 4-bit CLA, identify the critical timing path, and calculate maximum operating frequency.
- **KEY MESSAGE**: Exhaustive SPICE simulation over 512 input vectors (10,240 test points) verified 0 errors. The critical transition ($A=15, B=0, C_0: 0\to 1$) exhibits $t_{pd} = 555.2\,\text{ps}$, allowing stable synchronous operation up to $1.33\,\text{GHz}$.

---

### CONTENT TO INCLUDE
- **Exhaustive Functional Verification (`run_cla.py func`)**:
  - Tested all $2^9 = 512$ combinations of $A[3:0], B[3:0], C_0$ at $1\,\text{GHz}$ ($T = 1.0\,\text{ns}$).
  - Evaluated 10,240 discrete sample points using negative-assertion checking in NGSPICE.
  - **Verdict**: Exactly **0 functional errors** across all sum and carry bits.
- **Critical Path Identification**:
  - Pattern: $A = 1111_2$ ($15$), $B = 0000_2$ ($0$), with input carry $C_0$ toggling $0 \to 1$.
  - In this transition, all four bits are in transmit/propagate condition ($t_i = 1$).
  - The carry ripple ripples through the entire carry lookahead network, terminating at the final sum bit $S_3$.
  - Combinational Delay: $t_{pd,\max} = \mathbf{555.2\,\text{ps}}$ (sch) / $\mathbf{732.1\,\text{ps}}$ (pex).
  - Total Clock-to-Output Delay: $t_{cq} + t_{pd} = 141.2 + 555.2 = \mathbf{696.4\,\text{ps}}$.
- **Maximum Operating Frequency ($f_{\max}$)**:
  - **Synchronous Register-to-Register Period**:
    $$T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}} = 141.2 + 555.2 + 54.8 = \mathbf{751.2\,\text{ps}} \implies f_{\max,\text{sync}} = \mathbf{1332\,\text{MHz}}$$
    (Post-layout: $T_{\min} = 983\,\text{ps} \implies f_{\max,\text{pex}} = \mathbf{1017\,\text{MHz}}$).
  - **Assignment Handout Formula (Question 10)**:
    $$f_{\max} = \frac{1}{t_{pd,\max} + t_{\text{setup}} + t_{\text{hold}}} = \frac{1}{555.2 + 58.3 + 24.5} = \frac{1}{638.0\,\text{ps}} = \mathbf{1567.4\,\text{MHz}}$$

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `02_spice/cla/run_cla.py`, `02_spice/cla/reg_crit_T751.sp`
- Simulation Logs: `logs/m2/cla4_func.log`, `logs/m2/reg_crit_T751.log`
- Waveform: `07_figures/m2/fig_M2_reg_crit.png`

---

### SPEAKER NOTES
"Slide 6 presents our full SPICE simulation results for the registered 4-bit CLA adder. We verified functional correctness across all 512 possible input combinations using automated Python and NGSPICE testbenches, achieving zero errors. To identify the worst-case delay, we simulated 390 critical-path transitions. The longest combinational propagation delay occurs when A is 15, B is 0, and Cin rises from 0 to 1, causing a carry to ripple all the way from C0 to S3. This takes 555.2 picoseconds in schematic and 732 picoseconds after layout. Based on the standard synchronous clock period of 751 picoseconds, the adder operates reliably up to 1.33 GHz."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why are there two different formulas for maximum frequency in your report?*
- **A**: The first formula, $T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}}$, is the standard synchronous timing closure condition for register-to-register paths, yielding $1332\,\text{MHz}$. The second formula, $f_{\max} = 1 / (t_{pd} + t_{\text{setup}} + t_{\text{hold}})$, was explicitly specified in Question 10 of the assignment handout, which yields $1567\,\text{MHz}$. We evaluated and reported both to be fully rigorous and compliant.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, data-driven 16:9 widescreen presentation slide.
Title: "Part I: Registered CLA4 SPICE Simulation & Timing"
Header Category: "PART I: TIMING CLOSURE & MAXIMUM FREQUENCY"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Verification & Timing Analysis Card.
  - Header: "Exhaustive Verification & Critical Path Analysis"
  - Key Bullets:
    * Exhaustive Verification: 512 input vectors (10,240 points) @ 1 GHz -> 0 Errors.
    * Worst-Case Transition: A = 15 (1111), B = 0 (0000), C0: 0 -> 1 (path C0 -> S3).
    * Combinational Delay: tpd = 555.2 ps (sch) / 732.1 ps (post-layout).
    * Total Propagation: tcq + tpd = 141.2 + 555.2 = 696.4 ps.
  - Frequency Metric Card (Emerald green accent container):
    "Synchronous Period: Tmin = tcq + tpd + tsetup = 751.2 ps
     -> fmax,sync = 1332 MHz (Schematic) / 1017 MHz (Post-Layout)
     Handout Formula (Q10): 1 / (tpd + tsetup + thold) = 1567 MHz"
- Right Column (50% width): Critical Path Waveform Card.
  - Frame: [IMAGE PLACEHOLDER: NGSPICE transient waveform showing clock, input registers, C0 toggle, and S3 delay transition at 751 ps clock period, file: 07_figures/m2/fig_M2_reg_crit.png, aspect ratio 16:9]
  - Caption: "Figure: Critical path transient waveform at 751 ps clock period (1.33 GHz) showing clean switching without glitches."
```
