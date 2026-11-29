# Slide 05: Literature Review & Architecture Selection

- **SLIDE NUMBER**: 05
- **SLIDE TITLE**: Literature Review & Architectural Trade-Off Analysis
- **PURPOSE**: Ground architectural choices in VLSI research literature.
- **KEY MESSAGE**: Theoretical backing for Static CMOS, 2-bit prefix grouping, critical-path sizing, and carry gating.

---

### CONTENT TO INCLUDE
- **Literature Synthesis**:
  1. **Brent & Kung (1982)**: Prefix computation formulation $\implies$ 2-bit group generation ($G_{21}, T_{21}, G_{32}, T_{32}$) to cap series stack at 2.
  2. **Nagendra, Owens & Irwin (1994, 1996)**: Selective sizing along the critical path motivates parallel sizing copies in the carry chain.
  3. **Zimmermann & Fichtner (1997)**: Static Complementary CMOS robustness and voltage scaling motivates Static CMOS over pass-transistor logic.
  4. **Wang et al. (2000, 2008)**: High-speed dynamic/domino CLA benchmarks vs. single-cycle static CMOS registered CLA.
  5. **Zlatanovici, Kao & Nikolić (2009)**: Simulation-driven iterative sizing methodology.
  6. **Li & Huang (2004)** & **Allwin & Chen (2021)**: Partitionable reconfigurable CLA via carry gating and unused carry path isolation (measured overhead/savings in our circuit: **[TO BE MEASURED]**).

---

### MATHEMATICAL EQUATIONS
- $\text{PDP} = P_{\text{avg}} \times t_{pd}$
- $\text{EDP} = P_{\text{avg}} \times t_{pd}^2$

---

### MEASURED PROJECT BENCHMARKS
- Critical-path speedup, Mode 0 delay penalty, and Mode 1 power savings: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `08_report/presentation_source/05_literature_review.md`

---

### GEMINI SLIDE PROMPT
```text
Create a clean 16:9 widescreen academic slide titled "Literature Review & Architectural Trade-Off Analysis".
Header category: "THEORETICAL FOUNDATIONS & BENCHMARKING".
Background: Deep Slate Navy (#0F172A).
Main Content Table:
Columns: "Paper & Year", "Core Research Finding", "Application in This Project"
Row 1: Brent & Kung (1982) | Prefix tree layout | Adopted 2-bit prefix grouping (G21, T21) to restrict stack <= 2
Row 2: Nagendra et al. (1994, 1996) | Critical-path selective sizing | Parallel copies on critical carry gates (improvement: [TO BE MEASURED])
Row 3: Zimmermann & Fichtner (1997) | Static CMOS vs PTL robustness | Selected Static CMOS (NOR2+AOI21) for full-swing XOR
Row 4: Li & Huang (2004) | Reconfigurable CLA carry gating | Carry-gating cell Cin1 = C4 . ~mode (delay penalty: [TO BE MEASURED])
Row 5: Allwin & Chen (2021) | Isolating unused carry paths | SIMD Mode 1 clamps Cin1 = 0 (power savings: [TO BE MEASURED])
```
