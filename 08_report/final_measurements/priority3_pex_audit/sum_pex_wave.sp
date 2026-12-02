* sum (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_sum_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut pb cb p c s vdd 0 sum_pex
Vp p 0 1.8
Vpb pb 0 0
Vc c 0 PWL(0 0 1.975n 0 2.025n 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8)
Vcb cb 0 PWL(0 1.8 1.975n 1.8 2.025n 0 3.975n 0 4.025n 1.8 5.975n 1.8 6.025n 0)
Xls s ls vdd inv wn=10 wp=20
.tran 1p 6.333n 0 2p
.meas tran tphl TRIG v(c) VAL=0.9 RISE=1 TARG v(s) VAL=0.9 FALL=1
.meas tran tplh TRIG v(c) VAL=0.9 FALL=1 TARG v(s) VAL=0.9 RISE=1
.meas tran tpd param='(tphl + tplh)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/sum_pex.dat v(c) v(s)
.endc
.end
