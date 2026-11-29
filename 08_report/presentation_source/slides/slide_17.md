# Slide 17: Complete Registered CLA Chip Floorplan

- **SLIDE NUMBER**: 17
- **SLIDE TITLE**: Complete Registered CLA Chip Floorplan
- **PURPOSE**: Present the macro-level physical floorplan, cell placement, and routing architecture of `cla4_reg.mag`.
- **KEY MESSAGE**: 4-row standard-cell floorplan integrating 14 DFFs and the 4-bit CLA core (632T active D-17 netlist); exact bounding box, clock skew, DRC, and LVS metrics are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Physical Layout Specifications**:
  - Cell Name: `cla4_reg.mag`
  - Dimensions & Silicon Area: **[TO BE MEASURED]**
  - Transistor Count: 632 Transistors (active D-17 netlist).
- **Hierarchical Floorplan Organization**:
  - **Row 1 (Bottom)**: 9 Input D Flip-Flops ($A_0..A_3, B_0..B_3, C_0$).
  - **Row 2**: Bitwise Transmit/Generate (PG) blocks.
  - **Row 3**: Lookahead Carry Generation Matrix (`carry4.mag`).
  - **Row 4 (Top)**: Sum Generation (`sum.mag`) and 5 Output D Flip-Flops ($S_0..S_3, C_4$).
- **Verification**: DRC, NetGen LVS, extracted parasitic caps, and clock skew: **[TO BE MEASURED]**.

---

### SOURCE FILES
- `03_magic/cells/cla4_reg.mag`, `03_magic/results/VERIFICATION_STATUS.md`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen presentation slide titled "Complete Registered CLA Chip Floorplan".
Header Category: "PART I: PHYSICAL INTEGRATION & MACRO LAYOUT".
Background: Deep Slate Navy (#0F172A).
Left Column: 4-Row Floorplan (Input DFFs -> PG -> Carry4 -> Sum + Output DFFs), 632T (D-17), Dimensions/Area/DRC/LVS = [TO BE MEASURED].
Right Column:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
