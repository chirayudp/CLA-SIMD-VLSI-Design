# Slide 11: Part III: Structural & Behavioral Verilog RTL

- **SLIDE NUMBER**: 11
- **SLIDE TITLE**: Part III: Structural & Behavioral Verilog RTL
- **PURPOSE**: Present the Verilog RTL implementation, demonstrating 1-to-1 structural equivalence with SPICE subcircuits and golden comparison against behavioral models.
- **KEY MESSAGE**: Structural Verilog models in `05_verilog/rtl/` were verified and updated to match our SPICE transistor netlists instance-by-instance and port-by-port, alongside behavioral models in `05_verilog/behavioral/`.

---

### CONTENT TO INCLUDE
- **Structural RTL Hierarchy (`05_verilog/rtl/`)**:
  - `gates.v`: Primitive gate modules matching SPICE cell interfaces (`inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `cgate`).
  - `pg.v`: Transmit/Generate modules (`pg` and `pg0`) matching `pg.sp` and `pg0.sp`.
  - `carry4.v`: Two-level CLA carry generator matching `02_spice/cla/carry4.sp` 1-to-1.
  - `sum.v`: Sum module implementing $s_i = p_i \oplus c_i$ using single-stage `aoi22` gates matching `02_spice/cla/sum.sp`.
  - `dff.v`: Positive-edge triggered D flip-flop.
  - `cla4_top.v` & `simd8_top.v`: Top-level registered modules matching SPICE integration netlists.
- **1-to-1 Equivalence with SPICE**:
  - Every SPICE subcircuit instance corresponds to a Verilog module instantiation with matching pin order and logic decomposition.
- **Behavioral Reference Model (`05_verilog/behavioral/`)**:
  - Algorithmic Verilog model (`assign {c4, sum} = a + b + cin;` and dual-mode SIMD logic) used as a golden reference for automated checking.

---

### SOURCE CODE SNIPPET
```verilog
// Structural carry-lookahead equation matching 02_spice/cla/carry4.sp
aoi21 u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
inv   u_inv_c3 (.a(c3_bar), .y(c3));
oai21 u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));
```

---

### SPEAKER NOTES
"Slide 11 moves to Part III of the project: Verilog RTL modeling. We built structural Verilog models that mirror our SPICE transistor netlists gate-for-gate. In `05_verilog/rtl/gates.v`, we define modules for every cell in our library including `cgate`, and wire them through `pg.v`, `carry4.v`, `sum.v`, `cla4.v`, and `simd8.v` to match our SPICE subcircuits 1-to-1. In parallel, `05_verilog/behavioral/` provides the golden behavioral models requested in the assignment."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why implement both structural and behavioral Verilog models?*
- **A**: The assignment specifies behavioral Verilog, and the behavioral model also provides a golden reference, while the structural model mirrors the exact gate-level hierarchy of our SPICE implementation.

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
      - gates.v: Primitive cell models (inv, nand2, nor2, aoi21, oai21, aoi22, maj, cgate)
      - pg.v: Bitwise transmit/generate (pg and pg0)
      - carry4.v: 2-level CLA carry generator matching carry4.sp
      - sum.v: Single-stage AOI22 sum generator matching sum.sp
      - simd8.v: Top-level 8-bit SIMD module with cgate
    * Behavioral Model (05_verilog/behavioral/):
      - Algorithmic reference used for verification and assignment Part III deliverables.
- Right Column (50% width): Side-by-Side Code Comparison Card.
  - Header: "SPICE Subcircuit vs. Structural Verilog (carry4)"
  - Top Code Container (SPICE .sp):
    "Xaoi_c3 G21 T21 c0 c3_bar aoi21
     Xinv_c3 c3_bar c3 inv
     Xoai_c4 G32_bar T32_bar c2_bar c4 oai21"
  - Bottom Code Container (Verilog .v):
    "aoi21 u_aoi_c3 (.a(g21), .b(t21), .c(c0), .y(c3_bar));
     inv   u_inv_c3 (.a(c3_bar), .y(c3));
     oai21 u_oai_c4 (.a(g32_bar), .b(t32_bar), .c(c2_bar), .y(c4));"
  - Caption: "Figure: Direct 1-to-1 mapping between SPICE transistor subcircuits and structural Verilog."
```
