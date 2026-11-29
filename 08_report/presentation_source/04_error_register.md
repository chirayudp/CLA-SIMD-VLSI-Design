# Error & Resolution Register

**Student**: Chirayu D P (Roll: `2025102013`)  
**Course**: EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad  

This register documents technical errors, mismatches, and bugs identified during the recovery audit, along with their root causes, fixes applied, and honest validation status.

---

## 1. Documented Error & Bug Tracking Table

| Error / Issue Description | Where it Occurred | Root Cause | Concrete Fix Applied | Current Status |
|---|---|---|---|---|
| **Invalid `D` Path & Missing CLI Subcommands in `run_dff.py`** | `02_spice/flipflop/run_dff.py` | Script referenced `D = "02_spice/dff"` (reference path) instead of `"02_spice/flipflop"` and lacked `tcq`/`setup`/`hold` CLI subcommands. | Fixed `D = "02_spice/flipflop"` and added `tcq`, `setup`, `hold` CLI handlers. | **FIXED (Execution Pending)** |
| **Incorrect `.meas` Switching Window in `tb_xor_comp.sp`** | `02_spice/testbenches/tb_xor_comp.sp` | `td=1.8n`/`3.8n` targeted simultaneous `(0,1)->(1,0)` and `(1,0)->(0,1)` transitions where XOR output does not switch `0->1`/`1->0`. | Extended `.tran` to `10n` and moved `tplh`/`tphl` to clean `A` edges with `b=0` (`td=5.8n`, `td=8.8n`). | **FIXED (Execution Pending)** |
| **RTL-to-SPICE Mismatch in `carry4.v` & `sum.v`** | `05_verilog/rtl/carry4.v`, `sum.v`, `pg.v`, `gates.v`, `cla4.v`, `simd8.v` | `carry4.v` implemented a 4-stage ripple-MAJ chain instead of SPICE's 2-level CLA (`carry4.sp`), and `sum.v` used `nor2`+`aoi21` instead of `aoi22` (`sum.sp`). | Rewrote `carry4.v` and `sum.v`, added `pg0` and `cgate`, and updated `cla4.v` and `simd8.v` to match SPICE 1-to-1. | **FIXED (Sim Execution Pending)** |
| **FPGA `build.tcl` Missing RTL & XDC Port Mismatches** | `06_fpga/scripts/build.tcl`, `06_fpga/constraints/*.xdc` | `build.tcl` omitted `gates.v pg.v carry4.v sum.v`, and XDC files used mismatched port names (`a`/`b`/`s` instead of `a_in`/`b_in`/`s_out`, etc.). | Added missing RTL sources to `build.tcl` and aligned all XDC port names with `cla4_top.v` and `simd8_top.v`. | **FIXED (Vivado Blocked)** |
| **Tcl Syntax Interpreter Hang (`[1]` command substitution)** | `03_magic/` batch flow scripts | Square brackets in `puts "\n[1] ..."` are evaluated by Tcl as command substitution. | Replaced square brackets with parentheses `(1)` in Tcl scripts. | **FIXED** |
| **Missing Subcircuit `inv` in `tb_complex_gates.sp`** | `02_spice/testbenches/tb_complex_gates.sp` | FO1 load inverter (`inv`) lacked `.include 02_spice/gates/inv.sp`. | Added `.include 02_spice/gates/inv.sp`. | **FIXED (Execution Pending)** |
| **NGSPICE Subcircuit Power Vector Error (`p(Xdut)`)** | `02_spice/testbenches/tb_xor_comp.sp` | NGSPICE does not support `p(X...)` subcircuit power syntax. | Replaced with supply current integration: `let p_s = -v(vdd)*i(Vdd)`. | **FIXED (Execution Pending)** |
| **Reference Images & Attribution Contamination** | `07_figures/`, `08_report/` | Reference figures, `.pptx`, and unverified metrics from `ref_stck2` were present in active directories. | Quarantined 95 binary/presentation assets to `archive/quarantined_images/` with manifest; replaced figures with placeholders and unverified numbers with `[TO BE MEASURED]`. | **RESOLVED** |

---

## 2. Blocked / Pending Items

- **Live Tool Execution (`[TO BE MEASURED]`)**: Running `ngspice`, `iverilog`/`vvp`, `magic -dnull -noconsole` DRC/extraction, and `netgen` LVS to generate fresh logs.
- **Manual GUI Screenshots (`BLOCKED`)**: Chirayu D P must capture original NGSPICE, GTKWave, and MAGIC GUI screenshots into `07_figures/`.
- **Vivado Synthesis & Physical FPGA Hardware (`BLOCKED`)**: Requires Vivado installation and physical Digilent Spartan-7 (`XC7S50-CSGA324-1`) hardware in lab.
- **Multi-Corner PVT Sweeps**: Nominal TT corner is baseline; FF/SS corner sweeps remain pending.
