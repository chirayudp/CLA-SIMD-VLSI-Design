v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {nand2.sym} 0 0 0 0 {name=xg}
C {devices/lab_pin.sym} -80 -20 0 0 {name=l163 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} -80 0 0 0 {name=l164 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} -80 20 0 0 {name=l165 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 80 -20 0 1 {name=l166 sig_type=std_logic lab=gb}
C {nand2.sym} 360 0 0 0 {name=xg_2}
C {devices/lab_pin.sym} 280 -20 0 0 {name=l167 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 280 0 0 0 {name=l168 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 280 20 0 0 {name=l169 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 440 -20 0 1 {name=l170 sig_type=std_logic lab=gb}
C {nor2.sym} 720 0 0 0 {name=xt}
C {devices/lab_pin.sym} 640 -20 0 0 {name=l171 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 640 0 0 0 {name=l172 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 640 20 0 0 {name=l173 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 800 -20 0 1 {name=l174 sig_type=std_logic lab=tb}
C {nor2.sym} 1080 0 0 0 {name=xt_2}
C {devices/lab_pin.sym} 1000 -20 0 0 {name=l175 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 1000 0 0 0 {name=l176 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 1000 20 0 0 {name=l177 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 1160 -20 0 1 {name=l178 sig_type=std_logic lab=tb}
C {aoi21.sym} 0 180 0 0 {name=xp}
C {devices/lab_pin.sym} -80 150 0 0 {name=l179 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} -80 170 0 0 {name=l180 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} -80 190 0 0 {name=l181 sig_type=std_logic lab=tb}
C {devices/lab_pin.sym} -80 210 0 0 {name=l182 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 80 150 0 1 {name=l183 sig_type=std_logic lab=p}
C {inv.sym} 360 180 0 0 {name=xi wn=5 wp=10}
C {devices/lab_pin.sym} 280 170 0 0 {name=l184 sig_type=std_logic lab=p}
C {devices/lab_pin.sym} 280 190 0 0 {name=l185 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 440 170 0 1 {name=l186 sig_type=std_logic lab=pb}
C {devices/ipin.sym} -420 -40 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -420 -20 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -420 0 0 0 {name=p2 lab=vdd}
C {devices/opin.sym} -300 -40 0 0 {name=q0 lab=gb}
C {devices/opin.sym} -300 -20 0 0 {name=q1 lab=tb}
C {devices/opin.sym} -300 0 0 0 {name=q2 lab=p}
C {devices/opin.sym} -300 20 0 0 {name=q3 lab=pb}
T {P.Saidarsan-2025102047-Q2-pg} -420 -160 0 0 0.5 0.5 {}
T {P/G block, bits 1 to 3: gb = not(a b), tb = not(a + b), p = AOI21(a, b, tb) = a xor b, pb = not p. 24 transistors. Final sizing (D-17): xg x2, xt x2 drawn as parallel copies (suffix _2, _3).} -420 -120 0 0 0.3 0.3 {}
