# Slide 09: Part II: 8-Bit SIMD Architecture & Carry Gating

- **SLIDE NUMBER**: 09
- **SLIDE TITLE**: Part II: 8-Bit SIMD Architecture & Carry Gating
- **PURPOSE**: Explain the architectural design, operational modes, and transistor implementation of the 8-bit SIMD reconfigurable carry-lookahead adder and its carry-gating cell.
- **KEY MESSAGE**: By inserting an 8-transistor static CMOS carry-gating cell implementing $\mathbf{Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)}$, the architecture dynamically switches between a single 8-bit adder and dual 4-bit adders with only 8 additional transistors (+1.89%).

---

### CONTENT TO INCLUDE
- **Design Motivation (Handout Part II)**:
  - High-performance DSP and multimedia workloads frequently process sub-word operands (e.g. dual 4-bit audio/graphics samples) in parallel, alongside standard 8-bit arithmetic.
  - Dynamically gating carry propagation allows the same hardware to serve both functions without replicating adder blocks.
- **Dual Operational Modes**:
  - **Mode 0 ($SIMD\_MODE = 0$) — Monolithic 8-Bit Addition**:
    - $Cin1 = C4 \text{ AND } \overline{0} = C4$.
    - Lower carry $C4$ propagates uninterrupted into the upper 4-bit CLA block.
    - Output: Unified 8-bit sum $S[7:0]$ and global carry $C8$.
  - **Mode 1 ($SIMD\_MODE = 1$) — Dual Independent 4-Bit SIMD Additions**:
    - $Cin1 = C4 \text{ AND } \overline{1} = 0$.
    - Carry transfer between nibbles is strictly blocked!
    - Lower 4-Bit Adder: $S_L[3:0] = A[3:0] + B[3:0] + Cin0$ (with lower carry $C4$).
    - Upper 4-Bit Adder: $S_U[3:0] = A[7:4] + B[7:4] + 0$ (with upper carry $C8$).
- **Transistor-Level Carry Gate (`cgate.sp`, `cgate.mag`)**:
  - Composed of an 8-transistor static CMOS NAND2-Inverter stage.
  - Direct 8-Bit CLA (`cla8`): 424 Transistors.
  - SIMD Reconfigurable 8-Bit CLA (`simd8`): 432 Transistors (**$+8\text{T}$ overhead**, $+1.89\%$).

---

### MATHEMATICAL EQUATIONS
- **Master Carry Gating Equation**:
  $$\mathbf{Cin1 = C4 \text{ AND } \overline{SIMD\_MODE}}$$
- **Operational Truth Table**:
  $$\begin{array}{|c|c||c|c|l|}
  \hline
  SIMD\_MODE & C4 & Cin1 & \text{Adder Configuration} & \text{Output Equation} \\
  \hline
  0 & 0 & 0 & \text{Single 8-Bit Adder} & S[7:0] = A[7:0] + B[7:0] + Cin0 \\
  0 & 1 & 1 & \text{Single 8-Bit Adder} & S[7:0] = A[7:0] + B[7:0] + Cin0 \\
  1 & 0 & 0 & \text{Dual 4-Bit SIMD Adders} & S_L = A_L + B_L + Cin0,\; S_U = A_U + B_U \\
  1 & 1 & \mathbf{0} & \text{Dual 4-Bit SIMD (Carry Killed)} & S_L = A_L + B_L + Cin0,\; S_U = A_U + B_U \\
  \hline
  \end{array}$$

---

### SOURCE FILES & FIGURES
- SIMD Netlist: `02_spice/integration/simd8.sp`
- Carry Gating Cell: `02_spice/gates/cgate.sp`
- Layout: `03_magic/cells/cgate.mag`, `03_magic/cells/simd8.mag`
- Floorplan: `07_figures/m4/floorplan_simd8.png`, `07_figures/m4/lay_cgate.png`

---

### SPEAKER NOTES
"Slide 9 presents our Part II implementation: the 8-bit SIMD reconfigurable adder. By inserting an 8-transistor carry-gating cell between two 4-bit CLA blocks, we can dynamically configure the hardware at runtime. The gate is governed strictly by the equation $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$. When the mode control is 0, the circuit functions as a monolithic 8-bit adder. When mode is set to 1, Cin1 is forced to 0 regardless of C4, completely decoupling the lower and upper nibbles into two independent 4-bit adders. This reconfigurability costs only 8 extra transistors—a minimal 1.89% hardware overhead."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why did you use an 8-transistor static AND gate rather than a multiplexer for carry gating?*
- **A**: A 2:1 transmission-gate multiplexer requires 12 transistors and has higher input capacitance on the critical carry line $C4$. Our 8T static CMOS AND gate performs the exact same function with 4 fewer transistors and introduces only a 22 picosecond delay penalty to the carry chain.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, architectural 16:9 widescreen presentation slide.
Title: "Part II: 8-Bit SIMD Architecture & Carry Gating"
Header Category: "PART II: 8-BIT RECONFIGURABLE SIMD ADDER"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): Architecture & Operational Modes Card.
  - Header: "Dynamic Reconfiguration via Carry Gating"
  - Key Bullets:
    * Reconfiguration Goal: Unified 8-bit arithmetic vs. dual 4-bit parallel SIMD execution.
    * Master Gating Equation: Cin1 = C4 AND NOT(SIMD_MODE)
    * Mode 0 (SIMD_MODE = 0): Unified 8-Bit Adder (Cin1 = C4).
    * Mode 1 (SIMD_MODE = 1): Dual 4-Bit SIMD Adders (Cin1 = 0, C4 isolated).
  - Mode Truth Table Card:
    Columns: "SIMD_MODE", "C4", "Cin1", "Mode", "Behavior"
    Row 1: 0 | 0 | 0 | 8-Bit Mode | C4 propagates to upper CLA
    Row 2: 0 | 1 | 1 | 8-Bit Mode | C4 propagates to upper CLA
    Row 3: 1 | 0 | 0 | Dual SIMD  | Upper CLA evaluates with Cin1 = 0
    Row 4: 1 | 1 | 0 | Dual SIMD  | C4 blocked from upper CLA
  - Hardware Overhead:
    "Direct CLA8: 424T vs SIMD8: 432T (Overhead = exactly +8 Transistors, +1.89%)"
- Right Column (50% width): Floorplan & Carry-Gate Layout Card.
  - Top Card (50% height): [IMAGE PLACEHOLDER: Architectural block diagram showing dual 4-bit CLAs connected by the carry-gate cell, file: 07_figures/m4/floorplan_simd8.png, aspect ratio 16:8]
  - Bottom Card (46% height): [IMAGE PLACEHOLDER: MAGIC layout of 8T carry-gate cell (cgate.mag), file: 07_figures/m4/lay_cgate.png, aspect ratio 1:1, width 140px]
  - Caption: "Figure: SIMD-8 block diagram with 8T carry-gating cell layout in MAGIC 8.3."
```
