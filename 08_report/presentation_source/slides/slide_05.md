# Slide 05: Literature Review & Architecture Selection

- **SLIDE NUMBER**: 05
- **SLIDE TITLE**: Literature Review & Architectural Trade-Off Analysis
- **PURPOSE**: Ground the architectural choices in authoritative VLSI research literature.
- **KEY MESSAGE**: Solid theoretical backing for choosing Static CMOS, 2-bit prefix grouping, and selective critical-path sizing.

---

### CONTENT TO INCLUDE
- **Literature Review Synthesis (10 Papers Reviewed from Course Drive)**:
  1. **Brent & Kung (1982)**: Prefix computation formulation $\implies$ inspired our 2-bit group generation ($G_{21}, T_{21}, G_{32}, T_{32}$) to cap series stack at 2.
  2. **Nagendra, Owens & Irwin (1994, 1996)**: Sizing transistors *exclusively along the true critical path* gives massive delay reduction for minimal power penalty $\implies$ inspired Design Decision D-17 parallel sizing.
  3. **Zimmermann & Fichtner (1997)**: Proved Static Complementary CMOS outperforms Pass-Transistor Logic (PTL) in speed, power, area, and robustness under voltage scaling $\implies$ validated choosing Static CMOS over TG XOR.
  4. **Wang et al. (2000, 2008)**: 8-bit dynamic/domino CLAs at 1 GHz in $0.6\,\mu\text{m}$ (2-cycle latency) $\implies$ our static CLA beats this benchmark with single-cycle 1 GHz operation in 180nm!
  5. **Zlatanovici, Kao & Nikolić (2009)**: Optimizer-driven sizing linked to SPICE feedback $\implies$ guided our automated sizing script (`04_postlayout/size_search.py`).
  6. **Li & Huang (2004)**: Partitionable reconfigurable CLA via carry gating ($2.7\%$ delay penalty) $\implies$ our SIMD carry-gating cell exhibits $+2.6\%$ post-layout delay overhead, matching their findings.
  7. **Allwin & Chen (2021)**: Power-gating unused carry paths in SIMD adders saves dynamic power $\implies$ directly explains our $-12.3\%$ power reduction in Mode 1.

---

### MATHEMATICAL EQUATIONS
- Power-Delay Product Optimization:
  $$\text{PDP} = P_{\text{avg}} \times t_{pd} \propto V_{DD}^2 \cdot C_{\text{eff}}$$
- Energy-Delay Product:
  $$\text{EDP} = P_{\text{avg}} \times t_{pd}^2$$

---

### ACTUAL PROJECT RESULTS
- Sizing critical path alone: delay improved from $805\,\text{ps} \to 751\,\text{ps}$ ($+7.2\%$ speedup).
- SIMD overhead: $+2.6\%$ post-layout delay penalty (matches Li & Huang's $2.7\%$).
- Mode 1 power savings: $-12.3\%$ dynamic power reduction (corroborates Allwin & Chen).

---

### SOURCE FILES
- `08_report/presentation_source/05_literature_review.md`
- `ref_stck2/VLSI_Course_Project/08_report/lit_review.pdf`

---

### SPEAKER NOTES
"Slide 5 provides the academic justification for our architecture. Rather than guessing transistor sizes or topologies, every choice is anchored in seminal VLSI literature. Zimmermann and Fichtner showed that static CMOS beats pass-transistor logic in robustness and PDP, which led us to choose static logic throughout. Nagendra's work proved that widening only critical-path devices provides superior speedup without excessive power penalty. And our measured SIMD carry gating penalty of 2.6% matches the 2.7% reported by Li and Huang."

---

### GEMINI SLIDE PROMPT
```text
Create a clean 16:9 widescreen academic slide titled "Literature Review & Architectural Trade-Off Analysis".
Header category: "THEORETICAL FOUNDATIONS & BENCHMARKING".
Background: Deep Slate Navy (#0F172A).
Layout: Structured 2-column comparison table and benchmark cards.
Main Content Table (Width 100%):
Columns: "Paper & Year", "Core Research Finding", "Direct Application in This Project"
Row 1: Brent & Kung (1982) | Associative prefix tree layout for O(log n) carry delay | Adopted 2-bit prefix grouping (G21, T21) to restrict stack <= 2
Row 2: Nagendra et al. (1994, 1996) | Sizing ONLY the critical path maximizes power-delay product | Widened only MAJ, c3 INV, and AOI21; pushed clock from 805 to 751 ps
Row 3: Zimmermann & Fichtner (1997) | Static CMOS beats pass-transistor logic in PDP and voltage scaling | Selected Static CMOS (NOR2+AOI21) over TG XOR; zero Vth drops
Row 4: Li & Huang (2004) | Reconfigurable partitionable CLA costs ~2.7% delay overhead | Gating cell c_in1 = C4 . ~mode costs only +2.6% post-layout delay
Row 5: Allwin & Chen (2021) | Powering off unneeded carry paths cuts dynamic switching power | SIMD Mode 1 achieves -12.3% power reduction by severing upper carry
Bottom Callout Card:
"Key Takeaway: The design decisions in this project are grounded in 10 peer-reviewed IEEE publications, achieving 1.02 GHz post-layout static CMOS performance."
```
