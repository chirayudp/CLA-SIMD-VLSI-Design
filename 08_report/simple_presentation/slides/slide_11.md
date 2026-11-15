# Slide 11: Part III: Structural & Behavioral Verilog RTL

- **SLIDE NUMBER**: 11
- **SLIDE TITLE**: Part III: Structural & Behavioral Verilog RTL
- **PURPOSE**: Present the Verilog RTL implementation, demonstrating 1-to-1 structural equivalence with SPICE subcircuits and golden comparison against behavioral models.
- **KEY MESSAGE**: Structural Verilog models reproduce our SPICE transistor netlists instance-by-instance and port-by-port, verified against behavioral golden models in self-checking testbenches.

---

### CONTENT TO INCLUDE
- **Structural RTL Hierarchy (`05_verilog/rtl/`)**:
  - `gates.v`: Primitive gate modules matching SPICE cell interfaces (`inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`).
  - `pg.v`: Transmit/Generate module implementing $g_i = a_i \cdot b_i$ and $t_i = a_i + b_i$.
  - `carry4.v`: Lookahead carry generator matching `02_spice/cla/carry4.sp`.
  - `sum.v`: Sum module implementing $s_i = p_i \oplus c_i$ using AOI22 gates.
  - `dff.v`: Positive-edge triggered D flip-flop with reset.
  - `cla4_top.v` & `simd8_top.v`: Top-level registered modules matching SPICE integration netlists.
- **1-to-1 Equivalence with SPICE**:
  - Every SPICE subcircuit instance (`X_inst`) corresponds to an identical Verilog module instantiation with identical pin order.
  - No behavioral shortcuts used inside structural modules—gate primitives reflect actual transistor topology.
- **Behavioral Golden Reference Model (`05_verilog/behavioral/`)**:
  - Pure algorithmic Verilog using continuous assignment:
    ```verilog
    assign {c4, sum} = a + b + cin;
    ```
  - Modeled both monolithic 8-bit mode and dual 4-bit mode for automated cross-checking.

---

### SOURCE CODE SNIPPET
```verilog
// Structural carry-lookahead equation matching 02_spice/cla/carry4.sp
aoi21_gate u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
inv_gate   u_inv_c3 (.a(c3_bar), .y(c3));
oai21_gate u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));
```

---

### SPEAKER NOTES
"Slide 11 moves to Part III of the project: Verilog RTL modeling. Rather than writing high-level behavioral adders using plus operators, we built structural Verilog models that mirror our SPICE transistor netlists gate-for-gate. In `05_verilog/rtl/gates.v`, we implemented modules for every cell in our library, and hierarchically wired them together exactly as in our SPICE subcircuits. Simultaneously, we created high-level behavioral models in `05_verilog/behavioral/` to serve as a golden reference for automated functional cross-checking."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why did you implement both structural and behavioral Verilog models?*
- **A**: The behavioral model provides a gold standard to verify logical correctness, while the structural model mirrors the exact gate-level netlist of our physical transistor implementation, ensuring that the Verilog simulations directly reflect our SPICE hardware architecture.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, code-and-architecture 16:9 widescreen presentation slide.
Title: "Part III: Structural & Behavioral Verilog RTL"
Header Category: "PART III: DIGITAL RTL MODELING & EQUIVALENCE"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (48% width): RTL Architecture & Methodology Card.
  - Header: "Structural Equivalence with SPICE Netlists"
  - Key Bullets:
    * 1-to-1 Mapping: Structural modules in 05_verilog/rtl/ replicate SPICE subcircuits instance-for-instance.
    * Modular Hierarchy:
      - gates.v: Primitive cell models (inv, nand2, nor2, aoi21, oai21, aoi22, maj)
      - pg.v: Bitwise transmit (ti = ai | bi) and generate (gi = ai & bi)
      - carry4.v: Carry generator matching carry4.sp
      - sum.v: Single-stage AOI22 sum generator
      - simd8.v: Top-level 8-bit SIMD module with carry_gate
    * Golden Behavioral Model (05_verilog/behavioral/):
      - Pure algorithmic reference used for self-checking automated verification.
- Right Column (50% width): Side-by-Side Code Comparison Card.
  - Header: "SPICE Subcircuit vs. Structural Verilog (carry4)"
  - Top Code Container (SPICE .sp):
    "Xaoi3 G21 T21 c0 c3_bar aoi21
     Xinv3 c3_bar c3 inv
     Xoai4 G32_bar T32_bar c2_bar c4 oai21"
  - Bottom Code Container (Verilog .v):
    "aoi21_gate u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
     inv_gate   u_inv_c3 (.a(c3_bar), .y(c3));
     oai21_gate u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));"
  - Caption: "Figure: Direct 1-to-1 mapping between SPICE transistor subcircuits and structural Verilog."
```
