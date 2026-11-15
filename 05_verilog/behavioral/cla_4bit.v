
`timescale 1ns / 1ps

module cla_4bit (
    input  wire [3:0] A,     // 4-bit input operand A
    input  wire [3:0] B,     // 4-bit input operand B
    input  wire       Cin,   // carry input

    output wire [3:0] S,     // 4-bit sum
    output wire       Cout   // carry output
);

    wire [3:0] P;   // Propagate: P[i] = A[i] XOR B[i]
    wire [3:0] G;   // Generate:  G[i] = A[i] AND B[i]
    wire [4:0] C;   // Carries:   C[0]=Cin, C[1..3]=intermediate, C[4]=Cout


    assign P = A ^ B;    // P[3:0] = A[3:0] XOR B[3:0]  (all four bits in parallel)

    assign G = A & B;    // G[3:0] = A[3:0] AND B[3:0]  (all four bits in parallel)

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


    assign S[0] = P[0] ^ C[0];   // S_0 = P_0 XOR C_0  (C_0 = Cin)
    assign S[1] = P[1] ^ C[1];   // S_1 = P_1 XOR C_1
    assign S[2] = P[2] ^ C[2];   // S_2 = P_2 XOR C_2
    assign S[3] = P[3] ^ C[3];   // S_3 = P_3 XOR C_3


    assign Cout = C[4];


endmodule

