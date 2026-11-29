* =============================================================================
* File    : 02_spice/gates/nand2.sp
* Module  : nand2 (2-Input CMOS NAND Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 4T (2 parallel PMOS W=10L, 2 series NMOS W=10L),
*           max stack = 2, y = ~(a & b), L = 2*LAMBDA.
* =============================================================================
*
* CIRCUIT DESCRIPTION & OPERATION:
* --------------------------------
* A 2-input static CMOS NAND gate consists of two parallel PMOS pull-up transistors
* and two series NMOS pull-down transistors.
*
* Output Function: y = ~(a & b)
*
* When both a = 1 (1.8 V) and b = 1 (1.8 V):
*   - Both NMOS transistors (MN1, MN2) are ON, forming a conducting pull-down
*     path to GND (0 V).
*   - Both PMOS transistors (MP1, MP2) are OFF.
*   - The output node 'y' discharges to 0 V (Logic LOW).
*
* When either a = 0 or b = 0 (or both = 0):
*   - At least one PMOS is ON, pulling output node 'y' up to VDD (1.8 V, Logic HIGH).
*   - The NMOS pull-down path is interrupted (at least one NMOS is OFF).
*
* TRANSISTOR SIZING:
* ------------------
* - In TSMC 180nm: Ln = Lp = 2 * LAMBDA = 0.18 um (drawn feature length).
* - Two NMOS in series double the pull-down channel resistance; Wn = 10 * LAMBDA = 0.90 um.
* - PMOS transistors operate in parallel; Wp = 10 * LAMBDA = 0.90 um.
*
* DIFFUSION PARASITIC CALCULATIONS (Course convention):
* -----------------------------------------------------
* Contacted Source/Drain diffusion width = 5 * LAMBDA:
*   Area of Source/Drain:       AS = AD = 5 * W * LAMBDA
*   Perimeter of Source/Drain:  PS = PD = 10 * LAMBDA + 2 * W
* =============================================================================

.subckt nand2 a b y vdd

* PMOS pull-up network (parallel between vdd and y):
MP1 y a vdd vdd CMOSP W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}

MP2 y b vdd vdd CMOSP W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}

* NMOS pull-down network (series stack of 2):
* MN1: gate b, drain y, source n1, bulk 0
MN1 y b n1 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}

* MN2: gate a, drain n1, source 0, bulk 0
MN2 n1 a 0 0 CMOSN W={10*LAMBDA} L={2*LAMBDA}
+ AS={5*10*LAMBDA*LAMBDA} AD={5*10*LAMBDA*LAMBDA} PS={10*LAMBDA+2*10*LAMBDA} PD={10*LAMBDA+2*10*LAMBDA}

.ends nand2
