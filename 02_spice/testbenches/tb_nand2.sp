* =============================================================================
* File    : spice/gates/tb_nand2.sp
* Testbench: 2-Input CMOS NAND Gate Transient, Delay and Power Simulation
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

* -----------------------------------------------------------------------------
* 1. TECHNOLOGY MODEL AND GLOBAL PARAMETERS
* -----------------------------------------------------------------------------
.include 01_tech/TSMC_180nm.txt
.include 02_spice/gates/nand2.sp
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
* 3. INPUT SIGNAL GENERATION
* -----------------------------------------------------------------------------
* Sequence of 4 input combinations followed by periodic switching:
*   0.0 ns - 2.0 ns : a = 0, b = 0  --> y = 1.8 V (Logic HIGH)
*   2.0 ns - 4.0 ns : a = 0, b = 1  --> y = 1.8 V (Logic HIGH)
*   4.0 ns - 6.0 ns : a = 1, b = 0  --> y = 1.8 V (Logic HIGH)
*   6.0 ns - 8.0 ns : a = 1, b = 1  --> y = 0.0 V (Logic LOW)   [High-to-Low transition]
*   8.0 ns - 10.0 ns: a = 1, b = 0  --> y = 1.8 V (Logic HIGH)  [Low-to-High transition]
*  10.0 ns - 12.0 ns: a = 0, b = 0  --> y = 1.8 V (Logic HIGH)
* Slew rate: 50 ps edge transition (10% to 90%)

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

* -----------------------------------------------------------------------------
* 4. DEVICE UNDER TEST (DUT) & LOAD
* -----------------------------------------------------------------------------
* 2-input CMOS NAND gate
Xdut a b y vdd nand2

* Fan-Out 1 (FO1) standard load inverter
Xload y y_ld vdd inv wn=10 wp=20

* -----------------------------------------------------------------------------
* 5. TRANSIENT ANALYSIS
* -----------------------------------------------------------------------------
.tran 1p 12.0n 0 2p

* -----------------------------------------------------------------------------
* 6. FUNCTIONAL VERIFICATION (Truth Table Voltage Probes)
* -----------------------------------------------------------------------------
.meas tran v_00 find v(y) at=1.0n
.meas tran v_01 find v(y) at=3.0n
.meas tran v_10 find v(y) at=5.0n
.meas tran v_11 find v(y) at=7.0n

* -----------------------------------------------------------------------------
* 7. TIMING MEASUREMENTS (at 50% VDD = 0.9 V)
* -----------------------------------------------------------------------------
* High-to-Low propagation delay (b rises at 6.0 ns, y falls)
.meas tran tphl TRIG v(b) VAL=0.9 RISE=2 TARG v(y) VAL=0.9 FALL=1

* Low-to-High propagation delay (b falls at 8.0 ns, y rises)
.meas tran tplh TRIG v(b) VAL=0.9 FALL=2 TARG v(y) VAL=0.9 RISE=1

* Average propagation delay
.meas tran tpd param='(tphl + tplh)/2'

* Output rise time (10% to 90%, 0.18 V to 1.62 V)
.meas tran tr TRIG v(y) VAL=0.18 RISE=1 TARG v(y) VAL=1.62 RISE=1

* Output fall time (90% to 10%, 1.62 V to 0.18 V)
.meas tran tf TRIG v(y) VAL=1.62 FALL=1 TARG v(y) VAL=0.18 FALL=1

* -----------------------------------------------------------------------------
* 8. POWER MEASUREMENT (over 1 complete switching period from 5.0 ns to 9.0 ns)
* -----------------------------------------------------------------------------
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=5.0n to=9.0n
.meas tran i_avg AVG par('-i(Vdd)') from=5.0n to=9.0n

.end
