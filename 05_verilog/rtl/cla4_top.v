// =============================================================================
// File: 05_verilog/rtl/cla4_top.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified 1-to-1 against 02_spice/integration/cla4_reg.sp
//               (9 input DFFs, combinational cla4 core, 5 output DFFs; Fig. 1(i)).
//
// PURPOSE
// -------
// Registered (sequential) top-level module for the 4-bit CLA adder.
// This is the full Fig. 1(i) circuit from the handout:
//
//   INPUT REGISTERS → CLA4 (combinational) → OUTPUT REGISTERS
//
// ARCHITECTURE
// ------------
// The handout (Fig. 1(i)) requires:
//   - Input DFFs:  Register a[3:0], b[3:0], and c0 on the rising clock edge.
//   - CLA4 block:  Pure combinational logic, no memory.
//   - Output DFFs: Register s[3:0] and c4 on the next rising clock edge.
//
// The timing diagram looks like:
//
//   clk:    ___/‾‾‾\___/‾‾‾\___/‾‾‾\___
//                    ↑           ↑
//           Inputs   │           │  Outputs
//           captured │           │  captured
//
// TIMING BUDGET (determines maximum clock frequency)
// ---------------------------------------------------
// In one clock period T, the following must all complete:
//   1. tclk-q : clock-to-Q delay of the input DFFs
//   2. tpd    : propagation delay through the CLA4 combinational logic
//   3. tsetup : setup time of the output DFFs
//
// Maximum frequency:  fmax = 1 / (tclk-q + tpd,max + tsetup)
//   (thold does NOT limit fmax; it constrains minimum clock period for hold
//    but that is a different constraint.)
//
// INTERFACE
// ---------
//   clk     : system clock (positive-edge triggered)
//   a_in    : 4-bit input A (registered on rising edge)
//   b_in    : 4-bit input B (registered on rising edge)
//   c0_in   : carry input   (registered on rising edge; TA: "preferably registered")
//   s_out   : 4-bit registered sum output
//   c4_out  : registered carry output
// =============================================================================

`timescale 1ns/1ps

module cla4_top (
    input  wire       clk,    // system clock
    input  wire [3:0] a_in,   // raw 4-bit input A
    input  wire [3:0] b_in,   // raw 4-bit input B
    input  wire       c0_in,  // raw carry input
    output wire [3:0] s_out,  // registered 4-bit sum
    output wire       c4_out  // registered carry out
);

    // ---- Internal signals between registers and CLA4 ----
    wire [3:0] a_reg;   // registered A (output of input DFFs for A)
    wire [3:0] b_reg;   // registered B
    wire       c0_reg;  // registered carry in
    wire [3:0] s_comb;  // combinational sum (from CLA4, before output DFF)
    wire       c4_comb; // combinational carry out (from CLA4)

    // ---- Input registers ----
    // dff_n is a parameterized N-bit register (N=4 for the data buses)
    dff_n #(.WIDTH(4)) reg_a  (.clk(clk), .d(a_in),  .q(a_reg));
    dff_n #(.WIDTH(4)) reg_b  (.clk(clk), .d(b_in),  .q(b_reg));
    dff              reg_c0  (.clk(clk), .d(c0_in), .q(c0_reg));

    // ---- Combinational CLA4 block ----
    cla4 u_cla4 (
        .a(a_reg),
        .b(b_reg),
        .c0(c0_reg),
        .s(s_comb),
        .c4(c4_comb)
    );

    // ---- Output registers ----
    dff_n #(.WIDTH(4)) reg_s   (.clk(clk), .d(s_comb),  .q(s_out));
    dff              reg_c4  (.clk(clk), .d(c4_comb), .q(c4_out));

endmodule
