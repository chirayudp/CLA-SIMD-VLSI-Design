* Verified: Independently verified — defines inv (2T), tg (2T), dff (30T with D-17 copies, 20T v1), max stack = 1.
* dff.sp : inverter, transmission gate and positive-edge master-slave TG D flip-flop
* Widths are given in lambda (wn, wp). L = 2*LAMBDA. Ground is node 0.
* Source/drain geometry follows the class tutorial: AS=AD=5*W*LAMBDA, PS=PD=10*LAMBDA+2*W.

.subckt inv a y vdd wn=10 wp=20
MP y a vdd vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MN y a 0 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends inv

* transmission gate: on when cn=1 and cp=0
.subckt tg a b cn cp vdd wn=10 wp=20
MP a cp b vdd CMOSP W={wp*LAMBDA} L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA} AD={5*wp*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wp*LAMBDA} PD={10*LAMBDA+2*wp*LAMBDA}
MN a cn b 0 CMOSN W={wn*LAMBDA} L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA} AD={5*wn*LAMBDA*LAMBDA} PS={10*LAMBDA+2*wn*LAMBDA} PD={10*LAMBDA+2*wn*LAMBDA}
.ends tg

* Positive-edge D flip-flop, 20 transistors in sizing v1; FINAL SIZING (STATE.md D-17): Xck1 x3, Xi1 x2, Xt3 x2, Xi3 x2
* as parallel copies (same pins, k x width, no extra series device): 30 transistors. Sizing v1: 02_spice/vlsz1_spice/sz1_lib/dff.sp.
* cb = not clk, ci = buffered clk (local clock inverters).
* Master latch (m1, m2) is transparent while clk = 0, slave (s1, q) while clk = 1.
* wo = width multiple of the output inverter (1 = 10/20 lambda).
.subckt dff d clk q vdd wo=1
* D-17: Xck1 drawn 3 times in parallel (k x width)
Xck1 clk cb vdd inv wn=10 wp=20
Xck1_2 clk cb vdd inv wn=10 wp=20
Xck1_3 clk cb vdd inv wn=10 wp=20
Xck2 cb ci vdd inv wn=10 wp=20
Xt1 d m1 cb ci vdd tg wn=10 wp=20
* D-17: Xi1 drawn 2 times in parallel (k x width)
Xi1 m1 m2 vdd inv wn=10 wp=20
Xi1_2 m1 m2 vdd inv wn=10 wp=20
Xi2 m2 m1f vdd inv wn=5 wp=10
Xt2 m1f m1 ci cb vdd tg wn=5 wp=10
* D-17: Xt3 drawn 2 times in parallel (k x width)
Xt3 m2 s1 ci cb vdd tg wn=10 wp=20
Xt3_2 m2 s1 ci cb vdd tg wn=10 wp=20
* D-17: Xi3 drawn 2 times in parallel (k x width)
Xi3 s1 q vdd inv wn={10*wo} wp={20*wo}
Xi3_2 s1 q vdd inv wn={10*wo} wp={20*wo}
Xi4 q s1f vdd inv wn=5 wp=10
Xt4 s1f s1 cb ci vdd tg wn=5 wp=10
.ends dff
