* =============================================================================
* File    : 02_spice/gates/inv.sp
* Module  : inv (CMOS Inverter Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 2T (1P, 1N), max stack = 1,
*           default Wp/Wn = 20*LAMBDA/10*LAMBDA, L = 2*LAMBDA (180nm TSMC).
* =============================================================================
*
* CIRCUIT DESCRIPTION & OPERATION:
* --------------------------------
* A static CMOS inverter consists of one PMOS pull-up transistor and one NMOS
* pull-down transistor with common gate inputs and connected drains.
*
* When Input (in) = 0 V (Logic LOW):
*   - NMOS gate-source voltage Vgs,n = 0 V < Vth,n (0.382 V)  --> NMOS is OFF
*   - PMOS gate-source voltage |Vgs,p| = 1.8 V > |Vth,p| (0.394 V) --> PMOS is ON
*   - The PMOS pulls the Output node (out) up to VDD (1.8 V, Logic HIGH).
*
* When Input (in) = 1.8 V (Logic HIGH):
*   - NMOS gate-source voltage Vgs,n = 1.8 V > Vth,n (0.382 V) --> NMOS is ON
*   - PMOS gate-source voltage |Vgs,p| = 0 V < |Vth,p| (0.394 V) --> PMOS is OFF
*   - The NMOS pulls the Output node (out) down to 0 V (GND, Logic LOW).
*
* TRANSISTOR SIZING & SIZING RATIO:
* ---------------------------------
* In TSMC 180 nm CMOS:
*   - Low-field electron mobility:  mu_n (U0) = 280.6 cm^2/(V*s)
*   - Low-field hole mobility:      mu_p (U0) = 115.7 cm^2/(V*s)
*   - Mobility ratio:               mu_n / mu_p approx 2.42
*
* To equalize pull-up and pull-down drive currents (symmetric rise and fall delays)
* and set the inverter switching threshold V_M near VDD/2 (0.9 V), PMOS width (Wp)
* is sized approximately 2x NMOS width (Wn):
*   Wn = 10 * LAMBDA = 10 * 0.09 um = 0.90 um
*   Wp = 20 * LAMBDA = 20 * 0.09 um = 1.80 um
*
* CHANNEL LENGTH (EQUAL FOR NMOS AND PMOS):
* -----------------------------------------
* Requirement: NMOS and PMOS channel lengths must be equal.
*   L = 2 * LAMBDA = 2 * 0.09 um = 0.18 um = 180 nm (minimum drawn feature size)
*
* DIFFUSION PARASITIC CALCULATIONS (Course standard design convention):
* ---------------------------------------------------------------------
* Contacted Source/Drain diffusion width = 5 * LAMBDA:
*   Area of Source/Drain:       AS = AD = 5 * W * LAMBDA
*   Perimeter of Source/Drain:  PS = PD = 10 * LAMBDA + 2 * W
* =============================================================================

.subckt inv in out vdd wn=10 wp=20

* PMOS pull-up transistor:
* Drain=out, Gate=in, Source=vdd, Body=vdd (well connected to VDD)
* Model: CMOSP (TSMC 180nm PMOS, BSIM3v3.2 Level 8)
MP out in vdd vdd CMOSP
+ W={wp*LAMBDA}
+ L={2*LAMBDA}
+ AS={5*wp*LAMBDA*LAMBDA}
+ AD={5*wp*LAMBDA*LAMBDA}
+ PS={10*LAMBDA + 2*wp*LAMBDA}
+ PD={10*LAMBDA + 2*wp*LAMBDA}

* NMOS pull-down transistor:
* Drain=out, Gate=in, Source=0, Body=0 (substrate connected to GND node 0)
* Model: CMOSN (TSMC 180nm NMOS, BSIM3v3.2 Level 8)
MN out in 0 0 CMOSN
+ W={wn*LAMBDA}
+ L={2*LAMBDA}
+ AS={5*wn*LAMBDA*LAMBDA}
+ AD={5*wn*LAMBDA*LAMBDA}
+ PS={10*LAMBDA + 2*wn*LAMBDA}
+ PD={10*LAMBDA + 2*wn*LAMBDA}

.ends inv
