# Slide 10: Part II: SIMD Modes & Performance Analysis

- **SLIDE NUMBER**: 10
- **SLIDE TITLE**: Part II: SIMD Modes & Performance Analysis
- **PURPOSE**: Present the SPICE verification of both SIMD operating modes and quantify the measured delay and power trade-offs compared to a baseline direct 8-bit CLA.
- **KEY MESSAGE**: Inserting carry gating incurs only a $+2.8\%$ delay penalty in Mode 0 ($808.7\,\text{ps}$ vs $786.4\,\text{ps}$), while Mode 1 halves combinational latency to $486.5\,\text{ps}$ and delivers a $12.3\%$ dynamic power savings.

---

### CONTENT TO INCLUDE
- **Exhaustive Simulation of Operating Modes**:
  - Simulated 890 vectors in Mode 0 (8-bit) and 890 vectors in Mode 1 (dual 4-bit) in NGSPICE.
  - **Mode 0 Validation**: Lower carry $C4$ propagates correctly into upper bit 4; global carry $C8$ matches full 8-bit sum truth table.
  - **Mode 1 Validation**: When $C4=1$ in lower nibble, $Cin1$ remains strictly at $0.0\,\text{V}$, proving total carry isolation between nibbles.
- **Measured PPA Comparison Table (Handout Question II.4)**:
  - **Transistor Count**: Direct 8-Bit CLA (`cla8`): 424T vs. SIMD8 (`simd8`): 432T (**$+1.89\%$ overhead**).
  - **Carry Propagation Delay ($C_{in0} \to S_7$)**:
    - Direct CLA8: $786.4\,\text{ps}$ (sch) / $1003.0\,\text{ps}$ (pex).
    - SIMD Mode 0: $808.7\,\text{ps}$ (sch) / $1029.3\,\text{ps}$ (pex).
    - Delay Penalty: **$+2.8\%$** ($+22.3\,\text{ps}$) schematic, **$+2.6\%$** ($+26.3\,\text{ps}$) post-layout.
  - **Mode 1 Delay Advantage**:
    - Latency drops from $808.7\,\text{ps} \to \mathbf{486.5\,\text{ps}}$ ($39.8\%$ faster!) because the carry path is truncated at bit 3.
  - **Dynamic Power Consumption**:
    - Direct CLA8: $1.353\,\text{mW}$ @ $500\,\text{MHz}$.
    - SIMD Mode 0: $1.372\,\text{mW}$ (**$+1.4\%$ penalty** due to gate capacitance).
    - SIMD Mode 1: $\mathbf{1.191\,\text{mW}}$ (**$-12.3\%$ savings!**) because upper carry ripple switching activity is eliminated.

---

### SOURCE FILES & FIGURES
- Simulation Scripts: `04_postlayout/run_simd.py`, `04_postlayout/simd_tpd_sch_*.sp`
- Logs: `logs/m4/simd_sch_tpd.log`, `logs/m4/simd_sch_power.log`, `logs/m4/simd_sch_simd8_m0.log`
- Layout Image: `07_figures/m4/lay_simd8.png`

---

### SPEAKER NOTES
"Slide 10 presents the measured performance of our 8-bit SIMD adder compared to a baseline direct 8-bit CLA. In Mode 0, inserting the carry gate adds only 22.3 picoseconds to the carry propagation path—a very modest 2.8% delay penalty. In Mode 1, because each 4-bit block computes independently, critical path delay drops to 486.5 picoseconds. Furthermore, dynamic power drops by 12.3% in Mode 1 because unwanted carry propagation between nibbles is eliminated. This demonstrates that runtime reconfigurability can be achieved with negligible area and delay overhead."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why does dynamic power decrease by 12.3% in Mode 1?*
- **A**: In Mode 1, $Cin1$ is held constant at 0V, preventing dynamic toggling of the upper carry lookahead network whenever the lower 4-bit addition generates a carry. This saves charging and discharging energy on the internal carry capacitances ($c_5, c_6, c_7$).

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
    Row 1: Transistor Count     | 424T      | 432T      | 432T      | +8T (+1.89%)
    Row 2: Propagation Delay (sch)| 786.4 ps | 808.7 ps | 486.5 ps  | +2.8% (M0) / -39.8% (M1)
    Row 3: Propagation Delay (pex)| 1003.0 ps| 1029.3 ps| 618.2 ps  | +2.6% (M0)
    Row 4: Dynamic Power (500MHz)| 1.353 mW | 1.372 mW | 1.191 mW  | +1.4% (M0) / -12.3% (M1)
    Row 5: Energy-Delay Product | 1361 fJ*ns| 1451 fJ*ns| 433 fJ*ns | +6.6% (M0) / -68.2% (M1)
  - Key Insights Box (Emerald Green accent):
    "Mode 0 Penalty: Only +2.8% delay (+22.3 ps) and +1.4% power overhead
     Mode 1 Benefit: 12.3% dynamic power savings due to severed carry switching"
- Right Column (46% width): Physical SIMD8 Layout & Verification Card.
  - Frame: [IMAGE PLACEHOLDER: MAGIC layout of complete 8-bit SIMD adder (simd8.mag), file: 07_figures/m4/lay_simd8.png, aspect ratio 16:9]
  - Caption: "Figure: Complete physical layout of the 432-transistor 8-bit SIMD adder in MAGIC 8.3."
```
