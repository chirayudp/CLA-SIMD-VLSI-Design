* =============================================================================
* File    : spice/gates/tb_inv.sp
* Testbench: CMOS Inverter Transient, Delay and Power Simulation
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

* -----------------------------------------------------------------------------
* 1. TECHNOLOGY MODEL AND GLOBAL PARAMETERS
* -----------------------------------------------------------------------------
* Include the course TSMC 180nm BSIM3v3.2 model file (models CMOSN and CMOSP)
.include 01_tech/TSMC_180nm.txt

* Include the inverter subcircuit definition
.include 02_spice/gates/inv.sp

* LAMBDA is half the feature size: lambda = L_min / 2 = 0.09 um = 90 nm
.param LAMBDA = 0.09u

* VDD power supply voltage: 1.8 V (nominal for TSMC 180nm technology)
.param SUPPLY = 1.8

* Simulation temperature set to 27 degrees Celsius (room temperature)
.option temp = 27

* Prevent default geometric scaling from shrinking device dimensions
.option scale = 1

* -----------------------------------------------------------------------------
* 2. DC POWER SUPPLY
* -----------------------------------------------------------------------------
* Independent DC voltage source supplying 1.8 V between node 'vdd' and ground (0)
Vdd vdd 0 DC {SUPPLY}

* -----------------------------------------------------------------------------
* 3. INPUT PULSE SOURCE
* -----------------------------------------------------------------------------
* PULSE specification: PULSE(V1 V2 TD TR TF PW PER)
*   V1  = 0 V       : Initial low voltage
*   V2  = 1.8 V     : Pulsed high voltage (VDD)
*   TD  = 1.0 ns    : Initial delay time before first transition (settles DC bias)
*   TR  = 50 ps     : Rise time (10% to 90% edge rate)
*   TF  = 50 ps     : Fall time (90% to 10% edge rate)
*   PW  = 2.0 ns    : Pulse width (duration signal stays at 1.8 V)
*   PER = 4.0 ns    : Signal period (frequency = 1 / 4ns = 250 MHz)
Vin in 0 PULSE(0 {SUPPLY} 1.0n 50p 50p 2.0n 4.0n)

* -----------------------------------------------------------------------------
* 4. DEVICE UNDER TEST (DUT) & LOAD
* -----------------------------------------------------------------------------
* Inverter under test: Wn = 10*lambda = 0.9 um, Wp = 20*lambda = 1.8 um, L = 0.18 um
Xdut in out vdd inv wn=10 wp=20

* Fan-Out 1 (FO1) standard load inverter:
* Real CMOS gates never switch into open circuit; they drive subsequent gates.
* Connecting an identical inverter as load provides realistic gate capacitance
* (C_in = C_gate,n + C_gate,p) and layout parasitics.
Xload out out_ld vdd inv wn=10 wp=20

* -----------------------------------------------------------------------------
* 5. TRANSIENT ANALYSIS
* -----------------------------------------------------------------------------
* .tran TSTEP TSTOP TSTART TMAX
*   TSTEP = 1 ps    : Suggested plotting/computation step
*   TSTOP = 6.0 ns  : Total simulation time (spans 1.5 full clock periods)
*   TSTART= 0.0 ns  : Start recording data from time zero
*   TMAX  = 2 ps    : Maximum internal timestep for high numerical precision
.tran 1p 6.0n 0 2p

* -----------------------------------------------------------------------------
* 6. DELAY MEASUREMENTS (.meas statements at 50% VDD = 0.9 V)
* -----------------------------------------------------------------------------
* tphl: High-to-Low propagation delay
*   Measures time from 50% rising input (0.9 V) to 50% falling output (0.9 V).
.meas tran tphl TRIG v(in) VAL=0.9 RISE=1 TARG v(out) VAL=0.9 FALL=1

* tplh: Low-to-High propagation delay
*   Measures time from 50% falling input (0.9 V) to 50% rising output (0.9 V).
.meas tran tplh TRIG v(in) VAL=0.9 FALL=1 TARG v(out) VAL=0.9 RISE=1

* tpd: Average propagation delay (standard figure of merit for logic gates)
.meas tran tpd param='(tphl + tplh)/2'

* tr: Output 10% to 90% rise time (from 0.18 V to 1.62 V)
.meas tran tr TRIG v(out) VAL=0.18 RISE=1 TARG v(out) VAL=1.62 RISE=1

* tf: Output 90% to 10% fall time (from 1.62 V to 0.18 V)
.meas tran tf TRIG v(out) VAL=1.62 FALL=1 TARG v(out) VAL=0.18 FALL=1

* -----------------------------------------------------------------------------
* 7. POWER MEASUREMENT (over 1 complete period from 1.0 ns to 5.0 ns)
* -----------------------------------------------------------------------------
* In SPICE, current through Vdd is defined as entering the positive terminal.
* When Vdd supplies energy, i(Vdd) is negative.
* Instantaneous power drawn from Vdd is: P(t) = v(vdd) * (-i(Vdd))
* Average power is computed by averaging P(t) over one full switching period.
.meas tran p_avg AVG par('-v(vdd)*i(Vdd)') from=1.0n to=5.0n
.meas tran i_avg AVG par('-i(Vdd)') from=1.0n to=5.0n

.end
