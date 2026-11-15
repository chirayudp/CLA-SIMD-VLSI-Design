v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {aoi22.sym} 0 0 0 0 {name=xx}
C {devices/lab_pin.sym} -80 -40 0 0 {name=l199 sig_type=std_logic lab=pb}
C {devices/lab_pin.sym} -80 -20 0 0 {name=l200 sig_type=std_logic lab=cb}
C {devices/lab_pin.sym} -80 0 0 0 {name=l201 sig_type=std_logic lab=p}
C {devices/lab_pin.sym} -80 20 0 0 {name=l202 sig_type=std_logic lab=c}
C {devices/lab_pin.sym} -80 40 0 0 {name=l203 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 80 -40 0 1 {name=l204 sig_type=std_logic lab=s}
C {devices/ipin.sym} -420 -40 0 0 {name=p0 lab=pb}
C {devices/ipin.sym} -420 -20 0 0 {name=p1 lab=cb}
C {devices/ipin.sym} -420 0 0 0 {name=p2 lab=p}
C {devices/ipin.sym} -420 20 0 0 {name=p3 lab=c}
C {devices/ipin.sym} -420 40 0 0 {name=p4 lab=vdd}
C {devices/opin.sym} -300 -40 0 0 {name=q0 lab=s}
T {P.Saidarsan-2025102047-Q2-sum} -420 -160 0 0 0.5 0.5 {}
T {Sum block: s = AOI22(pb, cb; p, c) = p xor c. 8 transistors.} -420 -120 0 0 0.3 0.3 {}
