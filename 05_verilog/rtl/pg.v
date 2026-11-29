// =============================================================================
// File: 05_verilog/rtl/pg.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified 1-to-1 against 02_spice/cla/pg.sp and
//               02_spice/cla/pg0.sp. Added pg0 for bit 0 matching pg0.sp.
//
// PURPOSE
// -------
// This file implements the Propagate/Generate (P/G) block.
// The P/G block is the first stage of the CLA adder. It takes one pair of
// input bits (a_i, b_i) and computes four intermediate signals used by the
// carry and sum stages.
//
// WHAT THE P/G BLOCK COMPUTES
// ----------------------------
// For input bits a and b, the P/G block computes:
//
//   gb  = NOT(a AND b)       [complement of generate, computed by NAND2]
//   tb  = NOT(a OR b)        [complement of "transfer", computed by NOR2]
//         (Note: "transfer" t = a OR b is equivalent to p in the carry equation
//          because  g + p·c = g + t·c  when g=a·b is a subset of t=a+b.
//          The TA's notation uses t for a+b and p for a XOR b.)
//   p   = a XOR b            [propagate, computed as AOI21(a, b, tb) = NOT(aANDb OR NOT(aORb))
//                              = a XNOR b... wait let me re-derive]
//   pb  = NOT(p)             [complement of propagate, computed by INV]
//
// DERIVING p = AOI21(a, b, tb)
// ------------------------------
//   We have tb = NOT(a OR b) = a'·b'  (using De Morgan: NOT(a OR b) = NOT_a AND NOT_b)
//   AOI21(a, b, tb) = NOT(a AND b  OR  tb)
//                   = NOT(a·b  OR  a'·b')
//                   = NOT(XNOR(a,b))
//                   = XOR(a, b)
//                   = p
//   ✓ This confirms that AOI21(a, b, NOT(aORb)) = a XOR b.
//
// WHY NOT USE XOR DIRECTLY?
//   A standard XOR gate requires 4 transistor pairs (8 transistors).
//   The AOI21+INV implementation uses: NAND2(2T) + NOR2(2T) + AOI21(3T) + INV(1T) = 8T
//   but those four gates also produce gb, tb, p, pb simultaneously —
//   we do not need extra gates for the complemented signals.
//
// SIGNAL SUMMARY
// --------------
//   Name | Formula         | Use in later stages
//   -----+-----------------+--------------------
//   gb   | NOT(a AND b)    | Carry chain (inverted generate)
//   tb   | NOT(a OR b)     | Carry chain + used to compute p (inverted transfer)
//   p    | a XOR b         | Sum bit input
//   pb   | NOT(a XOR b)    | Sum bit input (inverted propagate)
//
// MODULE STRUCTURE
// ----------------
// There are TWO versions of the P/G block:
//   pg0 : for bit 0 — also takes c0 and computes c1 directly (carry bit 0 special case)
//         Actually in the reference design, bit 0 uses a separate pg0 that computes
//         gb0, tb0, p0, pb0 exactly like pg, plus the first carry.
//         For simplicity, we have one pg module for bits 0..3.
//   pg  : for bits 1..3 — computes gb, tb, p, pb from a and b only.
//
// In this project, the SAME module is used for all 4 bits.
// =============================================================================

`timescale 1ns/1ps

// =============================================================================
// Module: pg
// Inputs : a, b   — one pair of data input bits
// Outputs: gb, tb, p, pb
// =============================================================================
module pg (
    input  wire a,    // data input bit a_i
    input  wire b,    // data input bit b_i
    output wire gb,   // complement of generate:  gb  = NOT(a AND b)
    output wire tb,   // complement of transfer:   tb  = NOT(a OR b)
    output wire p,    // propagate (XOR):          p   = a XOR b
    output wire pb    // complement of propagate:  pb  = NOT(a XOR b)
);
    // Step 1: gb = NOT(a AND b)
    //   NAND2 gate: gb = NAND(a, b) = NOT(a AND b)
    nand2 Xg (a, b, gb);

    // Step 2: tb = NOT(a OR b)
    //   NOR2 gate: tb = NOR(a, b) = NOT(a OR b)
    nor2  Xt (a, b, tb);

    // Step 3: p = a XOR b, computed as AOI21(a, b, tb)
    //   AOI21(a, b, tb) = NOT(a AND b  OR  tb)
    //                   = NOT(a AND b  OR  NOT(a OR b))
    //                   = NOT(XNOR(a,b))
    //                   = XOR(a,b) = p
    //   Pin order for aoi21: (input_a, input_b, input_c, output_y)
    //   Here: a→a, b→b, c→tb, y→p
    aoi21 Xp (a, b, tb, p);

    // Step 4: pb = NOT(p)
    //   INV gate: pb = NOT(p) = NOT(a XOR b) = XNOR(a,b)
    inv   Xi (p, pb);

endmodule


// =============================================================================
// Module: pg0  (Bit-0 Propagate Block — no gb needed)
// Matches 02_spice/cla/pg0.sp:
//   tb = NOR2(a, b), p = AOI21(a, b, tb), pb = INV(p)
// Bit 0 carry c1 is computed directly from (a0, b0, c0) by MAJ in carry4.
// =============================================================================
module pg0 (
    input  wire a,
    input  wire b,
    output wire tb,
    output wire p,
    output wire pb
);
    nor2  Xt (.a(a), .b(b), .y(tb));
    aoi21 Xp (.a(a), .b(b), .c(tb), .y(p));
    inv   Xi (.a(p), .y(pb));
endmodule
