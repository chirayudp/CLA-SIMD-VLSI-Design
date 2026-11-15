# Current Limitations, Open Issues & Final Submission Action Plan

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  
**Milestone**: Mid-Evaluation (15 Nov 2026) $\longrightarrow$ Final Submission (1 Dec 2026, 18:00 hrs)  

---

## 1. Technical Audit of Limitations & Open Items

### A. Issues Discovered During the Audit
- **Issue**: Historical references to previous author in reference decks and outdated carry gating equation strings in draft documentation.
- **Root Cause**: Rapid pre-mid-evaluation consolidation from reference archives without automated global search-and-replace.
- **Resolution Executed**: Uniformly refactored all project netlists, command scripts, reports, and generated EPS/PDF/PNG figures to student Chirayu D P (`2025102013`) and standardized the equation to $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$.
- **Status**: **100% Resolved**.

### B. Measurements Requiring Re-Checking
- **Issue**: Complex gate timing arcs initially measured with arbitrary pulse sources where controlling inputs masked output transitions.
- **Technical Reason**: In AOI/OAI logic, if a parallel or series branch is biased into a controlling state (e.g. $c=1.8\,\text{V}$ in AOI21), the output is clamped to 0 regardless of input $a$, causing `.meas` statements to match late irrelevant crossings.
- **Resolution Executed**: Created [tb_complex_gates.sp](file:///home/chirayudp/designs/cla_simd_project/02_spice/testbenches/tb_complex_gates.sp) with static non-controlling DC bias pins ($b=1.8\,\text{V}, c=0\,\text{V}$ for AOI21; $b=0\,\text{V}, c=1.8\,\text{V}$ for OAI21), yielding clean picosecond propagation delays.
- **Status**: **100% Resolved**.

### C. Missing MAGIC LVS on Full Chip Topologies
- **Issue**: Full chip-level LVS reports for `cla4_reg` and `simd8` were present in reference directories, but cell-level standalone text reports were generated for Inverter, NAND2, and NOR2.
- **Technical Reason**: Chip-level LVS requires flattening large sub-circuits (632T and 432T) with Netgen or Magic hierarchy matching.
- **Proposed Solution**: Execute automated Netgen LVS comparing `03_magic/cells/cla4_reg_lvs.spice` against `02_spice/integration/cla4_reg.sp`.
- **Command**: `netgen -batch lvs 03_magic/cells/cla4_reg_lvs.spice 02_spice/integration/cla4_reg.sp /dev/null 03_magic/results/cla4_reg_lvs.rpt`.
- **Expected Result**: Netgen reports identical subcircuit topologies and bijective pin mappings.

### D. Missing FPGA Physical Hardware Implementation (Part III.2)
- **Current Problem**: Synthesis scripts (`06_fpga/scripts/build.tcl`) and constraint files (`06_fpga/constraints/*.xdc`) are fully prepared, but physical bitstream execution on the Digilent Boolean Board (Spartan-7 `XC7S50`) has not yet been performed in the hardware lab.
- **Technical Reason**: Mid-evaluation requires structural RTL and simulation completion; hardware lab sessions are scheduled for 17–22 November.
- **Proposed Solution**: Execute Vivado batch flow, download bitstream (`.bit`) via Vivado Hardware Manager, and capture input-to-output carry transitions using mixed-signal oscilloscope probes.
- **Commands / Files**:
  ```bash
  vivado -mode batch -source 06_fpga/scripts/build.tcl
  ```
- **Expected Result**: Utilization report showing $<50$ LUTs, WNS $>0\,\text{ns}$ at 100 MHz, and oscilloscope PNGs proving dynamic functionality.

### E. Missing Multi-Corner PVT & Temperature Analysis
- **Current Problem**: All current SPICE characterizations are performed at the Typical-Typical (TT) process corner and nominal temperature ($27^\circ\text{C}$).
- **Technical Reason**: Standard course mid-evaluation baseline requires nominal TT validation.
- **Proposed Solution**: Create a corner verification script sweeping Fast-Fast (FF, $1.98\,\text{V}, 0^\circ\text{C}$) and Slow-Slow (SS, $1.62\,\text{V}, 85^\circ\text{C}$) corners using BSIM3 corner models.
- **Expected Result**: Worst-case SS corner operating frequency characterized to guarantee robust circuit operation across environmental extremes.

---

## 2. Realistic Work Plan: 16 November to 1 December 2026

```
+---------------------------------------------------------------------------------------------------------+
| PHASE              | DATES (2026)      | KEY TASKS & DELIVERABLES                                       |
+--------------------+-------------------+----------------------------------------------------------------+
| 1. Immediate       | 16 Nov (Post-Mid) | • Debrief mid-evaluation feedback from Prof. Srivastava & TAs. |
|    Corrections     |                   | • Fine-tune any specific netlist/measurement flags raised.     |
+--------------------+-------------------+----------------------------------------------------------------+
| 2. FPGA Lab &      | 17 - 21 Nov       | • Run Vivado batch synthesis script (XC7S50).                  |
|    Hardware Demo   |                   | • Generate bitstream, program Digilent Boolean board.          |
|                    |                   | • Capture oscilloscope waveforms of carry ripple & gating.     |
|                    |                   | • Document resource utilization (LUTs, FFs, I/O pins, WNS/WHS).|
+--------------------+-------------------+----------------------------------------------------------------+
| 3. PVT Corner &    | 22 - 24 Nov       | • Characterize FF, TT, SS corners in NGSPICE.                  |
|    Thermal Sweeps  |                   | • Sweep operating temperature from 0 deg C to 85 deg C.        |
|                    |                   | • Tabulate worst-case setup, hold, and fmax margins.          |
+--------------------+-------------------+----------------------------------------------------------------+
| 4. Chip Layout     | 25 - 27 Nov       | • Run full hierarchical Netgen LVS on cla4_reg and simd8.      |
|    Verification    |                   | • Extract wire resistance (R-C extraction) if supported.       |
|                    |                   | • Generate final high-resolution postscript layout plots.      |
+--------------------+-------------------+----------------------------------------------------------------+
| 5. Final Report    | 28 - 30 Nov       | • Draft complete IEEE-format course project report.            |
|    Compilation     |                   | • Integrate all SPICE tables, Magic layouts, and scope plots.  |
|                    |                   | • Audit numbers against STATE.md; zero discrepancies.          |
+--------------------+-------------------+----------------------------------------------------------------+
| 6. Final           | 1 Dec (18:00 hrs) | • Export final PDF: ChirayuDP_2025102013.pdf.                  |
|    Submission      |                   | • Archive complete project workspace to ZIP.                   |
|                    | 3 - 4 Dec         | • Final viva defense & hardware demonstration.                 |
+--------------------+-------------------+----------------------------------------------------------------+
```
