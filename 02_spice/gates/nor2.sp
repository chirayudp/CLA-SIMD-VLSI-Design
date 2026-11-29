* =============================================================================
* File    : 02_spice/gates/nor2.sp
* Module  : nor2 (2-Input CMOS NOR Gate Subcircuit)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* Verified: Independently verified — 4T (2 series PMOS W=20L, 2 parallel NMOS W=5L),
*           max stack = 2, y = ~(a | b), L = 2*LAMBDA.
* =============================================================================
*
* CIRCUIT DESCRIPTION & OPERATION:
* --------------------------------
* A 2-input static CMOS NOR gate consists of two series PMOS pull-up transistors
* and two parallel NMOS pull-down transistors.
*
* Output Function: y = ~(a | b)
*
* Truth Table:
*   a | b | y
*  ---+---+---
*   0 | 0 | 1   (Both PMOS ON, both NMOS OFF -> output pulled to VDD)
*   0 | 1 | 0   (PMOS B OFF, NMOS B ON -> output pulled to GND)
*   1 | 0 | 0   (PMOS A OFF, NMOS A ON -> output pulled to GND)
*   1 | 1 | 0   (Both PMOS OFF, both NMOS ON -> output pulled to GND)
*
* TRANSISTOR SIZING:
* ------------------
* - Ln = Lp = 2 * LAMBDA = 0.18 um (nominal 180nm channel length).
* - Two PMOS in series double the pull-up channel resistance. To keep pull-up
*   delay balanced against pull-down delay:
*     Wp = 20 * LAMBDA = 1.80 um (each series PMOS)
* - Two NMOS operate in parallel:
*     Wn = 5 * LAMBDA = 0.45 um (each parallel NMOS)
* - Series stack height: 2 PMOS (satisfies max stack <= 2 constraint).
*
* DIFFUSION PARASITIC CALCULATIONS (Course convention):
* -----------------------------------------------------
* Contacted Source/Drain diffusion width = 5 * LAMBDA:
*   Area of Source/Drain:       AS = AD = 5 * W * LAMBDA
*   Perimeter of Source/Drain:  PS = PD = 10 * LAMBDA + 2 * W
* =============================================================================

.subckt nor2 a b y vdd

* PMOS pull-up network (series stack of 2):
* MP1: gate a, drain m, source vdd, bulk vdd
MP1 m a vdd vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}

* MP2: gate b, drain y, source m, bulk vdd
MP2 y b m vdd CMOSP W={20*LAMBDA} L={2*LAMBDA}
+ AS={5*20*LAMBDA*LAMBDA} AD={5*20*LAMBDA*LAMBDA} PS={10*LAMBDA+2*20*LAMBDA} PD={10*LAMBDA+2*20*LAMBDA}

* NMOS pull-down network (parallel between y and 0):
* MN1: gate a, drain y, source 0, bulk 0
MN1 y a 0 0 CMOSN W={5*LAMBDA} L={2*LAMBDA}
+ AS={5*5*LAMBDA*LAMBDA} AD={5*5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*5*LAMBDA} PD={10*LAMBDA+2*5*LAMBDA}

* MN2: gate b, drain y, source 0, bulk 0
MN2 y b 0 0 CMOSN W={5*LAMBDA} L={2*LAMBDA}
+ AS={5*5*LAMBDA*LAMBDA} AD={5*5*LAMBDA*LAMBDA} PS={10*LAMBDA+2*5*LAMBDA} PD={10*LAMBDA+2*5*LAMBDA}

.ends nor2
