* aoi22 (schematic)
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Xdut a vhi vlo vlo y vdd aoi22
Va a 0 PWL(0 0 1.95n 0 2.05n 1.8 3.95n 1.8 4.05n 0 5.95n 0 6.05n 1.8)
Vhi vhi 0 1.8
Vlo vlo 0 0
Xload y ld vdd inv wn=10 wp=20
.tran 1p 7.0n 0 2p
.meas tran tphl TRIG v(a) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh TRIG v(a) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd param='(tphl + tplh)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.end
