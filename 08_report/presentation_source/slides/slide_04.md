# Slide 04: Overall Registered Architecture (Handout Fig. 1(i))

- **SLIDE NUMBER**: 04
- **SLIDE TITLE**: Overall Registered 4-Bit CLA Architecture (Handout Fig. 1(i))
- **PURPOSE**: Explain the system block diagram, signal flow, and register placement.
- **KEY MESSAGE**: Single-cycle synchronous datapath with 9 input DFFs, combinational 4-bit CLA core, and 5 output DFFs (632T in active D-17 netlist).

---

### CONTENT TO INCLUDE
- **Datapath Organization**:
  - **Input Registers**: 9 positive-edge D flip-flops: $A[3:0]$, $B[3:0]$, $C_0$.
  - **4-Bit Combinational CLA Core**: PG stage, 2-level Carry Look-Ahead (`carry4`), and AOI22 Sum stage (`sum`).
  - **Output Registers**: 5 positive-edge D flip-flops capturing $S[3:0]$ and $C_4$, driving FO1 inverter loads.
- **Transistor Inventory (active D-17 netlist)**:
  - Input Registers: $9 \times 30\text{T} = 270\text{T}$.
  - CLA Core: $212\text{T}$ (D-17) / $150\text{T}$ (baseline).
  - Output Registers: $5 \times 30\text{T} = 150\text{T}$.
  - Total Chip Transistors: **632 Transistors** (430T baseline).

---

### MATHEMATICAL EQUATIONS
- Total Clock-to-Output Delay: $t_{\text{clk-out}} = t_{cq} + t_{pd,\max}$
- Minimum Synchronous Period: $T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}}$

---

### MEASURED RESULTS
- Input DFF $t_{cq}$, Combinational $t_{pd,\max}$, Output DFF $t_{\text{setup}}$, $T_{\min}$, and $f_{\max}$: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `02_spice/integration/cla4_reg.sp`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Slide 4 presents our top-level registered architecture adhering to Figure 1(i) of the course handout. Nine input DFFs sample A, B, and C0 on the rising clock edge, feeding the 4-bit CLA combinational core, and five output DFFs capture S[3:0] and C4 on the subsequent rising clock edge."

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Overall Registered 4-Bit CLA Architecture (Handout Fig. 1(i))".
Header category: "PART I: SYSTEM TOPOLOGY".
Background: Deep Navy (#0F172A).
Layout: Left technical overview (40% width), Right schematic placeholder (56% width).
Left Content Card:
- Architecture: Single-cycle synchronous pipelined core
- Input Stage: 9 positive-edge DFFs (A[3:0], B[3:0], C0)
- Combinational Core: PG Generator -> 2-Level Carry4 -> AOI22 Sum
- Output Stage: 5 positive-edge DFFs (S[3:0], C4) driving FO1 loads
- Total Transistors: 632T (active D-17 netlist: 270T in, 212T core, 150T out)
- Measured Timing: tcq, tpd, tsetup, Tmin, fmax = [TO BE MEASURED]
Right Image Frame:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
