// Part II block with registers before and after it: all inputs registered
// (a, b, cin, simd_mode), all outputs registered (s, c4, c8).
`timescale 1ns/1ps
module simd8_top (
    input  wire       clk,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] s,
    output wire       c4,
    output wire       c8
);
    wire [7:0] a_q, b_q, s_d;
    wire       cin_q, mode_q, c4_d, c8_d;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : g_reg
            dff u_a (.clk(clk), .d(a[i]),   .q(a_q[i]));
            dff u_b (.clk(clk), .d(b[i]),   .q(b_q[i]));
            dff u_s (.clk(clk), .d(s_d[i]), .q(s[i]));
        end
    endgenerate
    dff u_cin  (.clk(clk), .d(cin),       .q(cin_q));
    dff u_mode (.clk(clk), .d(simd_mode), .q(mode_q));
    dff u_c4   (.clk(clk), .d(c4_d),      .q(c4));
    dff u_c8   (.clk(clk), .d(c8_d),      .q(c8));

    simd8 u_add (.a(a_q), .b(b_q), .cin(cin_q), .simd_mode(mode_q),
                 .s(s_d), .c4(c4_d), .c8(c8_d));
endmodule
