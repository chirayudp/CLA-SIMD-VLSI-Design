* inv_10_20 (schematic)
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Xdut in y vdd inv wn=10 wp=20
Vin in 0 PULSE(0 {SUPPLY} 1.0n 50p 50p 2.0n 4.0n)
Xload y ld vdd inv wn=10 wp=20
.tran 1p 6.0n 0 2p
.meas tran tphl TRIG v(in) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh TRIG v(in) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd param='(tphl + tplh)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/inv_10_20_sch.dat v(in) v(y)
.endc
.end
