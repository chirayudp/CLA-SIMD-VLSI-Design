* =============================================================================
* File    : spice/gates/tb_nand2_pex.sp
* Testbench: Post-Layout Extracted 2-Input CMOS NAND Gate Transient & Delay Sim
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

.include 01_tech/TSMC_180nm.txt
.include magic/extracted/nand2_pex.sp
.include 02_spice/gates/inv.sp

.param LAMBDA = 0.09u
.param SUPPLY = 1.8
.option temp = 27
.option scale = 1

Vdd vdd 0 DC {SUPPLY}

Va a 0 PWL(
+ 0      0
+ 3.95n  0
+ 4.00n  {SUPPLY}
+ 9.95n  {SUPPLY}
+ 10.00n 0
+ 12.00n 0
+ )

Vb b 0 PWL(
+ 0      0
+ 1.95n  0
+ 2.00n  {SUPPLY}
+ 3.95n  {SUPPLY}
+ 4.00n  0
+ 5.95n  0
+ 6.00n  {SUPPLY}
+ 7.95n  {SUPPLY}
+ 8.00n  0
+ 12.00n 0
+ )

* Extracted DUT: subckt nand2_pex ports: vdd gnd a b y
Xdut vdd 0 a b y nand2_pex

* Fan-Out 1 (FO1) standard load inverter
Xload y y_ld vdd inv wn=10 wp=20

.tran 1p 12.0n 0 2p

* Functional verification:
.meas tran v_00 find v(y) at=1.0n
.meas tran v_01 find v(y) at=3.0n
.meas tran v_10 find v(y) at=5.0n
.meas tran v_11 find v(y) at=7.0n

* Timing measurements:
.meas tran tphl TRIG v(b) VAL=0.9 RISE=2 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh TRIG v(b) VAL=0.9 FALL=2 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd param='(tphl + tplh)/2'
.meas tran tr TRIG v(y) VAL=0.18 RISE=1 TARG v(y) VAL=1.62 RISE=1
.meas tran tf TRIG v(y) VAL=1.62 FALL=1 TARG v(y) VAL=0.18 FALL=1

* Power measurements (5.0 ns to 9.0 ns):
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=5.0n to=9.0n
.meas tran i_avg AVG par('-i(Vdd)') from=5.0n to=9.0n

.end
