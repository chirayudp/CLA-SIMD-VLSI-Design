// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sun Nov 29 16:44:01 2026
// Host        : athanatos running 64-bit Ubuntu 24.04.5 LTS
// Command     : write_verilog -mode funcsim -force
//               /home/chirayudp/designs/cla_simd_project/06_fpga/vivado_out/cla4_top_synth_netlist.v
// Design      : cla4_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
module cla4_top
   (clk,
    a_in,
    b_in,
    c0_in,
    s_out,
    c4_out);
  input clk;
  input [3:0]a_in;
  input [3:0]b_in;
  input c0_in;
  output [3:0]s_out;
  output c4_out;

  wire [3:0]a_in;
  wire [3:0]a_in_IBUF;
  wire [3:0]a_reg;
  wire [3:0]b_in;
  wire [3:0]b_in_IBUF;
  wire c0_in;
  wire c0_in_IBUF;
  wire c0_reg;
  wire c4_out;
  wire c4_out_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire d;
  wire [3:0]s_comb;
  wire [3:0]s_out;
  wire [3:0]s_out_OBUF;

  IBUF \a_in_IBUF[0]_inst 
       (.I(a_in[0]),
        .O(a_in_IBUF[0]));
  IBUF \a_in_IBUF[1]_inst 
       (.I(a_in[1]),
        .O(a_in_IBUF[1]));
  IBUF \a_in_IBUF[2]_inst 
       (.I(a_in[2]),
        .O(a_in_IBUF[2]));
  IBUF \a_in_IBUF[3]_inst 
       (.I(a_in[3]),
        .O(a_in_IBUF[3]));
  IBUF \b_in_IBUF[0]_inst 
       (.I(b_in[0]),
        .O(b_in_IBUF[0]));
  IBUF \b_in_IBUF[1]_inst 
       (.I(b_in[1]),
        .O(b_in_IBUF[1]));
  IBUF \b_in_IBUF[2]_inst 
       (.I(b_in[2]),
        .O(b_in_IBUF[2]));
  IBUF \b_in_IBUF[3]_inst 
       (.I(b_in[3]),
        .O(b_in_IBUF[3]));
  IBUF c0_in_IBUF_inst
       (.I(c0_in),
        .O(c0_in_IBUF));
  OBUF c4_out_OBUF_inst
       (.I(c4_out_OBUF),
        .O(c4_out));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  dff_n reg_a
       (.CLK(clk_IBUF_BUFG),
        .D(a_in_IBUF),
        .Q(a_reg));
  dff_n_0 reg_b
       (.CLK(clk_IBUF_BUFG),
        .D(b_in_IBUF),
        .Q(a_reg),
        .c0_reg(c0_reg),
        .d(d),
        .\q_reg[3]_0 (s_comb));
  dff reg_c0
       (.CLK(clk_IBUF_BUFG),
        .c0_in_IBUF(c0_in_IBUF),
        .c0_reg(c0_reg));
  dff_1 reg_c4
       (.CLK(clk_IBUF_BUFG),
        .c4_out_OBUF(c4_out_OBUF),
        .d(d));
  dff_n_2 reg_s
       (.CLK(clk_IBUF_BUFG),
        .D(s_comb),
        .Q(s_out_OBUF));
  OBUF \s_out_OBUF[0]_inst 
       (.I(s_out_OBUF[0]),
        .O(s_out[0]));
  OBUF \s_out_OBUF[1]_inst 
       (.I(s_out_OBUF[1]),
        .O(s_out[1]));
  OBUF \s_out_OBUF[2]_inst 
       (.I(s_out_OBUF[2]),
        .O(s_out[2]));
  OBUF \s_out_OBUF[3]_inst 
       (.I(s_out_OBUF[3]),
        .O(s_out[3]));
endmodule

module dff
   (c0_reg,
    c0_in_IBUF,
    CLK);
  output c0_reg;
  input c0_in_IBUF;
  input CLK;

  wire CLK;
  wire c0_in_IBUF;
  wire c0_reg;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(c0_in_IBUF),
        .Q(c0_reg),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_1
   (c4_out_OBUF,
    d,
    CLK);
  output c4_out_OBUF;
  input d;
  input CLK;

  wire CLK;
  wire c4_out_OBUF;
  wire d;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(d),
        .Q(c4_out_OBUF),
        .R(1'b0));
endmodule

module dff_n
   (Q,
    D,
    CLK);
  output [3:0]Q;
  input [3:0]D;
  input CLK;

  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;

  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(Q[3]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff_n" *) 
module dff_n_0
   (\q_reg[3]_0 ,
    d,
    D,
    CLK,
    Q,
    c0_reg);
  output [3:0]\q_reg[3]_0 ;
  output d;
  input [3:0]D;
  input CLK;
  input [3:0]Q;
  input c0_reg;

  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;
  wire [3:0]b_reg;
  wire c0_reg;
  wire d;
  wire \q[3]_i_2_n_0 ;
  wire [3:0]\q_reg[3]_0 ;

  LUT3 #(
    .INIT(8'h96)) 
    \q[0]_i_1 
       (.I0(b_reg[0]),
        .I1(Q[0]),
        .I2(c0_reg),
        .O(\q_reg[3]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h99969666)) 
    \q[1]_i_1 
       (.I0(b_reg[1]),
        .I1(Q[1]),
        .I2(b_reg[0]),
        .I3(Q[0]),
        .I4(c0_reg),
        .O(\q_reg[3]_0 [1]));
  LUT3 #(
    .INIT(8'h69)) 
    \q[2]_i_1 
       (.I0(Q[2]),
        .I1(\q[3]_i_2_n_0 ),
        .I2(b_reg[2]),
        .O(\q_reg[3]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h96996696)) 
    \q[3]_i_1 
       (.I0(Q[3]),
        .I1(b_reg[3]),
        .I2(b_reg[2]),
        .I3(\q[3]_i_2_n_0 ),
        .I4(Q[2]),
        .O(\q_reg[3]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h0115577F)) 
    \q[3]_i_2 
       (.I0(b_reg[1]),
        .I1(c0_reg),
        .I2(Q[0]),
        .I3(b_reg[0]),
        .I4(Q[1]),
        .O(\q[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEFAE8A08)) 
    q_i_1
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(\q[3]_i_2_n_0 ),
        .I3(b_reg[2]),
        .I4(b_reg[3]),
        .O(d));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(b_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(b_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(b_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(b_reg[3]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff_n" *) 
module dff_n_2
   (Q,
    D,
    CLK);
  output [3:0]Q;
  input [3:0]D;
  input CLK;

  wire CLK;
  wire [3:0]D;
  wire [3:0]Q;

  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(Q[3]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
