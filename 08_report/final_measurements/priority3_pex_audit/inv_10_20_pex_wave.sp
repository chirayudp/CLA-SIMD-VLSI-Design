* inv_10_20 (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_inv_10_20_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut vdd 0 in y inv_10_20_pex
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
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/inv_10_20_pex.dat v(in) v(y)
.endc
.end
