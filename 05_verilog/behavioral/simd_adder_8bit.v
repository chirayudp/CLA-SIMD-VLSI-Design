// =============================================================================
// File   : 05_verilog/behavioral/simd_adder_8bit.v
// Module : simd_adder_8bit (Behavioral 8-bit Reconfigurable SIMD CLA Adder)
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: Chirayu D P, 2025102013
// =============================================================================

`timescale 1ns / 1ps

module simd_adder_8bit (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire       Cin,
    input  wire       SIMD_MODE,
    output wire [7:0] S,
    output wire       C4,
    output wire       C8
);

    wire Cin_hi;

    cla_4bit CLA0 (
        .A   (A[3:0]),
        .B   (B[3:0]),
        .Cin (Cin),
        .S   (S[3:0]),
        .Cout(C4)
    );

    carry_gate CGATE (
        .C4_lo    (C4),
        .SIMD_MODE(SIMD_MODE),
        .Cin_hi   (Cin_hi)
    );

    cla_4bit CLA1 (
        .A   (A[7:4]),
        .B   (B[7:4]),
        .Cin (Cin_hi),
        .S   (S[7:4]),
        .Cout(C8)
    );

endmodule