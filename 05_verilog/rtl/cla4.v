// =============================================================================
// File: 05_verilog/rtl/cla4.v
// Project: 4-bit CLA Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: P. Saidarsan, 2025102047
//
// PURPOSE
// -------
// This is the top-level module for the 4-bit Carry Look-Ahead Adder.
// It wires together the three sub-blocks:
//   1. Four pg blocks  (one per bit) — compute P/G signals
//   2. carry4 block    — compute all 4 carries in parallel
//   3. sum4 block      — compute all 4 sum bits
//
// INTERFACE
// ---------
//   Inputs:
//     a[3:0]  — 4-bit input A (unsigned: values 0..15)
//     b[3:0]  — 4-bit input B (unsigned: values 0..15)
//     c0      — carry input into bit 0 (from a previous stage or external)
//   Outputs:
//     s[3:0]  — 4-bit sum output: s = a + b + c0 (mod 16)
//     c4      — carry out of bit 3 into the next stage (1 if a+b+c0 ≥ 16)
//
// ARITHMETIC CHECK
// -----------------
// The correct arithmetic relationship is:
//   {c4, s[3:0]} = a[3:0] + b[3:0] + c0
// where the left side is a 5-bit number.
// Example: a=0xF (15), b=0x1 (1), c0=0 → {c4,s} = 10000 → c4=1, s=0.
//
// SIGNAL FLOW
// -----------
// Bit i receives:
//   a[i], b[i] → pg[i] → {gb[i], tb[i], p[i], pb[i]}
//                              ↓
//               carry4 ← {gb[3:0], tb[3:0], c0}
//                       → {c1, c2, c3, c4, c1b, c2b, c3b}
//                              ↓
//               sum4 ← {p[3:0], c0, c1, c2, c3}
//                     → s[3:0]
//
// WIRE NAMING CONVENTION
// ----------------------
//   gb[i]  = NOT(a[i] AND b[i])  — complemented generate, bit i
//   tb[i]  = NOT(a[i] OR b[i])   — complemented transfer, bit i
//   p[i]   = a[i] XOR b[i]       — propagate (true), bit i
//   pb[i]  = NOT(a[i] XOR b[i])  — complemented propagate, bit i
//   c_in[i] = carry INTO bit i   — c_in[0]=c0, c_in[1]=c1, etc.
//
// WHY NOT USE `a + b + c0` IN VERILOG?
// --------------------------------------
// The course requires the structural gate-level implementation that mirrors
// the CMOS transistor design. The '+' operator in Verilog would synthesize
// correctly but would not match the CLA architecture gate-for-gate.
// The testbench USES '+' to compute the expected reference output for checking.
// =============================================================================

`timescale 1ns/1ps

module cla4 (
    input  wire [3:0] a,    // 4-bit input A
    input  wire [3:0] b,    // 4-bit input B
    input  wire       c0,   // carry input
    output wire [3:0] s,    // 4-bit sum
    output wire       c4    // carry output
);

    // ----- Internal signals from the 4 PG blocks -----
    // Indexed as [3:0]; bit i produced by pg block i.
    wire [3:0] gb;   // complemented generate: gb[i] = NOT(a[i] AND b[i])
    wire [3:0] tb;   // complemented transfer:  tb[i] = NOT(a[i] OR  b[i])
    wire [3:0] p;    // propagate:              p[i]  = a[i] XOR b[i]
    wire [3:0] pb;   // complemented propagate: pb[i] = NOT(p[i])

    // ----- Internal signals from the carry4 block -----
    wire c1, c2, c3;         // carries into bits 1, 2, 3
    wire c1b, c2b, c3b;      // complements of c1, c2, c3

    // ----- Instantiate 4 P/G blocks (one per bit) -----
    // pg module signature: pg(a, b, gb, tb, p, pb)
    pg Xpg0 (.a(a[0]), .b(b[0]), .gb(gb[0]), .tb(tb[0]), .p(p[0]), .pb(pb[0]));
    pg Xpg1 (.a(a[1]), .b(b[1]), .gb(gb[1]), .tb(tb[1]), .p(p[1]), .pb(pb[1]));
    pg Xpg2 (.a(a[2]), .b(b[2]), .gb(gb[2]), .tb(tb[2]), .p(p[2]), .pb(pb[2]));
    pg Xpg3 (.a(a[3]), .b(b[3]), .gb(gb[3]), .tb(tb[3]), .p(p[3]), .pb(pb[3]));

    // ----- Instantiate carry4 block -----
    // carry4 computes c1,c2,c3,c4 and their complements from {gb,tb,c0}
    carry4 Xcarry (
        .gb(gb),
        .tb(tb),
        .c0(c0),
        .c1(c1),   .c2(c2),   .c3(c3),
        .c4(c4),
        .c1b(c1b), .c2b(c2b), .c3b(c3b)
    );

    // ----- Instantiate sum4 block -----
    // sum4 computes s[i] = p[i] XOR carry_into_bit_i
    // The carry into bit 0 is c0 (the module input).
    // The carries into bits 1,2,3 are c1,c2,c3 from the carry4 block.
    sum4 Xsum (
        .p(p),
        .c({c3, c2, c1, c0}),   // pack carries: c[0]=c0, c[1]=c1, c[2]=c2, c[3]=c3
        .s(s)
    );

endmodule
