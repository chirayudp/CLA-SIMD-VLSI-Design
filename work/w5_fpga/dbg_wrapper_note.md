# Optional FPGA Debug Wrapper & Pmod Logic-Analyzer Header Note

**Project:** Reconfigurable 8-Bit SIMD CLA Adder (`EC2.201` VLSI Design)  
**Target Board:** RealDigital Boolean (`xc7s50csga324-1`, Spartan-7)  
**Scope:** Optional hardware-debug wrapper for Chirayu D P's physical board + 8-channel 24 MHz USB logic analyzer capture.  
**Important:** Keep `05_verilog/rtl/{cla4_top,simd8_top}.v` and `06_fpga/constraints/{cla4_top,simd8_top}.xdc` **unmodified** as the canonical submitted RTL/XDC designs; use the wrapper below **only** as an optional lab-debug top (`cla4_dbg_top` / `simd8_dbg_top`) when probing with a 24 MHz USB logic analyzer or single-stepping by hand.

---

## 1. Why a Debug Wrapper Helps on the RealDigital Boolean Board

1. **100 MHz System Clock vs. 24 MHz Logic Analyzer (`41.67 ns` sample period):**
   - `clk` on package pin `F14` runs at **100 MHz (`10 ns` period)**.
   - An 8-channel, 24 MHz FX2LA USB logic analyzer samples once every `41.67 ns` — slower than 100 MHz, so it **cannot** sample `F14` directly (would miss 3 of every 4 clock edges).
   - Dividing `100 MHz` down to **`1 MHz`** (`÷100`, `1 µs` period = `24` LA samples/cycle) or **`100 kHz`** (`÷1000`, `10 µs` period = `240` LA samples/cycle) lets the 24 MHz LA resolve every clock edge and the exact **2-cycle pipeline latency** cleanly.

2. **Push-Button Convenience & Bounce on `simd8_top`:**
   - In `06_fpga/constraints/simd8_top.xdc`, `cin_in` maps to `btn0` (`J2`) and `mode_in` maps to `btn1` (`J5`).
   - On the Boolean board, push buttons are **active-high momentary** switches with ~5–20 ms mechanical bounce:
     - For static LED checks at 100 MHz, holding `btn1` (`mode_in = 1`) works, and LEDs settle within `20 ns` after bounce stops, though holding a button while toggling DIP/slide switches is ergonomically awkward.
     - With a debounced **single-step clock** (`btn3` `J1`) or **1 MHz debug clock**, you can also watch Cycle 1 (input capture) and Cycle 2 (output capture) explicitly on both LEDs and the logic analyzer.

3. **2-Pass / Nibble-Muxed 8-Channel Probing:**
   - `cla4_top` has 7 key timing/output signals (`clk_dbg, c0_in, s_out[3:0], c4_out`) + 1 stimulus marker — fits in a single 8-channel capture.
   - `simd8_top` has 13 key signals (`clk_dbg, mode_in, cin_in, c4_out, c8_out, s_out[7:0]`). Using `btn2` (`H2`) as a **nibble-mux selector** (`0`: `s_out[3:0]`, `1`: `s_out[7:4]`) allows capturing **both halves without moving DuPont jumper wires** (see Section 3).

---

## 2. Optional Debug Wrapper Verilog (`simd8_dbg_top.v` Reference)

> Place in a temporary debug project (do **not** overwrite `05_verilog/rtl/simd8_top.v`).

```verilog
`timescale 1ns/1ps

module simd8_dbg_top (
    input  wire       clk_100m,    // F14 (100 MHz board oscillator)
    input  wire [7:0] a_in,        // sw[7:0]
    input  wire [7:0] b_in,        // sw[15:8]
    input  wire       cin_in,      // btn[0] (J2)
    input  wire       mode_in,     // btn[1] (J5)
    input  wire       nibble_sel,  // btn[2] (H2): 0=s_out[3:0], 1=s_out[7:4] on la_s[3:0]
    input  wire       step_btn,    // btn[3] (J1): manual single-step pulse (optional)
    output wire [7:0] s_out,       // led[7:0]
    output wire       c4_out,      // led[8]
    output wire       c8_out,      // led[9]
    output wire [7:0] la_pmod      // 8-channel Logic Analyzer header (JA/J1)
);

    // -------------------------------------------------------------------------
    // 1. 100 MHz -> 1 MHz debug clock divider (50% duty, glitch-free reg out)
    //    Toggle every 50 cycles of 100 MHz -> T = 1000 ns = 1.000 MHz.
    //    (For 100 kHz, change terminal count from 49 to 499 and counter to [8:0].)
    // -------------------------------------------------------------------------
    reg [5:0] div_cnt = 6'd0;
    reg       clk_1m_reg = 1'b0;

    always @(posedge clk_100m) begin
        if (div_cnt == 6'd49) begin
            div_cnt    <= 6'd0;
            clk_1m_reg <= ~clk_1m_reg;
        end else begin
            div_cnt <= div_cnt + 6'd1;
        end
    end

    // Drive divided clock onto global clock tree (BUFG) for clean DUT clocking
    wire clk_dbg;
    BUFG u_dbg_bufg (
        .I(clk_1m_reg),
        .O(clk_dbg)
    );

    // -------------------------------------------------------------------------
    // 2. Unmodified canonical DUT instantiation
    // -------------------------------------------------------------------------
    simd8_top u_dut (
        .clk     (clk_dbg),
        .a_in    (a_in),
        .b_in    (b_in),
        .cin_in  (cin_in),
        .mode_in (mode_in),
        .s_out   (s_out),
        .c4_out  (c4_out),
        .c8_out  (c8_out)
    );

    // -------------------------------------------------------------------------
    // 3. 8-channel Logic Analyzer output bus (nibble-muxed sum for 1-setup probe)
    //    nibble_sel = 0 (btn2 released): la_pmod[7:4] = s_out[3:0]
    //    nibble_sel = 1 (btn2 pressed) : la_pmod[7:4] = s_out[7:4]
    // -------------------------------------------------------------------------
    wire [3:0] s_mux = nibble_sel ? s_out[7:4] : s_out[3:0];

    assign la_pmod[0]   = clk_dbg;   // LA CH0 (D0): 1 MHz clock trigger
    assign la_pmod[1]   = mode_in;   // LA CH1 (D1): SIMD mode (0=8b, 1=2x4b)
    assign la_pmod[2]   = c4_out;    // LA CH2 (D2): Lower 4-bit carry-out
    assign la_pmod[3]   = c8_out;    // LA CH3 (D3): Upper 4-bit carry-out
    assign la_pmod[7:4] = s_mux;     // LA CH4..CH7 (D4..D7): s_out[3:0] or s_out[7:4]

    // Note: step_btn unused in continuous 1 MHz mode; to switch to manual step,
    // debounce step_btn at 100 MHz (20 ms = 2,000,000 cycles) and mux onto BUFGCE.
    wire _unused_ok = &{1'b0, step_btn};

endmodule
```

For `cla4_dbg_top`, the same `1 MHz` `BUFG` divider clocks `cla4_top` directly and maps **all outputs in a single pass** (no `nibble_sel` mux needed):
- `la_pmod[0] = clk_dbg`
- `la_pmod[1] = c0_in`
- `la_pmod[5:2] = s_out[3:0]`
- `la_pmod[6] = c4_out`
- `la_pmod[7] = a_in[0]` (or `b_in[0]` stimulus marker)

---

## 3. Pmod Header XDC Constraint Snippet (`J1` / `J2` on RealDigital Boolean)

On the RealDigital Boolean board (`xc7s50csga324-1`), expansion GPIO headers are provided on two 30-pin dual-row headers (`J1` and `J2`) carrying four 12-pin Pmod-compatible ports at `3.3 V` (`LVCMOS33`), alongside pins `GND` and `VCC3V3`.

**Before synthesizing a debug wrapper**, copy the 8 package pin names (`<PMOD_PIN_0>` .. `<PMOD_PIN_7>`) from your lab's **RealDigital Boolean Master XDC** (`RealDigital Boolean` user manual / master `.xdc`) into the snippet below:

```tcl
## ---------------------------------------------------------------------------
## Optional Debug Wrapper Constraints (DO NOT add to canonical cla4_top/simd8_top)
## ---------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk_100m]
create_clock -name clk_100m -period 10.000 -waveform {0.000 5.000} [get_ports clk_100m]

## Generated 1 MHz debug clock on clk_1m_reg/Q (divide-by-100 from 100 MHz)
create_generated_clock -name clk_dbg -source [get_ports clk_100m] -divide_by 100 [get_pins -hier -filter {NAME =~ *clk_1m_reg_reg/Q}]

## Extra buttons used only by simd8_dbg_top (verified Boolean Master XDC pins)
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports nibble_sel] ;# btn2
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33} [get_ports step_btn]   ;# btn3

## 8-Channel Logic Analyzer Header (replace <PMOD_PIN_*> from lab Boolean Master XDC)
set_property -dict {PACKAGE_PIN <PMOD_PIN_0> IOSTANDARD LVCMOS33} [get_ports {la_pmod[0]}] ;# LA CH0 (clk_dbg)
set_property -dict {PACKAGE_PIN <PMOD_PIN_1> IOSTANDARD LVCMOS33} [get_ports {la_pmod[1]}] ;# LA CH1
set_property -dict {PACKAGE_PIN <PMOD_PIN_2> IOSTANDARD LVCMOS33} [get_ports {la_pmod[2]}] ;# LA CH2
set_property -dict {PACKAGE_PIN <PMOD_PIN_3> IOSTANDARD LVCMOS33} [get_ports {la_pmod[3]}] ;# LA CH3
set_property -dict {PACKAGE_PIN <PMOD_PIN_4> IOSTANDARD LVCMOS33} [get_ports {la_pmod[4]}] ;# LA CH4
set_property -dict {PACKAGE_PIN <PMOD_PIN_5> IOSTANDARD LVCMOS33} [get_ports {la_pmod[5]}] ;# LA CH5
set_property -dict {PACKAGE_PIN <PMOD_PIN_6> IOSTANDARD LVCMOS33} [get_ports {la_pmod[6]}] ;# LA CH6
set_property -dict {PACKAGE_PIN <PMOD_PIN_7> IOSTANDARD LVCMOS33} [get_ports {la_pmod[7]}] ;# LA CH7

## Logic analyzer outputs and slide/button inputs are asynchronous to 100 MHz
set_false_path -to [get_ports {la_pmod[*]}]
```

> **Physical Wiring Safety:** Always connect the logic analyzer's **`GND`** lead to a `GND` pin on the Boolean `J1`/`J2` Pmod block **first**, do **not** connect the Pmod `VCC (3.3 V)` pin to the logic analyzer, and verify `IOSTANDARD LVCMOS33` so output swing matches the analyzer's 3.3 V CMOS input thresholds.
