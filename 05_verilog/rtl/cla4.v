// =============================================================================
// File: 05_verilog/rtl/cla4.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified and updated 1-to-1 against
//               02_spice/cla/cla4.sp and 02_spice/lib/cla.sp.
//
// PURPOSE
// -------
// Structural top-level module for the combinational 4-bit Carry Look-Ahead Adder.
// Matches 02_spice/cla/cla4.sp instance-for-instance:
//   - Xpg0      : pg0 for bit 0 (no gb0 needed)
//   - Xpg1..3   : pg for bits 1..3
//   - Xcarry    : two-level look-ahead carry4
//   - Xsum      : AOI22-based sum4
// =============================================================================

`timescale 1ns/1ps

module cla4 (
    input  wire [3:0] a,    // 4-bit input A
    input  wire [3:0] b,    // 4-bit input B
    input  wire       c0,   // carry input
    output wire [3:0] s,    // 4-bit sum
    output wire       c4    // carry output
);

    wire       tb0;
    wire [3:1] gb;
    wire [3:1] tb;
    wire [3:0] p;
    wire [3:0] pb;

    wire c0b, c1, c1b, c2, c2b, c3, c3b;

    pg0 Xpg0 (.a(a[0]), .b(b[0]), .tb(tb0), .p(p[0]), .pb(pb[0]));
    pg  Xpg1 (.a(a[1]), .b(b[1]), .gb(gb[1]), .tb(tb[1]), .p(p[1]), .pb(pb[1]));
    pg  Xpg2 (.a(a[2]), .b(b[2]), .gb(gb[2]), .tb(tb[2]), .p(p[2]), .pb(pb[2]));
    pg  Xpg3 (.a(a[3]), .b(b[3]), .gb(gb[3]), .tb(tb[3]), .p(p[3]), .pb(pb[3]));

    carry4 Xcarry (
        .a0(a[0]),
        .b0(b[0]),
        .c0(c0),
        .gb(gb[3:1]),
        .tb(tb[3:1]),
        .c0b(c0b),
        .c1b(c1b),
        .c1(c1),
        .c2b(c2b),
        .c2(c2),
        .c3b(c3b),
        .c3(c3),
        .c4(c4)
    );

    sum4 Xsum (
        .p(p),
        .pb(pb),
        .c({c3, c2, c1, c0}),
        .cb({c3b, c2b, c1b, c0b}),
        .s(s)
    );

endmodule
