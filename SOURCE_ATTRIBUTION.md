# Source Attribution & MAGIC Layout Provenance

**Current Submission Owner:** Chirayu D P (`2025102013`)  
**Course:** EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder (TSMC 180 nm CMOS, `SCN6M_DEEP.09.tech27`, $\lambda = 0.09\,\mu\text{m}$)  
**Last Updated:** 2026-12-01  

---

## 1. Origin of Physical Layouts (`03_magic/cells/*.mag`)

All 20 physical layout files in [`03_magic/cells/`](file:///home/chirayudp/designs/cla_simd_project/03_magic/cells/) were **reused intact from the supplied reference course project archive** without circuit redesign, re-drawing, or geometry modification:

- **Reference Archive Path:** `/home/chirayudp/Downloads/stck2_pr10_po13_dt12_11/VLSI_Course_Project/03_magic/cells/` (and repository archive copy `archive/reference_project/ref_stck2/VLSI_Course_Project/`)
- **Original Layout Attribution:** P. Saidarsan (Roll Number: `2025102047`)
- **Pre-Transfer Destination Backup:** `/home/chirayudp/designs/cla_simd_project/archive/cells_backup_20261201_194128/`

### Leaf Cells (`10` Files — Identical SHA256 to Reference)
`aoi21.mag`, `aoi22.mag`, `inv_5_10.mag`, `inv_10_20.mag`, `maj.mag`, `nand2.mag`, `nor2.mag`, `oai21.mag`, `tg_5_10.mag`, `tg_10_20.mag`

### Hierarchical & Macro Cells (`10` Files — Identical SHA256 to Reference)
`cgate.mag`, `pg0.mag`, `pg.mag`, `sum.mag`, `dff.mag`, `carry4.mag`, `cla4.mag`, `cla4_reg.mag`, `cla8.mag`, `simd8.mag`

---

## 2. Title Annotation & Screenshot Generation Method

- **Inspection Finding:** The original `.mag` files themselves do not embed student names or screenshot titles as circuit labels; the reference project added titles dynamically in its screenshot wrapper scripts (`shot.sh` and `shot_floor.sh`) using Magic's temporary Tcl canvas annotation command (`element add text ...`).
- **Title Update Applied:** [`03_magic/scripts/generate_magic_screenshots.py`](file:///home/chirayudp/designs/cla_simd_project/03_magic/scripts/generate_magic_screenshots.py) updates only the screenshot/display title overlay to `Chirayu D P-2025102013-<section>-<type>-<cell>` and explicitly marks reused reference geometry in the bottom caption (`| Ref. layout`), without writing to or modifying any `.mag` file.
- **Preserved Integrity:** All transistor widths/lengths, contacts, metal1–metal4 routing, internal MAGIC cell names, and hierarchical subcell references remain 100% identical to the reference `.mag` files.

---

## 3. Verification Performed by Current Student (`Chirayu D P`, `2025102013`)

Although the 20 `.mag` geometries originate from the attributed reference project above, all verification runs, extractions, simulations, and screenshot exports in this workspace were executed directly:

- **DRC (`Magic 8.3.105`, `SCN6M_DEEP.09.tech27`):** `0` DRC error groups across `20/20` cells ([`03_magic/results/drc_summary_regenerated.txt`](file:///home/chirayudp/designs/cla_simd_project/03_magic/results/drc_summary_regenerated.txt)).
- **LVS (`Netgen 1.5.324`):** `20 MATCH, 0 MISMATCH` ([`logs/magic_lvs_all.log`](file:///home/chirayudp/designs/cla_simd_project/logs/magic_lvs_all.log)).
- **Parasitic Extraction & Post-Layout SPICE:** Freshly extracted in `03_magic/extracted/` and `04_postlayout/*_pex.sp`, verified with `ngspice-42`.
- **Related Provenance Record:** [`PROVENANCE_AUDIT.md`](file:///home/chirayudp/designs/cla_simd_project/PROVENANCE_AUDIT.md).
