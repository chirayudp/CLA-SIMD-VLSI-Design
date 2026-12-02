* pg (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_pg_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut a b gb tb p pb vdd 0 pg_pex
Va a 0 PWL(0 0 1.975n 0 2.025n 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8 7.975n 1.8 8.025n 0 10.0n 0)
Vb b 0 PWL(0 0 5.0n 0 5.05n 1.8 10.0n 1.8)
Xlgb gb lgb vdd inv wn=10 wp=20
Xltb tb ltb vdd inv wn=10 wp=20
Xlp p lp vdd inv wn=10 wp=20
Xlpb pb lpb vdd inv wn=10 wp=20
.tran 1p 10.333n 0 2p
.meas tran tphl_pb TRIG v(a) VAL=0.9 RISE=1 TARG v(pb) VAL=0.9 FALL=1
.meas tran tplh_pb TRIG v(a) VAL=0.9 FALL=1 TARG v(pb) VAL=0.9 RISE=1
.meas tran tphl_gb TRIG v(a) VAL=0.9 RISE=2 TARG v(gb) VAL=0.9 FALL=1
.meas tran tplh_gb TRIG v(a) VAL=0.9 FALL=2 TARG v(gb) VAL=0.9 RISE=1
.meas tran tpd_pb param='(tphl_pb + tplh_pb)/2'
.meas tran tpd_gb param='(tphl_gb + tplh_gb)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=9.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/pg_pex.dat v(a) v(pb) v(gb)
.endc
.end
