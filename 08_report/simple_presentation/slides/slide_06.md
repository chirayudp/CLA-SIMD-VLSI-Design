# Slide 06: Part I: Registered CLA4 SPICE Simulation & Timing

- **SLIDE NUMBER**: 06
- **SLIDE TITLE**: Part I: Registered CLA4 SPICE Simulation & Timing
- **PURPOSE**: Present functional verification methodology for the registered 4-bit CLA, critical timing path identification, and maximum operating frequency formulas.
- **KEY MESSAGE**: Exhaustive 512-vector SPICE verification and critical-path ($A=15, B=0, C_0: 0\to 1$) timing/power measurements are tracked in NGSPICE; measured results are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Exhaustive Functional Verification (`run_cla.py func`)**:
  - Tests all $2^9 = 512$ combinations of $A[3:0], B[3:0], C_0$.
  - **Measured Verdict**: **[TO BE MEASURED]**.
- **Critical Path Identification**:
  - Pattern: $A = 1111_2$ ($15$), $B = 0000_2$ ($0$), with input carry $C_0$ toggling $0 \to 1$.
  - In this transition, all four bits are in transmit condition ($t_i = 1$), propagating carry through the lookahead network to sum bit $S_3$.
  - Combinational Delay: $t_{pd,\max} =$ **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
  - Total Clock-to-Output Delay: $t_{cq} + t_{pd} =$ **[TO BE MEASURED]**.
- **Maximum Operating Frequency ($f_{\max}$), Power & PDP**:
  - **Synchronous Register-to-Register Period**:
    $$T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}} = \text{[TO BE MEASURED]} \implies f_{\max,\text{sync}} = \text{[TO BE MEASURED]}$$
  - **Assignment Handout Formula (Question 10)**:
    $$f_{\max} = \frac{1}{t_{pd,\max} + t_{\text{setup}} + t_{\text{hold}}} = \text{[TO BE MEASURED]}$$
  - **Average Power & PDP at $f_{\max}$**: **[TO BE MEASURED]**.

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `02_spice/cla/run_cla.py`, `02_spice/cla/reg_crit_T751.sp`
- Waveform: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Slide 6 presents our SPICE simulation methodology for the registered 4-bit CLA adder. We verify all 512 possible input combinations using automated Python and NGSPICE testbenches. For worst-case delay, the critical transition occurs when A is 15, B is 0, and C0 rises from 0 to 1, propagating carry to S3. We report both the synchronous register-to-register maximum frequency and the assignment handout Question 10 formula."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why distinguish between synchronous $f_{\max}$ and the handout formula?*
- **A**: The synchronous period $T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}}$ models a full register-to-register path, whereas Question 10 of the assignment handout specifies $f_{\max} = 1 / (t_{pd,\max} + t_{\text{setup}} + t_{\text{hold}})$. Reporting both ensures full clarity.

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
    * Exhaustive Verification: 512 input vectors -> [TO BE MEASURED].
    * Worst-Case Transition: A = 15 (1111), B = 0 (0000), C0: 0 -> 1 (path C0 -> S3).
    * Combinational Delay: tpd = [TO BE MEASURED] (sch) / [TO BE MEASURED] (post-layout).
    * Power & PDP at fmax: [TO BE MEASURED].
  - Frequency Metric Card (Emerald green accent container):
    "Synchronous Period: Tmin = tcq + tpd + tsetup = [TO BE MEASURED]
     -> fmax,sync = [TO BE MEASURED] (Schematic) / [TO BE MEASURED] (Post-Layout)
     Handout Formula (Q10): 1 / (tpd + tsetup + thold) = [TO BE MEASURED]"
- Right Column (50% width): Critical Path Waveform Card.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Critical path transient waveform showing clock, input registers, C0 toggle, and S3 delay transition."
```
