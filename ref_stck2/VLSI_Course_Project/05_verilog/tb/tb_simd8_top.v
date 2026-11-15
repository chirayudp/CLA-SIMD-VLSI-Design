// Registered Part II circuit. 8 directed vectors (4 per mode, dumped for the
// waveform figure), then all 2^18 input combinations (both modes).
// Same timing convention as tb_cla4_top. Works on the post-synthesis netlist.
`timescale 1ns/1ps
module tb_simd8_top;
    reg        clk;
    reg  [7:0] a, b;
    reg        cin, simd_mode;
    wire [7:0] s;
    wire       c4, c8;

    reg  [9:0] exp1, exp2;     // {c8, c4, s}
    reg        v1, v2;
    integer    i, errors, nvec;

    simd8_top dut (.clk(clk), .a(a), .b(b), .cin(cin), .simd_mode(simd_mode),
                   .s(s), .c4(c4), .c8(c8));

    initial clk = 1'b0;
    always #5 clk = ~clk;      // 100 MHz

    task step;
        input [17:0] vec;      // {simd_mode, cin, b, a}
        input        valid;
        reg   [4:0]  lo, hi;
        reg   [9:0]  e;
        begin
            @(negedge clk);
            if (v2) begin
                nvec = nvec + 1;
                if ({c8, c4, s} !== exp2) begin
                    errors = errors + 1;
                    if (errors <= 5)
                        $display("MISMATCH t=%0t got=%b exp=%b", $time, {c8, c4, s}, exp2);
                end
            end
            exp2 = exp1; v2 = v1;
            lo = vec[3:0] + vec[11:8] + vec[16];
            hi = vec[7:4] + vec[15:12] + (vec[17] ? 1'b0 : lo[4]);
            e  = {hi[4], lo[4], hi[3:0], lo[3:0]};
`ifdef NEG
            e = e ^ 10'b0000010000;
`endif
            exp1 = e; v1 = valid;
            {simd_mode, cin, b, a} = vec;
        end
    endtask

    initial begin
        errors = 0; nvec = 0; v1 = 0; v2 = 0; exp1 = 0; exp2 = 0;
        a = 0; b = 0; cin = 0; simd_mode = 0;
        #200;
`ifdef DUMP
        $dumpfile("simd8_top.vcd");
        $dumpvars(0, tb_simd8_top.clk, tb_simd8_top.simd_mode, tb_simd8_top.a,
                     tb_simd8_top.b, tb_simd8_top.cin, tb_simd8_top.s,
                     tb_simd8_top.c4, tb_simd8_top.c8);
`endif
        // directed vectors: mode cin   b      a
        step({1'b0, 1'b0, 8'h00, 8'hFF}, 1);   // mode 0: FF + 00 = 0FF
        step({1'b0, 1'b1, 8'h00, 8'hFF}, 1);   // mode 0: carry in ripples through 8 bits: s = 00, c8 = 1
        step({1'b0, 1'b0, 8'h01, 8'h0F}, 1);   // mode 0: carry crosses the 4-bit boundary: s = 10
        step({1'b0, 1'b0, 8'h18, 8'hF8}, 1);   // mode 0: F8 + 18 = 110
        step({1'b1, 1'b0, 8'h01, 8'h0F}, 1);   // mode 1: carry blocked: low F+1 = 0 (c4 = 1), high 0+0 = 0
        step({1'b1, 1'b1, 8'h00, 8'hFF}, 1);   // mode 1: low F+0+1 = 0 (c4 = 1), high F+0 = F: s = F0
        step({1'b1, 1'b0, 8'h18, 8'hF8}, 1);   // mode 1: low 8+8 = 0 (c4 = 1), high F+1 = 0 (c8 = 1)
        step({1'b1, 1'b0, 8'h34, 8'h52}, 1);   // mode 1: no carries: low 2+4 = 6, high 5+3 = 8
        step(18'd0, 0);
        step(18'd0, 0);
        step(18'd0, 0);
`ifdef DUMP
        $dumpoff;
`endif
        $display("INFO tb_simd8_top: directed vectors=%0d errors=%0d", nvec, errors);
        // exhaustive
        for (i = 0; i < 262144; i = i + 1) step(i[17:0], 1);
        step(18'd0, 0);
        step(18'd0, 0);
        step(18'd0, 0);
        $display("RESULT tb_simd8_top: vectors=%0d errors=%0d %s", nvec, errors,
                 (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
