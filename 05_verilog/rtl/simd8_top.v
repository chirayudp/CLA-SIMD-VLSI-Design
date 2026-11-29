// =============================================================================
// File: 05_verilog/rtl/simd8_top.v
// Project: SIMD 8-bit Reconfigurable Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified registered wrapper around simd8
//               (18 input DFFs: a_in[7:0], b_in[7:0], cin_in, mode_in;
//               10 output DFFs: s_out[7:0], c4_out, c8_out).
//
// PURPOSE
// -------
// Registered (sequential) top-level for the 8-bit SIMD adder.
// Same architecture as cla4_top but for the 8-bit block.
//
// PER TA CLARIFICATION
// ---------------------
// "8 bit cla is also a pure combinational block, once that's done then u can
//  have the 8 bit dff registers back and forth."
// So the simd8 block itself has NO flip-flops; they are added here in simd8_top.
//
// INTERFACE
// ---------
//   clk        : clock
//   a_in       : 8-bit input A
//   b_in       : 8-bit input B
//   cin_in     : carry input (into the lower 4-bit block CLA0)
//   mode_in    : SIMD mode control (0=8-bit, 1=two 4-bit)
//   s_out      : registered 8-bit sum
//   c4_out     : registered carry out of lower block
//   c8_out     : registered carry out of upper block (= overall carry out in mode 0)
// =============================================================================

`timescale 1ns/1ps

module simd8_top (
    input  wire       clk,
    input  wire [7:0] a_in,
    input  wire [7:0] b_in,
    input  wire       cin_in,
    input  wire       mode_in,
    output wire [7:0] s_out,
    output wire       c4_out,
    output wire       c8_out
);

    // ---- Internal registered inputs ----
    wire [7:0] a_reg, b_reg;
    wire       cin_reg, mode_reg;

    // ---- Internal combinational outputs ----
    wire [7:0] s_comb;
    wire       c4_comb, c8_comb;

    // ---- Input registers ----
    dff_n #(.WIDTH(8)) reg_a    (.clk(clk), .d(a_in),    .q(a_reg));
    dff_n #(.WIDTH(8)) reg_b    (.clk(clk), .d(b_in),    .q(b_reg));
    dff              reg_cin  (.clk(clk), .d(cin_in),  .q(cin_reg));
    dff              reg_mode (.clk(clk), .d(mode_in), .q(mode_reg));

    // ---- SIMD8 combinational core ----
    simd8 u_simd8 (
        .a(a_reg),
        .b(b_reg),
        .cin(cin_reg),
        .simd_mode(mode_reg),
        .s(s_comb),
        .c4(c4_comb),
        .c8(c8_comb)
    );

    // ---- Output registers ----
    dff_n #(.WIDTH(8)) reg_s   (.clk(clk), .d(s_comb),  .q(s_out));
    dff              reg_c4  (.clk(clk), .d(c4_comb), .q(c4_out));
    dff              reg_c8  (.clk(clk), .d(c8_comb), .q(c8_out));

endmodule
