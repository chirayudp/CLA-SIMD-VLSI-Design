// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sun Nov 29 16:45:06 2026
// Host        : athanatos running 64-bit Ubuntu 24.04.5 LTS
// Command     : write_verilog -mode funcsim -force
//               /home/chirayudp/designs/cla_simd_project/06_fpga/vivado_out/simd8_top_synth_netlist.v
// Design      : simd8_top
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module dff
   (c4_out_OBUF,
    c4_comb,
    CLK);
  output c4_out_OBUF;
  input c4_comb;
  input CLK;

  wire CLK;
  wire c4_comb;
  wire c4_out_OBUF;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(c4_comb),
        .Q(c4_out_OBUF),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_1
   (c8_out_OBUF,
    q_reg_0,
    CLK);
  output c8_out_OBUF;
  input q_reg_0;
  input CLK;

  wire CLK;
  wire c8_out_OBUF;
  wire q_reg_0;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(q_reg_0),
        .Q(c8_out_OBUF),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_2
   (cin_reg,
    D,
    cin_in_IBUF,
    CLK,
    Q,
    \q_reg[0] );
  output cin_reg;
  output [0:0]D;
  input cin_in_IBUF;
  input CLK;
  input [0:0]Q;
  input [0:0]\q_reg[0] ;

  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;
  wire cin_in_IBUF;
  wire cin_reg;
  wire [0:0]\q_reg[0] ;

  LUT3 #(
    .INIT(8'h96)) 
    \q[0]_i_1 
       (.I0(cin_reg),
        .I1(Q),
        .I2(\q_reg[0] ),
        .O(D));
  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(cin_in_IBUF),
        .Q(cin_reg),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff" *) 
module dff_3
   (q_reg_0,
    mode_in_IBUF,
    CLK);
  output q_reg_0;
  input mode_in_IBUF;
  input CLK;

  wire CLK;
  wire mode_in_IBUF;
  wire q_reg_0;

  FDRE #(
    .INIT(1'b0)) 
    q_reg
       (.C(CLK),
        .CE(1'b1),
        .D(mode_in_IBUF),
        .Q(q_reg_0),
        .R(1'b0));
endmodule

module dff_n
   (\q_reg[2]_0 ,
    Q,
    D,
    \q_reg[5]_0 ,
    q_reg,
    cin_reg,
    \q_reg[7]_0 ,
    CLK);
  output \q_reg[2]_0 ;
  output [7:0]Q;
  output [0:0]D;
  output \q_reg[5]_0 ;
  input [5:0]q_reg;
  input cin_reg;
  input [7:0]\q_reg[7]_0 ;
  input CLK;

  wire CLK;
  wire [0:0]D;
  wire [7:0]Q;
  wire cin_reg;
  wire [5:0]q_reg;
  wire \q_reg[2]_0 ;
  wire \q_reg[5]_0 ;
  wire [7:0]\q_reg[7]_0 ;

  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[1]_i_1 
       (.I0(Q[0]),
        .I1(q_reg[0]),
        .I2(cin_reg),
        .I3(Q[1]),
        .I4(q_reg[1]),
        .O(D));
  LUT4 #(
    .INIT(16'h111F)) 
    \q[7]_i_5 
       (.I0(Q[2]),
        .I1(q_reg[2]),
        .I2(Q[3]),
        .I3(q_reg[3]),
        .O(\q_reg[2]_0 ));
  LUT4 #(
    .INIT(16'h111F)) 
    q_i_2
       (.I0(Q[5]),
        .I1(q_reg[4]),
        .I2(Q[6]),
        .I3(q_reg[5]),
        .O(\q_reg[5]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_0 [7]),
        .Q(Q[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff_n" *) 
module dff_n_0
   (D,
    \q_reg[6]_0 ,
    \q_reg[7]_0 ,
    c4_comb,
    Q,
    q_reg,
    q_reg_0,
    q_reg_1,
    cin_reg,
    \q_reg[7]_1 ,
    CLK);
  output [5:0]D;
  output [5:0]\q_reg[6]_0 ;
  output \q_reg[7]_0 ;
  output c4_comb;
  input [7:0]Q;
  input q_reg;
  input q_reg_0;
  input q_reg_1;
  input cin_reg;
  input [7:0]\q_reg[7]_1 ;
  input CLK;

  wire CLK;
  wire [5:0]D;
  wire [7:0]Q;
  wire [7:4]b_reg;
  wire c4_comb;
  wire cin_reg;
  wire \q[3]_i_2_n_0 ;
  wire \q[5]_i_2_n_0 ;
  wire \q[7]_i_2_n_0 ;
  wire \q[7]_i_3_n_0 ;
  wire \q[7]_i_4_n_0 ;
  wire q_i_3_n_0;
  wire q_i_4_n_0;
  wire q_reg;
  wire [5:0]\q_reg[6]_0 ;
  wire \q_reg[7]_0 ;
  wire [7:0]\q_reg[7]_1 ;
  wire q_reg_0;
  wire q_reg_1;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \q[2]_i_1 
       (.I0(\q[3]_i_2_n_0 ),
        .I1(Q[2]),
        .I2(\q_reg[6]_0 [2]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h99969666)) 
    \q[3]_i_1 
       (.I0(Q[3]),
        .I1(\q_reg[6]_0 [3]),
        .I2(Q[2]),
        .I3(\q_reg[6]_0 [2]),
        .I4(\q[3]_i_2_n_0 ),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \q[3]_i_2 
       (.I0(cin_reg),
        .I1(\q_reg[6]_0 [0]),
        .I2(Q[0]),
        .I3(\q_reg[6]_0 [1]),
        .I4(Q[1]),
        .O(\q[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \q[4]_i_1 
       (.I0(\q[5]_i_2_n_0 ),
        .I1(Q[4]),
        .I2(b_reg[4]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[5]_i_1 
       (.I0(Q[4]),
        .I1(b_reg[4]),
        .I2(\q[5]_i_2_n_0 ),
        .I3(Q[5]),
        .I4(\q_reg[6]_0 [4]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h5554540055404000)) 
    \q[5]_i_2 
       (.I0(q_reg_0),
        .I1(\q_reg[6]_0 [2]),
        .I2(Q[2]),
        .I3(\q_reg[6]_0 [3]),
        .I4(Q[3]),
        .I5(\q[3]_i_2_n_0 ),
        .O(\q[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[6]_i_1 
       (.I0(\q_reg[6]_0 [4]),
        .I1(Q[5]),
        .I2(\q[7]_i_2_n_0 ),
        .I3(Q[6]),
        .I4(\q_reg[6]_0 [5]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'h11171777EEE8E888)) 
    \q[7]_i_1 
       (.I0(\q_reg[6]_0 [5]),
        .I1(Q[6]),
        .I2(\q_reg[6]_0 [4]),
        .I3(Q[5]),
        .I4(\q[7]_i_2_n_0 ),
        .I5(\q[7]_i_3_n_0 ),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hFFFF454445440000)) 
    \q[7]_i_2 
       (.I0(q_reg_0),
        .I1(\q[7]_i_4_n_0 ),
        .I2(q_reg_1),
        .I3(\q[3]_i_2_n_0 ),
        .I4(b_reg[4]),
        .I5(Q[4]),
        .O(\q[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \q[7]_i_3 
       (.I0(b_reg[7]),
        .I1(Q[7]),
        .O(\q[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hF880)) 
    \q[7]_i_4 
       (.I0(\q_reg[6]_0 [2]),
        .I1(Q[2]),
        .I2(\q_reg[6]_0 [3]),
        .I3(Q[3]),
        .O(\q[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF54FF540000)) 
    q_i_1
       (.I0(q_reg),
        .I1(q_i_3_n_0),
        .I2(\q[7]_i_2_n_0 ),
        .I3(q_i_4_n_0),
        .I4(Q[7]),
        .I5(b_reg[7]),
        .O(\q_reg[7]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFEE0F880)) 
    q_i_1__0
       (.I0(\q_reg[6]_0 [2]),
        .I1(Q[2]),
        .I2(\q_reg[6]_0 [3]),
        .I3(Q[3]),
        .I4(\q[3]_i_2_n_0 ),
        .O(c4_comb));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h8)) 
    q_i_3
       (.I0(\q_reg[6]_0 [4]),
        .I1(Q[5]),
        .O(q_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    q_i_4
       (.I0(\q_reg[6]_0 [5]),
        .I1(Q[6]),
        .O(q_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [0]),
        .Q(\q_reg[6]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [1]),
        .Q(\q_reg[6]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [2]),
        .Q(\q_reg[6]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [3]),
        .Q(\q_reg[6]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [4]),
        .Q(b_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [5]),
        .Q(\q_reg[6]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [6]),
        .Q(\q_reg[6]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(\q_reg[7]_1 [7]),
        .Q(b_reg[7]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff_n" *) 
module dff_n_4
   (Q,
    D,
    CLK);
  output [7:0]Q;
  input [7:0]D;
  input CLK;

  wire CLK;
  wire [7:0]D;
  wire [7:0]Q;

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
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \q_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[7]),
        .Q(Q[7]),
        .R(1'b0));
endmodule

(* NotValidForBitStream *)
module simd8_top
   (clk,
    a_in,
    b_in,
    cin_in,
    mode_in,
    s_out,
    c4_out,
    c8_out);
  input clk;
  input [7:0]a_in;
  input [7:0]b_in;
  input cin_in;
  input mode_in;
  output [7:0]s_out;
  output c4_out;
  output c8_out;

  wire [7:0]a_in;
  wire [7:0]a_in_IBUF;
  wire [7:0]a_reg;
  wire [7:0]b_in;
  wire [7:0]b_in_IBUF;
  wire [6:0]b_reg;
  wire c4_comb;
  wire c4_out;
  wire c4_out_OBUF;
  wire c8_out;
  wire c8_out_OBUF;
  wire cin_in;
  wire cin_in_IBUF;
  wire cin_reg;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire mode_in;
  wire mode_in_IBUF;
  wire reg_a_n_0;
  wire reg_a_n_10;
  wire reg_b_n_12;
  wire reg_mode_n_0;
  wire [7:0]s_comb;
  wire [7:0]s_out;
  wire [7:0]s_out_OBUF;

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
  IBUF \a_in_IBUF[4]_inst 
       (.I(a_in[4]),
        .O(a_in_IBUF[4]));
  IBUF \a_in_IBUF[5]_inst 
       (.I(a_in[5]),
        .O(a_in_IBUF[5]));
  IBUF \a_in_IBUF[6]_inst 
       (.I(a_in[6]),
        .O(a_in_IBUF[6]));
  IBUF \a_in_IBUF[7]_inst 
       (.I(a_in[7]),
        .O(a_in_IBUF[7]));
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
  IBUF \b_in_IBUF[4]_inst 
       (.I(b_in[4]),
        .O(b_in_IBUF[4]));
  IBUF \b_in_IBUF[5]_inst 
       (.I(b_in[5]),
        .O(b_in_IBUF[5]));
  IBUF \b_in_IBUF[6]_inst 
       (.I(b_in[6]),
        .O(b_in_IBUF[6]));
  IBUF \b_in_IBUF[7]_inst 
       (.I(b_in[7]),
        .O(b_in_IBUF[7]));
  OBUF c4_out_OBUF_inst
       (.I(c4_out_OBUF),
        .O(c4_out));
  OBUF c8_out_OBUF_inst
       (.I(c8_out_OBUF),
        .O(c8_out));
  IBUF cin_in_IBUF_inst
       (.I(cin_in),
        .O(cin_in_IBUF));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  IBUF mode_in_IBUF_inst
       (.I(mode_in),
        .O(mode_in_IBUF));
  dff_n reg_a
       (.CLK(clk_IBUF_BUFG),
        .D(s_comb[1]),
        .Q(a_reg),
        .cin_reg(cin_reg),
        .q_reg({b_reg[6:5],b_reg[3:0]}),
        .\q_reg[2]_0 (reg_a_n_0),
        .\q_reg[5]_0 (reg_a_n_10),
        .\q_reg[7]_0 (a_in_IBUF));
  dff_n_0 reg_b
       (.CLK(clk_IBUF_BUFG),
        .D(s_comb[7:2]),
        .Q(a_reg),
        .c4_comb(c4_comb),
        .cin_reg(cin_reg),
        .q_reg(reg_a_n_10),
        .\q_reg[6]_0 ({b_reg[6:5],b_reg[3:0]}),
        .\q_reg[7]_0 (reg_b_n_12),
        .\q_reg[7]_1 (b_in_IBUF),
        .q_reg_0(reg_mode_n_0),
        .q_reg_1(reg_a_n_0));
  dff reg_c4
       (.CLK(clk_IBUF_BUFG),
        .c4_comb(c4_comb),
        .c4_out_OBUF(c4_out_OBUF));
  dff_1 reg_c8
       (.CLK(clk_IBUF_BUFG),
        .c8_out_OBUF(c8_out_OBUF),
        .q_reg_0(reg_b_n_12));
  dff_2 reg_cin
       (.CLK(clk_IBUF_BUFG),
        .D(s_comb[0]),
        .Q(a_reg[0]),
        .cin_in_IBUF(cin_in_IBUF),
        .cin_reg(cin_reg),
        .\q_reg[0] (b_reg[0]));
  dff_3 reg_mode
       (.CLK(clk_IBUF_BUFG),
        .mode_in_IBUF(mode_in_IBUF),
        .q_reg_0(reg_mode_n_0));
  dff_n_4 reg_s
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
  OBUF \s_out_OBUF[4]_inst 
       (.I(s_out_OBUF[4]),
        .O(s_out[4]));
  OBUF \s_out_OBUF[5]_inst 
       (.I(s_out_OBUF[5]),
        .O(s_out[5]));
  OBUF \s_out_OBUF[6]_inst 
       (.I(s_out_OBUF[6]),
        .O(s_out[6]));
  OBUF \s_out_OBUF[7]_inst 
       (.I(s_out_OBUF[7]),
        .O(s_out[7]));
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
