// =============================================================================
// File: 05_verilog/tb/tb_cla4_top.v
// Project: 4-bit CLA & 8-bit SIMD Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Static testbench review completed (2-cycle registered pipeline
//               checks, 10 corner vectors). Live iverilog/vvp execution BLOCKED
//               by run_command permission timeout in this session.
//
// PURPOSE
// -------
// Testbench for the registered cla4_top module.
// Tests the INPUT REGISTERS → CLA4 → OUTPUT REGISTERS pipeline.
//
// IMPORTANT DIFFERENCE from tb_cla4.v
// -------------------------------------
// cla4_top has flip-flops, so the output appears TWO clock cycles after input.
//   Cycle 1: Input DFFs capture a_in, b_in, c0_in
//   Cycle 2: Output DFFs capture s_comb, c4_comb
//   → s_out and c4_out are valid at the end of cycle 2 (after 2 rising edges).
//
// CLOCK PERIOD
// ------------
//   Period T = 20 ns → frequency = 50 MHz
//   This is intentionally slow (CLA4 is much faster); it just ensures timing
//   is met for the test. The SPICE simulation determines the true fmax.
//
// TEST VECTORS
// ------------
// We test a representative set of key cases:
//   - 0 + 0 + 0 = 0
//   - 15 + 15 + 1 = 31 (max inputs, carry out)
//   - 7 + 8 + 0 = 15 (no carry)
//   - 7 + 8 + 1 = 16 (carry out)
//   - 5 + 3 + 0 = 8
//   - random-looking values
// Plus a brief sequence to verify pipeline correctness.
// =============================================================================

`timescale 1ns/1ps

module tb_cla4_top;

    // ---- DUT inputs ----
    reg       clk;
    reg [3:0] a_in, b_in;
    reg       c0_in;

    // ---- DUT outputs ----
    wire [3:0] s_out;
    wire       c4_out;

    // ---- Instantiate DUT ----
    cla4_top dut (
        .clk(clk), .a_in(a_in), .b_in(b_in), .c0_in(c0_in),
        .s_out(s_out), .c4_out(c4_out)
    );

    // ---- Clock generator ----
    // T = 20 ns (50 MHz). The clock starts at 0 and toggles every 10 ns.
    initial clk = 0;
    always #10 clk = ~clk;   // toggle every 10 ns → period = 20 ns

    // ---- Test task ----
    // Apply inputs, wait TWO clock cycles, then check outputs.
    // "expected" is the 5-bit arithmetic sum {c4_exp, s_exp}.
    integer errors;
    task apply_and_check;
        input [3:0] ta, tb_in;
        input       tc0;
        input [4:0] texp;    // expected {c4, s[3:0]}
        begin
            a_in  = ta;
            b_in  = tb_in;
            c0_in = tc0;
            @(posedge clk);  // wait for 1st rising edge (inputs captured)
            @(posedge clk);  // wait for 2nd rising edge (outputs captured)
            #1;              // tiny delay to let DFF outputs settle in simulation

            if ({c4_out, s_out} !== texp) begin
                errors = errors + 1;
                $display("  ERROR: a=%0d b=%0d c0=%0d | got {c4,s}=%b%04b | exp %b%04b",
                         ta, tb_in, tc0,
                         c4_out, s_out,
                         texp[4], texp[3:0]);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_cla4_top.vcd");
        $dumpvars(0, tb_cla4_top);

        errors = 0;
        a_in  = 0; b_in = 0; c0_in = 0;

        // Wait >100 ns so FPGA post-synthesis GSR pulse deasserts before vectors
        #120;
        // Wait for 2 cycles before starting to flush pipeline
        @(posedge clk);
        @(posedge clk);

        $display("=== cla4_top Registered Pipeline Test ===");

        // Test cases: (a, b, c0, expected {c4,s})
        apply_and_check(4'd0,  4'd0,  1'b0, 5'd0);   // 0+0+0 = 0
        apply_and_check(4'd15, 4'd15, 1'b1, 5'd31);  // 15+15+1 = 31 → {1,1111}
        apply_and_check(4'd7,  4'd8,  1'b0, 5'd15);  // 7+8+0 = 15 → {0,1111}
        apply_and_check(4'd7,  4'd8,  1'b1, 5'd16);  // 7+8+1 = 16 → {1,0000}
        apply_and_check(4'd5,  4'd3,  1'b0, 5'd8);   // 5+3+0 = 8  → {0,1000}
        apply_and_check(4'd10, 4'd6,  1'b1, 5'd17);  // 10+6+1=17 → {1,0001}
        apply_and_check(4'd1,  4'd1,  1'b0, 5'd2);   // 1+1+0 = 2  → {0,0010}
        apply_and_check(4'd15, 4'd0,  1'b0, 5'd15);  // 15+0+0=15 → {0,1111}
        apply_and_check(4'd15, 4'd0,  1'b1, 5'd16);  // 15+0+1=16 → {1,0000}
        apply_and_check(4'd8,  4'd8,  1'b0, 5'd16);  // 8+8+0 = 16 → {1,0000}

        if (errors == 0)
            $display("[PASS] All registered pipeline test cases correct.");
        else
            $display("[FAIL] %0d errors.", errors);

        $display("=== Done ===");
        $finish;
    end

endmodule
