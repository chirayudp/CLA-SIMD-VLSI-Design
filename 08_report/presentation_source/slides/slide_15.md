# Slide 15: Individual Cell Layouts & DRC Verification

- **SLIDE NUMBER**: 15
- **SLIDE TITLE**: Physical Standard-Cell Layouts & DRC Verification
- **PURPOSE**: Showcase the 20 MAGIC `.mag` cells and batch DRC verification flow.
- **KEY MESSAGE**: 10 leaf cells ($79\lambda$ pitch) and 10 hierarchical cells inspected statically; live `magic -dnull -noconsole` DRC results are `[TO BE MEASURED]`.

---

### CONTENT TO INCLUDE
- **Cell Inventory (`03_magic/cells/*.mag`)**:
  - 10 leaf cells at $79\lambda$ pitch: `inv_5_10`, `inv_10_20`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `tg_5_10`, `tg_10_20`.
  - 10 hierarchical cells: `cgate`, `pg`, `pg0`, `sum`, `carry4`, `dff`, `cla4`, `cla4_reg`, `cla8`, `simd8`.
  - Verified statically that `inv_10_20`, `nand2`, and `nor2` layout device dimensions match `02_spice/gates/*.sp`.
- **DRC Verification Command**:
  ```tcl
  tech load ../../01_tech/SCN6M_DEEP.09.tech27
  load <cell_name>
  drc check
  drc count total
  ```
- **Audit Result**: **[TO BE MEASURED]** (batch script prepared at `03_magic/scripts/run_drc_all.tcl`).

---

### SOURCE FILES
- `03_magic/cells/*.mag`, `03_magic/scripts/run_drc_all.tcl`, `03_magic/results/VERIFICATION_STATUS.md`

---

### EVIDENCE TO ATTACH
- `[PLACEHOLDER: Original figure to be captured by Chirayu D P]`

---

### GEMINI SLIDE PROMPT
```text
Create a 16:9 widescreen slide titled "Physical Standard-Cell Layouts & DRC Verification".
Header category: "PART I: STANDARD-CELL IMPLEMENTATION".
Background: Deep Slate Navy (#0F172A).
Top Table Card:
Columns: "Cell Name", "Transistors", "Dimensions / Area", "DRC Violations", "LVS Status"
Row 1: inv_10_20 | 2T  | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Row 2: nand2     | 4T  | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Row 3: nor2      | 4T  | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Row 4: aoi21     | 6T  | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Row 5: maj       | 10T | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Row 6: dff       | 30T | [TO BE MEASURED] | [TO BE MEASURED] | [TO BE MEASURED]
Bottom Layout Showcase:
[PLACEHOLDER: Original figure to be captured by Chirayu D P]
```
