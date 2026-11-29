// =============================================================================
// File: 05_verilog/rtl/gates.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified 1-to-1 against 02_spice/gates/*.sp and
//               02_spice/lib/{cla,simd}.sp (static CMOS topology, stack <= 2).
//               Added cgate module matching 02_spice/gates/cgate.sp.
//
// PURPOSE
// -------
// This file defines the six primitive CMOS gate types used by the CLA adder.
// Each Verilog module here corresponds exactly to one CMOS cell in the
// transistor-level SPICE netlist (02_spice/lib/).
//
// WHY STRUCTURAL VERILOG?
// -----------------------
// The course requires that the Verilog architecture match the CMOS transistor
// design gate-for-gate. We therefore write "structural" Verilog: each module
// instantiates lower-level modules instead of using arithmetic operators (+, ^).
// This is different from "behavioural" Verilog where you would write
//   assign sum = a + b;
// Structural Verilog is slower to write but maps 1:1 to real hardware.
//
// TIMESCALE
// ---------
// `timescale 1ns/1ps means:
//   - 1ns  = time unit  (numbers like #10 mean 10 nanoseconds)
//   - 1ps  = time precision (smallest time step the simulator tracks)
// All testbenches must include the same timescale directive.
//
// GATE LIBRARY
// ------------
// The following gates are defined below (in order of complexity):
//   inv    : y = NOT a                           (1 transistor pair)
//   nand2  : y = NOT(a AND b)                    (2 transistor pairs)
//   nor2   : y = NOT(a OR b)                     (2 transistor pairs)
//   aoi21  : y = NOT(a AND b  OR  c)             (3 transistor pairs, stack=2)
//   oai21  : y = NOT((a OR b) AND c)             (3 transistor pairs, stack=2)
//   aoi22  : y = NOT(a AND b  OR  c AND d)       (4 transistor pairs, stack=2)
//   maj    : y = NOT(majority(a,b,c))            (mirror carry gate)
//
// STACK CONSTRAINT
// ----------------
// All gates are designed with a maximum series-transistor stack of 2.
// A "stack" of transistors in series acts like resistors in series:
//   total resistance = R1 + R2 + ...
// More resistance means slower charging/discharging of the output node.
// Stack of 2 is a sweet spot: complex enough to combine operations, but
// fast enough that we do not need to oversize transistors aggressively.
//
// =============================================================================

`timescale 1ns/1ps

// =============================================================================
// Module: inv
// Function: y = NOT a
// CMOS circuit: 1 PMOS (pull-up) + 1 NMOS (pull-down)
//   When a=0: PMOS ON, NMOS OFF → y is pulled to VDD → y=1
//   When a=1: PMOS OFF, NMOS ON → y is pulled to GND → y=0
// Verilog primitive: "not" is a built-in Verilog gate
// =============================================================================
module inv (
    input  wire a,   // logic input
    output wire y    // logic output: y = NOT a
);
    not (y, a);      // Verilog's built-in "not" primitive: (output, input)
endmodule


// =============================================================================
// Module: nand2
// Function: y = NOT(a AND b)
// CMOS circuit:
//   Pull-up network : PMOS_A in PARALLEL with PMOS_B  (either one OFF → y=1)
//   Pull-down network: NMOS_A in SERIES  with NMOS_B  (both ON  → y=0)
// Truth table:
//   a b | y
//   0 0 | 1
//   0 1 | 1
//   1 0 | 1
//   1 1 | 0
// Why NAND, not AND? Static CMOS naturally inverts. An AND gate would need
// a NAND followed by an inverter — two stages, more delay. NAND is faster.
// =============================================================================
module nand2 (
    input  wire a,
    input  wire b,
    output wire y    // y = NOT(a AND b)
);
    nand (y, a, b);  // Verilog's built-in "nand" primitive
endmodule


// =============================================================================
// Module: nor2
// Function: y = NOT(a OR b)
// CMOS circuit:
//   Pull-up network : PMOS_A in SERIES   with PMOS_B  (both OFF → y=1)
//   Pull-down network: NMOS_A in PARALLEL with NMOS_B (either ON  → y=0)
// Truth table:
//   a b | y
//   0 0 | 1
//   0 1 | 0
//   1 0 | 0
//   1 1 | 0
// NOR is the dual of NAND. PMOS is in series for NOR, NMOS is in series for NAND.
// Because PMOS is naturally slower (lower mobility than NMOS), NOR with series
// PMOS is slower than NAND with series NMOS for the same transistor widths.
// =============================================================================
module nor2 (
    input  wire a,
    input  wire b,
    output wire y    // y = NOT(a OR b)
);
    nor (y, a, b);   // Verilog's built-in "nor" primitive
endmodule


// =============================================================================
// Module: aoi21  (AND-OR-INVERT 2-1)
// Function: y = NOT( a AND b  OR  c )
//           equivalently: y = (NOT a OR NOT b) AND (NOT c)   [De Morgan]
//
// CMOS circuit (the key idea):
//   Pull-down network: [NMOS_A in series with NMOS_B] in PARALLEL with NMOS_C
//     → series pair has stack=2 (the design constraint)
//   Pull-up network : [PMOS_A in parallel with PMOS_B] in SERIES with PMOS_C
//     → series pair has stack=2
//
// Why is this gate useful?
//   The CLA carry equation is:  c_{i+1} = g_i  OR  (p_i AND c_i)
//   This is exactly the form   X OR (Y AND Z).
//   An AOI21 computes NOT of that in one stage. We then invert once more.
//   Two stages (AOI21 → INV) instead of three (AND → OR → INV) → faster.
//
// Verilog implementation: We build it from the primitives above.
//   Step 1: ab = a AND b
//   Step 2: y  = NOR(ab, c)   because NOR(ab,c) = NOT(ab OR c) = NOT(aANDb OR c)
// =============================================================================
module aoi21 (
    input  wire a,    // \
    input  wire b,    //  > first AND input pair
    input  wire c,    // second OR term
    output wire y     // y = NOT(a AND b  OR  c)
);
    wire ab;          // internal wire: holds the result of a AND b
    and  (ab, a, b);  // ab = a AND b
    nor  (y, ab, c);  // y  = NOT(ab OR c) = NOT(a AND b  OR  c)
endmodule


// =============================================================================
// Module: oai21  (OR-AND-INVERT 2-1)
// Function: y = NOT( (a OR b) AND c )
//           equivalently: y = (NOT a AND NOT b) OR (NOT c)   [De Morgan]
//
// CMOS circuit:
//   Pull-down: [NMOS_A in PARALLEL with NMOS_B] in SERIES with NMOS_C (stack=2)
//   Pull-up  : [PMOS_A in SERIES with PMOS_B]  in PARALLEL with PMOS_C (stack=2)
//
// Where is this used?
//   In the sum bit computation and in some carry fanout paths.
//
// Verilog implementation:
//   Step 1: aob = a OR b
//   Step 2: y   = NAND(aob, c)   because NAND(aob,c) = NOT(aob AND c)
// =============================================================================
module oai21 (
    input  wire a,
    input  wire b,
    input  wire c,
    output wire y     // y = NOT((a OR b) AND c)
);
    wire aob;         // internal wire: holds a OR b
    or   (aob, a, b); // aob = a OR b
    nand (y, aob, c); // y   = NOT(aob AND c) = NOT((a OR b) AND c)
endmodule


// =============================================================================
// Module: aoi22  (AND-OR-INVERT 2-2)
// Function: y = NOT( a AND b  OR  c AND d )
//
// CMOS circuit:
//   Pull-down: [NMOS_A, NMOS_B in series] PARALLEL [NMOS_C, NMOS_D in series]
//     → each series pair has stack=2 ✓
//   Pull-up  : [PMOS_A, PMOS_B in parallel] SERIES [PMOS_C, PMOS_D in parallel]
//     → each parallel pair is a single "effective" pull-up stage, in series = stack 2 ✓
//
// Where is this used?
//   In computing the group generate/propagate for multi-bit blocks, and in
//   the carry chain where two terms (gi and pi·ci) must be OR'd together.
//
// Verilog implementation:
//   Step 1: ab = a AND b
//   Step 2: cd = c AND d
//   Step 3: y  = NOR(ab, cd)   = NOT(ab OR cd)
// =============================================================================
module aoi22 (
    input  wire a,
    input  wire b,
    input  wire c,
    input  wire d,
    output wire y     // y = NOT(a AND b  OR  c AND d)
);
    wire ab, cd;
    and (ab, a, b);   // ab = a AND b
    and (cd, c, d);   // cd = c AND d
    nor (y, ab, cd);  // y  = NOT(ab OR cd)
endmodule


// =============================================================================
// Module: maj  (Mirror Carry Gate / Majority gate)
// Function: y = NOT( majority(a, b, c) )
//         = NOT( a AND b  OR  c AND (a OR b) )
//
// Mathematical derivation:
//   majority(a,b,c) = 1 when at least 2 of the 3 inputs are 1.
//   We can write this as:
//     majority = a·b + b·c + a·c
//   Factor out (a+b):
//     a·b + c·(a+b)   [this works because a·b = a·b·1 ≥ a·b·(a+b)' in boolean]
//   Actually the exact identity used in the mirror gate is:
//     majority(a,b,c) = a·b + c·(a+b)
//   which is verified by truth table:
//     a b c | ab | a+b | c(a+b) | ab + c(a+b)
//     0 0 0 |  0 |  0  |   0    |      0
//     0 0 1 |  0 |  0  |   0    |      0
//     0 1 0 |  0 |  1  |   0    |      0
//     0 1 1 |  0 |  1  |   1    |      1  ← 2 of 3 are 1
//     1 0 0 |  0 |  1  |   0    |      0
//     1 0 1 |  0 |  1  |   1    |      1  ← 2 of 3 are 1
//     1 1 0 |  1 |  1  |   0    |      1  ← 2 of 3 are 1
//     1 1 1 |  1 |  1  |   1    |      1  ← all 3 are 1
//   So maj outputs NOT of this.
//
// Where is this used?
//   The CLA carry c_{i+1} = g_i + p_i · c_i  has the form  ab + c(a+b)
//   if we let a=g, b=p (then a+b = g+p = t, and ab = g·p = g since g→p).
//   Wait: in CLA, g=ab is a subset of t=(a+b), so g·p = g. The mirror gate
//   is used for the carry computation where we have exactly this structure.
//
// CMOS implementation:
//   The "mirror" carry gate is a classic 6-transistor gate where the
//   NMOS and PMOS networks are mirrors of each other (complementary topology
//   but same graph structure). It achieves the carry function in one stage.
//   The Verilog model builds it from AND/OR/NOR because Verilog does not
//   have a built-in majority primitive.
//
// Verilog implementation:
//   ab  = a AND b
//   aob = a OR b
//   cab = c AND (a OR b)
//   y   = NOR(ab, cab) = NOT(ab OR cab)
// =============================================================================
module maj (
    input  wire a,
    input  wire b,
    input  wire c,
    output wire y     // y = NOT(majority(a,b,c)) = NOT(a AND b  OR  c AND (a OR b))
);
    wire ab, aob, cab;
    and (ab,  a, b);      // ab  = a AND b
    or  (aob, a, b);      // aob = a OR b
    and (cab, c, aob);    // cab = c AND (a OR b)
    nor (y,   ab, cab);   // y   = NOT(ab OR cab)
endmodule


// =============================================================================
// Module: cgate  (SIMD Carry-Gating Cell)
// Function: cin1 = c4 AND NOT(mode) = INV(NAND2(c4, INV(mode)))
// Matches 02_spice/gates/cgate.sp and 02_spice/lib/simd.sp (8T static CMOS).
// =============================================================================
module cgate (
    input  wire c4,
    input  wire mode,
    output wire cin1
);
    wire mb, nb;
    inv   Xim (.a(mode), .y(mb));
    nand2 Xn  (.a(c4),   .b(mb), .y(nb));
    inv   Xio (.a(nb),   .y(cin1));
endmodule
