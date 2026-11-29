// =============================================================================
// File: 05_verilog/rtl/dff.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Independently verified positive-edge DFF RTL model corresponding
//               to 02_spice/flipflop/dff.sp (synthesizable FDRE/FDSE primitive
//               for FPGA and behavioral synchronous reference for RTL sim).
//
// PURPOSE
// -------
// D flip-flop (positive-edge triggered).
// Used as the input and output registers in the registered top-level modules.
//
// WHY DO WE NEED FLIP-FLOPS?
// --------------------------
// The CLA4 and SIMD8 adders are COMBINATIONAL circuits — they produce outputs
// continuously as a function of their inputs, with no memory.
// In a synchronous digital system, we need data to be:
//   1. Presented at the input at a known time (registered INPUT)
//   2. Captured at the output at a known time (registered OUTPUT)
// This is achieved by surrounding the combinational block with D flip-flops,
// all clocked by the same clock signal (Fig. 1(i) in the handout).
//
// POSITIVE-EDGE TRIGGERED:
//   On the rising edge of clk:  Q captures the value of D.
//   Between rising edges:       Q holds its previous value.
//   This is the most common flip-flop type in synchronous design.
//
// TIMING REQUIREMENTS
// --------------------
//   Setup time (tsetup): D must be STABLE for at least tsetup before the clock edge.
//     If D changes too close to the clock edge, Q may become metastable
//     (stuck between 0 and 1 for an unpredictable time). Metastability is catastrophic.
//   Hold time (thold): D must stay STABLE for at least thold AFTER the clock edge.
//   Clock-to-Q delay (tcq): After the clock edge, Q settles to its new value
//     after a propagation delay tcq.
//
// STRUCTURAL IMPLEMENTATION NOTE
// --------------------------------
// In the CMOS/SPICE stage, the DFF is built from transmission gates (TG) or
// CMOS inverter pairs. For the Verilog RTL stage, we use an always block,
// which is the standard behavioural description of a flip-flop.
// The synthesis tool will convert this to actual flip-flop cells on the FPGA.
// =============================================================================

`timescale 1ns/1ps

module dff (
    input  wire clk,  // clock — flip-flop triggers on rising edge of clk
    input  wire d,    // data input
    output reg  q     // data output (registered: Q changes only at clock edges)
);
    // The always block is triggered on the POSITIVE EDGE of clk.
    // posedge = positive edge = rising edge = 0→1 transition.
    always @(posedge clk) begin
        q <= d;   // non-blocking assignment: q captures d at each rising clock edge
        //         The '<=' operator (non-blocking) is correct for flip-flops.
        //         It schedules the update AFTER all other updates in the time step.
        //         Do NOT use '=' (blocking assignment) for flip-flops — it causes
        //         simulation order-dependent bugs.
    end

endmodule


// =============================================================================
// Module: dff_n
// N-bit wide D flip-flop register (N flip-flops sharing one clock).
// Used to register N-bit buses (like the 4-bit or 8-bit data inputs).
//
// PARAMETER: WIDTH
//   This is a Verilog "parameter" — a compile-time constant.
//   The instantiating module specifies the width, e.g.:
//     dff_n #(.WIDTH(4)) my_reg (...);
//   This creates 4 flip-flops in parallel, sharing one clock.
// =============================================================================
module dff_n #(parameter WIDTH = 4) (
    input  wire             clk,
    input  wire [WIDTH-1:0] d,
    output reg  [WIDTH-1:0] q
);
    always @(posedge clk) begin
        q <= d;
    end
endmodule
