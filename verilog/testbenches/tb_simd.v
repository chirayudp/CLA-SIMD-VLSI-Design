// =============================================================================
// File   : verilog/testbenches/tb_simd.v
// Module : tb_simd
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: P. Saidarsan, 2025102047
//
// PURPOSE
// ───────
// Exhaustive testbench for simd_adder_8bit.
// Tests all input combinations in both SIMD_MODE = 0 and SIMD_MODE = 1.
//
// TEST COVERAGE
// ─────────────
// Mode 0 (8-bit add):
//   A ∈ {0..255}, B ∈ {0..255}, Cin ∈ {0,1}
//   = 256 × 256 × 2 = 131,072 test cases
//   Reference: {C8, S[7:0]} == A + B + Cin  (9-bit arithmetic, range 0..511)
//
// Mode 1 (two 4-bit adds):
//   Same 131,072 input combinations, SIMD_MODE = 1
//   Two independent reference checks per test case:
//     Lower: {C4, S[3:0]} == A[3:0] + B[3:0] + Cin
//     Upper: {C8, S[7:4]} == A[7:4] + B[7:4] + 0
//
// Total: 131,072 + 131,072 × 2 = 393,216 individual comparisons
//
// REFERENCE COMPUTATION
// ─────────────────────
// The testbench uses '+' (Verilog integer addition) ONLY as the reference.
// The DUT (simd_adder_8bit) never uses '+'.
//
// HOW TO RUN
// ──────────
//   cd verilog/
//   iverilog -g2005 -Wall -o testbenches/tb_simd.vvp \
//            testbenches/tb_simd.v simd_adder_8bit.v carry_gate.v cla_4bit.v
//   vvp testbenches/tb_simd.vvp
//
// VCD FILE
// ────────
//   Generates tb_simd.vcd for GTKWave.
//   The VCD records all signals including internal DUT wires
//   (CLA0.P, CLA0.G, CLA0.C, CGATE.Cin_hi, CLA1.P, CLA1.G, CLA1.C).
//
// =============================================================================

`timescale 1ns / 1ps

module tb_simd;

    // =========================================================================
    // DUT CONNECTIONS
    // =========================================================================

    // Inputs (reg: testbench drives these)
    reg  [7:0] A;
    reg  [7:0] B;
    reg        Cin;
    reg        SIMD_MODE;

    // Outputs (wire: DUT drives these)
    wire [7:0] S;
    wire       C4;    // carry out of lower CLA
    wire       C8;    // carry out of upper CLA

    // =========================================================================
    // INSTANTIATE DUT
    // =========================================================================
    simd_adder_8bit dut (
        .A        (A),
        .B        (B),
        .Cin      (Cin),
        .SIMD_MODE(SIMD_MODE),
        .S        (S),
        .C4       (C4),
        .C8       (C8)
    );

    // =========================================================================
    // TEST INFRASTRUCTURE
    // =========================================================================

    integer i;                // loop variable — goes 0..131071 (needs 17 bits,
                              //   fine in a 32-bit signed integer)
    integer errors_m0;        // error count for mode 0
    integer errors_m1_lo;     // error count for mode 1 lower half
    integer errors_m1_hi;     // error count for mode 1 upper half
    integer total_errors;     // grand total
    integer cgate_errors;     // error count for carry_gate spot-check
    integer sw_errors;        // error count for mode-switch spot-check
    integer neg_err;          // error flag for negative test

    // Reference signals (computed by testbench using '+')
    reg [8:0] ref_m0;         // 9-bit: {C8_ref, S_ref[7:0]} for mode 0
    reg [4:0] ref_m1_lo;      // 5-bit: {C4_ref, S_lo_ref[3:0]} for mode 1 lower
    reg [4:0] ref_m1_hi;      // 5-bit: {C8_ref, S_hi_ref[3:0]} for mode 1 upper

    // =========================================================================
    // VCD DUMP
    // =========================================================================
    // depth 0 = dump all signals, including DUT internals
    // This lets us see CLA0.C, CGATE.Cin_hi, CLA1.C in GTKWave
    initial begin
        $dumpfile("tb_simd.vcd");
        $dumpvars(0, tb_simd);
    end

    // =========================================================================
    // MAIN TEST SEQUENCE
    // =========================================================================
    initial begin

        errors_m0    = 0;
        errors_m1_lo = 0;
        errors_m1_hi = 0;

        // =====================================================================
        // SECTION 1 — carry_gate spot-check
        // =====================================================================
        // Before the main loop, verify carry_gate behaviour with four cases
        // that directly show its truth table. This catches a wired carry_gate
        // before wasting time on 262k iterations.
        // =====================================================================
        $display("=========================================================");
        $display(" carry_gate verification (4 manual cases)");
        $display("=========================================================");
        $display(" SIMD | C4_lo | Cin_hi_expected | Cin_hi_got | Result");
        $display(" ─────┼───────┼─────────────────┼────────────┼───────");

        begin
            cgate_errors = 0;

            // Case 1: SIMD_MODE=0, C4_lo=0 → Cin_hi should be 0
            SIMD_MODE=0; A=8'h00; B=8'h00; Cin=0; #5;
            // A[3:0]+B[3:0]+Cin = 0 → C4=0
            if (C4 !== 1'b0 || dut.Cin_hi !== 1'b0) cgate_errors=cgate_errors+1;
            $display("   %0b   |   %0b    |        %0b        |     %0b      | %s",
                     SIMD_MODE, C4, 1'b0, dut.Cin_hi,
                     (dut.Cin_hi===1'b0) ? "OK" : "FAIL");

            // Case 2: SIMD_MODE=0, C4_lo=1 → Cin_hi should be 1
            SIMD_MODE=0; A=8'hFF; B=8'h01; Cin=0; #5;
            // A[3:0]=15, B[3:0]=1, Cin=0 → 15+1=16 → C4=1
            if (dut.Cin_hi !== 1'b1) cgate_errors=cgate_errors+1;
            $display("   %0b   |   %0b    |        %0b        |     %0b      | %s",
                     SIMD_MODE, C4, 1'b1, dut.Cin_hi,
                     (dut.Cin_hi===1'b1) ? "OK" : "FAIL");

            // Case 3: SIMD_MODE=1, C4_lo=0 → Cin_hi should be 0
            SIMD_MODE=1; A=8'h00; B=8'h00; Cin=0; #5;
            if (dut.Cin_hi !== 1'b0) cgate_errors=cgate_errors+1;
            $display("   %0b   |   %0b    |        %0b        |     %0b      | %s",
                     SIMD_MODE, C4, 1'b0, dut.Cin_hi,
                     (dut.Cin_hi===1'b0) ? "OK" : "FAIL");

            // Case 4: SIMD_MODE=1, C4_lo=1 → Cin_hi should be 0 (carry BLOCKED)
            SIMD_MODE=1; A=8'hFF; B=8'h01; Cin=0; #5;
            // C4=1 but SIMD_MODE=1 → Cin_hi must be 0
            if (dut.Cin_hi !== 1'b0) cgate_errors=cgate_errors+1;
            $display("   %0b   |   %0b    |        %0b        |     %0b      | %s",
                     SIMD_MODE, C4, 1'b0, dut.Cin_hi,
                     (dut.Cin_hi===1'b0) ? "OK" : "FAIL");

            if (cgate_errors == 0)
                $display(" [PASS] carry_gate: all 4 cases correct.");
            else
                $display(" [FAIL] carry_gate: %0d error(s).", cgate_errors);
        end

        // =====================================================================
        // SECTION 2 — Mode 0 exhaustive test (8-bit addition)
        // =====================================================================
        // For every combination of A[7:0], B[7:0], Cin:
        //   Reference: {C8, S[7:0]} should equal A + B + Cin (9-bit).
        //
        // Loop encoding:
        //   i[7:0]  → A   (8 bits)
        //   i[15:8] → B   (8 bits)
        //   i[16]   → Cin (1 bit)
        //   Total i range: 0 to 131071  (2^17 - 1)
        // =====================================================================
        $display("");
        $display("=========================================================");
        $display(" Mode 0 (8-bit add): 131,072 combinations");
        $display("=========================================================");

        SIMD_MODE = 0;

        for (i = 0; i < 131072; i = i + 1) begin
            A   = i[7:0];
            B   = i[15:8];
            Cin = i[16];

            // Wait for combinational logic to settle.
            // All paths through cla_4bit are purely combinational,
            // so 20 ns is more than enough for any gate delay.
            #20;

            // Reference: standard 9-bit arithmetic
            // {1'b0, A} extends 8-bit A to 9 bits by prepending a 0.
            // The sum is at most 255+255+1 = 511, which fits in 9 bits.
            ref_m0 = {1'b0, A} + {1'b0, B} + {8'b0, Cin};

            // Compare DUT output against reference
            if ({C8, S} !== ref_m0) begin
                errors_m0 = errors_m0 + 1;
                // Print only the first 8 failures to avoid log flooding
                if (errors_m0 <= 8)
                    $display(
                        "  FAIL M0 | A=%3d B=%3d Cin=%0b | got C8=%b S=%08b (%3d) | exp C8=%b S=%08b (%3d)",
                        A, B, Cin,
                        C8, S, {C8, S},
                        ref_m0[8], ref_m0[7:0], ref_m0
                    );
            end
        end

        if (errors_m0 == 0)
            $display(" [PASS] Mode 0: All 131,072 combinations correct. 0 errors.");
        else
            $display(" [FAIL] Mode 0: %0d error(s) in 131,072 combinations.", errors_m0);


        // =====================================================================
        // SECTION 3 — Mode 1 exhaustive test (two independent 4-bit adds)
        // =====================================================================
        // For every combination of A[7:0], B[7:0], Cin, with SIMD_MODE=1:
        //
        // Lower-half check:
        //   {C4, S[3:0]} should equal A[3:0] + B[3:0] + Cin  (5-bit reference)
        //
        // Upper-half check:
        //   {C8, S[7:4]} should equal A[7:4] + B[7:4] + 0    (5-bit reference)
        //   Note: Cin_hi is FORCED TO ZERO by the carry_gate when SIMD_MODE=1.
        //   The upper half sees carry input = 0, regardless of Cin or C4.
        //
        // These are TWO separate checks per input combination.
        // An error in one half is counted independently from the other.
        // =====================================================================
        $display("");
        $display("=========================================================");
        $display(" Mode 1 (two 4-bit adds): 131,072 x 2 half-checks");
        $display("=========================================================");

        SIMD_MODE = 1;

        for (i = 0; i < 131072; i = i + 1) begin
            A   = i[7:0];
            B   = i[15:8];
            Cin = i[16];

            #20;

            // ── Lower half reference: A[3:0] + B[3:0] + Cin ─────────────────
            // A[3:0] is the 4-bit lower nibble of A. We zero-extend it to 5 bits.
            // The sum is at most 15+15+1 = 31, which fits in 5 bits.
            ref_m1_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + {4'b0, Cin};

            // ── Upper half reference: A[7:4] + B[7:4] + 0 ───────────────────
            // The upper CLA always gets Cin_hi = 0 in SIMD_MODE=1.
            // A[7:4] is the 4-bit upper nibble of A. Zero-extend to 5 bits.
            ref_m1_hi = {1'b0, A[7:4]} + {1'b0, B[7:4]};
            // Note: no Cin term — the carry gate forces the upper Cin to zero.

            // ── Compare lower half ────────────────────────────────────────────
            if ({C4, S[3:0]} !== ref_m1_lo) begin
                errors_m1_lo = errors_m1_lo + 1;
                if (errors_m1_lo <= 8)
                    $display(
                        "  FAIL M1-LO | A_lo=%2d B_lo=%2d Cin=%0b | got C4=%b S_lo=%04b | exp C4=%b S_lo=%04b",
                        A[3:0], B[3:0], Cin,
                        C4, S[3:0],
                        ref_m1_lo[4], ref_m1_lo[3:0]
                    );
            end

            // ── Compare upper half ────────────────────────────────────────────
            if ({C8, S[7:4]} !== ref_m1_hi) begin
                errors_m1_hi = errors_m1_hi + 1;
                if (errors_m1_hi <= 8)
                    $display(
                        "  FAIL M1-HI | A_hi=%2d B_hi=%2d Cin_hi=0 | got C8=%b S_hi=%04b | exp C8=%b S_hi=%04b",
                        A[7:4], B[7:4],
                        C8, S[7:4],
                        ref_m1_hi[4], ref_m1_hi[3:0]
                    );
            end
        end

        if (errors_m1_lo == 0 && errors_m1_hi == 0)
            $display(" [PASS] Mode 1: All 262,144 half-checks correct. 0 errors.");
        else begin
            if (errors_m1_lo > 0)
                $display(" [FAIL] Mode 1 lower half: %0d error(s).", errors_m1_lo);
            if (errors_m1_hi > 0)
                $display(" [FAIL] Mode 1 upper half: %0d error(s).", errors_m1_hi);
        end


        // =====================================================================
        // SECTION 4 — Mode-switching spot-check
        // =====================================================================
        // Apply the same inputs in both modes and verify the results differ
        // as expected. This confirms that SIMD_MODE actually changes behaviour,
        // not just a wiring accident where both modes produce the same output.
        //
        // Test case: A = 0x5F (0101_1111 = 95)
        //            B = 0x2B (0010_1011 = 43)
        //            Cin = 1
        //
        // Mode 0: 95 + 43 + 1 = 139 = 0x8B → C8=0, S=0x8B
        // Mode 1: lower: 15+11+1=27 → C4=1, S_lo=1011
        //         upper:  5+ 2+0= 7 → C8=0, S_hi=0111
        // =====================================================================
        $display("");
        $display("=========================================================");
        $display(" Mode-switch spot-check: same inputs, both modes");
        $display("=========================================================");
        begin
            sw_errors = 0;
            A = 8'h5F; B = 8'h2B; Cin = 1'b1;

            // ── Mode 0 ───────────────────────────────────────────────────────
            SIMD_MODE = 0; #20;
            $display(" SIMD_MODE=0: A=%8b B=%8b Cin=%0b", A, B, Cin);
            $display("             S=%08b = %3d  C8=%0b  Cin_hi=%0b",
                     S, S, C8, dut.Cin_hi);
            if ({C8, S} !== ({1'b0,A} + {1'b0,B} + {8'b0,Cin})) begin
                sw_errors = sw_errors + 1;
                $display("             FAIL: expected %0d", A+B+Cin);
            end else
                $display("             PASS: 95+43+1 = %0d ✓", A+B+Cin);

            // ── Mode 1 ───────────────────────────────────────────────────────
            SIMD_MODE = 1; #20;
            $display(" SIMD_MODE=1: A=%8b B=%8b Cin=%0b", A, B, Cin);
            $display("             S_lo=%04b C4=%0b  |  S_hi=%04b C8=%0b  Cin_hi=%0b",
                     S[3:0], C4, S[7:4], C8, dut.Cin_hi);
            $display("             lower: %0d+%0d+%0d = %0d (got %0d) %s",
                     A[3:0], B[3:0], Cin, ({1'b0, A[3:0]} + {1'b0, B[3:0]} + {4'b0, Cin}),
                     {C4,S[3:0]},
                     ({C4,S[3:0]} === ({1'b0, A[3:0]} + {1'b0, B[3:0]} + {4'b0, Cin})) ? "PASS" : "FAIL");
            $display("             upper: %0d+%0d+0 = %0d (got %0d) %s",
                     A[7:4], B[7:4], ({1'b0, A[7:4]} + {1'b0, B[7:4]}),
                     {C8,S[7:4]},
                     ({C8,S[7:4]} === ({1'b0, A[7:4]} + {1'b0, B[7:4]})) ? "PASS" : "FAIL");

            if ({C4,S[3:0]} !== ({1'b0, A[3:0]} + {1'b0, B[3:0]} + {4'b0, Cin})) sw_errors=sw_errors+1;
            if ({C8,S[7:4]} !== ({1'b0, A[7:4]} + {1'b0, B[7:4]}))               sw_errors=sw_errors+1;

            if (sw_errors == 0)
                $display(" [PASS] Mode-switch spot-check correct.");
            else
                $display(" [FAIL] Mode-switch spot-check: %0d error(s).", sw_errors);
        end


        // =====================================================================
        // SECTION 5 — Negative test
        // =====================================================================
        // Confirm the checker can detect a wrong answer.
        // We use A=0, B=0, Cin=0 (sum=0) and compare against 5'h1F (wrong).
        // =====================================================================
        $display("");
        $display("=========================================================");
        $display(" Negative test (checker self-verification)");
        $display("=========================================================");
        begin
            neg_err = 0;
            SIMD_MODE = 0; A = 8'h00; B = 8'h00; Cin = 0; #20;
            // DUT output: C8=0, S=0x00 → {C8,S} = 9'b0
            // We inject wrong reference: 9'h1FF (all ones)
            if ({C8, S} !== 9'h1FF) neg_err = 1;
            if (neg_err == 1)
                $display(" [NEG-TEST PASS] Checker detected injected mismatch.");
            else
                $display(" [NEG-TEST FAIL] Checker is broken.");
        end


        // =====================================================================
        // FINAL SUMMARY
        // =====================================================================
        total_errors = errors_m0 + errors_m1_lo + errors_m1_hi;

        $display("");
        $display("=========================================================");
        $display(" FINAL SUMMARY");
        $display("   Mode 0 (8-bit add):         %0d / 131,072 errors",  errors_m0);
        $display("   Mode 1 lower half:           %0d / 131,072 errors",  errors_m1_lo);
        $display("   Mode 1 upper half:           %0d / 131,072 errors",  errors_m1_hi);
        $display("   Total individual errors:     %0d / 393,216",          total_errors);
        if (total_errors == 0)
            $display("   OVERALL RESULT:  [PASS]");
        else
            $display("   OVERALL RESULT:  [FAIL]");
        $display("=========================================================");

        $finish;
    end

endmodule
