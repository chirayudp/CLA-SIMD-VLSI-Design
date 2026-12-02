* carry4 (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_carry4_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut a0 b0 c0 gb1 gb2 gb3 tb1 tb2 tb3 c0b c1b c1 c2b c2 c3b c3 c4 vdd 0 carry4_pex
Va0 a0 0 1.8
Vb0 b0 0 0
Vc0 c0 0 PWL(0 0 1.975n 0 2.025n 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8)
Vgb1 gb1 0 1.8
Vgb2 gb2 0 1.8
Vgb3 gb3 0 1.8
Vtb1 tb1 0 0
Vtb2 tb2 0 0
Vtb3 tb3 0 0
Xlc0b c0b lc0b vdd inv wn=10 wp=20
Xlc1 c1 lc1 vdd inv wn=10 wp=20
Xlc1b c1b lc1b vdd inv wn=10 wp=20
Xlc2 c2 lc2 vdd inv wn=10 wp=20
Xlc2b c2b lc2b vdd inv wn=10 wp=20
Xlc3 c3 lc3 vdd inv wn=10 wp=20
Xlc3b c3b lc3b vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
.tran 1p 6.333n 0 2p
.meas tran tplh TRIG v(c0) VAL=0.9 RISE=1 TARG v(c4) VAL=0.9 RISE=1
.meas tran tphl TRIG v(c0) VAL=0.9 FALL=1 TARG v(c4) VAL=0.9 FALL=1
.meas tran tpd param='(tplh + tphl)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/carry4_pex.dat v(c0) v(c4)
.endc
.end
