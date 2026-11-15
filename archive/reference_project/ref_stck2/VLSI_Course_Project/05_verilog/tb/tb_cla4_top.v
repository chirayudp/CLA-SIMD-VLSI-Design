// Registered Part I circuit. 8 directed vectors (dumped for the waveform
// figure), then all 512 input combinations. Inputs change on the falling
// clock edge, are captured on the next rising edge, and the result is at the
// output pins after the rising edge that follows (checked 2 falling edges
// after the vector was applied). Works unchanged on the post-synthesis
// netlist (starts after the 100 ns global reset of the Xilinx library).
`timescale 1ns/1ps
module tb_cla4_top;
    reg        clk;
    reg  [3:0] a, b;
    reg        c0;
    wire [3:0] s;
    wire       c4;

    reg  [4:0] exp1, exp2;
    reg        v1, v2;
    integer    i, errors, nvec;

    cla4_top dut (.clk(clk), .a(a), .b(b), .c0(c0), .s(s), .c4(c4));

    initial clk = 1'b0;
    always #5 clk = ~clk;      // 100 MHz

    task step;
        input [8:0] vec;       // {a, b, c0}
        input       valid;
        reg   [4:0] e;
        begin
            @(negedge clk);
            if (v2) begin
                nvec = nvec + 1;
                if ({c4, s} !== exp2) begin
                    errors = errors + 1;
                    if (errors <= 5)
                        $display("MISMATCH t=%0t got=%b exp=%b", $time, {c4, s}, exp2);
                end
            end
            exp2 = exp1; v2 = v1;
            e = vec[8:5] + vec[4:1] + vec[0];
`ifdef NEG
            e = e ^ 5'b00001;
`endif
            exp1 = e; v1 = valid;
            {a, b, c0} = vec;
        end
    endtask

    initial begin
        errors = 0; nvec = 0; v1 = 0; v2 = 0; exp1 = 0; exp2 = 0;
        a = 0; b = 0; c0 = 0;
        #200;
`ifdef DUMP
        $dumpfile("cla4_top.vcd");
        $dumpvars(0, tb_cla4_top.clk, tb_cla4_top.a, tb_cla4_top.b, tb_cla4_top.c0,
                     tb_cla4_top.s, tb_cla4_top.c4);
`endif
        // directed vectors            a     b    c0
        step({4'b0000, 4'b0000, 1'b0}, 1);   // 0 + 0
        step({4'b1111, 4'b0000, 1'b0}, 1);   // all propagate, no carry in: s = 1111
        step({4'b1111, 4'b0000, 1'b1}, 1);   // carry in ripples through all bits: s = 0000, c4 = 1
        step({4'b1010, 4'b0101, 1'b0}, 1);   // all propagate, alternating bits
        step({4'b1000, 4'b1000, 1'b0}, 1);   // generate in the top bit only: c4 = 1
        step({4'b0111, 4'b0001, 1'b0}, 1);   // generate in bit 0, propagated to bit 3
        step({4'b1001, 4'b0110, 1'b1}, 1);   // 9 + 6 + 1 = 16
        step({4'b1111, 4'b1111, 1'b1}, 1);   // largest result: 31
        step(9'd0, 0);
        step(9'd0, 0);
        step(9'd0, 0);
`ifdef DUMP
        $dumpoff;
`endif
        $display("INFO tb_cla4_top: directed vectors=%0d errors=%0d", nvec, errors);
        // exhaustive
        for (i = 0; i < 512; i = i + 1) step(i[8:0], 1);
        step(9'd0, 0);
        step(9'd0, 0);
        step(9'd0, 0);
        $display("RESULT tb_cla4_top: vectors=%0d errors=%0d %s", nvec, errors,
                 (errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
