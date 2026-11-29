// =============================================================================
// File   : 05_verilog/behavioral/tb_simd.v
// Module : tb_simd (Exhaustive Behavioral SIMD8 Testbench)
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: Chirayu D P, 2025102013
// =============================================================================

`timescale 1ns / 1ps

module tb_simd;

    reg  [7:0] A;
    reg  [7:0] B;
    reg        Cin;
    reg        SIMD_MODE;

    wire [7:0] S;
    wire       C4;
    wire       C8;

    simd_adder_8bit simd (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SIMD_MODE(SIMD_MODE),
        .S(S),
        .C4(C4),
        .C8(C8)
    );

    integer i;
    integer errors_m0;
    integer errors_m1_lo;
    integer errors_m1_hi;
    integer carry_errors;
    integer switch_errors;
    integer total_errors;

    reg [8:0] expected_m0;
    reg [4:0] expected_lo;
    reg [4:0] expected_hi;

    initial begin
        $dumpfile("tb_simd.vcd");
        $dumpvars(0, tb_simd);
    end

    initial begin
        errors_m0 = 0;
        errors_m1_lo = 0;
        errors_m1_hi = 0;
        carry_errors = 0;
        switch_errors = 0;

        $display("Carry control check");

        SIMD_MODE = 0; A = 8'h00; B = 8'h00; Cin = 0; #5;
        if (C4 !== 1'b0 || simd.Cin_hi !== 1'b0)
            carry_errors = carry_errors + 1;

        SIMD_MODE = 0; A = 8'hFF; B = 8'h01; Cin = 0; #5;
        if (C4 !== 1'b1 || simd.Cin_hi !== 1'b1)
            carry_errors = carry_errors + 1;

        SIMD_MODE = 1; A = 8'h00; B = 8'h00; Cin = 0; #5;
        if (C4 !== 1'b0 || simd.Cin_hi !== 1'b0)
            carry_errors = carry_errors + 1;

        SIMD_MODE = 1; A = 8'hFF; B = 8'h01; Cin = 0; #5;
        if (C4 !== 1'b1 || simd.Cin_hi !== 1'b0)
            carry_errors = carry_errors + 1;

        if (carry_errors == 0)
            $display("Carry control: PASS");
        else
            $display("Carry control: FAIL (%0d errors)", carry_errors);

        $display("");
        $display("8-bit addition test");

        SIMD_MODE = 0;

        for (i = 0; i < 131072; i = i + 1) begin
            A = i[7:0];
            B = i[15:8];
            Cin = i[16];
            #20;

            expected_m0 = {1'b0, A} + {1'b0, B} + {8'b0, Cin};

            if ({C8, S} !== expected_m0) begin
                errors_m0 = errors_m0 + 1;
                if (errors_m0 <= 5)
                    $display("FAIL: A=%0d B=%0d Cin=%0b Expected=%0d Got=%0d",
                             A, B, Cin, expected_m0, {C8, S});
            end
        end

        if (errors_m0 == 0)
            $display("8-bit addition: PASS (131072 tests)");
        else
            $display("8-bit addition: FAIL (%0d errors)", errors_m0);

        $display("");
        $display("Two 4-bit addition test");

        SIMD_MODE = 1;

        for (i = 0; i < 131072; i = i + 1) begin
            A = i[7:0];
            B = i[15:8];
            Cin = i[16];
            #20;

            expected_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + {4'b0, Cin};
            expected_hi = {1'b0, A[7:4]} + {1'b0, B[7:4]};

            if ({C4, S[3:0]} !== expected_lo) begin
                errors_m1_lo = errors_m1_lo + 1;
                if (errors_m1_lo <= 5)
                    $display("Lower part FAIL: A=%0d B=%0d Cin=%0b Expected=%0d Got=%0d",
                             A[3:0], B[3:0], Cin, expected_lo, {C4, S[3:0]});
            end

            if ({C8, S[7:4]} !== expected_hi) begin
                errors_m1_hi = errors_m1_hi + 1;
                if (errors_m1_hi <= 5)
                    $display("Upper part FAIL: A=%0d B=%0d Expected=%0d Got=%0d",
                             A[7:4], B[7:4], expected_hi, {C8, S[7:4]});
            end
        end

        if (errors_m1_lo == 0)
            $display("Lower 4-bit addition: PASS (131072 tests)");
        else
            $display("Lower 4-bit addition: FAIL (%0d errors)", errors_m1_lo);

        if (errors_m1_hi == 0)
            $display("Upper 4-bit addition: PASS (131072 tests)");
        else
            $display("Upper 4-bit addition: FAIL (%0d errors)", errors_m1_hi);

        $display("");
        $display("Mode change test");

        A = 8'h5F;
        B = 8'h2B;
        Cin = 1'b1;

        SIMD_MODE = 0;
        #20;
        if ({C8, S} !== 9'd139) begin
            switch_errors = switch_errors + 1;
            $display("8-bit mode FAIL: Expected=139 Got=%0d", {C8, S});
        end else begin
            $display("8-bit mode: PASS (139)");
        end

        SIMD_MODE = 1;
        #20;
        if ({C4, S[3:0]} !== 5'd27) begin
            switch_errors = switch_errors + 1;
            $display("Lower part FAIL: Expected=27 Got=%0d", {C4, S[3:0]});
        end else begin
            $display("Lower part: PASS (27)");
        end

        if ({C8, S[7:4]} !== 5'd7) begin
            switch_errors = switch_errors + 1;
            $display("Upper part FAIL: Expected=7 Got=%0d", {C8, S[7:4]});
        end else begin
            $display("Upper part: PASS (7)");
        end

        total_errors = errors_m0 + errors_m1_lo + errors_m1_hi
                     + carry_errors + switch_errors;

        $display("");
        $display("Final result");
        $display("8-bit mode errors:       %0d", errors_m0);
        $display("Lower 4-bit errors:      %0d", errors_m1_lo);
        $display("Upper 4-bit errors:      %0d", errors_m1_hi);
        $display("Carry control errors:   %0d", carry_errors);
        $display("Mode change errors:     %0d", switch_errors);
        $display("Total errors:           %0d", total_errors);

        if (total_errors == 0)
            $display("OVERALL RESULT: PASS");
        else
            $display("OVERALL RESULT: FAIL");

        $finish;
    end

endmodule