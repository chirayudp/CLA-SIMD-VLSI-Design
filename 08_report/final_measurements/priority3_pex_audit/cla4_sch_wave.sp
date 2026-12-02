* cla4 (schematic)
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd cla4
* 0..2n: F,0,0 -> 2n..4n: F,0,1 (handout!) -> 4n..6n: 7,A,0 -> 6n..8n: B,3,1 (worst crit!) -> 8n..10n: F,0,0
Va0 a0 0 1.8
Va1 a1 0 1.8
Va2 a2 0 PWL(0 1.8 5.975n 1.8 6.025n 0 7.975n 0 8.025n 1.8)
Va3 a3 0 PWL(0 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8)
Vb0 b0 0 PWL(0 0   5.975n 0   6.025n 1.8 7.975n 1.8 8.025n 0)
Vb1 b1 0 PWL(0 0   3.975n 0   4.025n 1.8 7.975n 1.8 8.025n 0)
Vb2 b2 0 0
Vb3 b3 0 PWL(0 0   3.975n 0   4.025n 1.8 5.975n 1.8 6.025n 0)
Vc0 c0 0 PWL(0 0   1.975n 0   2.025n 1.8 3.975n 1.8 4.025n 0 5.975n 0 6.025n 1.8 7.975n 1.8 8.025n 0)
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
.tran 1p 10.0n 0 2p
.meas tran tpd_hand_s3hl TRIG v(c0) VAL=0.9 RISE=1 TARG v(s3) VAL=0.9 FALL=1
.meas tran tpd_hand_c4lh TRIG v(c0) VAL=0.9 RISE=1 TARG v(c4) VAL=0.9 RISE=1
.meas tran tpd_crit_s3lh TRIG v(c0) VAL=0.9 RISE=2 TARG v(s3) VAL=0.9 RISE=1
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=9.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/cla4_sch.dat v(c0) v(s3) v(c4)
.endc
.end
