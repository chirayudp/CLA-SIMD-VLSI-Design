# Slide 13: Critical Path Analysis & Maximum Frequency

- **SLIDE NUMBER**: 13
- **SLIDE TITLE**: Critical Path Identification, Delay, & Maximum Operating Speed
- **PURPOSE**: Show the critical transition, delay budget equations, and maximum clock frequency calculations.
- **KEY MESSAGE**: Critical path transition $A=15, B=0, C_0: 0\to 1$ ($C_0 \to S_3$); schematic and post-layout $t_{pd,\max}, f_{\max}, P_{\text{avg}}, \text{PDP}$ are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Critical Path Identification**:
  - Worst-case carry propagation transition:
    $$A = 1111_2~(15), \quad B = 0000_2~(0), \quad C_0: 0 \to 1$$
  - Combinational path delay $t_{pd,\max}$ (schematic & post-layout): **[TO BE MEASURED]**.
- **Clock-to-Output & Frequency Formulas**:
  - Synchronous minimum period: $T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}} \implies f_{\max,\text{sync}} = 1/T_{\min} =$ **[TO BE MEASURED]**.
  - Assignment Handout Formula (Question 10):
    $$f_{\max} = \frac{1}{t_{pd,\max} + t_{\text{setup}} + t_{\text{hold}}} = \text{[TO BE MEASURED]}$$
  - Average Power & PDP at $f_{\max}$: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/cla/reg_crit_T751.sp`, `02_spice/cla/run_cla.py`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Critical Path Identification, Delay, & Maximum Operating Speed".
Header category: "PART I: TIMING CLOSURE & FMAX".
Background: Deep Slate Navy (#0F172A).
Left Content Card:
- Worst-Case Input Vector Transition: A = 1111_2 (15), B = 0000_2 (0), C0: 0 -> 1 (path C0 -> S3)
- Delay Budget: tcq, tpd,max, tsetup, thold = [TO BE MEASURED]
- Maximum Operating Frequency (Sync & Handout Q10) + Power / PDP: [TO BE MEASURED]
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
