// SIMD 8-bit adder: two CLA4 blocks and a carry-gating cell.
//   simd_mode = 0: one 8-bit add, carry of CLA0 goes into CLA1.
//   simd_mode = 1: two independent 4-bit adds, carry into CLA1 forced to 0.
// Pure combinational block (no flip-flop on the carry between the two CLAs).
// Carry gating: cin1 = c4 AND (NOT simd_mode), built as INV + NAND2 + INV.
`timescale 1ns/1ps
module simd8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output wire [7:0] s,
    output wire       c4,    // carry out of the low 4 bits (CLA0)
    output wire       c8     // carry out of the high 4 bits (CLA1)
);
    wire mode_n, cg_n, cin1;

    cla4 u_cla0 (.a(a[3:0]), .b(b[3:0]), .c0(cin),  .s(s[3:0]), .c4(c4));

    not  u_mi (mode_n, simd_mode);
    nand u_cg (cg_n, c4, mode_n);
    not  u_ci (cin1, cg_n);

    cla4 u_cla1 (.a(a[7:4]), .b(b[7:4]), .c0(cin1), .s(s[7:4]), .c4(c8));
endmodule
