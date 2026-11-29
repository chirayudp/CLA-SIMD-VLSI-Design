// =============================================================================
// File: 05_verilog/tb/tb_simd8_top.v
// Project: SIMD 8-bit Reconfigurable Adder, EC2.201 VLSI Design, IIIT Hyderabad
// Student: Chirayu D P, 2025102013
// Verification: Static testbench review completed (registered Mode 0, Mode 1,
//               and dynamic mode-switching checks). Live iverilog/vvp execution
//               BLOCKED by run_command permission timeout in this session.
//
// PURPOSE
// -------
// Testbench for simd8_top (the registered 8-bit SIMD adder).
// Tests both modes with key corner cases including mode switching.
// =============================================================================

`timescale 1ns/1ps

module tb_simd8_top;

    reg       clk;
    reg [7:0] a_in, b_in;
    reg       cin_in, mode_in;

    wire [7:0] s_out;
    wire       c4_out, c8_out;

    simd8_top dut (
        .clk(clk), .a_in(a_in), .b_in(b_in),
        .cin_in(cin_in), .mode_in(mode_in),
        .s_out(s_out), .c4_out(c4_out), .c8_out(c8_out)
    );

    initial clk = 0;
    always #10 clk = ~clk;   // 20 ns period = 50 MHz

    integer errors;

    task apply_check_m0;
        // Mode 0: 8-bit addition
        input [7:0] ta, tb;
        input       tcin;
        input [8:0] texp9;   // expected {c8, s[7:0]}
        begin
            a_in    = ta; b_in = tb;
            cin_in  = tcin; mode_in = 0;
            @(posedge clk);
            @(posedge clk);
            #1;
            if ({c8_out, s_out} !== texp9) begin
                errors = errors + 1;
                $display("  M0 ERR: a=%h b=%h cin=%0d | got {c8,s}=%b_%08b | exp %b_%08b",
                         ta,tb,tcin, c8_out,s_out, texp9[8],texp9[7:0]);
            end
        end
    endtask

    task apply_check_m1;
        // Mode 1: two independent 4-bit additions
        input [7:0] ta, tb;
        input       tcin;
        input [4:0] exp_lo;   // expected {c4, s[3:0]}
        input [4:0] exp_hi;   // expected {c8, s[7:4]}
        begin
            a_in    = ta; b_in = tb;
            cin_in  = tcin; mode_in = 1;
            @(posedge clk);
            @(posedge clk);
            #1;
            if ({c4_out, s_out[3:0]} !== exp_lo) begin
                errors = errors + 1;
                $display("  M1 LO ERR: a=%h b=%h cin=%0d | got {c4,s_lo}=%b_%04b | exp %b_%04b",
                         ta,tb,tcin, c4_out,s_out[3:0], exp_lo[4],exp_lo[3:0]);
            end
            if ({c8_out, s_out[7:4]} !== exp_hi) begin
                errors = errors + 1;
                $display("  M1 HI ERR: a=%h b=%h cin=%0d | got {c8,s_hi}=%b_%04b | exp %b_%04b",
                         ta,tb,tcin, c8_out,s_out[7:4], exp_hi[4],exp_hi[3:0]);
            end
        end
    endtask

    initial begin
        $dumpfile("tb_simd8_top.vcd");
        $dumpvars(0, tb_simd8_top);

        errors = 0;
        a_in=0; b_in=0; cin_in=0; mode_in=0;
        // Wait >100 ns so FPGA post-synthesis GSR pulse deasserts before vectors
        #120;
        @(posedge clk); @(posedge clk);  // flush pipeline

        $display("=== simd8_top Mode 0 (8-bit add) tests ===");
        apply_check_m0(8'h00, 8'h00, 0, 9'h000);  // 0+0+0=0
        apply_check_m0(8'hFF, 8'h01, 0, 9'h100);  // 255+1=256 → c8=1, s=0
        apply_check_m0(8'hFF, 8'hFF, 1, 9'h1FF);  // 255+255+1=511 → c8=1,s=255
        apply_check_m0(8'h55, 8'hAA, 0, 9'hFF);   // 85+170=255 → no carry
        apply_check_m0(8'h7F, 8'h01, 0, 9'h80);   // 127+1=128

        $display("");
        $display("=== simd8_top Mode 1 (two 4-bit adds) tests ===");
        // a=0xAB, b=0xCD, cin=0
        // lo: A+C+0 = 0xB+0xD+0 = 11+13=24 → {1,1000}
        // hi: A+C   = 0xA+0xC   = 10+12=22 → {1,0110}
        apply_check_m1(8'hAB, 8'hCD, 0, 5'b11000, 5'b10110);

        // a=0x00, b=0x00, cin=0 → both halves 0
        apply_check_m1(8'h00, 8'h00, 0, 5'b00000, 5'b00000);

        // a=0xFF, b=0xFF, cin=1
        // lo: F+F+1=16+1... wait: 0xF=15, 0xF=15, cin=1 → 15+15+1=31 → {1,1111}
        // hi: F+F+0=30 → {1,1110}
        apply_check_m1(8'hFF, 8'hFF, 1, 5'b11111, 5'b11110);

        // Mode switch test: switch from mode 0 to mode 1 on the same data
        $display("");
        $display("=== Mode switch test: mode 0 then mode 1 on same data ===");
        apply_check_m0(8'hAB, 8'hCD, 0, 9'h178); // 0xAB+0xCD=0x178 → c8=1,s=0x78
        apply_check_m1(8'hAB, 8'hCD, 0, 5'b11000, 5'b10110);

        if (errors == 0)
            $display("[PASS] All simd8_top tests correct.");
        else
            $display("[FAIL] %0d errors.", errors);

        $display("=== Done ===");
        $finish;
    end

endmodule
