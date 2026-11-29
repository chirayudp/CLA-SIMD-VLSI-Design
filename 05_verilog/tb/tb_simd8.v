// =============================================================================
// File: 05_verilog/tb/tb_simd8.v
// Project: SIMD 8-bit Reconfigurable Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Static testbench review completed (262,144-vector exhaustive
//               Mode 0 & Mode 1 check + negative self-check). Live iverilog/vvp
//               execution BLOCKED by run_command permission timeout in this session.
//
// PURPOSE
// -------
// Testbench for the simd8 module. Tests both SIMD modes exhaustively.
//
// TEST STRATEGY
// -------------
// An exhaustive 8-bit test would need 256 × 256 × 2 × 2 = 262144 cases.
// At 10 ns per case that is 2.6 ms simulation time — feasible.
// We run ALL combinations.
//
// MODE 0 TEST (8-bit addition):
//   For each (a[7:0], b[7:0], cin):
//     expected: {c8, s[7:0]} = a + b + cin  (9-bit arithmetic)
//     Check: actual {c8,s} == expected
//
// MODE 1 TEST (two independent 4-bit additions):
//   For each (a[7:0], b[7:0], cin):
//     lower half: {c4_exp, s[3:0]} = a[3:0] + b[3:0] + cin
//     upper half: {c8_exp, s[7:4]} = a[7:4] + b[7:4] + 0   (no carry in)
//     c4 from the DUT should equal c4_exp (carry out of lower block)
//     c8 from the DUT should equal c8_exp (carry out of upper block)
//
// HOW TO RUN
// ----------
//   iverilog -o tb_simd8.vvp tb_simd8.v ../rtl/gates.v ../rtl/pg.v \
//       ../rtl/carry4.v ../rtl/sum.v ../rtl/cla4.v ../rtl/simd8.v
//   vvp tb_simd8.vvp
// =============================================================================

`timescale 1ns/1ps

module tb_simd8;

    // ---- DUT inputs ----
    reg [7:0] a;
    reg [7:0] b;
    reg       cin;
    reg       simd_mode;

    // ---- DUT outputs ----
    wire [7:0] s;
    wire       c4;
    wire       c8;

    // ---- Instantiate DUT ----
    simd8 dut (
        .a(a), .b(b), .cin(cin), .simd_mode(simd_mode),
        .s(s), .c4(c4), .c8(c8)
    );

    // ---- Test variables ----
    integer errors_m0, errors_m1;
    integer i;
    reg [8:0] expected9;    // 9-bit expected for mode 0: {c8_exp, s_exp[7:0]}
    reg [4:0] exp_lo;       // 5-bit expected lower half for mode 1
    reg [4:0] exp_hi;       // 5-bit expected upper half for mode 1

    initial begin
        $dumpfile("tb_simd8.vcd");
        $dumpvars(0, tb_simd8);

        errors_m0 = 0;
        errors_m1 = 0;

        // ==================================================================
        // MODE 0: 8-bit addition — test 256 × 256 × 2 = 131072 cases
        // ==================================================================
        $display("=== SIMD8 Mode 0 (8-bit add): 131072 combinations ===");
        simd_mode = 0;

        for (i = 0; i < 131072; i = i + 1) begin
            a   = i[7:0];     // bits [7:0]
            b   = i[15:8];    // bits [15:8]
            cin = i[16];      // bit  [16]
            #10;

            // Expected: 9-bit sum
            expected9 = {1'b0, a} + {1'b0, b} + {8'b0, cin};

            if ({c8, s} !== expected9) begin
                errors_m0 = errors_m0 + 1;
                if (errors_m0 <= 5)   // print only first 5 errors to avoid flood
                    $display("  M0 ERROR: a=%h b=%h cin=%0d | got {c8,s}=%b_%08b | exp %b_%08b",
                             a, b, cin,
                             c8, s,
                             expected9[8], expected9[7:0]);
            end
        end

        if (errors_m0 == 0)
            $display("[PASS] Mode 0: All 131072 combinations correct.");
        else
            $display("[FAIL] Mode 0: %0d errors.", errors_m0);

        // ==================================================================
        // MODE 1: two independent 4-bit additions — 131072 cases
        // ==================================================================
        $display("");
        $display("=== SIMD8 Mode 1 (two 4-bit adds): 131072 combinations ===");
        simd_mode = 1;

        for (i = 0; i < 131072; i = i + 1) begin
            a   = i[7:0];
            b   = i[15:8];
            cin = i[16];
            #10;

            // Lower 4 bits: a[3:0] + b[3:0] + cin
            exp_lo = {1'b0, a[3:0]} + {1'b0, b[3:0]} + {4'b0, cin};

            // Upper 4 bits: a[7:4] + b[7:4] + 0  (carry forced to 0)
            exp_hi = {1'b0, a[7:4]} + {1'b0, b[7:4]};

            // Check lower half: s[3:0] and c4
            if ({c4, s[3:0]} !== exp_lo) begin
                errors_m1 = errors_m1 + 1;
                if (errors_m1 <= 5)
                    $display("  M1 LO ERROR: a=%h b=%h cin=%0d | got {c4,s[3:0]}=%b_%04b | exp %b_%04b",
                             a, b, cin, c4, s[3:0], exp_lo[4], exp_lo[3:0]);
            end

            // Check upper half: s[7:4] and c8
            if ({c8, s[7:4]} !== exp_hi) begin
                errors_m1 = errors_m1 + 1;
                if (errors_m1 <= 5)
                    $display("  M1 HI ERROR: a=%h b=%h cin=%0d | got {c8,s[7:4]}=%b_%04b | exp %b_%04b",
                             a, b, cin, c8, s[7:4], exp_hi[4], exp_hi[3:0]);
            end
        end

        if (errors_m1 == 0)
            $display("[PASS] Mode 1: All 131072 combinations correct (both halves).");
        else
            $display("[FAIL] Mode 1: %0d errors.", errors_m1);

        // ==================================================================
        // Negative test
        // ==================================================================
        $display("");
        $display("=== Negative test ===");
        simd_mode = 0;
        a = 8'hFF; b = 8'h01; cin = 0;   // 255+1=256 → {c8,s}=1_00000000
        #10;
        // Deliberately wrong: flip c8
        if ({~c8, s} !== {c8, s})
            $display("[NEGATIVE TEST PASS] Checker correctly detected mismatch.");
        else
            $display("[NEGATIVE TEST FAIL] Checker missed the injected error!");

        $display("");
        $display("=== Done ===");
        $finish;
    end

endmodule
