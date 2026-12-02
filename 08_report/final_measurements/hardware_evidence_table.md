# Priority 4: Hardware & Oscilloscope Evidence Audit Table (`07_figures/07_fpga/` & `06_fpga/`)

Target board: **RealDigital Boolean Board** (`xc7s50csga324-1`, Spartan-7), `sys_clk = 100 MHz` (`10.000 ns` period).
Switch polarity observed from silkscreen & verified test case: **UP = `1`**, **DOWN = `0`**.

## RTL Hardware Wrapper Mapping (Verified against `06_fpga/*/rtl/` and XDC)
- **`top_cla4_scope_direct`** (`06_fpga/4bit_cla/rtl/top_cla4_scope.v`):
  - `a = sw[3:0]`, `b = sw[7:4]`, `cin = sw[8]`, `hold = sw[15]`
  - `led = {11'b0, cout, sum}` -> only `LED[4:0]` can illuminate (`LED[15:5]` permanently `0`)
  - PmodA (`P1..P4, P7..P9`): `p1 = use_user` (sync), `p2 = sum[0]`, `p3 = sum[1]`, `p4 = sum[2]`, `p7 = sum[3]`, `p8 = cout`, `p9 = a[0]`
  - Alternating oscilloscope stimulus rate (`HOLD_BITS = 16`): `100 MHz / 2^17 = 762.94 Hz` square-wave alternation between `(0,0,0)` and user switch vector when `hold = 0`.
- **`top_simd_scope`** (`06_fpga/simd8/rtl/top_simd_scope.v`):
  - `a = sw[7:0]`, `b = sw[15:8]`, `cin_s` (`btn[1]` toggle), `mode_s` (`btn[2]` toggle), `hold_s` (`btn[3]` toggle)
  - `led = {3'b0, hold_s, mode_s, cin_s, cout, cout_low, sum[7:0]}` -> `LD12=hold_s`, `LD11=mode_s`, `LD10=cin_s`, `LD9=cout`, `LD8=cout_low`, `LD[7:0]=sum[7:0]`
  - PmodB/A: `pb1 = use_user` (sync), `pb2..pb4,pb7..pb10 = sum[0..6]`, `pa1 = sum[7]`, `pa2 = cout_low`, `pa3 = cout`, `pa4 = a[0]`
  - Alternating oscilloscope rate (`HOLD_BITS = 16`): `762.94 Hz`.

## Captured Photo & DSO Audit

| Artifact (`07_figures/07_fpga/` / `06_fpga/*/evidence/`) | Design | Visible Switch / Button / Mode State | Expected Output (if vector unambiguous) | Observed Board LEDs | DSO Timebase & Readings | Status & Notes |
|---|---|---|---|---|---|---|
| `mode1_cin0_fpga.jpeg` | `top_simd_scope` (Mode 1) | `SW8=1, SW3=1` (others `0`) => `A=0x08`, `B=0x01`; `LD12=0` (`hold=0`), `LD11=1` (`mode=1`), `LD10=0` (`cin=0`) | `sum_lo = 8 + 1 = 9`, `sum_hi = 0`, `cout_low = 0`, `cout = 0` (`LD[9:0] = 0x009`) | `LD3=1, LD0=1` (`0x009`); `LD11=1`, `LD10=0`, `LD12=0` | N/A (board photo; 3 jumpers on PmodB) | **VERIFIED MATCH.** Unambiguous switch-to-LED match for dual 4-bit mode (`8 + 1 = 9`). |
| `mode1_cin0_dso.jpeg` | `top_simd_scope` (Mode 1) | Board off-frame | — | — | Keysight EDUX1052A; `2.00 V/div` CH1, `3.30 V/div` CH2; `44.00 ns/div` (pos `24.50 ns`); rising transition `Delay(1->2) = 21.9 ns` | **PASS (Scope Capture).** Single-edge zoom of `use_user`/output transition (~`21.9 ns` CH1->CH2 skew/pad delay; not sub-ns core logic delay). Exact jumper tip pin assignment not labeled in photo. |
| `mode1_cin1_fpga.jpeg` | `top_simd_scope` (Mode 1) | Slides too oblique/dark to read all 16 switches reliably; `LD11=1` (`mode=1`), `LD10=1` (`cin=1`) | Depends on `A, B` (`sum_lo = A[3:0]+B[3:0]+1`) | `LD3=1, LD0=1` (`0x009`); `LD11=1, LD10=1` | N/A (board photo) | **PARTIAL.** `mode=1, cin=1` and `sum=0x09` LEDs clearly visible; switch positions not cleanly recoverable without guessing. |
| `mode1_cin1_ds0.jpeg` | `top_simd_scope` (Mode 1) | Board off-frame | Alternating `762.94 Hz` scope mode (`HOLD_BITS=16`) | — | `1.00 V/div` CH1, `2.00 V/div` CH2; `500.0 us/div`; `Freq(1) = 762.09 Hz`, `Freq(2) = 762.08 Hz`, `Delay(1->2) = 100 ns` | **VERIFIED SCOPE RATE.** Measured `762.1 Hz` matches RTL `100 MHz / 2^17 = 762.94 Hz` toggling rate. |
| `mode0_fpga.jpeg` | Intended `top_simd_scope` (Mode 0) | Visible switches `SW12=1, SW8=1` (`B=0x11, A=0x00` under `top_simd_scope`); `LD12:10 = 000` (`mode=0, cin=0, hold=0`) | `0x00 + 0x11 = 0x11` (`LD4, LD0` only) | `LD4, LD2, LD1, LD0` lit (`0b10111 = 0x17`) | N/A | **DISCREPANCY / DO NOT INVENT VECTOR.** Visible `SW12, SW8` gives `0x11`, whereas LEDs show `0x17` (shutter during toggle, shadow switches, or intermediate bitstream). Reported transparently. |
| `mode0_dso.jpeg` (`mode0_board_and_dso.jpeg`) | `top_simd_scope` (Mode 0) | Right side shows Boolean board (LEDs glowing faintly, angle too wide for SW decode) | — | `LD` cluster active | `2.00 V/div` CH1, `3.30 V/div` CH2; `44.00 ns/div`; `Delay(1->2) = 19.0 ns` | **PARTIAL.** Valid Mode 0 DSO capture showing `19.0 ns` edge delay between Pmod channels; board vector unrecoverable from wide-angle photo. |
| `cla4_fpga.jpeg` | Labeled `cla4_fpga` | Visible `SW12=1, SW8=1, SW3=1` | Under `top_cla4_scope_direct`, `LED[15:5]` MUST be `0` (`led={11'b0,cout,sum}`) | `LD11=1, LD10=1, LD6=1, LD5=1, LD3=1, LD1=1` (`0x0C6A`) | N/A | **MISLABELED / INCONSISTENT BITSTREAM.** `LD11, LD10, LD6, LD5` cannot illuminate in canonical `top_cla4_scope_direct` (`led[15:5]=0`), nor does `0x08+0x11+1=0x1A` match `0x6A`. Likely captured from an earlier/other `top_simd_scope` run. Do not cite as clean CLA4 proof. |
| `cla_dso_1.jpeg` | `top_cla4_scope_direct` | Board visible at left (`SW7..4` & `SW3..0` low-contrast) | `762.94 Hz` toggle on PmodA; LEDs `LD4:0` only | `LD3, LD2, LD1` lit (`0xE = 14`, upper LEDs `LD15:5` OFF, consistent with CLA4) | `1.00 V/div` CH1 & CH2; `500.0 us/div`; `Freq(1) = 762.05 Hz`, `Freq(2) = 762.05 Hz` | **VERIFIED SCOPE RATE & CLA4 LEDs.** `LED[15:5]=0` & `LD[3:1]` match `top_cla4_scope_direct`; exact `762.05 Hz` matches `100 MHz / 2^17`. |
| `cla4_dso.jpeg` | `cla4` DSO | Scope only | — | — | `1.00 V/div` CH1 & CH2; `100.0 ns/div`; `Pk-Pk(2) = 3.74 V`, `Delay(1->2) = 20 ns` | **PASS (Scope Capture).** Shows toggled pulse edge (`20 ns` channel delay, `3.74 V` P-P ringing on `3.3 V` LVCMOS). |
| `cla_dso_2.jpeg` | `cla4` DSO | Scope only | — | — | `1.00 V/div` CH1 & CH2; `10.00 ns/div`; `Pk-Pk(2) = 3.71 V`, `Delay(1->2) = 22.7 ns` | **PASS (Scope Capture).** Fast timebase zoom (`10 ns/div`) of Pmod transition (`22.7 ns` CH1->CH2 skew). |

> **Important Scope Interpretation Note:** On the Spartan-7 board (`top_cla4_scope_direct` / `top_simd_scope`), `Delay(1->2) = 19.0–22.7 ns` measures external oscilloscope channel skew plus Pmod IOBUF/trigger (`P1`/`PB1` vs output pin) transitions at `762.94 Hz` — it is **not** the internal CLA/SIMD combinational silicon delay (`3.207 ns` / `4.364 ns` static route+logic inside `xc7s50`). Also, jumper colors on `mode1_cin0_fpga.jpeg` (`orange/red`, `grey/white`, `black`) are visible on PmodB, while exact oscilloscope CH1/CH2 jumper pin mapping is not readable from photo angles alone.
