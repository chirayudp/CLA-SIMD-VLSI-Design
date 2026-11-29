# Verilog RTL & Behavioral Verification Summary

**Project**: Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS  
**Student**: Chirayu D P (`2025102013`), EC2.201 VLSI Design, IIIT Hyderabad  

---

## 1. RTL-to-SPICE 1-to-1 Structural Verification (`05_verilog/rtl/`)

Every module in `05_verilog/rtl/` matches its SPICE counterpart in `02_spice/` instance-for-instance:

| Verilog Module | File | SPICE Counterpart | Status |
|---|---|---|---|
| `inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `aoi22`, `maj` | `05_verilog/rtl/gates.v` | `02_spice/gates/*.sp`, `02_spice/lib/cla.sp` | **Verified 1-to-1** |
| `cgate` | `05_verilog/rtl/gates.v` | `02_spice/gates/cgate.sp`, `02_spice/lib/simd.sp` | **Added & verified 1-to-1** (`inv` + `nand2` + `inv`) |
| `pg` | `05_verilog/rtl/pg.v` | `02_spice/cla/pg.sp` | **Verified 1-to-1** (`nand2`, `nor2`, `aoi21`, `inv`) |
| `pg0` | `05_verilog/rtl/pg.v` | `02_spice/cla/pg0.sp` | **Added & verified 1-to-1** (`nor2`, `aoi21`, `inv`; no `gb0`) |
| `carry4` | `05_verilog/rtl/carry4.v` | `02_spice/cla/carry4.sp` | **Rewritten 1-to-1** (true 2-level CLA with `G21`/`T21`/`G32`/`T32`) |
| `sum1`, `sum4` | `05_verilog/rtl/sum.v` | `02_spice/cla/sum.sp` | **Rewritten 1-to-1** (single `aoi22(pb, cb, p, c, s)`) |
| `cla4` | `05_verilog/rtl/cla4.v` | `02_spice/cla/cla4.sp` | **Updated 1-to-1** (`pg0` + 3×`pg` + `carry4` + `sum4`) |
| `dff`, `dff_n` | `05_verilog/rtl/dff.v` | `02_spice/flipflop/dff.sp` | **Verified** (positive-edge synchronous FF model) |
| `cla4_top` | `05_verilog/rtl/cla4_top.v` | `02_spice/integration/cla4_reg.sp` | **Verified 1-to-1** (9 input DFFs + `cla4` + 5 output DFFs) |
| `simd8` | `05_verilog/rtl/simd8.v` | `02_spice/integration/simd8.sp` | **Updated 1-to-1** (`u_cla0`, `cgate u_cgate`, `u_cla1`) |
| `simd8_top` | `05_verilog/rtl/simd8_top.v` | Registered SIMD8 wrapper | **Verified** (18 input DFFs + `simd8` + 10 output DFFs) |

---

## 2. Executed Simulation Results (`iverilog 12.0` / `vvp`)

All 4 structural RTL testbenches and both behavioral testbenches were compiled and executed from scratch:

| Suite | Testbench | Log File | Observed Output |
|---|---|---|---|
| Structural RTL | `05_verilog/tb/tb_cla4.v` | `logs/verilog/tb_cla4.log` | **[PASS]** `All 512 combinations correct.` + Negative test PASS |
| Structural RTL | `05_verilog/tb/tb_cla4_top.v` | `logs/verilog/tb_cla4_top.log` | **[PASS]** `All registered pipeline test cases correct.` (with 120 ns GSR guard) |
| Structural RTL | `05_verilog/tb/tb_simd8.v` | `logs/verilog/tb_simd8.log` | **[PASS]** Mode 0: `131072/131072`, Mode 1: `131072/131072` + Negative test PASS |
| Structural RTL | `05_verilog/tb/tb_simd8_top.v` | `logs/verilog/tb_simd8_top.log` | **[PASS]** `All simd8_top tests correct.` (with 120 ns GSR guard) |
| Behavioral | `05_verilog/behavioral/tb_cla.v` | `logs/verilog/beh_tb_cla.log` | **[PASS]** `All 512 combinations correct. 0 errors.` + Negative test PASS |
| Behavioral | `05_verilog/behavioral/tb_simd.v` | `logs/verilog/beh_tb_simd.log` | **[PASS]** Mode 0 (`131072`), Lower 4b (`131072`), Upper 4b (`131072`), Carry control, Mode change: `0 errors` |

---

## 3. GTKWave Waveform Captures

**BLOCKED (Manual Action Required):** VCD files are generated in `05_verilog/sim/*.vcd`. Chirayu D P must open them in `gtkwave` and capture original annotated screenshots.
