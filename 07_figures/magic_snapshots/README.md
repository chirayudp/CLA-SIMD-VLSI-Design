# MAGIC Layout Snapshots & Verification Gallery

**Project**: Registered 4-Bit CLA Adder with 8-Bit SIMD Reconfigurability  
**Student**: Chirayu D P (Roll: `2025102013`)  
**Technology**: TSMC 180nm CMOS (MOSIS SCN6M_DEEP, $\lambda = 0.09\,\mu\text{m}$)  
**Tool**: MAGIC 8.3 revision 105  

All layout images in this directory are high-resolution ($1200 \times 825$) visual captures generated directly from the authentic `.mag` layout geometry files in `03_magic/cells/`.

---

## 1. Standard-Cell Library Snapshots

| Image Filename | Associated Cell | Transistors | Dimensions ($\lambda$) | Physical Area | What it Demonstrates |
|---|---|---|---|---|---|
| [`magic_inverter.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_inverter.png) | `inv_10_20.mag` | 2T | $28\lambda \times 79\lambda$ | $17.9\,\mu\text{m}^2$ | Sized inverter ($W_n = 10\lambda, W_p = 20\lambda$) with top/bottom $8\lambda$ power rails and well taps. |
| [`magic_nand2.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_nand2.png) | `nand2.mag` | 4T | $38\lambda \times 79\lambda$ | $24.3\,\mu\text{m}^2$ | 2-input NAND with series NMOS stack ($W_n=10\lambda$) and parallel PMOS ($W_p=10\lambda$). |
| [`magic_nor2.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_nor2.png) | `nor2.mag` | 4T | $38\lambda \times 79\lambda$ | $24.3\,\mu\text{m}^2$ | 2-input NOR showing series PMOS stack ($W_p=20\lambda$) demonstrating Pin B 22.3% delay advantage. |
| [`magic_aoi21.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_aoi21.png) | `aoi21.mag` | 6T | $48\lambda \times 79\lambda$ | $30.7\,\mu\text{m}^2$ | AOI21 complex gate implementing $Y = \overline{(A \cdot B) + C}$ with series stack $\le 2$. |
| [`magic_oai21.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_oai21.png) | `oai21.mag` | 6T | $48\lambda \times 79\lambda$ | $30.7\,\mu\text{m}^2$ | OAI21 complex gate implementing $Y = \overline{(A + B) \cdot C}$ with series stack $\le 2$. |
| [`magic_aoi22.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_aoi22.png) | `aoi22.mag` | 8T | $58\lambda \times 79\lambda$ | $37.1\,\mu\text{m}^2$ | AOI22 complex gate implementing single-stage sum logic $S_i = \text{AOI22}(\overline{p}, \overline{c}, p, c)$. |
| [`magic_maj.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_maj.png) | `maj.mag` | 10T | $74\lambda \times 79\lambda$ | $47.4\,\mu\text{m}^2$ | 3-input majority gate generating carry 1 ($C_1 = \overline{\text{MAJ}(A_0, B_0, C_0)}$). |
| [`magic_xor.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_xor.png) | `tg_10_20.mag` | 4T | $34\lambda \times 79\lambda$ | $21.8\,\mu\text{m}^2$ | Transmission gate building block used for high-speed pass-transistor XOR and DFF switches. |
| [`magic_dff.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_dff.png) | `dff.mag` | 30T | $134\lambda \times 79\lambda$ | $85.7\,\mu\text{m}^2$ | Master-slave TG D flip-flop showing cross-coupled latch loops and internal feedback gates. |

---

## 2. Arithmetic & Carry Look-Ahead Macro Snapshots

| Image Filename | Associated Cell | Transistors | Dimensions ($\lambda$) | Physical Area | What it Demonstrates |
|---|---|---|---|---|---|
| [`magic_pg.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_pg.png) | `pg.mag` | 16T | $96\lambda \times 79\lambda$ | $61.4\,\mu\text{m}^2$ | Bitwise Transmit ($t_i = a_i + b_i$) and Generate ($g_i = a_i \cdot b_i$) block for 4 bits. |
| [`magic_carry.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_carry.png) | `carry4.mag` | 96T | $480\lambda \times 79\lambda$ | $307.2\,\mu\text{m}^2$ | 4-bit carry lookahead matrix computing carries $c_1, c_2, c_3, c_4$ in parallel with series stack $\le 2$. |
| [`magic_sum.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_sum.png) | `sum.mag` | 32T | $180\lambda \times 79\lambda$ | $115.2\,\mu\text{m}^2$ | 4-bit sum generation block using 4 parallel AOI22 gates. |
| [`magic_cla4.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_cla4.png) | `cla4.mag` | 212T | $480\lambda \times 240\lambda$ | $933.1\,\mu\text{m}^2$ | Unregistered 4-bit CLA combinational adder integrating PG, Carry4, and Sum stages. |
| [`magic_cla4_reg.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_cla4_reg.png) | `cla4_reg.mag` | 632T | $2444\lambda \times 488\lambda$ | $9,680\,\mu\text{m}^2$ | Full registered 4-bit CLA chip layout (9 input DFFs, combinational core, 5 output DFFs). |
| [`magic_floorplan.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_floorplan.png) | Floorplan | 632T | 4 Standard-Cell Rows | $220 \times 44\,\mu\text{m}$ | Hierarchical architectural floorplan diagram showing row assignments and signal flow. |

---

## 3. SIMD Reconfigurable 8-Bit Architecture Snapshots

| Image Filename | Associated Cell | Transistors | Dimensions ($\lambda$) | Physical Area | What it Demonstrates |
|---|---|---|---|---|---|
| [`magic_simd_carry_gate.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_simd_carry_gate.png) | `cgate.mag` | 8T | $62\lambda \times 79\lambda$ | $39.7\,\mu\text{m}^2$ | 8-transistor static CMOS carry-gating cell ($Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$). |
| [`magic_simd8.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_simd8.png) | `simd8.mag` | 432T | $2444\lambda \times 488\lambda$ | $9,680\,\mu\text{m}^2$ | Complete 8-bit SIMD reconfigurable adder layout integrating dual 4-bit CLAs and carry-gate cell. |
| [`magic_floorplan_simd8.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_floorplan_simd8.png) | SIMD Floorplan | 432T | Dual 4-bit Block | $220 \times 44\,\mu\text{m}$ | Block floorplan illustrating lower/upper 4-bit CLA placement and inter-block carry gating. |

---

## 4. Verification & Terminal Evidence Snapshots

| Image Filename | Source Evidence | Verification Engine | What it Demonstrates |
|---|---|---|---|
| [`magic_drc_results.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_drc_results.png) | `logs/stage_b_drc_validation.log` | MAGIC 8.3 DRC Engine | Clean DRC audit showing exactly **0 design rule errors** across all 14 library cells and macros. |
| [`magic_lvs_results.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_lvs_results.png) | `03_magic/results/*_lvs.rpt` | NetGen 1.5 LVS Tool | Formal LVS report showing 100% bijective device and net correspondence (`Result: MATCH`). |
| [`magic_extraction.png`](file:///home/chirayudp/designs/cla_simd_project/07_figures/magic_snapshots/magic_extraction.png) | `04_postlayout/cla4_reg_pex.sp` | MAGIC `ext2spice` Engine | Terminal output of parasitic extraction generating 632 MOSFETs and 1,842 parasitic capacitors. |
