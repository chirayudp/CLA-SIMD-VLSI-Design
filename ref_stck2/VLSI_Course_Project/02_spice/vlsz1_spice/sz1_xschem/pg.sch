v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {nand2.sym} 0 0 0 0 {name=xg}
C {devices/lab_pin.sym} -80 -20 0 0 {name=l146 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} -80 0 0 0 {name=l147 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} -80 20 0 0 {name=l148 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 80 -20 0 1 {name=l149 sig_type=std_logic lab=gb}
C {nor2.sym} 360 0 0 0 {name=xt}
C {devices/lab_pin.sym} 280 -20 0 0 {name=l150 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 280 0 0 0 {name=l151 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 280 20 0 0 {name=l152 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 440 -20 0 1 {name=l153 sig_type=std_logic lab=tb}
C {aoi21.sym} 720 0 0 0 {name=xp}
C {devices/lab_pin.sym} 640 -30 0 0 {name=l154 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 640 -10 0 0 {name=l155 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 640 10 0 0 {name=l156 sig_type=std_logic lab=tb}
C {devices/lab_pin.sym} 640 30 0 0 {name=l157 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 800 -30 0 1 {name=l158 sig_type=std_logic lab=p}
C {inv.sym} 1080 0 0 0 {name=xi wn=5 wp=10}
C {devices/lab_pin.sym} 1000 -10 0 0 {name=l159 sig_type=std_logic lab=p}
C {devices/lab_pin.sym} 1000 10 0 0 {name=l160 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 1160 -10 0 1 {name=l161 sig_type=std_logic lab=pb}
C {devices/ipin.sym} -420 -40 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -420 -20 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -420 0 0 0 {name=p2 lab=vdd}
C {devices/opin.sym} -300 -40 0 0 {name=q0 lab=gb}
C {devices/opin.sym} -300 -20 0 0 {name=q1 lab=tb}
C {devices/opin.sym} -300 0 0 0 {name=q2 lab=p}
C {devices/opin.sym} -300 20 0 0 {name=q3 lab=pb}
T {P.Saidarsan-2025102047-Q2-pg} -420 -160 0 0 0.5 0.5 {}
T {P/G block, bits 1 to 3: gb = not(a b), tb = not(a + b), p = AOI21(a, b, tb) = a xor b, pb = not p. 16 transistors.} -420 -120 0 0 0.3 0.3 {}
