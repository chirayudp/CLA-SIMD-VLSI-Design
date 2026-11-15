v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -480 0 0 {name=MPT2 model=CMOSP w=40 l=2}
C {pfet.sym} 300 -480 0 0 {name=MPG2 model=CMOSP w=10 l=2}
C {pfet.sym} 0 -360 0 0 {name=MPT1 model=CMOSP w=40 l=2}
C {pfet.sym} 600 -360 0 0 {name=MPG1 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -240 0 0 {name=MPT0 model=CMOSP w=40 l=2}
C {pfet.sym} 900 -240 0 0 {name=MPG0 model=CMOSP w=30 l=2}
C {pfet.sym} 0 -120 0 0 {name=MPC model=CMOSP w=40 l=2}
C {nfet.sym} 0 0 0 0 {name=MNC model=CMOSN w=20 l=2}
C {nfet.sym} 0 120 0 0 {name=MNG0 model=CMOSN w=20 l=2}
C {nfet.sym} 300 0 0 0 {name=MNT0 model=CMOSN w=20 l=2}
C {nfet.sym} 0 240 0 0 {name=MNG1 model=CMOSN w=20 l=2}
C {nfet.sym} 600 120 0 0 {name=MNT1 model=CMOSN w=15 l=2}
C {nfet.sym} 0 360 0 0 {name=MNG2 model=CMOSN w=20 l=2}
C {nfet.sym} 900 240 0 0 {name=MNT2 model=CMOSN w=10 l=2}
N 20 -480 20 -510 {lab=vdd}
N 320 -480 320 -510 {lab=vdd}
N 20 360 20 390 {lab=0}
N 20 -450 20 -390 {lab=m2}
N 20 -330 20 -270 {lab=m1}
N 20 -210 20 -150 {lab=m0}
N 20 -90 20 -30 {lab=y}
N 20 30 20 90 {lab=n0}
N 20 150 20 210 {lab=n1}
N 20 270 20 330 {lab=n2}
C {devices/lab_pin.sym} 20 -510 0 1 {name=l95 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -450 0 1 {name=l96 sig_type=std_logic lab=m2}
C {devices/lab_pin.sym} -20 -480 0 0 {name=l97 sig_type=std_logic lab=tb2}
C {devices/lab_pin.sym} 320 -510 0 1 {name=l98 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -450 0 1 {name=l99 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -480 0 0 {name=l100 sig_type=std_logic lab=gb2}
C {devices/lab_pin.sym} 20 -330 0 1 {name=l101 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} -20 -360 0 0 {name=l102 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 20 -360 0 1 {name=l103 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 620 -390 0 1 {name=l104 sig_type=std_logic lab=m2}
C {devices/lab_pin.sym} 620 -330 0 1 {name=l105 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 580 -360 0 0 {name=l106 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 620 -360 0 1 {name=l107 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l108 sig_type=std_logic lab=m0}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l109 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 20 -240 0 1 {name=l110 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 920 -270 0 1 {name=l111 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} 920 -210 0 1 {name=l112 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 880 -240 0 0 {name=l113 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 920 -240 0 1 {name=l114 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l115 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l116 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l117 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l118 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l119 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l120 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 150 0 1 {name=l121 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 120 0 0 {name=l122 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 20 120 0 1 {name=l123 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l124 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 320 30 0 1 {name=l125 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} 280 0 0 0 {name=l126 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 320 0 0 1 {name=l127 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 270 0 1 {name=l128 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} -20 240 0 0 {name=l129 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 20 240 0 1 {name=l130 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 620 90 0 1 {name=l131 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 620 150 0 1 {name=l132 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 580 120 0 0 {name=l133 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 620 120 0 1 {name=l134 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 390 0 0 {name=l49_cg3 lab=0}
C {devices/lab_pin.sym} -20 360 0 0 {name=l135 sig_type=std_logic lab=gb2}
C {devices/lab_pin.sym} 920 210 0 1 {name=l136 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 920 270 0 1 {name=l137 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 880 240 0 0 {name=l138 sig_type=std_logic lab=tb2}
C {devices/lab_pin.sym} 920 240 0 1 {name=l139 sig_type=std_logic lab=0}
C {devices/ipin.sym} -300 -480 0 0 {name=p0 lab=gb0}
C {devices/ipin.sym} -300 -460 0 0 {name=p1 lab=gb1}
C {devices/ipin.sym} -300 -440 0 0 {name=p2 lab=gb2}
C {devices/ipin.sym} -300 -420 0 0 {name=p3 lab=tb0}
C {devices/ipin.sym} -300 -400 0 0 {name=p4 lab=tb1}
C {devices/ipin.sym} -300 -380 0 0 {name=p5 lab=tb2}
C {devices/ipin.sym} -300 -360 0 0 {name=p6 lab=c0b}
C {devices/ipin.sym} -300 -340 0 0 {name=p7 lab=vdd}
C {devices/opin.sym} -180 -480 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-cg3} -300 -630 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). c3 = not(gb2 (tb2 + ... gb0 (tb0 + c0b))), one complex gate, longest stack 4} -300 -585 0 0 0.3 0.3 {}
