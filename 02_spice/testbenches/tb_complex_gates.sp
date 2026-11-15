* =============================================================================
* File    : 02_spice/testbenches/tb_complex_gates.sp
* Purpose : Characterization of AOI21, OAI21, AOI22, and MAJ gates
* Course  : EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026
* Student : Chirayu D P, 2025102013
* =============================================================================

.include 02_spice/lib/common.sp
.include 02_spice/gates/inv.sp
.include 02_spice/gates/aoi21.sp
.include 02_spice/gates/oai21.sp
.include 02_spice/gates/aoi22.sp
.include 02_spice/gates/maj.sp

Vdd vdd 0 {SUPPLY}

* Sensitizing input stimulus for arc A -> Y:
* a switches with 50ps rise/fall edges: 0->1 at 2.0ns, 1->0 at 4.0ns
Va a 0 PWL(0 0  1.95n 0  2.05n 1.8  3.95n 1.8  4.05n 0  5.95n 0  6.05n 1.8)

* Static DC bias to sensitize path A -> Y:
* AOI21: y = ~(a*b + c). Set b=1.8V, c=0V => y = ~a
* OAI21: y = ~((a+b)*c). Set b=0V, c=1.8V => y = ~a
* AOI22: y = ~(a*b + c*d). Set b=1.8V, c=0V, d=0V => y = ~a
* MAJ  : y = ~(a*b + c*(a+b)). Set b=1.8V, c=0V => y = ~a
Vhi vhi 0 1.8
Vlo vlo 0 0

* Device Under Test (DUT) instances with FO1 inverter loading
Xaoi21 a vhi vlo y_aoi21 vdd aoi21
Xload1 y_aoi21 ld1 vdd inv wn=10 wp=20

Xoai21 a vlo vhi y_oai21 vdd oai21
Xload2 y_oai21 ld2 vdd inv wn=10 wp=20

Xaoi22 a vhi vlo vlo y_aoi22 vdd aoi22
Xload3 y_aoi22 ld3 vdd inv wn=10 wp=20

Xmaj a vhi vlo y_maj vdd maj
Xload4 y_maj ld4 vdd inv wn=10 wp=20

.control
tran 5p 7n
run

* Delay measurements on arc A -> Y at 2.0ns (fall) and 4.0ns (rise)
meas tran tphl_aoi21 trig v(a) val=0.9 rise=1 targ v(y_aoi21) val=0.9 fall=1
meas tran tplh_aoi21 trig v(a) val=0.9 fall=1 targ v(y_aoi21) val=0.9 rise=1
let tpd_aoi21 = (tphl_aoi21 + tplh_aoi21)/2

meas tran tphl_oai21 trig v(a) val=0.9 rise=1 targ v(y_oai21) val=0.9 fall=1
meas tran tplh_oai21 trig v(a) val=0.9 fall=1 targ v(y_oai21) val=0.9 rise=1
let tpd_oai21 = (tphl_oai21 + tplh_oai21)/2

meas tran tphl_aoi22 trig v(a) val=0.9 rise=1 targ v(y_aoi22) val=0.9 fall=1
meas tran tplh_aoi22 trig v(a) val=0.9 fall=1 targ v(y_aoi22) val=0.9 rise=1
let tpd_aoi22 = (tphl_aoi22 + tplh_aoi22)/2

meas tran tphl_maj trig v(a) val=0.9 rise=1 targ v(y_maj) val=0.9 fall=1
meas tran tplh_maj trig v(a) val=0.9 fall=1 targ v(y_maj) val=0.9 rise=1
let tpd_maj = (tphl_maj + tplh_maj)/2

print tphl_aoi21 tplh_aoi21 tpd_aoi21
print tphl_oai21 tplh_oai21 tpd_oai21
print tphl_aoi22 tplh_aoi22 tpd_aoi22
print tphl_maj tplh_maj tpd_maj

* Average power across 0 to 6ns
let p_tot = -v(vdd)*i(Vdd)
meas tran pavg_total avg p_tot from=0n to=6n

* Plot waveform with student name and roll number
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="Chirayu.D.P-2025102013-Complex-Gates"
hardcopy 07_figures/complex_gates_waveform.eps v(a)+8 v(y_aoi21)+6 v(y_oai21)+4 v(y_aoi22)+2 v(y_maj) xlabel time ylabel voltage xlimit 1n 6n
quit
.endc
.end
