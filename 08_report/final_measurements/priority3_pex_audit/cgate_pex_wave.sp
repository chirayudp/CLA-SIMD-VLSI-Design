* cgate (post-layout PEX)
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/net_cgate_pex.sp
Vdd vdd 0 {SUPPLY}
Xdut c4 mode cin1 vdd 0 cgate_pex
Vc4 c4 0 PWL(0 0 2.975n 0 3.025n 1.8 4.975n 1.8 5.025n 0 12.975n 0 13.025n 1.8 14.975n 1.8 15.025n 0 16.975n 0 17.025n 1.8 18.975n 1.8 19.025n 0)
Vmode mode 0 PWL(0 0 6.975n 0 7.025n 1.8 15.975n 1.8 16.025n 0)
Xld cin1 ld vdd inv wn=10 wp=20
.tran 1p 20.333n 0 2p
.meas tran tplh TRIG v(c4) VAL=0.9 RISE=1 TARG v(cin1) VAL=0.9 RISE=1
.meas tran tphl TRIG v(c4) VAL=0.9 FALL=1 TARG v(cin1) VAL=0.9 FALL=1
.meas tran tpd param='(tplh + tphl)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=3.0n to=19.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/cgate_pex.dat v(c4) v(mode) v(cin1)
.endc
.end
