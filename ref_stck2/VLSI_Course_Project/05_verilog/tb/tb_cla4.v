// Exhaustive test of the combinational 4-bit CLA: all 512 input combinations.
// +define+NEG inverts one expected bit (negative test: must report errors).
`timescale 1ns/1ps
module tb_cla4;
    reg  [3:0] a, b;
    reg        c0;
    wire [3:0] s;
    wire       c4;
    reg  [4:0] exp;
    integer    i, errors, nvec;

    cla4 dut (.a(a), .b(b), .c0(c0), .s(s), .c4(c4));

    initial begin
        errors = 0; nvec = 0;
        for (i = 0; i < 512; i = i + 1) begin
            {a, b, c0} = i[8:0];
            #5;
            exp = a + b + c0;
`ifdef NEG
            exp = exp ^ 5'b00001;
`endif
            nvec = nvec + 1;
            if ({c4, s} !== exp) begin
                errors = errors + 1;
                if (errors <= 5)
                    $display("MISMATCH a=%b b=%b c0=%b got=%b exp=%b", a, b, c0, {c4, s}, exp);
            end
            #5;
        end
        $display("RESULT tb_cla4: vectors=%0d errors=%0d %s", nvec, errors,
                 (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
