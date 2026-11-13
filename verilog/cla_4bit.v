// =============================================================================
// File   : verilog/cla_4bit.v
// Module : cla_4bit
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: P. Saidarsan, 2025102047
//
// WHAT THIS FILE IMPLEMENTS
// --------------------------
// A 4-bit Carry Look-Ahead Adder using explicit boolean equations for
// Propagate (P), Generate (G), expanded Carries (C), and Sum (S).
//
// Every single assignment below maps 1-to-1 to one line of mathematics.
// The '+' operator is NEVER used for the adder computation.
//
// ─────────────────────────────────────────────────────────────────────────────
// MATHEMATICAL BACKGROUND
// ─────────────────────────────────────────────────────────────────────────────
//
// A full adder at bit position i computes:
//   Sum_i  = A_i XOR B_i XOR C_i     (three-way XOR)
//   C_{i+1} = A_i·B_i + (A_i XOR B_i)·C_i   (carry out)
//
// The key insight of CLA: factor the carry into two parts.
//
// Define:
//   G_i = A_i · B_i          "Generate"  — bit i produces a carry by itself,
//                              regardless of what carry comes in.
//                              (Both inputs are 1, so output carry must be 1.)
//
//   P_i = A_i XOR B_i        "Propagate" — bit i will pass a carry through IF
//                              one arrives from the right (from bit i-1).
//                              (Exactly one input is 1, so if C_i=1, carry out=1.)
//
// Then the carry recurrence becomes:
//   C_{i+1} = G_i + P_i · C_i
//
// PROOF: substitute G_i and P_i into the full adder carry equation:
//   C_{i+1} = A_i·B_i + (A_i XOR B_i)·C_i
//           = G_i       + P_i          · C_i    ✓
//
// PROOF that the sum simplifies:
//   Sum_i = A_i XOR B_i XOR C_i
//         = P_i XOR C_i            (since P_i = A_i XOR B_i)
//
// Now EXPAND each carry so it depends ONLY on G, P, and C_in (= C_0):
//
//   C_1 = G_0 + P_0 · C_0
//         ───   ──────────
//          G_0 generates    P_0 propagates C_0
//
//   C_2 = G_1 + P_1·G_0 + P_1·P_0·C_0
//         ───   ────────   ────────────
//          |    P_1 props  P_1 and P_0 both
//          |    G_0's      propagate C_0 through
//          G_1 generates   two bits
//
//   C_3 = G_2 + P_2·G_1 + P_2·P_1·G_0 + P_2·P_1·P_0·C_0
//
//   C_4 = G_3 + P_3·G_2 + P_3·P_2·G_1 + P_3·P_2·P_1·G_0 + P_3·P_2·P_1·P_0·C_0
//
// Each term in C_4 means:
//   G_3                          : bit 3 generates, done.
//   P_3·G_2                      : bit 3 propagates a carry generated at bit 2.
//   P_3·P_2·G_1                  : bits 3,2 propagate a carry generated at bit 1.
//   P_3·P_2·P_1·G_0              : bits 3,2,1 propagate a carry generated at bit 0.
//   P_3·P_2·P_1·P_0·C_0         : all four bits propagate the external carry C_0.
//
// All four carries are computed in parallel (simultaneously) from {A, B, C_0}.
// There is NO waiting for C_1 before computing C_2 — that is what makes it "look-ahead".
//
// ─────────────────────────────────────────────────────────────────────────────
// INTERFACE
// ─────────────────────────────────────────────────────────────────────────────
//
//   A[3:0]  : 4-bit input operand A (unsigned integer 0..15)
//   B[3:0]  : 4-bit input operand B (unsigned integer 0..15)
//   Cin     : 1-bit carry input (0 or 1)
//
//   S[3:0]  : 4-bit sum output (the lower 4 bits of A+B+Cin)
//   Cout    : 1-bit carry output (1 if A+B+Cin ≥ 16)
//
// Together: {Cout, S[3:0]} = A[3:0] + B[3:0] + Cin  (5-bit result, 0..31)
//
// ─────────────────────────────────────────────────────────────────────────────
// INTERNAL SIGNALS
// ─────────────────────────────────────────────────────────────────────────────
//
//   P[3:0]  : Propagate signals, one per bit position
//   G[3:0]  : Generate signals, one per bit position
//   C[4:0]  : Carry signals:
//               C[0] = Cin      (the carry INTO bit 0, same as the module input)
//               C[1]            (the carry INTO bit 1, OUT of bit 0)
//               C[2]            (the carry INTO bit 2)
//               C[3]            (the carry INTO bit 3)
//               C[4] = Cout     (the carry OUT of bit 3, same as the module output)
//
// =============================================================================

`timescale 1ns / 1ps

module cla_4bit (
    input  wire [3:0] A,     // 4-bit input operand A
    input  wire [3:0] B,     // 4-bit input operand B
    input  wire       Cin,   // carry input

    output wire [3:0] S,     // 4-bit sum
    output wire       Cout   // carry output
);

    // =========================================================================
    // INTERNAL SIGNAL DECLARATIONS
    // =========================================================================

    wire [3:0] P;   // Propagate: P[i] = A[i] XOR B[i]
    wire [3:0] G;   // Generate:  G[i] = A[i] AND B[i]
    wire [4:0] C;   // Carries:   C[0]=Cin, C[1..3]=intermediate, C[4]=Cout


    // =========================================================================
    // STEP 1 — BIT-LEVEL PROPAGATE (P)
    // =========================================================================
    //
    // Equation: P_i = A_i XOR B_i
    //
    // Physical meaning:
    //   P_i = 1  means "if a carry arrives at bit i, it will be passed forward".
    //   This happens when exactly one of A_i, B_i is 1 (XOR = 1):
    //     A_i=0, B_i=1 → sum without carry = 1, with carry = 0 → carry propagates
    //     A_i=1, B_i=0 → same reasoning
    //   P_i = 0  means the carry is blocked (both 0: nothing to propagate;
    //             both 1: generate a NEW carry instead of passing the old one).
    //
    // Verilog '^' is bitwise XOR.
    // A[3:0] ^ B[3:0] computes all four XORs in one statement.
    // P[i] ← A[i] ^ B[i]  for i = 0, 1, 2, 3.

    assign P = A ^ B;    // P[3:0] = A[3:0] XOR B[3:0]  (all four bits in parallel)


    // =========================================================================
    // STEP 2 — BIT-LEVEL GENERATE (G)
    // =========================================================================
    //
    // Equation: G_i = A_i AND B_i
    //
    // Physical meaning:
    //   G_i = 1  means "bit i produces a carry output on its own, without needing
    //             any carry input".
    //   This happens only when both A_i=1 and B_i=1 (1+1=2, carry out =1).
    //   G_i = 0  means bit i cannot generate a new carry by itself.
    //
    // Note: G_i = 1 implies P_i = 0 (if both inputs are 1, XOR is 0).
    //       G_i = 0 AND P_i = 0 means both inputs are 0 (carry is KILLED).
    //       G_i = 0 AND P_i = 1 means exactly one input is 1 (carry PROPAGATED).
    //       G_i = 1 AND P_i = 0 means both inputs are 1 (carry GENERATED).
    //
    // Verilog '&' is bitwise AND.

    assign G = A & B;    // G[3:0] = A[3:0] AND B[3:0]  (all four bits in parallel)


    // =========================================================================
    // STEP 3 — CARRY INPUT ALIAS
    // =========================================================================
    //
    // We pack all five carry signals into a 5-element array C[4:0] so that:
    //   C[0] = Cin           (carry into bit 0, from outside)
    //   C[1] = carry into bit 1
    //   C[2] = carry into bit 2
    //   C[3] = carry into bit 3
    //   C[4] = Cout          (carry out of the whole 4-bit block)
    //
    // C[0] is simply the input Cin — no computation needed for it.

    assign C[0] = Cin;


    // =========================================================================
    // STEP 4 — EXPANDED CARRY EQUATIONS (look-ahead, all in parallel)
    // =========================================================================
    //
    // These four equations are the core of the CLA adder.
    // They compute C[1], C[2], C[3], C[4] simultaneously,
    // using ONLY G[3:0], P[3:0], and C[0]=Cin.
    // No carry waits for another carry to settle.
    //
    // ── C[1]: carry into bit 1 ──────────────────────────────────────────────
    //
    // Equation: C_1 = G_0 + P_0 · C_0
    //
    // Reading it term by term:
    //   Term 1: G_0           → bit 0 generates a carry on its own
    //   Term 2: P_0 · C_0     → bit 0 propagates the external carry C_0
    //
    // The '|' operator is bitwise OR, '&' is bitwise AND (all 1-bit signals here).

    assign C[1] = G[0]
                | (P[0] & C[0]);

    //
    // ── C[2]: carry into bit 2 ──────────────────────────────────────────────
    //
    // Equation: C_2 = G_1 + P_1·G_0 + P_1·P_0·C_0
    //
    // Reading each term:
    //   Term 1: G_1              → bit 1 generates a carry independently
    //   Term 2: P_1 · G_0        → bit 1 propagates the carry that bit 0 generated
    //   Term 3: P_1 · P_0 · C_0  → bits 1 and 0 both propagate the external Cin
    //
    // WHY NOT just use C_1 in C_2's equation?
    //   We COULD write:  C_2 = G_1 + P_1 · C_1
    //   That would be the ripple-carry version — C_2 must wait for C_1 to settle.
    //   The expanded form below lets the circuit compute C_2 directly from inputs.

    assign C[2] = G[1]
                | (P[1] & G[0])
                | (P[1] & P[0] & C[0]);

    //
    // ── C[3]: carry into bit 3 ──────────────────────────────────────────────
    //
    // Equation: C_3 = G_2 + P_2·G_1 + P_2·P_1·G_0 + P_2·P_1·P_0·C_0
    //
    // Reading each term:
    //   Term 1: G_2                    → bit 2 generates
    //   Term 2: P_2 · G_1              → bit 2 propagates bit 1's generate
    //   Term 3: P_2 · P_1 · G_0        → bits 2,1 propagate bit 0's generate
    //   Term 4: P_2 · P_1 · P_0 · C_0  → bits 2,1,0 propagate Cin

    assign C[3] = G[2]
                | (P[2] & G[1])
                | (P[2] & P[1] & G[0])
                | (P[2] & P[1] & P[0] & C[0]);

    //
    // ── C[4]: carry out of the entire 4-bit block ───────────────────────────
    //
    // Equation: C_4 = G_3 + P_3·G_2 + P_3·P_2·G_1 + P_3·P_2·P_1·G_0
    //                      + P_3·P_2·P_1·P_0·C_0
    //
    // Reading each term:
    //   Term 1: G_3                         → bit 3 generates
    //   Term 2: P_3 · G_2                   → bit 3 propagates bit 2's generate
    //   Term 3: P_3 · P_2 · G_1             → bits 3,2 propagate bit 1's generate
    //   Term 4: P_3 · P_2 · P_1 · G_0       → bits 3,2,1 propagate bit 0's generate
    //   Term 5: P_3·P_2·P_1·P_0 · C_0       → all 4 bits propagate Cin
    //
    // C[4] is the final carry out — 1 if the sum A+B+Cin ≥ 16.

    assign C[4] = G[3]
                | (P[3] & G[2])
                | (P[3] & P[2] & G[1])
                | (P[3] & P[2] & P[1] & G[0])
                | (P[3] & P[2] & P[1] & P[0] & C[0]);


    // =========================================================================
    // STEP 5 — SUM BITS
    // =========================================================================
    //
    // Equation: S_i = P_i XOR C_i     for i = 0, 1, 2, 3
    //
    // Derivation:
    //   Full adder sum:  S_i = A_i XOR B_i XOR C_i
    //   We defined P_i = A_i XOR B_i
    //   Therefore:       S_i = P_i XOR C_i     (substitute)
    //
    // Physical meaning:
    //   S_i = 1 when exactly one of {P_i, C_i} is 1.
    //   - P_i=1, C_i=0: one of A,B is 1, no carry in → sum = 1
    //   - P_i=0, C_i=1: either both A,B=0 (carry passes through sum) or
    //                    both A,B=1 (carry generated, sum bit = 0... wait)
    //   Let's check:
    //   A=1, B=1, C=1: P=0, C_in=1 → S = 0 XOR 1 = 1? But 1+1+1=3=11₂, S=1 ✓
    //   A=1, B=1, C=0: P=0, C_in=0 → S = 0 XOR 0 = 0? And 1+1+0=2=10₂, S=0 ✓
    //   A=1, B=0, C=1: P=1, C_in=1 → S = 1 XOR 1 = 0? And 1+0+1=2=10₂, S=0 ✓
    //   A=0, B=0, C=1: P=0, C_in=1 → S = 0 XOR 1 = 1? And 0+0+1=1, S=1 ✓
    //
    // Note: C[0..3] are the carries INTO each bit position (not out of them).
    //   S[0] uses C[0] = Cin
    //   S[1] uses C[1] = carry into bit 1
    //   S[2] uses C[2] = carry into bit 2
    //   S[3] uses C[3] = carry into bit 3

    assign S[0] = P[0] ^ C[0];   // S_0 = P_0 XOR C_0  (C_0 = Cin)
    assign S[1] = P[1] ^ C[1];   // S_1 = P_1 XOR C_1
    assign S[2] = P[2] ^ C[2];   // S_2 = P_2 XOR C_2
    assign S[3] = P[3] ^ C[3];   // S_3 = P_3 XOR C_3


    // =========================================================================
    // STEP 6 — CARRY OUTPUT
    // =========================================================================
    //
    // Cout = C[4], the carry out of bit 3.
    // C[4] is already computed above. We simply wire it to the output port.

    assign Cout = C[4];


endmodule

// =============================================================================
// SIGNAL SUMMARY (for quick reference)
// =============================================================================
//
//  Port/Signal  | Width | Formula
//  ─────────────┼───────┼───────────────────────────────────────────────────
//  A            | [3:0] | Input
//  B            | [3:0] | Input
//  Cin          | 1     | Input
//  P[3:0]       | [3:0] | A XOR B  (propagate)
//  G[3:0]       | [3:0] | A AND B  (generate)
//  C[0]         | 1     | Cin
//  C[1]         | 1     | G[0] | P[0]&C[0]
//  C[2]         | 1     | G[1] | P[1]&G[0] | P[1]&P[0]&C[0]
//  C[3]         | 1     | G[2] | P[2]&G[1] | P[2]&P[1]&G[0] | P[2]&P[1]&P[0]&C[0]
//  C[4]/Cout    | 1     | G[3] | P[3]&G[2] | ... | P[3]&P[2]&P[1]&P[0]&C[0]
//  S[0]         | 1     | P[0] XOR C[0]
//  S[1]         | 1     | P[1] XOR C[1]
//  S[2]         | 1     | P[2] XOR C[2]
//  S[3]         | 1     | P[3] XOR C[3]
//  Cout         | 1     | C[4]
// =============================================================================
