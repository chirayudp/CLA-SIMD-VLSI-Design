# Error & Resolution Register

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

This register documents all technical errors, simulation failures, tool warnings, and syntax incompatibilities encountered during the project, along with their root causes, concrete resolutions, and current validation status.

---

## 1. Documented Error Tracking Table

| Error Description | Where it Occurred | Root Cause | How it was Resolved | Current Status |
|---|---|---|---|---|
| **Tcl Syntax Interpreter Hang (`[1]` command execution)** | `03_magic/` batch flow scripts | Square brackets in `puts "\n[1] Check DRC"` were interpreted by Tcl as command substitution, causing Magic to drop into an interactive `%` prompt. | Replaced square brackets with parentheses `(1)` and escaped string literals in Tcl scripts. | **RESOLVED & CLEAN** |
| **Missing Subcircuit in Complex Gate Testbench (`unknown subckt: xload1 ... inv`)** | `02_spice/testbenches/tb_complex_gates.sp` | Testbench instantiated FO1 inverter load (`inv`) without explicitly including `02_spice/gates/inv.sp`. | Added `.include 02_spice/gates/inv.sp` to testbench header. | **RESOLVED & VERIFIED** |
| **Invalid Subcircuit Power Vector (`no such vector as p(Xdut)`)** | `02_spice/testbenches/tb_xor_comp.sp` | NGSPICE does not compute internal subcircuit power directly via `p(X...)` syntax; requires branch current or supply rail monitoring. | Reformulated power measurement via supply current: `let p_s = -v(vdd)*i(Vdd); meas tran pavg avg p_s`. | **RESOLVED & VERIFIED** |
| **Incorrect Delay Trigger Target Matching (`targ matched earlier crossing`)** | `02_spice/testbenches/tb_complex_gates.sp` & `tb_xor_comp.sp` | Using `rise=1` or `fall=1` on inverting outputs matched initial power-up transitions before the active switching edge. | Added exact `td` (time delay) windows to `.meas tran` statements so crossings are counted only after the active input transition. | **RESOLVED & VERIFIED** |
| **Input Inversion Clamping in Complex Gate Sensitivity** | `02_spice/testbenches/tb_complex_gates.sp` | In AOI21 ($y = \overline{a\cdot b + c}$), input $c$ was initially pulsed to $1.8\,\text{V}$, clamping output $y$ to 0 regardless of input $a$. | Established static non-controlling DC bias ($b=1.8\,\text{V}, c=0\,\text{V}$) to sensitize the path $a \to y$, exposing true propagation delay ($83.7\,\text{ps}$). | **RESOLVED & VERIFIED** |
| **Python Package Installation PEP 668 Failure (`externally-managed-environment`)** | Terminal execution of `pip install python-pptx` | Debian/Ubuntu PEP 668 restricts global pip package installation into system Python without a virtual environment. | Resolved by installing via `pip install --user --break-system-packages python-pptx`. | **RESOLVED & VERIFIED** |
| **Timeout on Broad Shell Commands (`WaitMsBeforeAsync` limit)** | Command runner backgrounding | Running broad recursive file searches (`find ~`) or long multi-vector simulations synchronously exceeded tool wait timeouts. | Replaced with targeted path searches and leveraged background task monitoring. | **RESOLVED & VERIFIED** |
| **Redundant Workspace Directories & Conflicting Files** | Root directory consolidation (`02_spice/` vs `spice/`, `03_magic/` vs `magic/`) | Duplicate trees existed from earlier milestones, causing potential file inclusion conflicts. | Performed pre-cleanup tarball backup (`cla_simd_project_backup_precleanup.tar.gz`), audited SHA256 hashes, and consolidated into single canonical folders. | **RESOLVED & CLEAN** |
| **Author Attribution Discrepancies** | Reference project headers and plot titles | Sourced reference decks contained previous student names (`Saidarsan`, `2025102047`) in headers and `set curplottitle` strings. | Executed automated workspace-wide refactoring to establish uniform attribution to Chirayu D P (`2025102013`). | **RESOLVED & CLEAN** |
| **SIMD Carry Gating Equation Nomenclature Discrepancy** | `08_report/` and `README.md` | In informal drafts, carry equation was written as $C_{in1} = C_{out0} \cdot \overline{\text{MODE}}$, whereas assignment handout specifies $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$. | Updated all markdown documents, scripts, and presentation slides to use the exact formal notation: $Cin1 = C4 \text{ AND NOT}(SIMD\_MODE)$. | **RESOLVED & CLEAN** |

---

## 2. Unresolved Technical Items & Practical Resolution Plans

### Item A: Physical FPGA Hardware Implementation (Part III.2)
- **Current Status**: Structural Verilog RTL and testbenches are 100% verified in Icarus Verilog; Vivado build script `06_fpga/scripts/build.tcl` and constraints `06_fpga/constraints/*.xdc` are prepared, but physical bitstream generation and oscilloscope capture on the Digilent Boolean Board (Spartan-7 `XC7S50`) remain pending.
- **Root Cause**: Mid-evaluation requires architectural and simulation readiness; FPGA lab hardware access is scheduled for 17–22 November.
- **Action Plan**:
  1. Open Vivado in batch mode: `vivado -mode batch -source 06_fpga/scripts/build.tcl`.
  2. Confirm synthesis utilization (LUTs, flip-flops, I/O buffers) and verify WNS/WHS timing closure at 100 MHz.
  3. Program Boolean board via Hardware Manager and probe carry transitions on a mixed-signal oscilloscope.
  4. Save screenshot waveforms into `06_fpga/figures/` for the final report.

### Item B: Multi-Corner PVT & Temperature Analysis
- **Current Status**: All current SPICE characterizations are performed at the Typical-Typical (TT) process corner and nominal temperature ($27^\circ\text{C}$).
- **Root Cause**: Course project mid-evaluation explicitly focuses on the nominal corner; extreme corners are required for final submission.
- **Action Plan**:
  1. Create corner testbenches invoking Fast-Fast (FF) and Slow-Slow (SS) BSIM3 models.
  2. Sweep temperatures across $0^\circ\text{C}, 27^\circ\text{C}, 85^\circ\text{C}$.
  3. Re-verify setup, hold, and maximum clock frequency under worst-case PVT conditions ($SS, 1.62\,\text{V}, 85^\circ\text{C}$).
