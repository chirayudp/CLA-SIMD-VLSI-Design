// =============================================================================
// File   : verilog/testbenches/tb_cla.v
// Module : tb_cla
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: P. Saidarsan, 2025102047
//
// PURPOSE
// -------
// Exhaustive testbench for cla_4bit.
// Tests all 512 combinations: A ∈ {0..15}, B ∈ {0..15}, Cin ∈ {0,1}.
//
// TEST STRATEGY
// -------------
// For each input combination (A, B, Cin):
//   1. Drive the DUT inputs.
//   2. Wait 20 ns for combinational logic to settle.
//   3. Compute the EXPECTED result independently using Verilog's '+' operator.
//      ('+' is ONLY used here in the testbench as a reference — never in the DUT.)
//   4. Compare DUT output {Cout, S} against the expected 5-bit value.
//   5. On mismatch: print the failing combination and increment error counter.
//
// NEGATIVE TEST
// -------------
// After the main loop, we deliberately inject a wrong expected value to prove
// that the checker is not broken (a checker that always prints PASS is useless).
//
// WHAT EACH SIGNAL MEANS IN THE DISPLAY OUTPUT
// ----------------------------------------------
//   A    : 4-bit unsigned input (shown as decimal 0–15)
//   B    : 4-bit unsigned input (shown as decimal 0–15)
//   Cin  : carry input (0 or 1)
//   S    : 4-bit DUT sum output (shown as 4-bit binary and decimal)
//   Cout : DUT carry output (0 or 1)
//   exp  : expected 5-bit result {Cout_exp, S_exp} = A + B + Cin
//   got  : actual  5-bit result  {Cout,     S}
//
// HOW TO RUN
// ----------
//   cd verilog/
//   iverilog -g2005 -o testbenches/tb_cla.vvp \
//            testbenches/tb_cla.v cla_4bit.v
//   vvp testbenches/tb_cla.vvp
//
// VCD FILE
// --------
//   Opens tb_cla.vcd in the same directory as the vvp invocation.
//   View with:  gtkwave tb_cla.vcd
//
// =============================================================================

`timescale 1ns / 1ps

module tb_cla;

    // =========================================================================
    // DUT (Device Under Test) connections
    // =========================================================================
    // Testbench drives inputs → these are "reg" (the testbench holds the value).
    reg [3:0] A;
    reg [3:0] B;
    reg       Cin;

    // DUT drives outputs → these are "wire" (the DUT computes and drives them).
    wire [3:0] S;
    wire       Cout;

    // =========================================================================
    // Instantiate the DUT
    // =========================================================================
    // Named port connections (.port_name(signal_name)) are clearer than
    // positional connections and immune to port-order mistakes.
    cla_4bit dut (
        .A   (A),
        .B   (B),
        .Cin (Cin),
        .S   (S),
        .Cout(Cout)
    );

    // =========================================================================
    // Test infrastructure
    // =========================================================================
    integer i;             // loop index (covers 0..511, needs 10 bits)
    integer errors;        // count of wrong outputs
    integer neg_errors;    // error counter for the negative (self-check) test
    reg [4:0] expected;    // 5-bit expected: {Cout_exp[0], S_exp[3:0]}
    reg [4:0] actual;      // 5-bit actual:   {Cout[0],     S[3:0]    }

    // =========================================================================
    // VCD dump — records every signal transition for GTKWave
    // =========================================================================
    // $dumpfile  : sets the output file name
    // $dumpvars  : tells the simulator what to record
    //   first arg 0 = dump ALL hierarchy levels (DUT internals included)
    //   second arg = top-level module to start from
    initial begin
        $dumpfile("tb_cla.vcd");
        $dumpvars(0, tb_cla);
    end

    // =========================================================================
    // MAIN TEST
    // =========================================================================
    initial begin

        errors = 0;

        $display("=========================================================");
        $display(" CLA 4-bit Exhaustive Test");
        $display(" 16 x 16 x 2 = 512 input combinations");
        $display("=========================================================");

        // ─────────────────────────────────────────────────────────────────────
        // Loop over all 512 input combinations.
        //
        // We pack all three inputs into one integer i (0 to 511):
        //   i[3:0]  → A   (4 bits, 0..15)
        //   i[7:4]  → B   (4 bits, 0..15)
        //   i[8]    → Cin (1 bit,  0..1)
        //
        // This is equivalent to three nested loops:
        //   for Cin in {0, 1}:
        //     for B in {0..15}:
        //       for A in {0..15}:
        //
        // but written as one loop for compactness.
        // ─────────────────────────────────────────────────────────────────────
        for (i = 0; i < 512; i = i + 1) begin

            // ── Apply inputs ─────────────────────────────────────────────────
            A   = i[3:0];   // bits  3: 0  of i
            B   = i[7:4];   // bits  7: 4  of i
            Cin = i[8];     // bit   8     of i

            // ── Wait for combinational logic to settle ────────────────────────
            // 20 ns is much longer than any real CLA propagation delay.
            // In a real chip (180 nm), the CLA4 delay is roughly 1–2 ns.
            // We use 20 ns here to be safe in simulation.
            #20;

            // ── Compute the REFERENCE (expected) result ───────────────────────
            // The '+' operator is Verilog's built-in integer addition.
            // We ONLY use it here in the testbench, never in the DUT itself.
            //
            // {1'b0, A}      is a 5-bit zero-extended A (prevents overflow truncation)
            // {1'b0, B}      is a 5-bit zero-extended B
            // {4'b0000, Cin} is a 5-bit zero-extended Cin
            //
            // The sum is at most 15+15+1 = 31 = 5'b11111, fits in 5 bits.
            // expected[4]   = Cout_expected
            // expected[3:0] = S_expected
            expected = {1'b0, A} + {1'b0, B} + {4'b0000, Cin};

            // ── Collect actual DUT output ─────────────────────────────────────
            actual = {Cout, S};

            // ── Compare ───────────────────────────────────────────────────────
            // '!==' is 4-state inequality: it also catches X (unknown) and Z (high-Z).
            // Using '!=' instead would treat X as "don't care" — that could hide bugs.
            if (actual !== expected) begin
                errors = errors + 1;
                $display(
                    "  FAIL | A=%2d  B=%2d  Cin=%1b | got {Cout,S}=%b_%04b (dec %2d) | exp %b_%04b (dec %2d)",
                    A, B, Cin,
                    actual[4],   actual[3:0],   {actual[4],   actual[3:0]},
                    expected[4], expected[3:0], {expected[4], expected[3:0]}
                );
            end
        end // for

        // ─────────────────────────────────────────────────────────────────────
        // FINAL REPORT
        // ─────────────────────────────────────────────────────────────────────
        $display("---------------------------------------------------------");
        if (errors == 0)
            $display(" [PASS] All 512 combinations correct. 0 errors.");
        else
            $display(" [FAIL] %0d error(s) out of 512 combinations.", errors);
        $display("---------------------------------------------------------");


        // ─────────────────────────────────────────────────────────────────────
        // NEGATIVE TEST — prove the checker is not broken
        //
        // We set a known correct input, then deliberately compare it against
        // a WRONG expected value. The checker MUST report a mismatch.
        // If it doesn't, the checker itself is broken (always-pass bug).
        //
        // Test case: A=15, B=15, Cin=1
        //   Correct: 15+15+1 = 31 = 5'b11111 → Cout=1, S=1111
        //   We will compare against 5'b00000 (wrong) and expect a mismatch.
        // ─────────────────────────────────────────────────────────────────────
        $display("");
        $display("=========================================================");
        $display(" Negative test (checker self-verification)");
        $display("=========================================================");
        begin
            // neg_errors is declared at module scope (Verilog-2001 requirement).
            neg_errors = 0;

            A   = 4'd15;
            B   = 4'd15;
            Cin = 1'b1;
            #20;

            // Real expected: 15+15+1=31 = {1, 1111}
            // We inject a wrong expected: {0, 0000} = 5'd0
            expected = 5'b00000;    // deliberately wrong
            actual   = {Cout, S};   // the DUT's correct output (should be {1,1111})

            if (actual !== expected)
                neg_errors = neg_errors + 1;

            if (neg_errors == 1)
                $display(" [NEG-TEST PASS] Checker correctly detected the injected mismatch.");
            else
                $display(" [NEG-TEST FAIL] Checker did NOT detect the injected mismatch — checker is broken!");
        end

        $display("=========================================================");
        $display(" Simulation complete.");
        $display("=========================================================");
        $finish;
    end

endmodule
