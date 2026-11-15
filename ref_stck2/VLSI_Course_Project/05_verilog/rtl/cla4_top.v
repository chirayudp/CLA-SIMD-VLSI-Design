// Part I circuit of Fig. 1(i): input flip-flops (a, b, c0), 4-bit CLA,
// output flip-flops (s, c4). Latency: 2 clock edges from pins to pins.
`timescale 1ns/1ps
module cla4_top (
    input  wire       clk,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output wire [3:0] s,
    output wire       c4
);
    wire [3:0] a_q, b_q, s_d;
    wire       c0_q, c4_d;

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : g_reg
            dff u_a (.clk(clk), .d(a[i]),   .q(a_q[i]));
            dff u_b (.clk(clk), .d(b[i]),   .q(b_q[i]));
            dff u_s (.clk(clk), .d(s_d[i]), .q(s[i]));
        end
    endgenerate
    dff u_c0 (.clk(clk), .d(c0),   .q(c0_q));
    dff u_c4 (.clk(clk), .d(c4_d), .q(c4));

    cla4 u_cla (.a(a_q), .b(b_q), .c0(c0_q), .s(s_d), .c4(c4_d));
endmodule
