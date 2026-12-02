* nor2 (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_nor2_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut vdd 0 a b y nor2_pex
Va a 0 PWL(0 0 5.95n 0 6.00n {SUPPLY} 7.95n {SUPPLY} 8.00n 0 9.95n 0 10.00n {SUPPLY} 11.95n {SUPPLY} 12.00n 0 14.00n 0)
Vb b 0 PWL(0 0 1.95n 0 2.00n {SUPPLY} 3.95n {SUPPLY} 4.00n 0 9.95n 0 10.00n {SUPPLY} 11.95n {SUPPLY} 12.00n 0 14.00n 0)
Xload y ld vdd inv wn=10 wp=20
.tran 1p 14.0n 0 2p
.meas tran tphl_b TRIG v(b) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh_b TRIG v(b) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd_b param='(tphl_b + tplh_b)/2'
.meas tran tphl_a TRIG v(a) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=2
.meas tran tplh_a TRIG v(a) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=2
.meas tran tpd_a param='(tphl_a + tplh_a)/2'
.meas tran tpd_avg param='(tpd_a + tpd_b)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=2.0n to=10.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/nor2_pex.dat v(a) v(b) v(y)
.endc
.end
