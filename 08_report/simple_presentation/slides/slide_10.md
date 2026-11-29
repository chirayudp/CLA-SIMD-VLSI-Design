# Slide 10: Part II: SIMD Modes & Performance Analysis

- **SLIDE NUMBER**: 10
- **SLIDE TITLE**: Part II: SIMD Modes & Performance Analysis
- **PURPOSE**: Present the SPICE verification plan for both SIMD operating modes and compare delay, power, and EDP against the baseline direct 8-bit CLA.
- **KEY MESSAGE**: The SIMD8 netlist adds +8 transistors (+1.89%) over baseline CLA8; Mode 0/Mode 1 delay, dynamic power, delay penalty %, power penalty %, and EDP metrics are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Simulation of Operating Modes (`04_postlayout/run_simd.py`)**:
  - Tests Mode 0 (8-bit) and Mode 1 (dual 4-bit) in NGSPICE for functional correctness, worst-case delay ($A=\text{0xFF}, B=\text{0x00}, C_{in0}: 0\to 1$ to $S_7$), and 10-cycle average power at $f_{\max}$.
  - **Mode 0 & Mode 1 Functional Verdict**: **[TO BE MEASURED]**.
- **PPA Comparison Table (Handout Part II)**:
  - **Transistor Count**: Direct 8-Bit CLA (`cla8`): 424T vs. SIMD8 (`simd8`): 432T (**$+1.89\%$ overhead**).
  - **Carry Propagation Delay ($C_{in0} \to S_7$)**:
    - Direct CLA8: **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
    - SIMD Mode 0: **[TO BE MEASURED]** (sch) / **[TO BE MEASURED]** (pex).
    - Mode 0 Delay Penalty %: **[TO BE MEASURED]**.
  - **Mode 1 Latency**: **[TO BE MEASURED]**.
  - **Dynamic Power & Energy-Delay Product ($\text{EDP} = P_{\text{avg}} \cdot t_{pd}^2$)**:
    - Direct CLA8 / SIMD Mode 0 / SIMD Mode 1: **[TO BE MEASURED]**.
    - Power Penalty %: **[TO BE MEASURED]**.

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `04_postlayout/run_simd.py`, `04_postlayout/simd_func_sch_*.sp`
- Layout Image: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Slide 10 compares the 8-bit SIMD adder against the baseline direct 8-bit CLA. Structurally, carry gating adds only 8 transistors (+1.89%). We evaluate worst-case carry propagation from Cin0 to S7 in Mode 0, functional carry isolation in Mode 1, dynamic power over 10 cycles, and Energy-Delay Product across schematic and post-layout netlists."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why is dynamic power expected to drop in Mode 1?*
- **A**: In Mode 1, $Cin1$ is held at 0V by the carry gate, preventing carry propagation from the lower 4-bit nibble from toggling the upper carry lookahead network.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, comparative data presentation slide.
Title: "Part II: SIMD Modes & Performance Analysis"
Header Category: "PART II: PERFORMANCE TRADE-OFFS & MEASUREMENTS"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (52% width): PPA Comparison Table & Key Findings.
  - Header: "Baseline CLA8 vs. Reconfigurable SIMD8"
  - Data Table:
    Columns: "Performance Metric", "Baseline CLA8", "SIMD8 Mode 0", "SIMD8 Mode 1", "Overhead / Delta"
    Row 1: Transistor Count        | 424T             | 432T             | 432T             | +8T (+1.89%)
    Row 2: Propagation Delay (sch) | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: Propagation Delay (pex) | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: Dynamic Power           | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: Energy-Delay Product    | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
  - Key Insights Box:
    "Mode 0 Delay & Power Penalty: [TO BE MEASURED]
     Mode 1 Power Savings vs Mode 0: [TO BE MEASURED]"
- Right Column (46% width): Physical SIMD8 Layout & Verification Card.
  - Frame: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Complete physical layout of the 432-transistor 8-bit SIMD adder in MAGIC."
```
