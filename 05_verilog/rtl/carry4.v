// =============================================================================
// File: 05_verilog/rtl/carry4.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently rewritten and verified 1-to-1 against
//               02_spice/cla/carry4.sp and 02_spice/lib/cla.sp.
//
// PURPOSE
// -------
// Implements the 4-bit Two-Level Carry Look-Ahead generator (max stack <= 2).
// Replaces the previous ripple-MAJ version with the exact two-level CLA
// topology from 02_spice/cla/carry4.sp:
//
//   c0b = INV(c0)
//   c1b = MAJ(a0, b0, c0)                      c1  = INV(c1b)
//   c2  = OAI21(tb1, c1b, gb1) = g1 + t1*c1    c2b = INV(c2)
//   G21 = OAI21(tb2, gb1, gb2) = g2 + t2*g1    T21 = NOR2(tb2, tb1) = t2*t1
//   G32 = OAI21(tb3, gb2, gb3) = g3 + t3*g2    T32 = NOR2(tb3, tb2) = t3*t2
//   c3b = AOI21(T21, c1, G21)                  c3  = INV(c3b)
//   c4b = AOI21(T32, c2, G32)                  c4  = INV(c4b)
// =============================================================================

`timescale 1ns/1ps

module carry4 (
    input  wire       a0,    // bit 0 input A
    input  wire       b0,    // bit 0 input B
    input  wire       c0,    // carry into bit 0
    input  wire [3:1] gb,    // complemented generate gb[i] = ~(a[i] & b[i]), i=1..3
    input  wire [3:1] tb,    // complemented transfer tb[i] = ~(a[i] | b[i]), i=1..3
    output wire       c0b,   // NOT(c0)
    output wire       c1b,   // NOT(c1)
    output wire       c1,    // carry into bit 1
    output wire       c2b,   // NOT(c2)
    output wire       c2,    // carry into bit 2
    output wire       c3b,   // NOT(c3)
    output wire       c3,    // carry into bit 3
    output wire       c4     // carry out of the 4-bit block
);
    wire g21, t21;
    wire g32, t32;
    wire c4b;

    // Input carry complement
    inv   Xi0  (.a(c0),    .y(c0b));

    // Bit 1 carry via mirror majority gate + inverter
    maj   Xm   (.a(a0),    .b(b0),    .c(c0),    .y(c1b));
    inv   Xi1  (.a(c1b),   .y(c1));

    // Bit 2 carry via OAI21 + inverter
    oai21 Xo2  (.a(tb[1]), .b(c1b),   .c(gb[1]), .y(c2));
    inv   Xi2  (.a(c2),    .y(c2b));

    // 2-bit group generate and transfer signals
    oai21 Xg21 (.a(tb[2]), .b(gb[1]), .c(gb[2]), .y(g21));
    nor2  Xt21 (.a(tb[2]), .b(tb[1]), .y(t21));
    oai21 Xg32 (.a(tb[3]), .b(gb[2]), .c(gb[3]), .y(g32));
    nor2  Xt32 (.a(tb[3]), .b(tb[2]), .y(t32));

    // Bit 3 carry and block carry-out via two-level look-ahead
    aoi21 Xa3  (.a(t21),   .b(c1),    .c(g21),   .y(c3b));
    inv   Xi3  (.a(c3b),   .y(c3));

    aoi21 Xa4  (.a(t32),   .b(c2),    .c(g32),   .y(c4b));
    inv   Xi4  (.a(c4b),   .y(c4));

endmodule
