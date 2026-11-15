# Slide 04: Overall Registered Architecture (Handout Fig. 1(i))

- **SLIDE NUMBER**: 04
- **SLIDE TITLE**: Overall Registered 4-Bit CLA Architecture (Handout Fig. 1(i))
- **PURPOSE**: Explain the system block diagram, signal flow, and register placement.
- **KEY MESSAGE**: Pure single-cycle synchronous datapath with clean register boundaries launching and capturing 4-bit addition in 751 ps.

---

### CONTENT TO INCLUDE
- **Datapath Organization**:
  - **Input Registers**: 9 positive-edge D flip-flops: 4 for operand $A[3:0]$, 4 for operand $B[3:0]$, 1 for carry-in $C_0$.
  - **4-Bit Combinational CLA Core**:
    - Stage 1: Bit Propagate and Generate (P/G) blocks computing $g_i = a_i \cdot b_i$, $t_i = a_i + b_i$, $p_i = a_i \oplus b_i$.
    - Stage 2: Carry Look-Ahead Generator computing intermediate carries $c_1, c_2, c_3$ and final carry-out $C_4$.
    - Stage 3: Single-stage sum generation using AOI22 gates computing $s_i = p_i \oplus c_i$.
  - **Output Registers**: 5 positive-edge D flip-flops capturing sum bits $S[3:0]$ and final carry-out $C_4$.
  - **External Inverter Loads**: Standard FO1 inverters driven by the $Q$ outputs of the output flip-flops.
- **Transistor Inventory**:
  - Input Registers: $9 \times 30\text{T} = 270\text{T}$.
  - CLA Core: $150\text{T}$ (baseline) / $212\text{T}$ (with parallel sizing copies along critical path).
  - Output Registers: $5 \times 30\text{T} = 150\text{T}$.
  - Total Chip Transistors: **632 Transistors**.

---

### MATHEMATICAL EQUATIONS
- Total Clock-to-Output Delay:
  $$t_{\text{clk-out}} = t_{cq} + t_{pd,\max}$$
- Minimum Synchronous Operating Period:
  $$T_{\min} = t_{cq} + t_{pd,\max} + t_{\text{setup}}$$

---

### ACTUAL PROJECT RESULTS
- Input DFF $t_{cq} = 141.2\,\text{ps}$.
- Combinational CLA core $t_{pd,\max} = 555.2\,\text{ps}$.
- Output DFF $t_{\text{setup}} = 54.8\,\text{ps}$.
- Minimum Clock Period: $T_{\min} = 141.2 + 555.2 + 54.8 = \mathbf{751.2\,\text{ps}} \implies f_{\max} = \mathbf{1332\,\text{MHz}}$.

---

### SOURCE FILES
- `02_spice/integration/cla4_reg.sp`
- `08_report/architecture.md`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: Full registered CLA schematic diagram, centered, 55% slide width, path: `07_figures/m2/sch_cla4_reg.png`]

---

### SPEAKER NOTES
"Slide 4 presents our top-level registered architecture, directly adhering to Figure 1(i) of the course handout. All nine inputs—four bits of A, four bits of B, and C0—are registered on the rising clock edge by true single-phase clock D flip-flops. The combinational core evaluates through the PG unit, 2-level carry lookahead logic, and single-stage sum blocks. The resulting four sum bits and carry-out are captured by five output registers on the subsequent clock edge. The entire loop executes in 751 ps, achieving a clock rate of 1.33 GHz."

---

### POSSIBLE VIVA QUESTIONS
- **Q**: Why are registers placed on both inputs and outputs?  
  **A**: Handout Figure 1(i) mandates registered inputs and outputs to simulate realistic pipelined datapath conditions, eliminate input skew, and provide well-defined clock-to-Q launch and setup-time capture boundaries.

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Overall Registered 4-Bit CLA Architecture (Handout Fig. 1(i))".
Header category: "PART I: SYSTEM TOPOLOGY".
Background: Deep Navy (#0F172A).
Layout: Left technical overview (40% width), Right schematic diagram frame (56% width).
Left Content Card:
- Architecture: Fully synchronous single-cycle pipelined core
- Input Stage: 9 positive-edge DFFs (A[3:0], B[3:0], C0)
- Combinational Core:
  * Stage 1: P/G Generator (gi = ai.bi, ti = ai+bi, pi = ai^bi)
  * Stage 2: 2-Level Carry Lookahead Generator (c1, c2, c3, c4)
  * Stage 3: Single-stage Sum Generators (si = pi ^ ci via AOI22)
- Output Stage: 5 positive-edge DFFs (S[3:0], C4) driving FO1 loads
- Total Transistors: 632T (270T in, 212T core, 150T out)
- Verified Synchronous Timing:
  * Input DFF t_cq: 141.2 ps
  * Core critical t_pd: 555.2 ps
  * Output DFF t_setup: 54.8 ps
  * Total Minimum Clock Period: Tmin = 751.2 ps -> fmax = 1332 MHz
Right Image Frame:
[IMAGE PLACEHOLDER: Centered circuit schematic showing Handout Fig. 1(i) implementation, file: 07_figures/m2/sch_cla4_reg.png, aspect ratio 16:10]
Caption: "Xschem schematic of registered CLA chip (632T) matching SPICE netlist 1-to-1."
```
