// =============================================================================
// File   : verilog/simd_adder_8bit.v
// Module : simd_adder_8bit
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: P. Saidarsan, 2025102047
//
// WHAT THIS MODULE DOES
// ─────────────────────
// An 8-bit adder that is reconfigurable between two operating modes:
//
//   Mode 0 (SIMD_MODE = 0): One 8-bit addition
//     {C8, S[7:0]} = A[7:0] + B[7:0] + Cin
//     The two 4-bit CLA blocks cooperate as a single 8-bit adder.
//     Carry from the lower block (C4) flows into the upper block.
//
//   Mode 1 (SIMD_MODE = 1): Two independent 4-bit additions
//     {C4, S[3:0]} = A[3:0] + B[3:0] + Cin   (lower half)
//     {C8, S[7:4]} = A[7:4] + B[7:4] + 0     (upper half, no carry in)
//     The carry between the blocks is forced to zero by the carry_gate.
//     Both additions happen simultaneously (SIMD = one instruction, two data).
//
// WHY IS THIS CALLED SIMD?
// ─────────────────────────
// SIMD = Single Instruction, Multiple Data.
// The "instruction" is ADD. In Mode 1, the same ADD instruction applies to
// two independent 4-bit data items at once using the same hardware, doubling
// the throughput for 4-bit data at the cost of one gate (the carry_gate).
// This is used in signal processing, image processing, and packed arithmetic.
//
// MODULE HIERARCHY
// ─────────────────
//   simd_adder_8bit
//   ├── CLA0  : cla_4bit  (lower 4 bits: A[3:0], B[3:0], Cin)
//   ├── CLA1  : cla_4bit  (upper 4 bits: A[7:4], B[7:4], Cin_hi)
//   └── CGATE : carry_gate (computes Cin_hi from C4 and SIMD_MODE)
//
// NO ARITHMETIC OPERATORS IN THIS FILE
// ─────────────────────────────────────
// The '+' operator is never used here. All arithmetic is delegated to
// cla_4bit instances which use explicit boolean equations.
//
// ─────────────────────────────────────────────────────────────────────────────
// PORT DESCRIPTIONS
// ─────────────────────────────────────────────────────────────────────────────
//
//  Input ports:
//
//   A[7:0]     : 8-bit input operand A
//                A[3:0] = lower nibble (goes to CLA0)
//                A[7:4] = upper nibble (goes to CLA1)
//
//   B[7:0]     : 8-bit input operand B
//                B[3:0] = lower nibble (goes to CLA0)
//                B[7:4] = upper nibble (goes to CLA1)
//
//   Cin        : carry input into the lower CLA (CLA0)
//                In a chain of adders this would be the carry from the
//                previous stage. For a standalone add, Cin = 0.
//
//   SIMD_MODE  : operating mode selector
//                0 → 8-bit addition  (carry gate transparent)
//                1 → two 4-bit adds  (carry gate blocked)
//
//  Output ports:
//
//   S[7:0]     : 8-bit sum result
//                S[3:0] = lower 4 bits (from CLA0)
//                S[7:4] = upper 4 bits (from CLA1)
//
//   C4         : carry out of CLA0 (the lower 4-bit block)
//                Mode 0: intermediate carry (passes through carry_gate to CLA1)
//                Mode 1: carry out of the LOWER 4-bit independent addition
//                        (this is the "Cout" of the first 4-bit operation)
//
//   C8         : carry out of CLA1 (the upper 4-bit block)
//                Mode 0: the FINAL carry out of the full 8-bit addition
//                        {C8, S[7:0]} = A + B + Cin  when SIMD_MODE = 0
//                Mode 1: carry out of the UPPER 4-bit independent addition
//                        {C8, S[7:4]} = A[7:4] + B[7:4] + 0
//
// WHY EXPOSE BOTH C4 AND C8?
// ──────────────────────────
// In Mode 1, both carry outputs are meaningful and independent results.
// In Mode 0, only C8 is the "final" carry — but C4 is still exposed for
// observability (useful for debugging and for understanding the internal
// carry propagation in SPICE and MAGIC).
//
// =============================================================================

`timescale 1ns / 1ps

module simd_adder_8bit (
    input  wire [7:0] A,          // 8-bit operand A
    input  wire [7:0] B,          // 8-bit operand B
    input  wire       Cin,        // carry into lower block
    input  wire       SIMD_MODE,  // 0 = 8-bit add, 1 = two 4-bit adds

    output wire [7:0] S,          // 8-bit sum
    output wire       C4,         // carry out of lower CLA (CLA0)
    output wire       C8          // carry out of upper CLA (CLA1)
);

    // =========================================================================
    // INTERNAL SIGNAL DECLARATIONS
    // =========================================================================

    // Cin_hi : carry INTO the upper CLA (CLA1)
    // This is computed by carry_gate from C4 and SIMD_MODE.
    // It is the ONLY connection between the two CLA blocks.
    wire Cin_hi;


    // =========================================================================
    // INSTANCE 1 — CLA0 : lower 4-bit adder
    // =========================================================================
    //
    // CLA0 adds the lower nibbles: A[3:0] + B[3:0] + Cin
    //
    // Port connections (named style — safer than positional):
    //   .A(A[3:0])  : connects CLA0's 4-bit 'A' port to the lower nibble of A
    //   .B(B[3:0])  : connects CLA0's 4-bit 'B' port to the lower nibble of B
    //   .Cin(Cin)   : connects CLA0's carry input to this module's Cin
    //   .S(S[3:0])  : CLA0's sum output drives the lower 4 bits of S
    //   .Cout(C4)   : CLA0's carry output becomes this module's C4 output
    //                 (and also feeds into the carry_gate)
    //
    // Note: the Verilog bit-select A[3:0] picks bits 3,2,1,0 from the 8-bit
    // bus A[7:0]. This is a pure wiring operation — no logic, no delay.

    cla_4bit CLA0 (
        .A   (A[3:0]),   // lower nibble of A → CLA0's 4-bit input
        .B   (B[3:0]),   // lower nibble of B → CLA0's 4-bit input
        .Cin (Cin),      // external carry in  → CLA0's carry input
        .S   (S[3:0]),   // CLA0 sum           → lower 4 bits of output S
        .Cout(C4)        // CLA0 carry out     → C4 output AND carry_gate input
    );


    // =========================================================================
    // INSTANCE 2 — CGATE : carry gating module
    // =========================================================================
    //
    // CGATE decides whether C4 flows into CLA1 or is blocked.
    //
    // Port connections:
    //   .C4_lo    (C4)        : receives the carry out of CLA0
    //   .SIMD_MODE(SIMD_MODE) : receives the mode control signal
    //   .Cin_hi   (Cin_hi)    : drives the carry input of CLA1
    //
    // Equation inside carry_gate:  Cin_hi = C4 & ~SIMD_MODE

    carry_gate CGATE (
        .C4_lo    (C4),        // carry from lower block
        .SIMD_MODE(SIMD_MODE), // mode control
        .Cin_hi   (Cin_hi)     // gated carry to upper block
    );


    // =========================================================================
    // INSTANCE 3 — CLA1 : upper 4-bit adder
    // =========================================================================
    //
    // CLA1 adds the upper nibbles: A[7:4] + B[7:4] + Cin_hi
    //
    // Port connections:
    //   .A(A[7:4])    : upper nibble of A. Verilog bit-select [7:4] picks
    //                   bits 7,6,5,4 from the 8-bit bus A[7:0].
    //   .B(B[7:4])    : upper nibble of B
    //   .Cin(Cin_hi)  : carry from carry_gate (C4 or 0 depending on SIMD_MODE)
    //   .S(S[7:4])    : CLA1 sum → upper 4 bits of output S
    //   .Cout(C8)     : CLA1 carry out → C8 output
    //
    // HOW S[7:4] AND S[3:0] COMBINE:
    //   S is declared as a single 8-bit output wire [7:0].
    //   CLA0 drives S[3:0] and CLA1 drives S[7:4].
    //   Verilog allows different module instances to drive different bits of
    //   the same bus, as long as no bit is driven by two sources simultaneously.

    cla_4bit CLA1 (
        .A   (A[7:4]),   // upper nibble of A → CLA1's 4-bit input
        .B   (B[7:4]),   // upper nibble of B → CLA1's 4-bit input
        .Cin (Cin_hi),   // gated carry from carry_gate
        .S   (S[7:4]),   // CLA1 sum → upper 4 bits of output S
        .Cout(C8)        // CLA1 carry out → C8 output (final carry in mode 0)
    );


endmodule

// =============================================================================
// CONNECTION SUMMARY
// =============================================================================
//
// Mode 0 (SIMD_MODE = 0):
//   A[3:0], B[3:0], Cin → CLA0 → S[3:0], C4
//                                        C4 → CGATE → Cin_hi = C4
//   A[7:4], B[7:4], Cin_hi=C4  → CLA1 → S[7:4], C8
//   Result: {C8, S[7:0]} = A[7:0] + B[7:0] + Cin
//
// Mode 1 (SIMD_MODE = 1):
//   A[3:0], B[3:0], Cin → CLA0 → S[3:0], C4
//                                        C4 → CGATE → Cin_hi = 0
//   A[7:4], B[7:4], Cin_hi=0   → CLA1 → S[7:4], C8
//   Lower: {C4, S[3:0]} = A[3:0] + B[3:0] + Cin
//   Upper: {C8, S[7:4]} = A[7:4] + B[7:4] + 0
// =============================================================================
