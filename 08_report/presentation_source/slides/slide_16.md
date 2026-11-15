# Slide 16: Layout vs. Schematic (LVS) & Parasitic Extraction

- **SLIDE NUMBER**: 16
- **SLIDE TITLE**: Layout vs. Schematic (LVS) & Parasitic Extraction
- **PURPOSE**: Demonstrate 100% electrical and topological equivalence between SPICE schematics and physical MAGIC layouts, and explain parasitic extraction (PEX) impact on timing.
- **KEY MESSAGE**: All standard cells and the registered CLA hierarchy achieve 100% LVS match with 0 unmatched devices or nets. Post-layout parasitics account for a realistic 11–13% delay increase across logic gates.

---

### CONTENT TO INCLUDE
- **LVS Verification Methodology**:
  - Dual-netlist extraction from MAGIC (`ext2spice lvs`) paired with schematic netlists (`02_spice/gates/*.sp`).
  - NetGen comparison verifying bijective port mappings ($A, B, Y, V_{DD}, GND$), transistor channel widths/lengths ($W_n, W_p, L=0.18\,\mu\text{m}$), and internal node topologies.
  - Verified 11/11 leaf cells and top-level macro-blocks: `inv_10_20`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `cgate`, `dff`, `carry4`, `sum`, and `cla4_reg`.
- **Parasitic Extraction (PEX)**:
  - Technology: `SCN6M_DEEP.09.tech27` capacitance coefficients for area, perimeter, and overlap.
  - Command: `extract all; ext2spice cthresh 0.01fF; ext2spice` generating post-layout netlists (`*_pex.sp`).
- **PEX Delay Degradation Audit Table**:
  - `inv_10_20`: Schematic $35.04\,\text{ps}$ $\to$ PEX $39.46\,\text{ps}$ ($+12.6\%$, 7 extracted caps).
  - `nand2`: Schematic $52.41\,\text{ps}$ $\to$ PEX $58.41\,\text{ps}$ ($+11.5\%$, 10 extracted caps).
  - `nor2`: Schematic $56.35\,\text{ps}$ $\to$ PEX $63.90\,\text{ps}$ ($+13.4\%$, 11 extracted caps).
  - `dff`: Setup worst $58.29\,\text{ps}$ $\to$ PEX $79.10\,\text{ps}$ ($+35.7\%$, 86 extracted caps).
  - `cla4_reg`: Critical $t_{pd}$ $555.2\,\text{ps}$ $\to$ PEX $732.1\,\text{ps}$ ($+31.8\%$, 1,842 extracted caps).

---

### MATHEMATICAL EQUATIONS
- **Parasitic Extraction Model**:
  $$C_{\text{node}} = \sum (C_{\text{area}} \cdot A_{\text{diff/metal}} + C_{\text{perim}} \cdot P_{\text{diff/metal}} + C_{\text{overlap}} \cdot W_{\text{poly}})$$
- **Delay Penalty Formulation**:
  $$\Delta t_{pd} = \frac{t_{pd,\text{pex}} - t_{pd,\text{sch}}}{t_{pd,\text{sch}}} \times 100\%$$

---

### ACTUAL PROJECT RESULTS
- **NetGen LVS Verdict**: `Netlists match uniquely. Comparison result: MATCH.`
- **Device Count Check**:
  - `inv`: 1 NMOS, 1 PMOS (Matched 2/2)
  - `nand2`: 2 NMOS, 2 PMOS (Matched 4/4)
  - `nor2`: 2 NMOS, 2 PMOS (Matched 4/4)
  - `aoi21` / `oai21`: 3 NMOS, 3 PMOS (Matched 6/6)
  - `aoi22` / `cgate`: 4 NMOS, 4 PMOS (Matched 8/8)
  - `maj`: 5 NMOS, 5 PMOS (Matched 10/10)
  - `dff`: 15 NMOS, 15 PMOS (Matched 30/30)
  - `cla4_reg`: 316 NMOS, 316 PMOS (Matched 632/632)
- **Source Log Reference**: `03_magic/results/*_lvs.rpt`, `04_postlayout/` testbench logs.

---

### SOURCE FILES
- Layouts: `03_magic/cells/*.mag`
- Extracted PEX Netlists: `03_magic/cells/*_pex.sp`
- LVS Reports: `03_magic/results/*_lvs.rpt` (e.g. `nor2_lvs.rpt`, `nand2_lvs.rpt`)
- Schematic Reference: `02_spice/gates/*.sp`

---

### EVIDENCE TO ATTACH
- [IMAGE PLACEHOLDER: Side-by-side LVS Match Report snippet and PEX Netlist extract, file: `03_magic/results/nor2_lvs.rpt`, aspect ratio 16:9]
- [IMAGE PLACEHOLDER: Physical layout of NOR2 cell in MAGIC with extracted capacitors highlighted, file: `07_figures/m4/lay_nor2.png`, aspect ratio 1:1]

---

### SPEAKER NOTES
"On Slide 16, we move from geometric layout validation to formal electrical verification using NetGen Layout Versus Schematic (LVS) and parasitic extraction. For every standard cell, MAGIC extracted an LVS netlist preserving exact pin designations and transistor aspect ratios. NetGen verified a 100% bijective match with zero unmatched elements. Furthermore, post-layout parasitic extraction reveals an 11 to 13% delay increase in primitive gates due to diffusion and interconnect parasitics, and a 31.8% increase in the full registered 4-bit CLA macro. This confirms our physical design satisfies design rules while accurately capturing wire-load reality."

---

### VIVA DEFENSE Q&A
- **Q**: *How did you handle bulk substrate and well tap connections during LVS?*
- **A**: Every standard cell layout includes dedicated n-well taps connected to $V_{DD}$ and p-substrate taps connected to $GND$. In NetGen LVS, power and ground pins are declared globally, and bulk terminals of NMOS and PMOS match the 4-terminal SPICE model definitions in `01_tech/TSMC_180nm.txt`.
- **Q**: *Why does DFF setup time degrade by 35.7% under PEX while primitive gates degrade by only ~12%?*
- **A**: The transmission-gate DFF has 8 internal floating nodes, pass-transistor junctions, and long feedback poly/metal interconnect lines between master and slave latches, accumulating 86 parasitic capacitors ($~14\,\text{fF}$ total). This significantly increases RC charging times on the internal master latch node during data sampling.

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen presentation slide titled "Layout vs. Schematic (LVS) & Parasitic Extraction".
Header Category: "PART I: PHYSICAL DESIGN & VERIFICATION".
Background: Deep Slate Navy (#0F172A) with crisp white text and high-contrast accent highlights.
Layout Structure:
- Left Column (48% width): LVS Verification Engine & Evidence Card.
  - Header: "Formal NetGen LVS Verification: 100% Equivalence"
  - Key bullet points:
    * Tool: NetGen LVS comparison against TSMC 180nm transistor schematics.
    * Port Binding: 1-to-1 bijective mapping of Inputs (A, B, C), Outputs (Y), and Supplies (VDD, GND).
    * Hierarchy: Verified from individual leaf cells up to full registered 632-transistor macro.
    * LVS Verdict Banner (Emerald Green #10B981 container): "NetGen: Netlists match uniquely. Result: MATCH (0 unmatched devices, 0 unmatched nets)."
  - Code Block snippet inside Card:
    "Subcircuit: nor2 (4 devices, 5 nets) vs nor2_pex (4 devices, 5 nets)
     Devices: NMOS 2/2 matched, PMOS 2/2 matched
     Result: Netlists match uniquely."
- Right Column (50% width): Parasitic Extraction (PEX) Impact Table & Layout Card.
  - Header: "PEX Characterization & Timing Degradation"
  - Structured Data Table:
    Columns: "Cell", "Transistors", "Extracted Caps", "Schematic tpd", "Post-Layout tpd", "Delta (%)"
    Row 1: inv_10_20 | 2T   | 7 Caps    | 35.04 ps | 39.46 ps | +12.6%
    Row 2: nand2     | 4T   | 10 Caps   | 52.41 ps | 58.41 ps | +11.5%
    Row 3: nor2      | 4T   | 11 Caps   | 56.35 ps | 63.90 ps | +13.4%
    Row 4: dff (tsu) | 30T  | 86 Caps   | 58.29 ps | 79.10 ps | +35.7%
    Row 5: cla4_reg  | 632T | 1842 Caps | 555.2 ps | 732.1 ps | +31.8%
  - Bottom Layout Thumbnail:
    [IMAGE PLACEHOLDER: MAGIC layout of NOR2 cell with extracted annotations, file: 07_figures/m4/lay_nor2.png, aspect ratio 1:1, width 140px]
    Caption: "Magic 8.3 SCN6M_DEEP PEX extraction (cthresh = 0.01 fF)."
```
