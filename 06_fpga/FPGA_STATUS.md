# FPGA Synthesis & Implementation Status

**Project**: Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS (Part III — FPGA Target)  
**Student**: Chirayu D P (`2025102013`), EC2.201 VLSI Design, IIIT Hyderabad  
**Target Device**: Xilinx Spartan-7 `XC7S50-CSGA324-1` (`xc7s50csga324-1`, RealDigital Boolean Board, 100 MHz / 10 ns)  
**Tooling Status**: **Vivado 2025.2 Synthesis, Post-Synthesis Sim & Implementation PASS**; **Physical Hardware Testing BLOCKED (requires Spartan-7 board + oscilloscope)**  

---

## 1. Fixes Applied to `06_fpga/` and Testbenches

1. **`06_fpga/scripts/build.tcl`**: Added missing RTL files (`gates.v`, `pg.v`, `carry4.v`, `sum.v`) to `m3_build`, fixed `[PASS]` / `[FAIL]` regex in `sim_result`, and added Chirayu D P (`2025102013`) header.
2. **`06_fpga/constraints/cla4_top.xdc` & `simd8_top.xdc`**: Fixed port-name mismatches (`a_in`, `b_in`, `c0_in`, `s_out`, `c4_out`, `cin_in`, `mode_in`, `c8_out`) matching `05_verilog/rtl/*_top.v`.
3. **`05_verilog/tb/tb_cla4_top.v` & `tb_simd8_top.v`**: Added `#120;` wait before applying vectors so Xilinx `glbl.GSR` (100 ns post-synthesis reset pulse) deasserts before pipeline vectors start. Without this guard, post-synthesis functional `xsim` previously failed on the first vector; with the guard, both behavioral and post-synthesis `xsim` pass with 0 errors.

---

## 2. Verified Vivado 2025.2 Batch Results (`06_fpga/vivado_out/SUMMARY.txt`)

Executed: `cd 06_fpga && /home/chirayudp/Xilinx/2025.2/Vivado/bin/vivado -mode batch -source scripts/build.tcl -log logs/vivado.log -journal logs/vivado.jou`

### `cla4_top`
- **Behavioral `xsim`**: `[PASS] All registered pipeline test cases correct.`
- **Synthesis (`synth_design`)**: Complete (`WNS = 7.664 ns`, `WHS = 0.142 ns`, MET; `LUT = 6`, `FF = 14`, `IO = 15`; `fmax = 428.1 MHz`)
- **Post-Synthesis Functional `xsim`**: `[PASS] All registered pipeline test cases correct.`
- **Implementation (`route_design`)**: Complete (`WNS = 7.664 ns`, `WHS = 0.280 ns`, MET; data path `2.049 ns`, 1 logic level, `1/(T - WNS) = 428.1 MHz`; `LUT = 6`, `FF = 14`, `CARRY4 = 0`, `IO = 15`)

### `simd8_top`
- **Behavioral `xsim`**: `[PASS] All simd8_top tests correct.`
- **Synthesis (`synth_design`)**: Complete (`WNS = 6.684 ns`, `WHS = 0.139 ns`, MET; `LUT = 19`, `FF = 28`, `IO = 29`; `fmax = 301.6 MHz`)
- **Post-Synthesis Functional `xsim`**: `[PASS] All simd8_top tests correct.`
- **Implementation (`route_design`)**: Complete (`WNS = 5.419 ns`, `WHS = 0.206 ns`, MET; data path `4.271 ns`, 3 logic levels, `1/(T - WNS) = 218.3 MHz`; `LUT = 19`, `FF = 28`, `CARRY4 = 0`, `IO = 29`)

---

## 3. Remaining Blocked Hardware Steps

Physical bitstream generation/programming and oscilloscope waveform capture remain **BLOCKED** until Chirayu connects the allocated RealDigital Boolean (`xc7s50csga324-1`) Spartan-7 FPGA board in the lab:
1. Verify physical pin mappings in `06_fpga/constraints/*.xdc` against the lab's master RealDigital Boolean XDC.
2. Open `06_fpga/build/cla4_top/cla4_top.xpr` and `06_fpga/build/simd8_top/simd8_top.xpr` in Vivado GUI, run **Generate Bitstream**, and program the board via Hardware Manager.
3. Toggle switches/buttons for corner test vectors and capture oscilloscope waveforms for the final report.
