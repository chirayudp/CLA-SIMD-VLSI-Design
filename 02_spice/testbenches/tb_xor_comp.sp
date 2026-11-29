* =============================================================================
* File    : 02_spice/testbenches/tb_xor_comp.sp
* Purpose : Comparison Testbench: Static CMOS XOR (10T) vs Transmission Gate XOR (8T)
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

.include 02_spice/lib/common.sp
.include 02_spice/gates/xor2.sp
.include 02_spice/alternatives/xor2_tg.sp

Vdd_static vdd_s 0 {SUPPLY}
Vdd_tg     vdd_t 0 {SUPPLY}

* Inputs with 50ps rise/fall times covering all 4 states: (0,0), (0,1), (1,0), (1,1)
* Plus clean single-input A transitions with b=0 at 6.0ns (0->1) and 9.0ns (1->0)
Va a 0 PWL(0 0  1.95n 0  2.05n 1.8  3.95n 1.8  4.05n 0  5.95n 0  6.05n 1.8  8.95n 1.8  9.05n 0  10.0n 0)
Vb b 0 PWL(0 0  0.95n 0  1.05n 1.8  1.95n 1.8  2.05n 0  2.95n 0  3.05n 1.8  4.95n 1.8  5.05n 0  6.95n 0  7.05n 1.8  7.95n 1.8  8.05n 0  10.0n 0)

* Static XOR (NOR2 + AOI21, 10T)
Xxor_static a b p_static vdd_s xor2
Xload_stat p_static ld_stat vdd_s inv wn=10 wp=20

* TG XOR (8T)
Xxor_tg a b p_tg vdd_t xor2_tg
Xload_tg p_tg ld_tg vdd_t inv wn=10 wp=20

.control
tran 5p 10n
run

* Delay on arc A -> P with b=0: a 0->1 at 6.0ns (p 0->1) and a 1->0 at 9.0ns (p 1->0)
meas tran tplh_static trig v(a) val=0.9 rise=1 td=5.8n targ v(p_static) val=0.9 rise=1 td=5.8n
meas tran tphl_static trig v(a) val=0.9 fall=1 td=8.8n targ v(p_static) val=0.9 fall=1 td=8.8n
let tpd_static = (tphl_static + tplh_static)/2
print tplh_static tphl_static tpd_static

meas tran tplh_tg trig v(a) val=0.9 rise=1 td=5.8n targ v(p_tg) val=0.9 rise=1 td=5.8n
meas tran tphl_tg trig v(a) val=0.9 fall=1 td=8.8n targ v(p_tg) val=0.9 fall=1 td=8.8n
let tpd_tg = (tphl_tg + tplh_tg)/2
print tplh_tg tphl_tg tpd_tg

* Power measurements via supply currents
let p_s = -v(vdd_s)*i(Vdd_static)
let p_t = -v(vdd_t)*i(Vdd_tg)
meas tran pavg_static avg p_s from=0n to=8n
meas tran pavg_tg avg p_t from=0n to=8n

* Plot waveform
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="Chirayu.D.P-2025102013-XOR-Comparison"
hardcopy logs/spice/xor_comp_waveform.eps v(a)+4 v(b)+2 v(p_static) v(p_tg) xlabel time ylabel voltage
quit
.endc
.end
