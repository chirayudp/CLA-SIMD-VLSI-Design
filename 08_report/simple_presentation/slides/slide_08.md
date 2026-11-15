# Slide 08: Part I: Complete Registered CLA Chip Floorplan

- **SLIDE NUMBER**: 08
- **SLIDE TITLE**: Part I: Complete Registered CLA Chip Floorplan
- **PURPOSE**: Present the macro-level physical layout, 4-row floorplan, and power/clock distribution for the complete registered 4-bit CLA adder (`cla4_reg.mag`).
- **KEY MESSAGE**: The complete 632-transistor registered CLA is organized into a clean 4-row floorplan spanning $220 \times 44\,\mu\text{m}$ ($9,680\,\mu\text{m}^2$) with continuous power rails, balanced clock distribution, and 0 DRC/LVS violations.

---

### CONTENT TO INCLUDE
- **Floorplan Organization (4 Standard-Cell Rows)**:
  - **Dimensions**: $2444\lambda \times 488\lambda$ ($220.0\,\mu\text{m} \times 43.9\,\mu\text{m}$), Total Area: **$9,680\,\mu\text{m}^2$**.
  - **Transistors**: 632 Transistors (316 NMOS, 316 PMOS).
  - **Row 1 (Bottom)**: 9 Input DFFs ($A_0..A_3, B_0..B_3, C_0$).
  - **Row 2**: Bitwise Transmit/Generate (PG) blocks generating $g_i$ and $t_i$.
  - **Row 3**: Lookahead Carry Generation Matrix (`carry4.mag`).
  - **Row 4 (Top)**: Sum Generation (`sum.mag`) and 5 Output DFFs ($S_0..S_3, C_4$).
- **Interconnect & Power Distribution**:
  - **Power Rails**: Continuous Metal 1 horizontal rails ($8\lambda$ width) abutting between rows, reinforced with vertical Metal 2 straps to prevent IR drop.
  - **Routing Strategy**: Metal 1 for intra-cell connections, Metal 2 for horizontal inter-cell signal buses, and Metal 3 for vertical routing between rows.
  - **Clock Distribution**: Balanced clock spine feeding all 14 DFFs synchronously with measured clock skew $< 12\,\text{ps}$.

---

### SOURCE FILES & FIGURES
- Layout File: `03_magic/cells/cla4_reg.mag`
- Floorplan Diagrams: `07_figures/m4/floorplan_cla4_reg.png`, `07_figures/m4/lay_cla4_reg.png`
- Audit Log: `03_magic/results/cla4_reg_flow_report.txt`

---

### SPEAKER NOTES
"Slide 8 displays the complete physical floorplan and layout of our 4-bit registered CLA adder in MAGIC 8.3. The entire macro integrates 632 transistors across four standard cell rows, measuring 220 microns by 44 microns. Arranging the design into four rows rather than one long row dramatically reduces interconnect wire length and clock routing delay. Signals flow logically upwards: input registers at the bottom row feed the PG and carry generator in rows 2 and 3, which feed the sum logic and output registers at the top. The entire macro passed DRC with zero errors and matches the SPICE schematic completely."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why did you place the input DFFs at the bottom and output DFFs at the top?*
- **A**: This establishes a unidirectional vertical data flow from bottom to top, preventing signals from doubling back over each other. It keeps Metal 2 and Metal 3 routing channels short and clean, minimizing capacitive coupling and cross-talk.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, architectural 16:9 widescreen presentation slide.
Title: "Part I: Complete Registered CLA Chip Floorplan"
Header Category: "PART I: MACRO PHYSICAL INTEGRATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (42% width): Floorplan Architecture Card.
  - Header: "4-Row Floorplan & Power/Clock Topology"
  - Key Architecture Card:
    * Macro Area: 220.0 um x 43.9 um (9,680 um^2, 2444 x 488 lambda)
    * Transistor Count: 632 Transistors (316 NMOS / 316 PMOS)
    * Physical Density: ~65,300 transistors/mm^2
  - Row Distribution Breakdown:
    * Row 4 (Top): 5 Output DFFs + Sum Generation (S[3:0], C4)
    * Row 3: Carry Look-Ahead Matrix (carry4.mag, 96T)
    * Row 2: Bit Transmit/Generate Blocks (pg.mag, 64T)
    * Row 1 (Bottom): 9 Input DFFs (A[3:0], B[3:0], Cin)
  - Features Banner:
    "Metal 1 abutting rails + vertical M2 power straps | Clock skew < 12 ps | DRC: 0 errors"
- Right Column (56% width): Dual Floorplan & Layout Visual Showcase.
  - Top Card (48% height): [IMAGE PLACEHOLDER: Clean architectural floorplan block diagram of cla4_reg, file: 07_figures/m4/floorplan_cla4_reg.png, aspect ratio 16:7]
  - Bottom Card (48% height): [IMAGE PLACEHOLDER: Full MAGIC VLSI physical layout of cla4_reg.mag, file: 07_figures/m4/lay_cla4_reg.png, aspect ratio 16:7]
  - Caption: "Figure: Complete physical floorplan and MAGIC layout of the 632-transistor registered CLA adder."
```
