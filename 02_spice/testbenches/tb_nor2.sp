* =============================================================================
* File    : spice/gates/tb_nor2.sp
* Testbench: 2-Input CMOS NOR Gate Transient, Arc Delay and Power Simulation
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

* -----------------------------------------------------------------------------
* 1. TECHNOLOGY MODEL AND GLOBAL PARAMETERS
* -----------------------------------------------------------------------------
.include 01_tech/TSMC_180nm.txt
.include 02_spice/gates/nor2.sp
.include 02_spice/gates/inv.sp

.param LAMBDA = 0.09u
.param SUPPLY = 1.8
.option temp = 27
.option scale = 1

* -----------------------------------------------------------------------------
* 2. DC POWER SUPPLY
* -----------------------------------------------------------------------------
Vdd vdd 0 DC {SUPPLY}

* -----------------------------------------------------------------------------
* 3. INPUT SIGNAL GENERATION (Arc Isolation & Truth Table Coverage)
* -----------------------------------------------------------------------------
* Slew rate: 50 ps edge transition (10% to 90%)
*
* Time intervals:
*   0.0 ns -  2.0 ns : a = 0, b = 0  --> y = 1.8 V (State 00)
*   2.0 ns -  4.0 ns : a = 0, b = 1  --> y = 0.0 V (State 01, Arc B->Y fall)
*   4.0 ns -  6.0 ns : a = 0, b = 0  --> y = 1.8 V (State 00, Arc B->Y rise)
*   6.0 ns -  8.0 ns : a = 1, b = 0  --> y = 0.0 V (State 10, Arc A->Y fall)
*   8.0 ns - 10.0 ns : a = 0, b = 0  --> y = 1.8 V (State 00, Arc A->Y rise)
*  10.0 ns - 12.0 ns : a = 1, b = 1  --> y = 0.0 V (State 11)
*  12.0 ns - 14.0 ns : a = 0, b = 0  --> y = 1.8 V (State 00)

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

* -----------------------------------------------------------------------------
* 4. DEVICE UNDER TEST (DUT) & LOAD
* -----------------------------------------------------------------------------
* Schematic NOR2 DUT
Xdut a b y vdd nor2

* Fan-Out 1 (FO1) standard load inverter
Xload y y_ld vdd inv wn=10 wp=20

* -----------------------------------------------------------------------------
* 5. TRANSIENT ANALYSIS
* -----------------------------------------------------------------------------
.tran 1p 14.0n 0 2p

* -----------------------------------------------------------------------------
* 6. FUNCTIONAL VERIFICATION (Truth Table Probes at Mid-Intervals)
* -----------------------------------------------------------------------------
.meas tran v_00 find v(y) at=1.0n
.meas tran v_01 find v(y) at=3.0n
.meas tran v_10 find v(y) at=7.0n
.meas tran v_11 find v(y) at=11.0n

* -----------------------------------------------------------------------------
* 7. TIMING ARC MEASUREMENTS (at 50% VDD = 0.9 V)
* -----------------------------------------------------------------------------
* Arc B -> Y (a = 0 steady):
.meas tran tphl_b TRIG v(b) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=1
.meas tran tplh_b TRIG v(b) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=1
.meas tran tpd_b param='(tphl_b + tplh_b)/2'

* Arc A -> Y (b = 0 steady):
.meas tran tphl_a TRIG v(a) VAL=0.9 RISE=1 TARG v(y) VAL=0.9 FALL=2
.meas tran tplh_a TRIG v(a) VAL=0.9 FALL=1 TARG v(y) VAL=0.9 RISE=2
.meas tran tpd_a param='(tphl_a + tplh_a)/2'

* Overall Gate Delay Average:
.meas tran tpd_avg param='(tpd_a + tpd_b)/2'

* Output Transition Slew Rates:
* Rise time (10% to 90%, 0.18 V to 1.62 V) on Arc B recovery:
.meas tran tr_b TRIG v(y) VAL=0.18 RISE=1 TARG v(y) VAL=1.62 RISE=1
* Fall time (90% to 10%, 1.62 V to 0.18 V) on Arc B:
.meas tran tf_b TRIG v(y) VAL=1.62 FALL=1 TARG v(y) VAL=0.18 FALL=1

* Rise time on Arc A recovery:
.meas tran tr_a TRIG v(y) VAL=0.18 RISE=2 TARG v(y) VAL=1.62 RISE=2
* Fall time on Arc A:
.meas tran tf_a TRIG v(y) VAL=1.62 FALL=2 TARG v(y) VAL=0.18 FALL=2

* -----------------------------------------------------------------------------
* 8. POWER MEASUREMENTS
* -----------------------------------------------------------------------------
* Measured over complete switching cycles:
* Switching on B (2.0 ns to 6.0 ns):
.meas tran p_avg_b AVG par('-v(vdd)*i(Vdd)') from=2.0n to=6.0n
* Switching on A (6.0 ns to 10.0 ns):
.meas tran p_avg_a AVG par('-v(vdd)*i(Vdd)') from=6.0n to=10.0n
* Global average power (2.0 ns to 10.0 ns):
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=2.0n to=10.0n
.meas tran i_avg AVG par('-i(Vdd)') from=2.0n to=10.0n

.end
