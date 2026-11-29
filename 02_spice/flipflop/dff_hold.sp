* Verified: Independently verified — hold time bisection deck (data returns th after 2nd rising clk edge, 3 ns).
* dff_hold.sp : hold test. D takes the new value at 2 ns and goes back th after the 2nd rising clock edge (3 ns).
* pol=1: a 1 is captured and D falls after the edge. pol=0: a 0 is captured and D rises after the edge.
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.param th=300p
.param pol=1
.param wo=1
.param nl=1
.param va={(1-pol)*SUPPLY}
.param vb={pol*SUPPLY}
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 {va} 1.975n {va} 2.025n {vb} {3n+th-25p} {vb} {3n+th+25p} {va})
Xdut d clk q vdd dff wo={wo}
Xload q ql vdd inv wn=10 wp=20 m={nl}
.tran 1p 4.2n 0 2p
.meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 cross=1 td=2.5n
.meas tran thm trig v(clk) val=0.9 rise=2 targ v(d) val=0.9 cross=1 td=2.5n
.meas tran qend find v(q) at=3.9n
.end
