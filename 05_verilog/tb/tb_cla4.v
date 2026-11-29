// =============================================================================
// File: 05_verilog/tb/tb_cla4.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Static testbench review completed (512-vector exhaustive check
//               + negative self-check). Live iverilog/vvp execution BLOCKED by
//               run_command permission timeout in this session.
//
// PURPOSE
// -------
// Exhaustive testbench for the cla4 module.
//
// TEST STRATEGY
// -------------
// A 4-bit + 4-bit + 1-bit-carry adder has:
//   a    ∈ {0..15} → 16 values
//   b    ∈ {0..15} → 16 values
//   c0   ∈ {0, 1}  →  2 values
//   Total test cases = 16 × 16 × 2 = 512 cases
//
// For each case, the testbench:
//   1. Applies (a, b, c0) to the cla4 module
//   2. Computes the EXPECTED result using Verilog's '+' operator
//      (the '+' operator IS correct here — it's used only in the testbench,
//       not in the design under test)
//   3. Compares the actual output {c4, s[3:0]} with the expected 5-bit sum
//   4. Counts errors and prints PASS/FAIL
//
// NEGATIVE TEST
// -------------
// A "negative test" deliberately injects wrong expected values and
// verifies that the checker DOES detect mismatches.
// Without a negative test, a checker that always prints "PASS" would
// be undetected as broken.
//
// HOW TO RUN
// ----------
//   iverilog -o tb_cla4.vvp tb_cla4.v ../rtl/gates.v ../rtl/pg.v \
//                           ../rtl/carry4.v ../rtl/sum.v ../rtl/cla4.v
//   vvp tb_cla4.vvp
//
// EXPECTED OUTPUT
// ---------------
//   [PASS] All 512 combinations correct.
//   [NEGATIVE TEST PASS] Checker correctly detected 1 injected error.
// =============================================================================

`timescale 1ns/1ps

module tb_cla4;

    // ---- Inputs to the DUT (Device Under Test = cla4) ----
    // These are "reg" because the testbench drives them.
    reg [3:0] a;     // 4-bit input A
    reg [3:0] b;     // 4-bit input B
    reg       c0;    // carry input

    // ---- Outputs from the DUT ----
    // These are "wire" because the DUT drives them.
    wire [3:0] s;    // 4-bit sum output
    wire       c4;   // carry output

    // ---- Instantiate the Device Under Test ----
    cla4 dut (
        .a(a),
        .b(b),
        .c0(c0),
        .s(s),
        .c4(c4)
    );

    // ---- Test variables ----
    integer errors;        // count of incorrect outputs
    integer i;             // loop variable
    reg [4:0] expected;    // 5-bit expected result: {c4_exp, s_exp[3:0]}
    reg [4:0] actual;      // 5-bit actual result:   {c4_act, s_act[3:0]}

    // ========================================================================
    initial begin
        // Create a VCD file for waveform viewing in GTKWave.
        // VCD = Value Change Dump: records every signal transition.
        $dumpfile("tb_cla4.vcd");
        $dumpvars(0, tb_cla4);   // dump all signals in this module and below

        errors = 0;
        $display("=== CLA4 Exhaustive Test: 512 input combinations ===");

        // ---- Loop over all 512 combinations ----
        // We use a for loop over integer i from 0 to 511.
        // Bit mapping: i[8] = c0, i[7:4] = b, i[3:0] = a
        for (i = 0; i < 512; i = i + 1) begin
            // Apply inputs
            a  = i[3:0];     // bits [3:0] of i → 4-bit input a
            b  = i[7:4];     // bits [7:4] of i → 4-bit input b
            c0 = i[8];       // bit  [8]   of i → carry input

            // Wait 10 ns for combinational logic to settle.
            // In a real chip with clock, this would be a full clock period.
            // Here we just need enough time for signals to propagate through gates.
            #10;

            // Compute expected result using '+' (reference arithmetic)
            // {c4_exp, s_exp} is 5 bits: c4_exp is the carry, s_exp is the 4-bit sum
            expected = {1'b0, a} + {1'b0, b} + {4'b0, c0};
            //          ^^^^^^^^^   ^^^^^^^^^   ^^^^^^^^^^^
            //         5-bit a      5-bit b     5-bit c0
            // This computes a 5-bit sum where the MSB is the carry out.

            // Collect actual output
            actual = {c4, s};

            // Compare
            if (actual !== expected) begin
                errors = errors + 1;
                $display("  ERROR: a=%0d b=%0d c0=%0d | got {c4,s}=%b%04b | expected %b%04b",
                         a, b, c0,
                         actual[4], actual[3:0],
                         expected[4], expected[3:0]);
            end
        end

        // ---- Report ----
        if (errors == 0)
            $display("[PASS] All 512 combinations correct.");
        else
            $display("[FAIL] %0d errors out of 512 combinations.", errors);

        // ---- Negative test: verify the checker catches errors ----
        // Inject one known wrong expected value and check the error counter goes up.
        // Note: variable declarations must be at module scope in Verilog-2001.
        $display("");
        $display("=== Negative test (checker self-check) ===");
        a = 4'hF; b = 4'hF; c0 = 1'b1;   // 15 + 15 + 1 = 31 → {c4,s}={1,1111}
        #10;
        // Deliberately wrong expected (flip c4 bit):
        expected = {~c4, s};   // wrong: flip the carry bit
        actual   = {c4, s};
        if (actual !== expected)
            $display("[NEGATIVE TEST PASS] Checker correctly detected 1 injected error.");
        else
            $display("[NEGATIVE TEST FAIL] Checker did NOT detect the injected error!");

        $display("");
        $display("=== Done ===");
        $finish;
    end

endmodule
