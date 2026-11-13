// =============================================================================
// File: 05_verilog/rtl/simd8.v
// Project: SIMD 8-bit Reconfigurable Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: P. Saidarsan, 2025102047
//
// PURPOSE
// -------
// This module implements the 8-bit SIMD (Single Instruction, Multiple Data)
// reconfigurable adder using two 4-bit CLA blocks.
//
// WHAT IS SIMD HERE?
// ------------------
// In SIMD mode, one piece of hardware performs the same operation on
// multiple data items simultaneously. Here:
//   - simd_mode = 0: The two 4-bit blocks work TOGETHER as one 8-bit adder.
//     Carry from the lower 4 bits (CLA0) flows into the upper 4 bits (CLA1).
//     Result: {c8, s[7:0]} = a[7:0] + b[7:0] + cin
//
//   - simd_mode = 1: The two 4-bit blocks work INDEPENDENTLY as two separate
//     4-bit adders. The carry between them is FORCED TO ZERO.
//     Result:
//       {c4, s[3:0]} = a[3:0] + b[3:0] + cin   (lower half)
//       {c8, s[7:4]} = a[7:4] + b[7:4] + 0     (upper half, no carry in)
//
// WHY IS THIS USEFUL?
// -------------------
// In image or signal processing, you often operate on 8-bit data as two
// independent 4-bit values. With simd_mode=1, one adder performs two 4-bit
// additions per cycle instead of one 8-bit addition — doubling throughput
// for 4-bit data at no extra hardware cost (just one mux/gate on the carry).
//
// CARRY GATING
// ------------
// The key to SIMD is the "carry gate" that controls whether c4 flows into CLA1.
//
//   cin1 = c4   AND   NOT(simd_mode)
//
// When simd_mode=0: cin1 = c4 AND 1 = c4   → 8-bit mode
// When simd_mode=1: cin1 = c4 AND 0 = 0    → independent 4-bit mode
//
// Implementation with static CMOS (stack = 2):
//   Step 1: mode_n = NOT(simd_mode)        — INV gate
//   Step 2: cg_n   = NOT(c4 AND mode_n)    — NAND2 gate
//   Step 3: cin1   = NOT(cg_n)             — INV gate
//
// Verification:
//   cin1 = NOT(NOT(c4 AND NOT(simd_mode)))
//        = c4 AND NOT(simd_mode)   ✓
//
// WHY THREE GATES (not one AND)?
// --------------------------------
// In static CMOS, an AND gate is built as NAND followed by INV — always 2 gates.
// A NAND is faster than AND because NAND is a natural CMOS output (complementing
// is "free" in CMOS since the circuit is naturally inverting).
// Using NAND2(c4, mode_n) + INV gives AND in 2 gates, with max series stack = 2.
//
// BLOCK DIAGRAM
// -------------
//
//  cin ─────────────────────────────┐
//  a[3:0] ─→ ┌─────────┐           ↓    ┌──────────┐
//  b[3:0] ─→ │  CLA0   │──→ c4 ──→ INV+NAND+INV ──→ │  CLA1    │──→ c8
//             │ (4-bit) │          cin1  │ (4-bit)  │
//             └─────────┘               └──────────┘
//                 ↓ s[3:0]                  ↓ s[7:4]
//
//  simd_mode ──────────────────────→ (controls carry gate)
//
// INTERFACE
// ---------
//   a[7:0]    : 8-bit input A
//   b[7:0]    : 8-bit input B
//   cin       : carry input (goes into CLA0 only)
//   simd_mode : 0=8-bit mode, 1=independent 4-bit mode
//   s[7:0]    : 8-bit sum output
//   c4        : carry out of CLA0 (useful to observe)
//   c8        : carry out of CLA1 (final carry out)
//
// NOTE: There are NO flip-flops in this module. Per the TA's clarification,
// the 8-bit block is a pure combinational block. Registers are placed around
// it in simd8_top.v.
// =============================================================================

`timescale 1ns/1ps

module simd8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,   // 0 = 8-bit add, 1 = two 4-bit adds
    output wire [7:0] s,
    output wire       c4,          // carry out of CLA0 (lower 4 bits)
    output wire       c8           // carry out of CLA1 (upper 4 bits)
);

    // ----- Internal carry gate signals -----
    wire mode_n;   // NOT(simd_mode)
    wire cg_n;     // NOT(c4 AND mode_n) = NAND(c4, mode_n)
    wire cin1;     // carry into CLA1 = c4 AND NOT(simd_mode)

    // ----- CLA0: lower 4-bit adder -----
    // Takes a[3:0], b[3:0], and cin as the initial carry.
    // Produces s[3:0] and c4.
    cla4 u_cla0 (
        .a(a[3:0]),
        .b(b[3:0]),
        .c0(cin),
        .s(s[3:0]),
        .c4(c4)
    );

    // ----- Carry gate: cin1 = c4 AND NOT(simd_mode) -----
    // Three static-CMOS gates, each with max stack = 2:

    // Step 1: mode_n = NOT(simd_mode)
    inv  u_mi (.a(simd_mode), .y(mode_n));

    // Step 2: cg_n = NOT(c4 AND mode_n)   [NAND2 gate]
    nand2 u_cg (.a(c4), .b(mode_n), .y(cg_n));

    // Step 3: cin1 = NOT(cg_n) = c4 AND NOT(simd_mode)
    inv  u_ci (.a(cg_n), .y(cin1));

    // ----- CLA1: upper 4-bit adder -----
    // Takes a[7:4], b[7:4], and cin1 (gated carry) as input.
    // Produces s[7:4] and c8.
    cla4 u_cla1 (
        .a(a[7:4]),
        .b(b[7:4]),
        .c0(cin1),
        .s(s[7:4]),
        .c4(c8)
    );

endmodule
