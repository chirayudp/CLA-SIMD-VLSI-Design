* =============================================================================
* File    : spice/gates/tb_nor2_pex.sp
* Testbench: Post-Layout Extracted 2-Input CMOS NOR Gate Transient & Delay Sim
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

.include 01_tech/TSMC_180nm.txt
.include magic/extracted/nor2_pex.sp
.include 02_spice/gates/inv.sp

.param LAMBDA = 0.09u
.param SUPPLY = 1.8
.option temp = 27
.option scale = 1

Vdd vdd 0 DC {SUPPLY}

Va a 0 PWL(
+ 0       0
+ 5.95n   0
+ 6.00n   {SUPPLY}
+ 7.95n   {SUPPLY}
+ 8.00n   0
+ 9.95n   0
+ 10.00n  {SUPPLY}
+ 11.95n  {SUPPLY}
+ 12.00n  0
+ 16.00n  0
+ )

Vb b 0 PWL(
+ 0       0
+ 1.95n   0
+ 2.00n   {SUPPLY}
+ 3.95n   {SUPPLY}
+ 4.00n   0
+ 9.95n   0
+ 10.00n  {SUPPLY}
+ 11.95n  {SUPPLY}
+ 12.00n  0
+ 16.00n  0
+ )

* Extracted NOR2 DUT (ports: vdd gnd a b y)
Xdut vdd 0 a b y nor2_pex

* Fan-Out 1 (FO1) standard load inverter
Xload y y_ld vdd inv wn=10 wp=20

.tran 1p 14.0n 0 2p

* Functional verification:
.meas tran v_00 find v(y) at=1.0n
.meas tran v_01 find v(y) at=3.0n
.meas tran v_10 find v(y) at=7.0n
.meas tran v_11 find v(y) at=11.0n

* Timing measurements:
.meas tran tphl_b TRIG v(b) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh_b TRIG v(b) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd_b param='(tphl_b + tplh_b)/2'

.meas tran tphl_a TRIG v(a) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=2
.meas tran tplh_a TRIG v(a) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=2
.meas tran tpd_a param='(tphl_a + tplh_a)/2'

.meas tran tpd_avg param='(tpd_a + tpd_b)/2'

.meas tran tr_b TRIG v(y) VAL=0.18 RISE=1 TARG v(y) VAL=1.62 RISE=1
.meas tran tf_b TRIG v(y) VAL=1.62 FALL=1 TARG v(y) VAL=0.18 FALL=1

.meas tran tr_a TRIG v(y) VAL=0.18 RISE=2 TARG v(y) VAL=1.62 RISE=2
.meas tran tf_a TRIG v(y) VAL=1.62 FALL=2 TARG v(y) VAL=0.18 FALL=2

* Power measurements:
.meas tran p_avg_b AVG par('-v(vdd)*i(Vdd)') from=2.0n to=6.0n
.meas tran p_avg_a AVG par('-v(vdd)*i(Vdd)') from=6.0n to=10.0n
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=2.0n to=10.0n
.meas tran i_avg AVG par('-i(Vdd)') from=2.0n to=10.0n

.end
