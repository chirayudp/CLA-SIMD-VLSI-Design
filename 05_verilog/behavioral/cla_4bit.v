
// =============================================================================
// File   : 05_verilog/behavioral/cla_4bit.v
// Module : cla_4bit (Behavioral 4-bit CLA Adder)
// Course : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
// Student: Chirayu D P, 2025102013
// =============================================================================

`timescale 1ns / 1ps

module cla_4bit (
    input  wire [3:0] A,     
    input  wire [3:0] B,     
    input  wire       Cin,   

    output wire [3:0] S,     
    output wire       Cout   
);

    wire [3:0] P;   
    wire [3:0] G;   
    wire [4:0] C;   

    assign P = A ^ B;    

    assign G = A & B;    
    assign C[0] = Cin;

    assign C[1] = G[0]| (P[0] & C[0]);


    assign C[2] = G[1]
                | (P[1] & G[0])
                | (P[1] & P[0] & C[0]);


    assign C[3] = G[2]
                | (P[2] & G[1])
                | (P[2] & P[1] & G[0])
                | (P[2] & P[1] & P[0] & C[0]);


    assign C[4] = G[3]
                | (P[3] & G[2])
                | (P[3] & P[2] & G[1])
                | (P[3] & P[2] & P[1] & G[0])
                | (P[3] & P[2] & P[1] & P[0] & C[0]);


    assign S[0] = P[0] ^ C[0];   
    assign S[1] = P[1] ^ C[1];   
    assign S[2] = P[2] ^ C[2];   
    assign S[3] = P[3] ^ C[3];   


    assign Cout = C[4];


endmodule

