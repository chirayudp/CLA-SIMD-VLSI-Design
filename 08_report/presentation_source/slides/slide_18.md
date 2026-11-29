# Slide 18: 8-Bit SIMD Reconfigurable Architecture & Carry Gating

- **SLIDE NUMBER**: 18
- **SLIDE TITLE**: 8-Bit SIMD Reconfigurable Architecture & Carry Gating
- **PURPOSE**: Explain the architectural design, operational modes, and transistor implementation of the 8-bit SIMD reconfigurable carry-lookahead adder and its carry-gating cell.
- **KEY MESSAGE**: By inserting an 8-transistor static CMOS carry-gating cell governed by $\mathbf{Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)}$, the architecture dynamically switches between a monolithic 8-bit adder (Mode 0) and dual parallel 4-bit adders (Mode 1) with $+8\text{T}$ ($+1.89\%$) transistor overhead.

---

### CONTENT TO INCLUDE
- **Dual Operational Modes**:
  - **Mode 0 ($SIMD\_MODE = 0$) — Monolithic 8-bit Addition**: $Cin1 = C4 \text{ AND } \overline{0} = C4$; lower carry propagates into upper 4-bit CLA.
  - **Mode 1 ($SIMD\_MODE = 1$) — Dual Parallel 4-bit Additions**: $Cin1 = C4 \text{ AND } \overline{1} = 0$; lower carry $C4$ is blocked from entering the upper 4-bit CLA.
- **Transistor-Level Carry Gate (`02_spice/gates/cgate.sp`)**:
  - 8-transistor static CMOS cell (`inv` + `nand2` + `inv`, stack $\le 2$).
  - Direct `cla8`: 424T (D-17) vs. `simd8`: 432T (D-17), overhead = **+8 Transistors (+1.89%)**.
- **Measured Delay, Power & EDP Overhead**: **[TO BE MEASURED]** (`04_postlayout/run_simd.py`).

---

### MATHEMATICAL EQUATIONS
$$\mathbf{Cin1 = C4 \text{ AND } \overline{SIMD\_MODE}}$$

---

### SOURCE FILES
- `02_spice/integration/simd8.sp`, `02_spice/gates/cgate.sp`, `02_spice/lib/simd.sp`, `03_magic/cells/{cgate,simd8}.mag`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen presentation slide titled "8-Bit SIMD Reconfigurable Architecture & Carry Gating".
Header Category: "PART II: SIMD RECONFIGURABILITY".
Background: Deep Slate Navy (#0F172A).
Left Column: Mode 0 (8-bit) vs Mode 1 (Dual 4-bit), Cin1 = C4 AND NOT(SIMD_MODE), 424T vs 432T (+8T, +1.89%), PPA overhead = [TO BE MEASURED].
Right Column:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
