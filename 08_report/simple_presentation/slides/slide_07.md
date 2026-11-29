# Slide 07: Part I: Standard-Cell Layouts, DRC & LVS

- **SLIDE NUMBER**: 07
- **SLIDE TITLE**: Part I: Standard-Cell Layouts, DRC & LVS
- **PURPOSE**: Present the physical layout of the standard cells in MAGIC, uniform cell pitch, DRC/LVS verification plan, and parasitic extraction flow.
- **KEY MESSAGE**: All 10 leaf standard cells adhere to a uniform $79\lambda$ height pitch with abutting rails (`tech scmos`); live MAGIC DRC, re-extraction, and NetGen LVS results are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Physical Design Rules & Pitch**:
  - Technology: MOSIS SCMOS DEEP (`SCN6M_DEEP.09.tech27`), $\lambda = 0.09\,\mu\text{m}$.
  - Uniform Cell Height: $79\lambda$ ($7.11\,\mu\text{m}$) across standard cells.
  - Abutting Power Rails: Metal 1 rails for $V_{DD}$ (top) and $GND$ (bottom), with integrated n-well and p-substrate tap plugs.
- **Cell Verification Summary Table**:
  - `inv_10_20`: 2T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
  - `nand2`: 4T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
  - `nor2`: 4T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
  - `aoi21` / `oai21`: 6T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
  - `maj`: 10T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
  - `dff`: 30T, Area/DRC/LVS/PEX: **[TO BE MEASURED]**
- **Verification Commands**:
  ```tcl
  tech load ../../01_tech/SCN6M_DEEP.09.tech27
  load <cell_name>
  drc check; drc count total
  ```
- **LVS & PEX Status**: **[TO BE MEASURED]** (batch scripts prepared in `03_magic/scripts/`).

---

### SOURCE FILES & FIGURES
- Layout Files: `03_magic/cells/*.mag` (20 cells)
- Verification Scripts: `03_magic/scripts/run_drc_all.tcl`, `03_magic/scripts/run_extract_all.tcl`
- Layout Images: `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### SPEAKER NOTES
"Slide 7 covers the physical standard-cell layouts in MAGIC. Every leaf cell uses SCMOS deep submicron rules with a uniform standard cell height of 79 lambda, or 7.11 microns, so VDD and ground rails abut when cells are placed side by side. We inspect transistor dimensions against SPICE netlists and run MAGIC DRC, parasitic extraction, and NetGen LVS across the cell library."

---

### LIKELY FOLLOW-UP QUESTIONS & ANSWERS
- **Q**: *How did you ensure latchup prevention in the layout?*
- **A**: Standard cells incorporate n-well taps connected to $V_{DD}$ and p-substrate taps connected to $GND$ within the cell pitch to maintain proper well/substrate biasing.

---

### GEMINI SLIDE PROMPT
```text
Create a clean, visual 16:9 widescreen presentation slide.
Title: "Part I: Standard-Cell Layouts, DRC & LVS"
Header Category: "PART I: PHYSICAL DESIGN & VERIFICATION"
Background: Dark Navy Blue (#0F172A).
Layout:
- Left Column (46% width): Physical Metrics & Verification Table.
  - Header: "Uniform Pitch & Verification Audit"
  - Summary Card: "SCMOS Deep Rules | lambda = 0.09 um | Uniform Cell Pitch = 79 lambda (7.11 um)"
  - Data Table:
    Columns: "Cell", "Transistors", "DRC", "LVS"
    Row 1: inv_10_20 | 2T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 2: nand2     | 4T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 3: nor2      | 4T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 4: aoi21     | 6T  | [TO BE MEASURED] | [TO BE MEASURED]
    Row 5: maj       | 10T | [TO BE MEASURED] | [TO BE MEASURED]
    Row 6: dff       | 30T | [TO BE MEASURED] | [TO BE MEASURED]
  - Verification Banner:
    "Audit Result: DRC and NetGen LVS across all 20 cells: [TO BE MEASURED]"
- Right Column (52% width): Standard-Cell Layout Showcase.
  - Triple Image Grid:
    * Card 1: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
    * Card 2: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
    * Card 3: [PLACEHOLDER: Original figure to be captured by Chirayu D P]
  - Caption: "Figure: Standard-cell physical layouts in MAGIC with uniform 79 lambda pitch and abutting power rails."
```
