# Slide 03: Part I: 4-Bit Registered CLA Architecture & Logic

- **SLIDE NUMBER**: 03
- **SLIDE TITLE**: Part I: 4-Bit Registered CLA Architecture & Carry Logic
- **PURPOSE**: Present the complete registered 4-bit CLA block diagram (Handout Fig. 1(i)) and explain the carry equations factoring that ensures Stack $\le 2$.
- **KEY MESSAGE**: We implement a fully registered 4-bit CLA using 9 input DFFs, 5 output DFFs, and a combinational core that substitutes Transmit ($t_i = a_i + b_i$) for Propagate and uses 2-bit grouping to strictly maintain series stack $\le 2$.

---

### CONTENT TO INCLUDE
- **Top-Level Registered Structure (Handout Fig. 1(i))**:
  - **Inputs**: 9 DFFs sample $A[3:0], B[3:0], C_0$ on the rising edge of `CLK`.
  - **Core Combinational Stage**:
    1. Bitwise Transmit/Generate (PG block): Computes $g_i = a_i \cdot b_i$ and $t_i = a_i + b_i$.
    2. Carry-4 Lookahead Core: Computes all carries $c_1, c_2, c_3, c_4$ concurrently.
    3. Sum Generation: Computes $s_i = p_i \oplus c_i$ using single-stage 8T AOI22 gates.
  - **Outputs**: 5 DFFs capture $S[3:0], C_4$ on the subsequent rising clock edge.
- **Transmit ($t_i$) vs. Propagate ($p_i$) Optimization**:
  - In carry generation, $g_i + p_i \cdot c_i \equiv g_i + t_i \cdot c_i$.
  - Computing $t_i = a_i + b_i$ requires only a 4T NOR2 gate, whereas $p_i = a_i \oplus b_i$ requires a 10T XOR gate.
  - This design decision saves 6 transistors per bit (24T total) and cuts input load capacitance by 50%.
- **2-Bit Group Factoring for Series Stack $\le 2$**:
  - Direct 4-bit CLA equations require up to 5 transistors in series for $c_4$.
  - By defining group terms $G_{21} = g_2 + t_2 \cdot g_1$ and $T_{21} = t_2 \cdot t_1$, all carry equations are decomposed into standard AOI21, OAI21, and MAJ gates with stack depth $\le 2$.

---

### MATHEMATICAL EQUATIONS
- **Generate & Transmit**:
  $$g_i = a_i \cdot b_i \quad (\text{NAND2}+\text{INV}), \quad t_i = a_i + b_i \quad (\text{NOR2}+\text{INV})$$
- **Carry Expressions with Stack $\le 2$**:
  $$c_1 = \text{INV}(\text{MAJ}(a_0, b_0, c_0)) \quad [10\text{T MAJ} + 2\text{T INV}]$$
  $$c_2 = \text{OAI21}(\overline{G_{21}}, \overline{T_{21}}, \overline{c_0}) \quad [6\text{T OAI21}]$$
  $$c_3 = \text{INV}(\text{AOI21}(G_{21}, T_{21}, c_0)) \quad [6\text{T AOI21} + 2\text{T INV}]$$
  $$c_4 = \text{OAI21}(\overline{G_{32}}, \overline{T_{32}}, \overline{c_2}) \quad [6\text{T OAI21}]$$

---

### SOURCE FILES & FIGURES
- Circuit Schematic: `07_figures/m2/sch_cla4_reg.png`
- Carry Core Schematic: `07_figures/m2/sch_carry4.png`
- SPICE Netlist: `02_spice/integration/cla4_reg.sp`, `02_spice/cla/carry4.sp`

---

### SPEAKER NOTES
"Slide 3 shows the overall architecture of our 4-bit registered CLA, matching Figure 1(i) of the assignment handout. All inputs and outputs are registered with D flip-flops to ensure robust synchronous timing. Inside the combinational core, we compute carries using the transmit signal $t_i = a_i + b_i$ instead of XOR propagate. Because generate and transmit only differ when both inputs are 1—where generate already forces carry to 1—this identity is mathematically exact. It saves 6 transistors per bit and removes XOR delay from the carry generation. Furthermore, using 2-bit group factoring, every carry gate has a maximum series stack of exactly two transistors."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Can you prove mathematically why $g_i + p_i \cdot c_i$ equals $g_i + t_i \cdot c_i$?*
- **A**: Yes. $t_i = a_i + b_i = a_i \cdot b_i + a_i \oplus b_i = g_i + p_i$. Substituting into the carry equation: $g_i + t_i \cdot c_i = g_i + (g_i + p_i) \cdot c_i = g_i + g_i \cdot c_i + p_i \cdot c_i = g_i (1 + c_i) + p_i \cdot c_i = g_i + p_i \cdot c_i$. They are identical for all inputs.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, engineering-focused 16:9 widescreen presentation slide.
Title: "Part I: 4-Bit Registered CLA Architecture & Carry Logic"
Header Category: "PART I: 4-BIT CLA DESIGN & ARCHITECTURE"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (46% width): Architectural Concepts & Equation Breakdown.
  - Section Header: "Registered Architecture & Stack <= 2 Factoring"
  - Key Bullets:
    * Synchronous Pipeline: 9 Input DFFs -> Combinational CLA Core -> 5 Output DFFs (Handout Fig. 1(i)).
    * Transmit Optimization: Uses ti = ai + bi instead of pi = ai ^ bi for carry generation.
      - Saves 6T per bit (24T total) and cuts input load capacitance by 50%.
    * 2-Bit Group Factoring: Eliminates deep 4-transistor stacks.
  - Equations Card (Navy background #1E293B with white/gold text):
    "Bitwise: gi = ai * bi,  ti = ai + bi
     Group:   G21 = g2 + t2*g1,  T21 = t2*t1
     Carry 1: c1 = INV(MAJ(a0, b0, c0))
     Carry 2: c2 = OAI21(~G21, ~T21, ~c0)
     Carry 3: c3 = INV(AOI21(G21, T21, c0))
     Carry 4: c4 = OAI21(~G32, ~T32, ~c2)"
- Right Column (52% width): Architectural Schematic Showcase.
  - Frame: [IMAGE PLACEHOLDER: Architectural block diagram of Registered CLA with input/output DFFs and Carry-4 core, file: 07_figures/m2/sch_cla4_reg.png, aspect ratio 16:9]
  - Caption: "Figure: Fully registered 4-bit CLA implementation matching Handout Fig. 1(i) (632 Transistors)."
```
