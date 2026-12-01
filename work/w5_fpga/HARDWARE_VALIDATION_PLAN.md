# FPGA & Hardware Validation Plan (`cla4_top` & `simd8_top`)

**Project:** Reconfigurable 8-Bit SIMD Carry-Lookahead Adder in 180 nm CMOS (`EC2.201` VLSI Design)  
**Student:** Chirayu D P (`2025102013`), IIIT Hyderabad  
**Target FPGA Platform:** RealDigital Boolean Board — AMD/Xilinx Spartan-7 `xc7s50csga324-1` (`100 MHz` oscillator, `3.3 V LVCMOS33`)  
**Tooling Audited:** Icarus Verilog / Vivado `2025.2` (`xsim`, `synth_1`, `impl_1`)  
**Lab Instruments Planned:** 8-Channel `24 MHz` FX2LA USB Logic Analyzer (`PulseView` / `sigrok-cli`) + Lab Oscilloscope

---

## 1. Verification Status Matrix (Verified vs. Hardware-Blocked)

| Validation Stage | Scope / Artifacts | Status | Observed Evidence |
|---|---|---|---|
| **(a) RTL & Gate-Level Simulation** | `05_verilog/rtl/*.v`, `05_verilog/tb/*.v`, `06_fpga/vivado_out/*_sim_*.log` | **VERIFIED** | `tb_cla4`: 512/512 + neg PASS; `tb_simd8`: 131,072 M0 + 131,072 M1 + neg PASS; Vivado `xsim` behavioural & post-synth functional sims: `[PASS]` for both `cla4_top` and `simd8_top` (`551 ns` each) |
| **(b) Vivado 2025.2 Synthesis & P&R Implementation** | `06_fpga/scripts/build.tcl`, `06_fpga/constraints/*.xdc`, `06_fpga/vivado_out/*` | **VERIFIED** | `synth_design Complete!` and `route_design Complete!` for both `cla4_top` and `simd8_top`; `10.000 ns` (`100 MHz`) setup, hold, and pulse-width constraints **MET** (`0` failing endpoints) |
| **(c) Bitstream Generation, Board Bring-Up, Scope & 24 MHz LA Capture** | `work/w5_fpga/gen_bitstream.tcl`, Boolean `xc7s50csga324-1`, `PulseView`/`sigrok` | **BLOCKED (Physical Hardware Required)** | Bitstream TCL & validation plan prepared and audited; requires Chirayu D P's physical Boolean board, JTAG cable, oscilloscope, and 24 MHz USB logic analyzer |

---

## 2. Structural Verilog & Vivado 2025.2 Audit Summary

### 2.1 Structural RTL Audit (`05_verilog/rtl/`)
All FPGA top-level designs wrap pure gate-level structural combinational cores matching the SPICE netlists (`02_spice/`) inside synchronous positive-edge `dff`/`dff_n` registers (`always @(posedge clk) q <= d;` in `dff.v`):
- **Primitive library (`gates.v`)**: `inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj`, `cgate` (`inv` + `nand2` + `inv`).
- **4-bit CLA core (`cla4.v`)**: `pg0` (bit 0) + 3× `pg` (bits 1–3) + two-level `carry4` (`maj` for `c1b`, `oai21`/`nor2` for `c2`, `g21/t21`, `g32/t32`, `aoi21` for `c3b`/`c4b`) + `sum4` (`aoi22`).
- **4-bit registered top (`cla4_top.v`)**: 9 input FFs (`a_in[3:0]`, `b_in[3:0]`, `c0_in`) + `u_cla4` + 5 output FFs (`s_out[3:0]`, `c4_out`) = **14 FFs**, **15 I/Os**.
- **8-bit SIMD core (`simd8.v`) & top (`simd8_top.v`)**: `u_cla0` + `u_cgate` (`cin1 = c4 & ~simd_mode`) + `u_cla1`, wrapped by 18 input FFs (`a_in[7:0]`, `b_in[7:0]`, `cin_in`, `mode_in`) + 10 output FFs (`s_out[7:0]`, `c4_out`, `c8_out`) = **28 FFs**, **29 I/Os**.
- **Reset / GSR behavior**: `dff`/`dff_n` have no explicit reset port; in `tb_cla4_top.v` and `tb_simd8_top.v`, test vectors wait `#120;` ns (`> 100 ns`) so the Spartan-7 post-synthesis Global Set/Reset (`GSR`) pulse deasserts before clocked capture.

### 2.2 Audited Vivado 2025.2 Synthesis & Implementation Metrics (`xc7s50csga324-1`, `T_clk = 10.000 ns`)

| Metric | `cla4_top` (Synth) | `cla4_top` (Impl / Routed) | `simd8_top` (Synth) | `simd8_top` (Impl / Routed) | Source Report |
|---|---:|---:|---:|---:|---|
| **Slice LUTs (Occupied)** | `4` (0.01%) | **`4`** (0.01% — `2` O6, `2` O5+O6) | `15` (0.05%) | **`14`** (0.04% — `9` O6, `5` O5+O6) | `*_utilization.rpt` |
| **LUT Primitives (`SUMMARY.txt`)** | `6` (`4×LUT5, 2×LUT3`) | **`6`** (`4×LUT5, 2×LUT3`) | `19` (`6×LUT5, 4×LUT6, 3×LUT4, 3×LUT3, 3×LUT2`) | **`19`** (`6×LUT5, 4×LUT6, 3×LUT4, 3×LUT3, 3×LUT2`) | `SUMMARY.txt`, `*_utilization.rpt` |
| **Flip-Flops (`FDRE`)** | `14` (0.02%) | **`14`** (0.02%) | `28` (0.04%) | **`28`** (0.04%) | `*_utilization.rpt` |
| **`CARRY4` / BRAM / DSP** | `0 / 0 / 0` | **`0 / 0 / 0`** | `0 / 0 / 0` | **`0 / 0 / 0`** | `*_utilization.rpt` |
| **Bonded IOBs (`IBUF` / `OBUF`)** | `15` (`10 / 5`) | **`15`** (`10 / 5`, 7.14%) | `29` (`19 / 10`) | **`29`** (`19 / 10`, 13.81%) | `*_utilization.rpt` |
| **Clock Buffers / Slices** | `1 BUFG` | `1 BUFG`, `5` Slices (`2 L, 3 M`) | `1 BUFG` | `1 BUFG`, `12` Slices (`6 L, 6 M`) | `*_utilization.rpt` |
| **WNS (Setup Slack)** | `7.664 ns` (MET) | **`7.664 ns`** (MET, 5 endpts) | `6.684 ns` (MET) | **`5.419 ns`** (MET, 10 endpts) | `*_timing_summary.rpt` |
| **WHS (Hold Slack)** | `0.142 ns` (MET) | **`0.280 ns`** (MET, 5 endpts) | `0.139 ns` (MET) | **`0.206 ns`** (MET, 10 endpts) | `*_timing_summary.rpt` |
| **WPWS (Pulse Width Slack)** | `4.500 ns` | **`4.500 ns`** (15 endpts) | `4.500 ns` | **`4.500 ns`** (29 endpts) | `*_timing_summary.rpt` |
| **Max Clock Freq `1/(T - WNS)`** | `428.1 MHz` | **`428.1 MHz`** | `301.6 MHz` | **`218.3 MHz`** | `SUMMARY.txt` |
| **Critical Path (Setup)** | `reg_b/q_reg[1]/C -> reg_s/q_reg[2]/D` | **`reg_b/q_reg[0]/C -> reg_s/q_reg[1]/D`** | `reg_a/q_reg[2]/C -> reg_c8/q_reg/D` | **`reg_b/q_reg[2]/C -> reg_s/q_reg[6]/D`** | `*_critical_paths_setup.rpt` |
| **Crit. Data Path Delay** | `2.185 ns` (41.2% logic / 58.8% route) | **`2.049 ns`** (32.4% logic / 67.6% route) | `3.165 ns` (32.3% logic / 67.7% route) | **`4.271 ns`** (21.5% logic / 78.5% route) | `*_critical_paths_setup.rpt` |
| **Crit. Logic Levels** | `2` (`LUT5 -> LUT3`) | **`1`** (`LUT5`) *(top 5: 2×L1, 3×L2)* | `3` (`LUT4 -> LUT6 -> LUT6`) | **`3`** (`LUT4 -> LUT6 -> LUT5`) *(top 10: 2×L1, 3×L2, 5×L3)* | `*_logic_levels.rpt` |
| **Hold Min Endpoint** | `reg_c0/q_reg/C -> reg_s/q_reg[0]/D` | `reg_b/q_reg[0]/C -> reg_s/q_reg[0]/D` (`0.417 ns`) | `reg_b/q_reg[1]/C -> reg_s/q_reg[1]/D` | `reg_b/q_reg[0]/C -> reg_s/q_reg[1]/D` (`0.315 ns`) | `*_critical_paths_hold.rpt` |
| **Total On-Chip Power** | `0.081 W` | **`0.081 W`** (`T_J = 25.4 °C`) | `0.090 W` | **`0.090 W`** (`T_J = 25.4 °C`) | `*_power.rpt` |
| **Dynamic / Static Power** | `0.009 W / 0.072 W` | **`0.009 W / 0.072 W`** (`I/O 0.008 W`) | `0.018 W / 0.072 W` | **`0.018 W / 0.072 W`** (`I/O 0.017 W`) | `*_power.rpt` |

**Key Audit Findings:**
1. **Primitive LUTs vs. Slice LUTs:** `SUMMARY.txt` reports raw LUT primitives (`6` for `cla4_top`, `19` for `simd8_top`), while `report_utilization` reports **Slice LUTs** after O5+O6 dual-LUT packing (`4` for `cla4_top`, `14` for `simd8_top`). Both are exact.
2. **Zero `CARRY4` usage:** Because the RTL is structural gate-level (`aoi21/oai21/maj/...`) rather than behavioral `+`, Vivado packed the entire 4-bit and 8-bit CLA trees into 1–3 levels of 5/6-input LUTs with `0` `CARRY4` primitives.
3. **`cla4_top` 1-Level vs. 2-Level Critical Path:** In `cla4_top` routed timing, `reg_b/q_reg[0]/C -> reg_s/q_reg[1]/D` (`1` LUT5 level, `2.049 ns` data path, slack `7.664 ns`) is slightly tighter than the 2-level path `reg_b/q_reg[0]/C -> reg_c4/q_reg/D` (`2` LUT5 levels, `2.206 ns` data path, slack `7.822 ns`) because `reg_s/q_reg[1]` has a `-0.232 ns` `FDRE` setup requirement vs. `+0.081 ns` at `reg_c4`.
4. **Methodology `TIMING-18` Warnings:** `cla4_top` reports 14 `TIMING-18` warnings (`9` inputs + `5` outputs) and `simd8_top` reports 28 (`18` inputs + `10` outputs) for missing `set_input_delay` / `set_output_delay`. This is expected for asynchronous human-operated slide switches, push buttons, and LEDs.
5. **Power Report Confidence:** `report_power` confidence is `Low` because no switching SAIF/VCD file was supplied and I/O toggle rates use Vivado defaults (`I/O` accounts for `0.008 W` of `0.009 W` dynamic in `cla4_top` and `0.017 W` of `0.018 W` dynamic in `simd8_top`).

---

## 3. Bitstream Generation Workflow (`gen_bitstream.tcl`)

The audited batch script `work/w5_fpga/gen_bitstream.tcl` (ready to run from `06_fpga/scripts/` once merged):
1. Opens `06_fpga/build/{cla4_top,simd8_top}/*.xpr` (or creates/builds from `05_verilog/rtl/` + `06_fpga/constraints/` if absent).
2. Verifies `synth_1` and `impl_1` are `100%` complete.
3. Enforces **pre-bitstream assertions** before `write_bitstream`:
   - `PART == xc7s50csga324-1`, `CFGBVS == VCCO`, `CONFIG_VOLTAGE == 3.3`
   - All `15` (`cla4_top`) / `29` (`simd8_top`) ports have locked `PACKAGE_PIN` (`clk == F14`) and `IOSTANDARD == LVCMOS33`
   - Routed `WNS >= 0.0` and `WHS >= 0.0`
   - `report_drc` produces `0` `ERROR` and `0` `CRITICAL WARNING` violations (`*_prebit_drc.rpt`)
4. Enables `BITSTREAM.GENERAL.COMPRESS TRUE` and writes `06_fpga/vivado_out/cla4_top.bit` and `06_fpga/vivado_out/simd8_top.bit`.

```bash
# Run on lab workstation with Vivado 2025.2 sourced:
cd /home/chirayudp/designs/cla_simd_project
vivado -mode batch -source work/w5_fpga/gen_bitstream.tcl
```

---

## 4. RealDigital Boolean (`xc7s50csga324-1`) Pin Assignments & Demo Considerations

### 4.1 `cla4_top` Board Pin Mapping (`06_fpga/constraints/cla4_top.xdc`)

| Port | Direction | Board Control / Indicator | Package Pin | IOSTANDARD | Notes |
|---|---|---|---|---|---|
| `clk` | Input | `100 MHz` On-board Oscillator | `F14` | `LVCMOS33` | `10.000 ns` MRCC clock |
| `a_in[3:0]` | Input | `sw[3:0]` (Slide Switches 3..0) | `T2, U1, U2, V2` | `LVCMOS33` | Bit 3 = `T2`, Bit 0 = `V2` |
| `b_in[3:0]` | Input | `sw[7:4]` (Slide Switches 7..4) | `P2, R1, R2, T1` | `LVCMOS33` | Bit 3 = `P2`, Bit 0 = `T1` |
| `c0_in` | Input | `sw[8]` (Slide Switch 8) | `P1` | `LVCMOS33` | `0` = no carry-in, `1` = carry-in |
| `s_out[3:0]` | Output | `led[3:0]` (LEDs 3..0) | `F2, F1, G2, G1` | `LVCMOS33` | Bit 3 = `F2`, Bit 0 = `G1` |
| `c4_out` | Output | `led[4]` (LED 4) | `E1` | `LVCMOS33` | Block carry-out |

### 4.2 `simd8_top` Board Pin Mapping (`06_fpga/constraints/simd8_top.xdc`)

| Port | Direction | Board Control / Indicator | Package Pin | IOSTANDARD | Notes |
|---|---|---|---|---|---|
| `clk` | Input | `100 MHz` On-board Oscillator | `F14` | `LVCMOS33` | `10.000 ns` MRCC clock |
| `a_in[7:0]` | Input | `sw[7:0]` (Slide Switches 7..0) | `P2, R1, R2, T1, T2, U1, U2, V2` | `LVCMOS33` | `a[7:4]` upper nibble, `a[3:0]` lower |
| `b_in[7:0]` | Input | `sw[15:8]` (Slide Switches 15..8) | `K1, K2, L1, M1, M2, N1, N2, P1` | `LVCMOS33` | `b[7:4]` upper nibble, `b[3:0]` lower |
| `cin_in` | Input | `btn[0]` (Push Button 0) | `J2` | `LVCMOS33` | Active-high momentary (`1` while held) |
| `mode_in` | Input | `btn[1]` (Push Button 1) | `J5` | `LVCMOS33` | Released (`0`) = 8-bit; Pressed (`1`) = 2×4-bit |
| `s_out[7:0]` | Output | `led[7:0]` (LEDs 7..0) | `E5, E3, E2, E1, F2, F1, G2, G1` | `LVCMOS33` | `s[7:4]` = `led[7:4]`, `s[3:0]` = `led[3:0]` |
| `c4_out` | Output | `led[8]` (LED 8) | `E6` | `LVCMOS33` | Lower-CLA4 carry (`c4`) |
| `c8_out` | Output | `led[9]` (LED 9) | `C3` | `LVCMOS33` | Upper-CLA4 / overall carry (`c8`) |

### 4.3 Clocking & Mechanical Bounce Considerations
- **Static LED Demonstration (`100 MHz` native clock):** Slide switches (`sw[15:0]`) and buttons (`btn[1:0]`) bounce mechanically for ~5–20 ms, then settle. At `100 MHz`, the 2-stage `cla4_top` / `simd8_top` pipeline latches the settled switch state within **`20 ns` (`2` clock cycles)**—imperceptible to the human eye—so static LED readouts are completely clean without extra debounce logic.
- **Ergonomic Note on `btn1` (`mode_in`) in `simd8_top`:** Because `btn1` (`J5`) is momentary, `mode_in = 1` requires holding `btn1` down while reading `led[9:0]`. (Note that `sw[15:0]` are all occupied by `a_in[7:0]` and `b_in[7:0]`.)
- **Dynamic / Pipeline Capture (`100 MHz` vs. Logic Analyzer):** You **cannot** observe individual `10 ns` cycles with a `24 MHz` logic analyzer or manual button presses; use the optional `1 MHz` / `100 kHz` divided-clock debug wrapper in [`dbg_wrapper_note.md`](file:///home/chirayudp/.gemini/antigravity-cli/worktrees/07d734f2-9988-40c0-9749-4f7b63370bc6/swarm-worker-5-fpga-a5791f84/work/w5_fpga/dbg_wrapper_note.md) for waveform capture.

---

## 5. Step-by-Step Physical Hardware Demonstration Vectors

### 5.1 `cla4_top` Demonstration Sequence (`sw[8:0]` -> `led[4:0]`)

| Step | Stimulus (`a_in`, `b_in`, `c0_in`) | Switch Pattern (`sw[8]`, `sw[7:4]`, `sw[3:0]`) | Expected LEDs (`led[4]`=`c4`, `led[3:0]`=`s`) | Verification Purpose |
|---:|---|---|---|---|
| **1** | `0 + 0 + 0` | `sw[8]=0`, `sw[7:4]=0000`, `sw[3:0]=0000` | `led[4:0] = 0_0000` (`0x00`) | Baseline zero check |
| **2** | `15 + 0 + 0` (`F + 0 + 0`) | `sw[8]=0`, `sw[7:4]=0000`, `sw[3:0]=1111` | `led[4:0] = 0_1111` (`15`) | Full propagate chain (`P = 1111`), `c0 = 0` |
| **3** | `15 + 0 + 1` (`F + 0 + 1`) | Flip `sw[8]=1` (`sw[7:4]=0000`, `sw[3:0]=1111`) | `led[4:0] = 1_0000` (`16`) | Handout critical carry ripple `c0 -> c4` |
| **4** | `7 + 10 + 1` (`7 + A + 1`) | `sw[8]=1`, `sw[7:4]=1010`, `sw[3:0]=0111` | `led[4:0] = 1_0010` (`18`) | True worst-case CLA vector parity check |
| **5** | `15 + 15 + 1` (`F + F + 1`) | `sw[8]=1`, `sw[7:4]=1111`, `sw[3:0]=1111` | `led[4:0] = 1_1111` (`31`) | Maximum generate + carry overflow check |

### 5.2 `simd8_top` Demonstration Sequence (`sw[15:0], btn[1:0]` -> `led[9:0]`)

| Step | Mode (`btn1`) | Stimulus (`a_in`, `b_in`, `cin_in=btn0`) | Expected Lower (`c4=led8`, `s[3:0]=led[3:0]`) | Expected Upper (`c8=led9`, `s[7:4]=led[7:4]`) | Verification Purpose |
|---:|---|---|---|---|---|
| **1** | **Mode 0** (`btn1=0`) | `a=0xFF`, `b=0x00`, `btn0=0` | `c4=0`, `s[3:0]=1111` (`0xF`) | `c8=0`, `s[7:4]=1111` (`0xF`) | Mode 0 pre-carry state (`0xFF`) |
| **2** | **Mode 0** (`btn1=0`) | `a=0xFF`, `b=0x00`, hold `btn0=1` | `c4=1`, `s[3:0]=0000` (`0x0`) | `c8=1`, `s[7:4]=0000` (`0x0`) | **Mode 0 8-bit carry ripple** (`0xFF+0x00+1 = 0x100`, `c4 -> cin1 -> c8`) |
| **3** | **Mode 0** (`btn1=0`) | `a=0xAB`, `b=0xCD`, `btn0=0` | `c4=1`, `s[3:0]=1000` (`0x8`) | `c8=1`, `s[7:4]=0111` (`0x7`) | **Mode switch baseline**: `0xAB + 0xCD = 0x178` (`s=0x78, c8=1`) |
| **4** | **Mode 1** (`btn1=1`) | Keep `a=0xAB`, `b=0xCD`, `btn0=0`, hold `btn1=1` | `c4=1`, `s[3:0]=1000` (`0x8`) | `c8=1`, `s[7:4]=0110` (`0x6`) | **Mode 1 split 4-bit independence**: `0xB+0xD=0x18`, `0xA+0xC=0x16` (`c4=1` blocked from upper nibble; `led[4]` flips `1->0`!) |
| **5** | **Mode 1** (`btn1=1`) | `a=0x0F`, `b=0x01`, `btn0=0`, hold `btn1=1` | `c4=1`, `s[3:0]=0000` (`0x0`) | `c8=0`, `s[7:4]=0000` (`0x0`) | **Clean carry-gate isolation test**: `c4=1` lights `led[8]`, while `led[7:4]` & `led[9]` stay `0` |
| **6** | **Mode 0 vs 1** | `a=0xFF`, `b=0xFF`, hold `btn0=1`; toggle `btn1` `0 <-> 1` | `c4=1`, `s[3:0]=1111` (`0xF`) | `btn1=0`: `c8=1, s[7:4]=1111`; `btn1=1`: `c8=1, s[7:4]=1110` | **Max overflow check** (`255+255+1=511` vs `15+15+1=31` & `15+15+0=30`) |

---

## 6. 8-Channel, 24 MHz USB Logic Analyzer + PulseView/sigrok Strategy

### 6.1 Sampling Limits & Debug Clock Selection
- **Instrument:** 8-channel `fx2lafw`-compatible USB 2.0 logic analyzer (`24 MS/s` max sample rate, **`T_s = 41.67 ns`** sample period).
- **Nyquist vs. Reliable Digital Capture:**
  - Nyquist limit is `12 MHz`, which is insufficient for synchronous bus alignment due to `±41.67 ns` (`±1 T_s`) quantization and USB/crystal phase drift.
  - Reliable synchronous capture requires **$\ge 4\text{--}6\times$ oversampling** ($\ge 2\text{--}3$ samples per half-period), bounding the debug clock to **$f_{\text{clk,dbg}} \le 4\text{--}6\,\text{MHz}$**.
  - **Recommended Debug Clock:** **$1.000\,\text{MHz}$** (`100 MHz / 100`, $T = 1000\,\text{ns} = 24\,T_s$, 12 samples per half-cycle) — or **$100\,\text{kHz}$** (`100 MHz / 1000`, $T = 10\,\mu\text{s} = 240\,T_s$) for ultra-clean capture of switch/button changes alongside the **2-cycle registered pipeline latency** (`2 µs` at 1 MHz).
- **Scope Boundary:** The `24 MHz` LA verifies functional correctness, 2-cycle pipeline timing, SIMD carry-gating (`c4` isolation), and mode switching at `1 MHz`. Measuring sub-nanosecond propagation delay (`2.05–4.27 ns` FPGA / `0.55–1.20 ns` 180 nm ASIC) requires a high-bandwidth oscilloscope ($\ge 1\,\text{GS/s}$).

### 6.2 PulseView & `sigrok-cli` Setup Instructions
- **Driver:** `fx2lafw` (ensure user permissions via `udev` rule for Cypress FX2 VID/PID `0925:3881` or `1d50:608c`).
- **Voltage Threshold:** FX2LA `3.3 V / 5 V` CMOS input (~`1.4–1.6 V` switching threshold), directly compatible with Boolean `LVCMOS33` (`V_OH >= 2.4 V`, `V_OL <= 0.4 V`). Connect `GND` on Pmod pin 5/11 to LA `GND`.
- **Sample Rate & Trigger:** `24 MHz`, rising-edge trigger (`r`) on `D0` (`clk_dbg`), pre-trigger capture `15%`, capture depth `2.4M`–`12M` samples (`100 ms`–`500 ms` window at `24 MS/s`).
- **PulseView GUI Steps:**
  1. Connect `fx2lafw (generic)` -> select `24 MHz` sample rate -> enable channels `D0..D7` and label them per Section 6.3.
  2. Click `D0` channel trigger -> select **Rising Edge**.
  3. Set sample count to `2M samples` (`83.3 ms` at `24 MS/s`), click **Run**, then toggle `sw`/`btn` stimuli on the Boolean board.
- **`sigrok-cli` Reproducible Capture Commands:**
```bash
# 1. Verify analyzer detection
sigrok-cli --scan

# 2. Capture 2.4M samples (100 ms) at 24 MHz, triggered on rising edge of D0 (clk_dbg)
sigrok-cli -d fx2lafw \
  --config samplerate=24M \
  --channels D0=clk_dbg,D1=mode,D2=c4,D3=c8,D4=s0,D5=s1,D6=s2,D7=s3 \
  --triggers D0=r \
  --samples 2400000 \
  -o simd8_passA_24MHz.sr

# 3. Export captured .sr file to VCD/CSV for automated comparison against tb_simd8_top.v
sigrok-cli -i simd8_passA_24MHz.sr -O vcd -o simd8_passA_24MHz.vcd
sigrok-cli -i simd8_passA_24MHz.sr -O csv -o simd8_passA_24MHz.csv
```

### 6.3 8-Channel Signal-Mapping Strategy (Pmod `J1`/`J2` on Boolean Board)

#### A. `cla4_top` — Single-Pass 8-Channel Map (Full Coverage)
| LA Channel | Signal | Direction / Source | Role in Trace |
|---|---|---|---|
| `D0` | `clk_dbg` | Divided `1 MHz` clock (`BUFG`) | Rising-edge trigger & cycle reference |
| `D1` | `c0_in` | `sw[8]` (`P1`) | Carry-in stimulus |
| `D2` | `s_out[0]` | `led[0]` (`G1`) | Registered sum bit 0 |
| `D3` | `s_out[1]` | `led[1]` (`G2`) | Registered sum bit 1 |
| `D4` | `s_out[2]` | `led[2]` (`F1`) | Registered sum bit 2 |
| `D5` | `s_out[3]` | `led[3]` (`F2`) | Registered sum bit 3 |
| `D6` | `c4_out` | `led[4]` (`E1`) | Registered carry-out |
| `D7` | `a_in[0]` | `sw[0]` (`V2`) | Input-change timing marker (verifies 2-cycle latency) |

#### B. `simd8_top` — Option 1: Nibble-Muxed Single-Setup Map (No Rewiring, via `dbg_wrapper_note.md`)
Uses `btn2` (`H2`, `nibble_sel`) to toggle `D4..D7` between lower nibble (`s_out[3:0]`) and upper nibble (`s_out[7:4]`) without moving physical jumper wires:

| LA Channel | Signal (`btn2 = 0`) | Signal (`btn2 = 1`) | Role in Trace |
|---|---|---|---|
| `D0` | `clk_dbg` | `clk_dbg` | `1 MHz` rising-edge clock trigger |
| `D1` | `mode_in` (`btn1`) | `mode_in` (`btn1`) | `0` = 8-bit mode, `1` = split 4-bit mode |
| `D2` | `c4_out` (`led[8]`) | `c4_out` (`led[8]`) | Lower-CLA4 carry boundary |
| `D3` | `c8_out` (`led[9]`) | `c8_out` (`led[9]`) | Upper-CLA4 / overall carry-out |
| `D4` | `s_out[0]` | `s_out[4]` | Lower/Upper sum bit 0/4 (shows `c4 -> s4` gating) |
| `D5` | `s_out[1]` | `s_out[5]` | Lower/Upper sum bit 1/5 |
| `D6` | `s_out[2]` | `s_out[6]` | Lower/Upper sum bit 2/6 |
| `D7` | `s_out[3]` | `s_out[7]` | Lower/Upper sum bit 3/7 |

#### C. `simd8_top` — Option 2: Direct Two-Pass 8-Channel Map (Without Mux)
If probing raw `simd8_top` signals directly across two captures (sharing `clk_dbg`, `mode_in`, and `c4_out` as alignment anchors):
- **Pass A (Lower 4-bit + `cin_in` + `c4_out`):** `D0=clk_dbg, D1=mode_in, D2=cin_in, D3=s_out[0], D4=s_out[1], D5=s_out[2], D6=s_out[3], D7=c4_out`.
- **Pass B (Upper 4-bit + `c4_out` + `c8_out`):** `D0=clk_dbg, D1=mode_in, D2=c4_out, D3=s_out[4], D4=s_out[5], D5=s_out[6], D6=s_out[7], D7=c8_out`.

---

## 7. Acceptance Criteria for Hardware Sign-Off (Pending Lab Access)
Once Chirayu D P runs `gen_bitstream.tcl` and accesses the Boolean board + 24 MHz LA:
1. `06_fpga/vivado_out/{cla4_top,simd8_top}.bit` generated with `0` DRC errors and timing MET.
2. All 5 `cla4_top` and 6 `simd8_top` demo vectors verified on physical LEDs (`led[4:0]` / `led[9:0]`).
3. PulseView/sigrok captures (`.sr` + screenshots in `07_figures/`) confirm:
   - Exact 2-cycle (`2 × T_clk_dbg`) input-to-output pipeline latency.
   - Mode 0 `0xFF + 0x00 + 1 -> c4=1, c8=1, s=0x00` ripple.
   - Mode 1 `0xAB + 0xCD -> c4=1, s[3:0]=0x8, c8=1, s[7:4]=0x6` and `0x0F + 0x01 -> c4=1, s[7:4]=0x0, c8=0` carry-gate isolation.
