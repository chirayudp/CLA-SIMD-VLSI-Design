// =============================================================================
// File   : verilog/carry_gate.v
// Module : carry_gate
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: P. Saidarsan, 2025102047
//
// WHAT THIS MODULE DOES
// ─────────────────────
// The carry_gate module is the SIMD switch. It sits between the two 4-bit
// CLA blocks and decides whether the carry out of the lower block is
// allowed to flow into the upper block.
//
// WHY A SEPARATE MODULE?
// ─────────────────────
// Isolating this logic into its own module has two advantages:
//   1. Clarity: the gating decision is in one place, easy to audit.
//   2. CMOS correspondence: in the transistor-level design (Stage 3),
//      this gate will be a physical cell — INV + NAND2 + INV — with its own
//      layout cell in MAGIC. Having it as a Verilog module keeps the RTL
//      and the SPICE hierarchy parallel.
//
// THE GATING EQUATION
// ───────────────────
// Mathematical form:
//   Cin_hi = C4_lo  AND  (NOT SIMD_MODE)
//
// Truth table:
//   SIMD_MODE | C4_lo | Cin_hi | Meaning
//   ──────────┼───────┼────────┼───────────────────────────────────────
//       0     |   0   |   0    | 8-bit mode, lower block had no carry
//       0     |   1   |   1    | 8-bit mode, lower carry propagates up
//       1     |   0   |   0    | SIMD mode, carry blocked (irrelevant)
//       1     |   1   |   0    | SIMD mode, carry blocked
//
// When SIMD_MODE = 0 (8-bit addition):
//   The two CLA blocks form a single 8-bit adder. C4_lo must flow into CLA1
//   as its carry input, exactly as it would in a ripple-carry adder's
//   inter-block connection. The gate is transparent to C4_lo.
//
// When SIMD_MODE = 1 (two independent 4-bit adds):
//   CLA1 must behave as if Cin = 0, regardless of what CLA0 produced.
//   The gate forces Cin_hi = 0, making the upper 4-bit addition independent.
//   CLA0 and CLA1 now compute two separate 4-bit sums simultaneously:
//     lower result: {C4_lo, S[3:0]} = A[3:0] + B[3:0] + Cin
//     upper result: {C8,    S[7:4]} = A[7:4] + B[7:4] + 0
//
// VERILOG OPERATOR
// ────────────────
//   &   = bitwise AND (for 1-bit wires this is the same as logical AND)
//   ~   = bitwise NOT (for 1-bit wires this is the same as logical NOT)
//
// The single assign statement directly corresponds to the equation above.
// No '+', no subtraction, no conditional operator.
//
// =============================================================================

`timescale 1ns / 1ps

module carry_gate (
    input  wire C4_lo,    // carry OUT of lower CLA (CLA0's Cout)
                          // This is a 1-bit signal: 1 if A[3:0]+B[3:0]+Cin ≥ 16

    input  wire SIMD_MODE, // operating mode selector
                           // 0 = 8-bit addition (carry flows through)
                           // 1 = two independent 4-bit additions (carry blocked)

    output wire Cin_hi    // carry INTO upper CLA (CLA1's Cin)
                          // This is what the carry_gate computes and delivers
);

    // =========================================================================
    // CARRY GATING LOGIC
    // =========================================================================
    //
    // Equation:  Cin_hi = C4_lo AND NOT(SIMD_MODE)
    //
    // In Verilog: ~ is bitwise NOT, & is bitwise AND.
    // For 1-bit signals, these are equivalent to logical NOT and logical AND.
    //
    // This one line is the entire SIMD reconfigurability mechanism.
    // In CMOS (Stage 3), it will be: NOT(SIMD_MODE) → NAND2(C4_lo, NOT) → NOT
    // which keeps the series transistor stack at ≤ 2.

    assign Cin_hi = C4_lo & (~SIMD_MODE);

endmodule
