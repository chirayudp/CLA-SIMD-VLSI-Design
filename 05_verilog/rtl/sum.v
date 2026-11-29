// =============================================================================
// File: 05_verilog/rtl/sum.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently rewritten and verified 1-to-1 against
//               02_spice/cla/sum.sp and 02_spice/lib/cla.sp.
//
// PURPOSE
// -------
// Implements the 1-bit and 4-bit Sum blocks matching 02_spice/cla/sum.sp:
//   s = AOI22(pb, cb, p, c) = NOT((pb & cb) | (p & c)) = p XOR c
// where pb = NOT(p) and cb = NOT(c).
// =============================================================================

`timescale 1ns/1ps

module sum1 (
    input  wire pb,   // NOT(p) from pg/pg0 block
    input  wire cb,   // NOT(c) from carry4 block
    input  wire p,    // propagate = a XOR b
    input  wire c,    // carry into this bit
    output wire s     // sum bit = p XOR c
);
    aoi22 Xx (.a(pb), .b(cb), .c(p), .d(c), .y(s));
endmodule


module sum4 (
    input  wire [3:0] p,    // propagate bits from pg0/pg blocks
    input  wire [3:0] pb,   // complemented propagate bits
    input  wire [3:0] c,    // carries into bits 0..3: {c3, c2, c1, c0}
    input  wire [3:0] cb,   // complemented carries: {c3b, c2b, c1b, c0b}
    output wire [3:0] s     // 4-bit sum output
);
    sum1 Xs0 (.pb(pb[0]), .cb(cb[0]), .p(p[0]), .c(c[0]), .s(s[0]));
    sum1 Xs1 (.pb(pb[1]), .cb(cb[1]), .p(p[1]), .c(c[1]), .s(s[1]));
    sum1 Xs2 (.pb(pb[2]), .cb(cb[2]), .p(p[2]), .c(c[2]), .s(s[2]));
    sum1 Xs3 (.pb(pb[3]), .cb(cb[3]), .p(p[3]), .c(c[3]), .s(s[3]));
endmodule
