# Slide 08: Part I: Complete Registered CLA Chip Floorplan

- **SLIDE NUMBER**: 08
- **SLIDE TITLE**: Part I: Complete Registered CLA Chip Floorplan
- **PURPOSE**: Present the macro-level physical layout, 4-row floorplan, and power/clock distribution for the complete registered 4-bit CLA adder (`cla4_reg.mag`).
- **KEY MESSAGE**: The complete 632-transistor registered CLA (active D-17 netlist) is organized into a 4-row floorplan with continuous power rails; macro dimensions, clock skew, DRC, and LVS metrics are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Floorplan Organization (4 Standard-Cell Rows)**:
  - **Dimensions & Area**: **[TO BE MEASURED]**
  - **Transistors**: 632 Transistors (active D-17 netlist: 14 DFFs $\times$ 30T + 212T CLA4 core).
  - **Row 1 (Bottom)**: 9 Input DFFs ($A_0..A_3, B_0..B_3, C_0$).
  - **Row 2**: Bitwise Transmit/Generate (PG) blocks generating $g_i$ and $t_i$.
  - **Row 3**: Lookahead Carry Generation Matrix (`carry4.mag`).
  - **Row 4 (Top)**: Sum Generation (`sum.mag`) and 5 Output DFFs ($S_0..S_3, C_4$).
- **Interconnect & Power Distribution**:
  - **Power Rails**: Horizontal Metal 1 rails abutting between rows, reinforced with vertical Metal 2 straps.
  - **Routing Strategy**: Metal 1 for intra-cell connections, Metal 2 for horizontal inter-cell signal buses, and Metal 3 for vertical routing between rows.
  - **Clock Distribution & DRC/LVS**: Clock skew, DRC, and LVS status: **[TO BE MEASURED]**.

---

### SOURCE FILES & FIGURES
- Layout File: `03_magic/cells/cla4_reg.mag`
- Floorplan Diagrams: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`
- Audit Log: `03_magic/results/VERIFICATION_STATUS.md`

---

### SPEAKER NOTES
"Slide 8 displays the physical floorplan and layout architecture of our 4-bit registered CLA adder in MAGIC. The macro integrates 14 D flip-flops and the 4-bit CLA core across four standard cell rows. Arranging the design into four rows rather than one long row reduces interconnect wire length. Signals flow upwards from input registers in row 1, through the PG and carry generator in rows 2 and 3, to the sum logic and output registers in row 4."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *Why did you place the input DFFs at the bottom and output DFFs at the top?*
- **A**: This establishes a unidirectional vertical data flow from bottom to top, preventing signals from doubling back over each other and keeping routing channels organized.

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
    * Macro Area: [TO BE MEASURED]
    * Transistor Count: 632 Transistors (active D-17 netlist)
    * Physical Density: [TO BE MEASURED]
  - Row Distribution Breakdown:
    * Row 4 (Top): 5 Output DFFs + Sum Generation (S[3:0], C4)
    * Row 3: Carry Look-Ahead Matrix (carry4.mag)
    * Row 2: Bit Transmit/Generate Blocks (pg.mag)
    * Row 1 (Bottom): 9 Input DFFs (A[3:0], B[3:0], Cin)
  - Features Banner:
    "Metal 1 abutting rails + vertical M2 power straps | Clock skew: [TO BE MEASURED] | DRC: [TO BE MEASURED]"
- Right Column (56% width): Dual Floorplan & Layout Visual Showcase.
  - Top Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Bottom Card (48% height): [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Complete physical floorplan and MAGIC layout of the registered CLA adder."
```
