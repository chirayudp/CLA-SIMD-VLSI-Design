// Exhaustive test of the combinational SIMD adder: 2^18 = 262144 combinations
// (a, b, cin, simd_mode), both modes.
`timescale 1ns/1ps
module tb_simd8;
    reg  [7:0] a, b;
    reg        cin, simd_mode;
    wire [7:0] s;
    wire       c4, c8;
    reg  [4:0] lo, hi;
    reg  [9:0] exp;      // {c8, c4, s}
    integer    i, errors, nvec;

    simd8 dut (.a(a), .b(b), .cin(cin), .simd_mode(simd_mode), .s(s), .c4(c4), .c8(c8));

    initial begin
        errors = 0; nvec = 0;
        for (i = 0; i < 262144; i = i + 1) begin
            {simd_mode, cin, b, a} = i[17:0];
            #5;
            lo  = a[3:0] + b[3:0] + cin;
            hi  = a[7:4] + b[7:4] + (simd_mode ? 1'b0 : lo[4]);
            exp = {hi[4], lo[4], hi[3:0], lo[3:0]};
`ifdef NEG
            exp = exp ^ 10'b0000010000;
`endif
            nvec = nvec + 1;
            if ({c8, c4, s} !== exp) begin
                errors = errors + 1;
                if (errors <= 5)
                    $display("MISMATCH mode=%b a=%h b=%h cin=%b got=%b exp=%b",
                             simd_mode, a, b, cin, {c8, c4, s}, exp);
            end
            #5;
        end
        $display("RESULT tb_simd8: vectors=%0d errors=%0d %s", nvec, errors,
                 (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
