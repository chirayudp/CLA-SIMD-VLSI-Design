# FPGA Implementation (`06_fpga/`)

**Course:** EC2.201 VLSI Design — Monsoon 2026, IIIT Hyderabad  
**Student:** Chirayu D P (`2025102013`)  
**Scope-Demo FPGA Implementation:** Collaborative Vivado implementation and lab hardware/oscilloscope verification (`4bit_cla/` & `simd8/`).  
**Target Board:** RealDigital Boolean Board — AMD/Xilinx Spartan-7 **XC7S50-CSG324A** (Vivado part: `xc7s50csga324-1`, 100 MHz system clock on pin `F14`, `LVCMOS33`, `CFGBVS=VCCO`, `CONFIG_VOLTAGE=3.3`)  
**Vivado Version:** Vivado v2025.2 (64-bit, SW Build 6299465)

---

## 1. Directory Structure

`06_fpga/` is organized into the two canonical, self-contained Vivado projects (`4bit_cla/` and `simd8/`), the preserved original packs and prior structural builds (`archive/`), and this documentation (`README.md`).

```text
06_fpga/
├── README.md                              # Complete FPGA & hardware verification documentation
├── 4bit_cla/                              # Canonical 4-bit CLA scope-demo project
│   ├── project/
│   │   ├── cla4_scope.xpr                 # Clean, portable Vivado 2025.2 project
│   │   ├── create_project.tcl             # Tcl script to regenerate cla4_scope.xpr
│   │   └── build.tcl                      # Batch Tcl: sim + synth + impl + reports + bitstream
│   ├── rtl/
│   │   ├── 4-BitCLA.v                     # Core registered 4-bit CLA (cla_4bit)
│   │   └── top_cla4_scope.v               # Boolean board + PmodB scope wrapper (top_cla4_scope_direct)
│   ├── constraints/
│   │   └── top_cla4_scope.xdc             # Pin & 100 MHz clock constraints (55 port refs)
│   ├── testbench/
│   │   └── 4-BitCLA_tb.v                  # 6-vector synchronous testbench (tb_cla_4bit_sync)
│   ├── bitstream/
│   │   └── top_cla4_scope_direct.bit      # Compressed bitstream (363,855 B, 0 DRC errors)
│   ├── reports/                           # Vivado 2025.2 sim, synth, impl, timing, power, DRC reports & logs
│   └── evidence/                          # Pin/Pmod diagrams + lab Boolean board & Keysight DSO photos
├── simd8/                                 # Canonical 8-bit SIMD CLA scope-demo project
│   ├── project/
│   │   ├── simd_scope.xpr                 # Clean, portable Vivado 2025.2 project
│   │   ├── create_project.tcl             # Tcl script to regenerate simd_scope.xpr
│   │   └── build.tcl                      # Batch Tcl: sim + synth + impl + reports + bitstream
│   ├── rtl/
│   │   ├── SIMD.v                         # Core registered 8-bit SIMD CLA (simd_cla_8bit)
│   │   └── top_simd_scope.v               # Boolean board + PmodA/B scope wrapper (top_simd_scope)
│   ├── constraints/
│   │   └── top_simd_scope.xdc             # Pin & 100 MHz clock constraints (64 port refs)
│   ├── testbench/
│   │   └── SIMD_tb.v                      # 6-vector mode-0/mode-1 testbench (tb_simd_cla_8bit)
│   ├── bitstream/
│   │   └── top_simd_scope.bit             # Compressed bitstream (326,220 B, 0 DRC errors)
│   ├── reports/                           # Vivado 2025.2 sim, synth, impl, timing, power, DRC reports & logs
│   └── evidence/                          # Pin/Pmod diagrams + lab Boolean board & Keysight DSO photos
└── archive/                               # Preserved original packs, legacy scripts & prior structural flow
    ├── vivadd.zip                         # Original raw collaboration archive
    ├── Vivado_Implementation_Pack.zip     # Repackaged Vivado implementation pack
    ├── Vivado_Implementation_Pack_README.md # Original pack README
    ├── legacy_4bit_project/               # Earlier cla4_scope.xpr (had stray simd sim files), VCD, log, create_project.tcl
    ├── legacy_simd_project/               # Original simd/create_project.tcl
    └── structural_rtl_flow/               # Pre-collaboration 05_verilog/ structural Vivado flow (FPGA_STATUS.md, .bit, reports, scripts, XDCs, .xpr)
```

> **Important:** Both `4bit_cla/rtl/4-BitCLA.v` and `simd8/rtl/SIMD.v` define modules with shared names (`d_ff`, `d_ff_1bit`, `pg_block`, `cla_gen`, `sum`, `cla_4bit_comb`). Keep the two Vivado projects strictly separate.

---

## 2. Canonical Scope-Demo Projects (`4bit_cla/` & `simd8/`)

| Parameter | 4-bit CLA (`06_fpga/4bit_cla/`) | 8-bit SIMD CLA (`06_fpga/simd8/`) |
|---|---|---|
| **Vivado Project** | `4bit_cla/project/cla4_scope.xpr` | `simd8/project/simd_scope.xpr` |
| **FPGA Part** | `xc7s50csga324-1` (RealDigital Boolean) | `xc7s50csga324-1` (RealDigital Boolean) |
| **Synthesis Top** | `top_cla4_scope_direct` | `top_simd_scope` |
| **Simulation Top** | `tb_cla_4bit_sync` (instantiates `cla_4bit`) | `tb_simd_cla_8bit` (instantiates `simd_cla_8bit`) |
| **RTL Files** | `4bit_cla/rtl/4-BitCLA.v`, `top_cla4_scope.v` | `simd8/rtl/SIMD.v`, `top_simd_scope.v` |
| **Constraints File** | `4bit_cla/constraints/top_cla4_scope.xdc` | `simd8/constraints/top_simd_scope.xdc` |
| **Testbench File** | `4bit_cla/testbench/4-BitCLA_tb.v` | `simd8/testbench/SIMD_tb.v` |
| **Behavioral Sim (`xsim`)** | PASS (6/6 test vectors match expected) | PASS (6/6 mode-0 & mode-1 vectors match expected) |
| **Routed Timing (`10.0 ns`)** | `WNS = 6.668 ns`, `WHS = 0.192 ns`, `WPWS = 4.500 ns` (MET) | `WNS = 5.288 ns`, `WHS = 0.178 ns`, `WPWS = 4.500 ns` (MET) |
| **Routed Utilization** | `14` Slice LUTs, `36` FFs (`19` FDCE + `17` FDRE), `4` CARRY4, `35` IOB, `1` BUFG | `51` Slice LUTs, `130` FFs (`36` FDCE + `94` FDRE), `19` CARRY4, `49` IOB, `1` BUFG |
| **Estimated Power** | `0.090 W` (`0.018 W` dynamic / `0.072 W` static) | `0.117 W` (`0.045 W` dynamic / `0.072 W` static) |
| **Routed DRC** | `0` Errors, `0` Critical Warnings | `0` Errors, `0` Critical Warnings |
| **Bitstream** | `4bit_cla/bitstream/top_cla4_scope_direct.bit` (`363,855` bytes) | `simd8/bitstream/top_simd_scope.bit` (`326,220` bytes) |

---

## 3. Archived Structural Gate-Level Flow (`archive/structural_rtl_flow/`)

Prior to the collaborative scope-demo hardware runs, the 1-to-1 SPICE-matched structural RTL in `05_verilog/rtl/` (`cla4_top.v`, `simd8_top.v`) was synthesized, implemented, and converted to bitstreams in Vivado 2025.2 (`archive/structural_rtl_flow/FPGA_STATUS.md`, `vivado_out/SUMMARY.txt`, `vivado_out/BITSTREAM_SUMMARY.txt`):

| Design | Synthesis Top / Sim Top | Behavioral & Post-Synth `xsim` | Routed Timing (`10.0 ns`) & Critical Path | Routed Utilization | Bitstream |
|---|---|---|---|---|---|
| **Structural 4-bit CLA** | `cla4_top` / `tb_cla4_top` | PASS / PASS (`#120;` GSR wait) | `WNS = 7.664 ns`, `WHS = 0.280 ns` (MET), `2.049 ns`, `1` level, `428.1 MHz` | `6` LUT prims (`4` Slice LUTs), `14` FF, `0` CARRY4, `15` IO | `archive/structural_rtl_flow/vivado_out/cla4_top.bit` (`239,874` B) |
| **Structural 8-bit SIMD** | `simd8_top` / `tb_simd8_top` | PASS / PASS (`#120;` GSR wait) | `WNS = 5.419 ns`, `WHS = 0.206 ns` (MET), `4.271 ns`, `3` levels, `218.3 MHz` | `19` LUT prims (`14` Slice LUTs), `28` FF, `0` CARRY4, `29` IO | `archive/structural_rtl_flow/vivado_out/simd8_top.bit` (`256,183` B) |

**Key fixes recorded in `FPGA_STATUS.md`:**
1. `scripts/build.tcl`: Added missing RTL sources (`gates.v`, `pg.v`, `carry4.v`, `sum.v`) and `[PASS]` / `[FAIL]` regex matching.
2. `constraints/{cla4_top,simd8_top}.xdc`: Aligned port names (`a_in`, `b_in`, `c0_in`, `s_out`, `c4_out`, `cin_in`, `mode_in`, `c8_out`) with `05_verilog/rtl/*_top.v`.
3. `05_verilog/tb/tb_{cla4_top,simd8_top}.v`: Added `#120;` wait for Xilinx `glbl.GSR` (100 ns post-synthesis reset pulse) so post-synthesis functional `xsim` passes with 0 errors.
4. `work/w5_fpga/dbg_wrapper_note.md` & `work/w5_fpga/HARDWARE_VALIDATION_PLAN.md`: Prepared optional 1 MHz `BUFG` debug wrapper notes and 8-channel 24 MHz USB logic analyzer procedure (not run; physical board testing was performed using the `4bit_cla/` and `simd8/` scope wrappers + Keysight EDUX1052A DSO).

---

## 4. Build and Simulation Instructions

### Opening Canonical Projects in Vivado GUI (2025.2)

- **4-bit CLA:** Open `06_fpga/4bit_cla/project/cla4_scope.xpr`
- **8-bit SIMD:** Open `06_fpga/simd8/project/simd_scope.xpr`

All paths inside both `.xpr` files use `$PPRDIR/../...` relative references and require no external files outside `06_fpga/`.

### Regenerating `.xpr` Projects via Tcl

```bash
# 4-bit CLA project
cd 06_fpga/4bit_cla/project
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source create_project.tcl

# 8-bit SIMD project
cd 06_fpga/simd8/project
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source create_project.tcl
```

### Full Batch Build (Behavioral Sim + Synthesis + Implementation + Reports + Bitstream)

```bash
# Build 4-bit CLA
cd 06_fpga/4bit_cla/project
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source build.tcl -log ../reports/build.log -journal ../reports/build.jou

# Build 8-bit SIMD
cd 06_fpga/simd8/project
/home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source build.tcl -log ../reports/build.log -journal ../reports/build.jou
```

### Quick Behavioral Simulation (Icarus Verilog)

```bash
iverilog -o /tmp/cla4_scope.vvp 06_fpga/4bit_cla/rtl/4-BitCLA.v 06_fpga/4bit_cla/testbench/4-BitCLA_tb.v && vvp /tmp/cla4_scope.vvp
iverilog -o /tmp/simd_scope.vvp 06_fpga/simd8/rtl/SIMD.v 06_fpga/simd8/testbench/SIMD_tb.v && vvp /tmp/simd_scope.vvp
```

---

## 5. Board Controls & Oscilloscope (Pmod) Pinout

### 4-bit CLA (`top_cla4_scope_direct`)
- **Inputs:** `SW[3:0] = a`, `SW[7:4] = b`, `SW[8] = cin`, `SW[15] = HOLD` (`1` = static inputs for LED reading, `0` = scope alternating mode every `2^16` clocks ≈ `0.655 ms`), `BTN[0] = reset` (active-high press, inverted to active-low `rst` inside wrapper).
- **LEDs:** `LED[3:0] = sum[3:0]`, `LED[4] = cout`, `LED[15:5] = 0`.
- **PmodB:** `p1 (B15) = sync` (CH1 trigger), `p2 (A15) = sum[0]`, `p3 (B16) = sum[1]`, `p4 (A16) = sum[2]`, `p7 (B17) = sum[3]`, `p8 (A17) = cout`, `p9 (C17) = a[0]`.

### 8-bit SIMD (`top_simd_scope`)
- **Inputs:** `SW[7:0] = a[7:0]`, `SW[15:8] = b[7:0]`, `BTN[0] = reset` (also clears toggles), `BTN[1] = toggle cin`, `BTN[2] = toggle simd_mode` (`0` = 8-bit, `1` = dual 4-bit), `BTN[3] = toggle HOLD` (`0` = scope mode, `1` = static).
- **LEDs:** `LED[7:0] = sum[7:0]`, `LED[8] = cout_low`, `LED[9] = cout`, `LED[10] = cin`, `LED[11] = mode`, `LED[12] = hold`, `LED[15:13] = 0`.
- **PmodB:** `pb1 (B15) = sync`, `pb2..pb4 (A15,B16,A16) = sum[0..2]`, `pb7..pb10 (B17,A17,C17,B18) = sum[3..6]`.
- **PmodA:** `pa1 (B13) = sum[7]`, `pa2 (A13) = cout_low`, `pa3 (B14) = cout`, `pa4 (A14) = a[0]`.

---

## 6. Bitstream & Evidence Locations

### Bitstreams
- `06_fpga/4bit_cla/bitstream/top_cla4_scope_direct.bit`
- `06_fpga/simd8/bitstream/top_simd_scope.bit`
- `06_fpga/archive/structural_rtl_flow/vivado_out/cla4_top.bit` *(archived structural wrapper build)*
- `06_fpga/archive/structural_rtl_flow/vivado_out/simd8_top.bit` *(archived structural wrapper build)*

### Lab Hardware & Documentation Evidence
- **`06_fpga/4bit_cla/evidence/`**:
  - `4bit_switch_led_mapping.png`, `4bit_pmod_wiring.png`
  - `cla4_fpga.jpeg` — RealDigital Boolean board running 4-bit CLA
  - `cla4_dso.jpeg` — Keysight EDUX1052A DSO capture (`Delay 1->2 = 20 ns`)
  - `cla_dso_1.jpeg` — Full board + DSO alternating scope capture (`762.05 Hz`, matching `100 MHz / 2^17 ≈ 762.94 Hz`)
  - `cla_dso_2.jpeg` — Zoomed DSO rising-edge transition (`Delay 1->2 = 22.7 ns`)
- **`06_fpga/simd8/evidence/`**:
  - `simd_switch_button_mapping.png`, `simd_led_mapping.png`, `simd_pmod_wiring.png`
  - `mode0_fpga.jpeg`, `mode0_dso.jpeg` (`Delay 1->2 = 19.0 ns`), `mode0_board_and_dso.jpeg` *(copied from `WhatsApp Image 2026-12-02 at 1.23.16 AM.jpeg`)* — 8-bit mode (`mode=0`) board + DSO captures
  - `mode1_cin0_fpga.jpeg`, `mode1_cin0_dso.jpeg` (`Delay 1->2 = 21.9 ns`) — Dual 4-bit SIMD mode (`mode=1, cin=0`)
  - `mode1_cin1_fpga.jpeg`, `mode1_cin1_ds0.jpeg` (`762.08 Hz`) — Dual 4-bit SIMD mode (`mode=1, cin=1`)

---

## 7. Known Limitations, Missing, or Unverified Items

1. **Testbench Scope & Coverage:** `tb_cla_4bit_sync` (`4-BitCLA_tb.v`) and `tb_simd_cla_8bit` (`SIMD_tb.v`) instantiate the core registered modules (`cla_4bit` and `simd_cla_8bit`) with 6 representative test vectors each; they do not instantiate the top-level board/scope wrappers (`top_cla4_scope_direct`, `top_simd_scope`) and are not exhaustive. Exhaustive RTL verification (`512/512` and `262,144/262,144` vectors) lives in `05_verilog/tb/`.
2. **Post-Synthesis / Post-Implementation Timing Simulation:** Only behavioral `xsim` simulation, synthesis, routed implementation, DRC, and bitstream generation were executed in Vivado 2025.2 for `top_cla4_scope_direct` and `top_simd_scope`. Post-implementation timing simulation was not run for the scope-demo wrappers (whereas post-synthesis functional `xsim` was verified for the archived `cla4_top` and `simd8_top` structural builds).
3. **Control-Signal Registration in `simd_cla_8bit`:** In `simd8/rtl/SIMD.v`, `a` and `b` are registered on `clk`, while `cin` and `simd_mode` drive `simd_cla_8bit_comb` directly without input flip-flops. This works as intended for static/manual switch-button demos once controls settle, but `cin`/`simd_mode` should not be toggled mid-cycle.
4. **Bitstream Provenance:** `top_cla4_scope_direct.bit` and `top_simd_scope.bit` were generated locally on this workstation using Vivado 2025.2 from the exact unmodified RTL and XDC files. The lab hardware and DSO photos in `evidence/` were captured collaboratively on the RealDigital Boolean board using the same RTL/XDC prior to integration.
5. **Archived Structural Scripts Paths:** In `archive/structural_rtl_flow/`, `scripts/build.tcl` and `scripts/gen_bitstream.tcl` assume `06_fpga/{constraints,vivado_out}` relative paths when invoked from `06_fpga/`. To re-run the archived structural flow, restore or adapt those relative paths or run from a temporary copy.
