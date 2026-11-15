* cla_candA.sp : REJECTED candidate A (carries use pb = not(a xor b), no NOR gate). Kept only so the comparison in STATE.md can be rerun.
* Widths in lambda, L = 2*LAMBDA, ground is node 0. Written by 02_spice/cla/gen_cla_lib.py.
* Signals: gb_i = not(a_i b_i), pb_i = not(a_i xor b_i), c0b = not c0.
* c_(i+1) = g_i + p_i c_i expanded to c0, built as ONE complex gate per carry on the inverted signals:
*   c_(i+1) = not( gb_i (pb_i + gb_(i-1) (pb_(i-1) + ... gb_0 (pb_0 + c0b))) )

* 2-input NAND. b is the late input (next to the output).
.subckt nand2 a b y vdd wn=20 wp=20
MP1 y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MP2 y b vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MN1 y b n1 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
MN2 n1 a 0 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends nand2

* OAI21: y = not((a + b) c). c is next to the output in the pull-down.
.subckt oai21 a b c y vdd wn=20 wpa=40 wpc=20
MP1 m a vdd vdd CMOSP W={wpa*LAMBDA} L={2*LAMBDA}
+ AS={5*wpa*LAMBDA*LAMBDA} AD={5*wpa*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wpa*LAMBDA} PD={10*LAMBDA+2*wpa*LAMBDA}
MP2 y b m vdd CMOSP W={wpa*LAMBDA} L={2*LAMBDA}
+ AS={5*wpa*LAMBDA*LAMBDA} AD={5*wpa*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wpa*LAMBDA} PD={10*LAMBDA+2*wpa*LAMBDA}
MP3 y c vdd vdd CMOSP W={wpc*LAMBDA} L={2*LAMBDA}
+ AS={5*wpc*LAMBDA*LAMBDA} AD={5*wpc*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wpc*LAMBDA} PD={10*LAMBDA+2*wpc*LAMBDA}
MN1 y c n1 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
MN2 n1 a 0 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
MN3 n1 b 0 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends oai21

* XNOR from NAND2 + OAI21: nab = not(a b), y = not((a + b) nab) = not(a xor b). 10 transistors.
.subckt xnor2 a b y nab vdd
Xn a b nab vdd nand2
Xo a b nab y vdd oai21
.ends xnor2

* P/G block of one bit: gb = not g, pb = not p (the NAND is shared by both outputs)
.subckt pg a b gb pb vdd
Xx a b pb gb vdd xnor2
.ends pg

* Sum block of one bit: s = p xor c = xnor(pb, c). c is the late input.
.subckt sum pb c s vdd
Xx pb c s ns vdd xnor2
.ends sum

* carry gate c1: 6 transistors, longest stack 2. Unit path width k*10 (n) and k*20 (p) lambda per series device.
.subckt cg1 gb0 pb0 c0b y vdd k=1
MNG0 n0 gb0 0 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MNP0 y pb0 n0 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MNC y c0b n0 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MPG0 y gb0 vdd vdd CMOSP W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MPP0 m0 pb0 vdd vdd CMOSP W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MPC y c0b m0 vdd CMOSP W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
.ends cg1

* carry gate c2: 10 transistors, longest stack 3. Unit path width k*10 (n) and k*20 (p) lambda per series device.
.subckt cg2 gb0 gb1 pb0 pb1 c0b y vdd k=1
MNG1 n1 gb1 0 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MNP1 y pb1 n1 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MNG0 n0 gb0 n1 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MNP0 y pb0 n0 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MNC y c0b n0 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MPG1 y gb1 vdd vdd CMOSP W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MPP1 m1 pb1 vdd vdd CMOSP W={k*60*LAMBDA} L={2*LAMBDA}
+ AS={5*k*60*LAMBDA*LAMBDA} AD={5*k*60*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*60*LAMBDA} PD={10*LAMBDA+2*k*60*LAMBDA}
MPG0 y gb0 m1 vdd CMOSP W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MPP0 m0 pb0 m1 vdd CMOSP W={k*60*LAMBDA} L={2*LAMBDA}
+ AS={5*k*60*LAMBDA*LAMBDA} AD={5*k*60*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*60*LAMBDA} PD={10*LAMBDA+2*k*60*LAMBDA}
MPC y c0b m0 vdd CMOSP W={k*60*LAMBDA} L={2*LAMBDA}
+ AS={5*k*60*LAMBDA*LAMBDA} AD={5*k*60*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*60*LAMBDA} PD={10*LAMBDA+2*k*60*LAMBDA}
.ends cg2

* carry gate c3: 14 transistors, longest stack 4. Unit path width k*10 (n) and k*20 (p) lambda per series device.
.subckt cg3 gb0 gb1 gb2 pb0 pb1 pb2 c0b y vdd k=1
MNG2 n2 gb2 0 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MNP2 y pb2 n2 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MNG1 n1 gb1 n2 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MNP1 y pb1 n1 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MNG0 n0 gb0 n1 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MNP0 y pb0 n0 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MNC y c0b n0 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MPG2 y gb2 vdd vdd CMOSP W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MPP2 m2 pb2 vdd vdd CMOSP W={k*80*LAMBDA} L={2*LAMBDA}
+ AS={5*k*80*LAMBDA*LAMBDA} AD={5*k*80*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*80*LAMBDA} PD={10*LAMBDA+2*k*80*LAMBDA}
MPG1 y gb1 m2 vdd CMOSP W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MPP1 m1 pb1 m2 vdd CMOSP W={k*80*LAMBDA} L={2*LAMBDA}
+ AS={5*k*80*LAMBDA*LAMBDA} AD={5*k*80*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*80*LAMBDA} PD={10*LAMBDA+2*k*80*LAMBDA}
MPG0 y gb0 m1 vdd CMOSP W={k*60*LAMBDA} L={2*LAMBDA}
+ AS={5*k*60*LAMBDA*LAMBDA} AD={5*k*60*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*60*LAMBDA} PD={10*LAMBDA+2*k*60*LAMBDA}
MPP0 m0 pb0 m1 vdd CMOSP W={k*80*LAMBDA} L={2*LAMBDA}
+ AS={5*k*80*LAMBDA*LAMBDA} AD={5*k*80*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*80*LAMBDA} PD={10*LAMBDA+2*k*80*LAMBDA}
MPC y c0b m0 vdd CMOSP W={k*80*LAMBDA} L={2*LAMBDA}
+ AS={5*k*80*LAMBDA*LAMBDA} AD={5*k*80*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*80*LAMBDA} PD={10*LAMBDA+2*k*80*LAMBDA}
.ends cg3

* carry gate c4: 18 transistors, longest stack 5. Unit path width k*10 (n) and k*20 (p) lambda per series device.
.subckt cg4 gb0 gb1 gb2 gb3 pb0 pb1 pb2 pb3 c0b y vdd k=1
MNG3 n3 gb3 0 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MNP3 y pb3 n3 0 CMOSN W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MNG2 n2 gb2 n3 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MNP2 y pb2 n2 0 CMOSN W={k*30*LAMBDA} L={2*LAMBDA}
+ AS={5*k*30*LAMBDA*LAMBDA} AD={5*k*30*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*30*LAMBDA} PD={10*LAMBDA+2*k*30*LAMBDA}
MNG1 n1 gb1 n2 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MNP1 y pb1 n1 0 CMOSN W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MNG0 n0 gb0 n1 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MNP0 y pb0 n0 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MNC y c0b n0 0 CMOSN W={k*50*LAMBDA} L={2*LAMBDA}
+ AS={5*k*50*LAMBDA*LAMBDA} AD={5*k*50*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*50*LAMBDA} PD={10*LAMBDA+2*k*50*LAMBDA}
MPG3 y gb3 vdd vdd CMOSP W={k*20*LAMBDA} L={2*LAMBDA}
+ AS={5*k*20*LAMBDA*LAMBDA} AD={5*k*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*20*LAMBDA} PD={10*LAMBDA+2*k*20*LAMBDA}
MPP3 m3 pb3 vdd vdd CMOSP W={k*100*LAMBDA} L={2*LAMBDA}
+ AS={5*k*100*LAMBDA*LAMBDA} AD={5*k*100*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*100*LAMBDA} PD={10*LAMBDA+2*k*100*LAMBDA}
MPG2 y gb2 m3 vdd CMOSP W={k*40*LAMBDA} L={2*LAMBDA}
+ AS={5*k*40*LAMBDA*LAMBDA} AD={5*k*40*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*40*LAMBDA} PD={10*LAMBDA+2*k*40*LAMBDA}
MPP2 m2 pb2 m3 vdd CMOSP W={k*100*LAMBDA} L={2*LAMBDA}
+ AS={5*k*100*LAMBDA*LAMBDA} AD={5*k*100*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*100*LAMBDA} PD={10*LAMBDA+2*k*100*LAMBDA}
MPG1 y gb1 m2 vdd CMOSP W={k*60*LAMBDA} L={2*LAMBDA}
+ AS={5*k*60*LAMBDA*LAMBDA} AD={5*k*60*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*60*LAMBDA} PD={10*LAMBDA+2*k*60*LAMBDA}
MPP1 m1 pb1 m2 vdd CMOSP W={k*100*LAMBDA} L={2*LAMBDA}
+ AS={5*k*100*LAMBDA*LAMBDA} AD={5*k*100*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*100*LAMBDA} PD={10*LAMBDA+2*k*100*LAMBDA}
MPG0 y gb0 m1 vdd CMOSP W={k*80*LAMBDA} L={2*LAMBDA}
+ AS={5*k*80*LAMBDA*LAMBDA} AD={5*k*80*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*80*LAMBDA} PD={10*LAMBDA+2*k*80*LAMBDA}
MPP0 m0 pb0 m1 vdd CMOSP W={k*100*LAMBDA} L={2*LAMBDA}
+ AS={5*k*100*LAMBDA*LAMBDA} AD={5*k*100*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*100*LAMBDA} PD={10*LAMBDA+2*k*100*LAMBDA}
MPC y c0b m0 vdd CMOSP W={k*100*LAMBDA} L={2*LAMBDA}
+ AS={5*k*100*LAMBDA*LAMBDA} AD={5*k*100*LAMBDA*LAMBDA} PS={10*LAMBDA+2*k*100*LAMBDA} PD={10*LAMBDA+2*k*100*LAMBDA}
.ends cg4

* Carry block: c0 inverter and the four carry gates. k = width factor of the carry gates, ki = c0 inverter multiple.
.subckt carry4 gb0 gb1 gb2 gb3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 c4 vdd k=1 ki=2
Xi c0 c0b vdd inv wn={10*ki} wp={20*ki}
X1 gb0 pb0 c0b c1 vdd cg1 k={k}
X2 gb0 gb1 pb0 pb1 c0b c2 vdd cg2 k={k}
X3 gb0 gb1 gb2 pb0 pb1 pb2 c0b c3 vdd cg3 k={k}
X4 gb0 gb1 gb2 gb3 pb0 pb1 pb2 pb3 c0b c4 vdd cg4 k={k}
.ends carry4

* 4-bit CLA: 4 P/G blocks, carry block, 4 sum blocks. 130 transistors.
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd k=1 ki=2
Xpg0 a0 b0 gb0 pb0 vdd pg
Xpg1 a1 b1 gb1 pb1 vdd pg
Xpg2 a2 b2 gb2 pb2 vdd pg
Xpg3 a3 b3 gb3 pb3 vdd pg
Xc gb0 gb1 gb2 gb3 pb0 pb1 pb2 pb3 c0 c1 c2 c3 c4 vdd carry4 k={k} ki={ki}
Xs0 pb0 c0 s0 vdd sum
Xs1 pb1 c1 s1 vdd sum
Xs2 pb2 c2 s2 vdd sum
Xs3 pb3 c3 s3 vdd sum
.ends cla4

* Fig. 1(i): 9 input flip-flops, the adder, 5 output flip-flops. ar/br/cr = registered inputs, s/c4 = adder outputs.
.subckt cla4_reg a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd k=1 ki=2
Xfa0 a0 clk ar0 vdd dff
Xfa1 a1 clk ar1 vdd dff
Xfa2 a2 clk ar2 vdd dff
Xfa3 a3 clk ar3 vdd dff
Xfb0 b0 clk br0 vdd dff
Xfb1 b1 clk br1 vdd dff
Xfb2 b2 clk br2 vdd dff
Xfb3 b3 clk br3 vdd dff
Xfc0 c0 clk cr vdd dff
Xadd ar0 ar1 ar2 ar3 br0 br1 br2 br3 cr s0 s1 s2 s3 c4 vdd cla4 k={k} ki={ki}
Xfs0 s0 clk qs0 vdd dff
Xfs1 s1 clk qs1 vdd dff
Xfs2 s2 clk qs2 vdd dff
Xfs3 s3 clk qs3 vdd dff
Xfc4 c4 clk qc4 vdd dff
.ends cla4_reg
