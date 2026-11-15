// Positive-edge D flip-flop, no reset (same pins as the transistor-level DFF).
`timescale 1ns/1ps
module dff (
    input  wire clk,
    input  wire d,
    output reg  q
);
    initial q = 1'b0;
    always @(posedge clk) q <= d;
endmodule
