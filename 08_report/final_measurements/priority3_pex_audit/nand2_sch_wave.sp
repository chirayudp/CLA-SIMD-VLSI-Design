* nand2 (schematic)
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Xdut a b y vdd nand2
Va a 0 PWL(0 0 3.95n 0 4.00n {SUPPLY} 9.95n {SUPPLY} 10.00n 0 12.00n 0)
Vb b 0 PWL(0 0 1.95n 0 2.00n {SUPPLY} 3.95n {SUPPLY} 4.00n 0 5.95n 0 6.00n {SUPPLY} 7.95n {SUPPLY} 8.00n 0 12.00n 0)
Xload y ld vdd inv wn=10 wp=20
.tran 1p 12.0n 0 2p
.meas tran tphl TRIG v(b) VAL=0.9 RISE=2 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh TRIG v(b) VAL=0.9 FALL=2 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd param='(tphl + tplh)/2'
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=5.0n to=9.0n
.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority3_pex_audit/nand2_sch.dat v(a) v(b) v(y)
.endc
.end
