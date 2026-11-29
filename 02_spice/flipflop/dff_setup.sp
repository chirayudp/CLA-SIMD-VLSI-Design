* Verified: Independently verified — tcq and setup time bisection deck (captures at 2nd rising clk edge, 3 ns).
* dff_setup.sp : clock-to-Q and setup test. Data edge is tdc before the 2nd rising clock edge (3 ns).
* pol=1: D rises (capture 1). pol=0: D falls (capture 0). nl = number of 20/10 load inverters on Q.
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.param tdc=800p
.param pol=1
.param wo=1
.param nl=1
.param va={(1-pol)*SUPPLY}
.param vb={pol*SUPPLY}
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 {va} {3n-tdc-25p} {va} {3n-tdc+25p} {vb})
Xdut d clk q vdd dff wo={wo}
Xload q ql vdd inv wn=10 wp=20 m={nl}
.tran 1p 4.2n 0 2p
.meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 cross=1 td=2.5n
.meas tran tdcm trig v(d) val=0.9 cross=1 td=1.5n targ v(clk) val=0.9 rise=2
.meas tran qend find v(q) at=3.9n
.end
