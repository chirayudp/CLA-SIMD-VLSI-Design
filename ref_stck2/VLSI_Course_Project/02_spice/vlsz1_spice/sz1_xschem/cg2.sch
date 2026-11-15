v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -360 0 0 {name=MPT1 model=CMOSP w=30 l=2}
C {pfet.sym} 300 -360 0 0 {name=MPG1 model=CMOSP w=10 l=2}
C {pfet.sym} 0 -240 0 0 {name=MPT0 model=CMOSP w=30 l=2}
C {pfet.sym} 600 -240 0 0 {name=MPG0 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -120 0 0 {name=MPC model=CMOSP w=30 l=2}
C {nfet.sym} 0 0 0 0 {name=MNC model=CMOSN w=15 l=2}
C {nfet.sym} 0 120 0 0 {name=MNG0 model=CMOSN w=15 l=2}
C {nfet.sym} 300 0 0 0 {name=MNT0 model=CMOSN w=15 l=2}
C {nfet.sym} 0 240 0 0 {name=MNG1 model=CMOSN w=15 l=2}
C {nfet.sym} 600 120 0 0 {name=MNT1 model=CMOSN w=10 l=2}
N 20 -360 20 -390 {lab=vdd}
N 320 -360 320 -390 {lab=vdd}
N 20 240 20 270 {lab=0}
N 20 -330 20 -270 {lab=m1}
N 20 -210 20 -150 {lab=m0}
N 20 -90 20 -30 {lab=y}
N 20 30 20 90 {lab=n0}
N 20 150 20 210 {lab=n1}
C {devices/lab_pin.sym} 20 -390 0 1 {name=l64 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -330 0 1 {name=l65 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} -20 -360 0 0 {name=l66 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 320 -390 0 1 {name=l67 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -330 0 1 {name=l68 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -360 0 0 {name=l69 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l70 sig_type=std_logic lab=m0}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l71 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 20 -240 0 1 {name=l72 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 620 -270 0 1 {name=l73 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} 620 -210 0 1 {name=l74 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 580 -240 0 0 {name=l75 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 620 -240 0 1 {name=l76 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l77 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l78 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l79 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l80 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l81 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l82 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 150 0 1 {name=l83 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 120 0 0 {name=l84 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 20 120 0 1 {name=l85 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l86 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 320 30 0 1 {name=l87 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} 280 0 0 0 {name=l88 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 320 0 0 1 {name=l89 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 270 0 0 {name=l33_cg2 lab=0}
C {devices/lab_pin.sym} -20 240 0 0 {name=l90 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 620 90 0 1 {name=l91 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 620 150 0 1 {name=l92 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 580 120 0 0 {name=l93 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 620 120 0 1 {name=l94 sig_type=std_logic lab=0}
C {devices/ipin.sym} -300 -360 0 0 {name=p0 lab=gb0}
C {devices/ipin.sym} -300 -340 0 0 {name=p1 lab=gb1}
C {devices/ipin.sym} -300 -320 0 0 {name=p2 lab=tb0}
C {devices/ipin.sym} -300 -300 0 0 {name=p3 lab=tb1}
C {devices/ipin.sym} -300 -280 0 0 {name=p4 lab=c0b}
C {devices/ipin.sym} -300 -260 0 0 {name=p5 lab=vdd}
C {devices/opin.sym} -180 -360 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-cg2} -300 -510 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). c2 = not(gb1 (tb1 + ... gb0 (tb0 + c0b))), one complex gate, longest stack 3} -300 -465 0 0 0.3 0.3 {}
