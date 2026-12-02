* pg0 (schematic)
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Xdut a b tb p pb vdd pg0
Va a 0 PWL(0 0 1.975n 0 2.025n 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8)
Vb b 0 0
Xltb tb ltb vdd inv wn=10 wp=20
Xlp p lp vdd inv wn=10 wp=20
Xlpb pb lpb vdd inv wn=10 wp=20
.tran 1p 6.0n 0 2p
.meas tran tplh_p TRIG v(a) VAL=0.9 RISE=1 TARG v(p) VAL=0.9 RISE=1
.meas tran tphl_p TRIG v(a) VAL=0.9 FALL=1 TARG v(p) VAL=0.9 FALL=1
.meas tran tpd param='(tplh_p + tphl_p)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.end
