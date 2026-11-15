v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -240 0 0 {name=MP1 model=CMOSP w=20 l=2}
C {pfet.sym} 300 -240 0 0 {name=MP2 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -120 0 0 {name=MP3 model=CMOSP w=20 l=2}
C {pfet.sym} 600 -240 0 0 {name=MP4 model=CMOSP w=20 l=2}
C {pfet.sym} 600 -120 0 0 {name=MP5 model=CMOSP w=20 l=2}
C {nfet.sym} 0 0 0 0 {name=MN3 model=CMOSN w=10 l=2}
C {nfet.sym} 0 120 0 0 {name=MN1 model=CMOSN w=10 l=2}
C {nfet.sym} 300 120 0 0 {name=MN2 model=CMOSN w=10 l=2}
C {nfet.sym} 600 0 0 0 {name=MN5 model=CMOSN w=10 l=2}
C {nfet.sym} 600 120 0 0 {name=MN4 model=CMOSN w=10 l=2}
N 20 -240 20 -270 {lab=vdd}
N 320 -240 320 -270 {lab=vdd}
N 620 -240 620 -270 {lab=vdd}
N 20 120 20 150 {lab=0}
N 320 120 320 150 {lab=0}
N 620 120 620 150 {lab=0}
N 20 -210 20 -150 {lab=m1}
N 20 -90 20 -30 {lab=y}
N 620 -210 620 -150 {lab=m2}
N 620 -90 620 -30 {lab=y}
N 20 30 20 90 {lab=n1}
N 620 30 620 90 {lab=n2}
C {devices/lab_pin.sym} 20 -270 0 1 {name=l83 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l84 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l85 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 -270 0 1 {name=l86 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -210 0 1 {name=l87 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} 280 -240 0 0 {name=l88 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l89 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l90 sig_type=std_logic lab=c}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l91 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 620 -270 0 1 {name=l92 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 620 -210 0 1 {name=l93 sig_type=std_logic lab=m2}
C {devices/lab_pin.sym} 580 -240 0 0 {name=l94 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 620 -90 0 1 {name=l95 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 580 -120 0 0 {name=l96 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 620 -120 0 1 {name=l97 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l98 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 0 0 0 {name=l99 sig_type=std_logic lab=c}
C {devices/lab_pin.sym} 20 0 0 1 {name=l100 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 150 0 0 {name=l25_maj lab=0}
C {devices/lab_pin.sym} -20 120 0 0 {name=l101 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 90 0 1 {name=l102 sig_type=std_logic lab=n1}
C {devices/gnd.sym} 320 150 0 0 {name=l29_maj lab=0}
C {devices/lab_pin.sym} 280 120 0 0 {name=l103 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 620 30 0 1 {name=l104 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 580 0 0 0 {name=l105 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 620 0 0 1 {name=l106 sig_type=std_logic lab=0}
C {devices/gnd.sym} 620 150 0 0 {name=l37_maj lab=0}
C {devices/lab_pin.sym} 580 120 0 0 {name=l107 sig_type=std_logic lab=b}
C {devices/ipin.sym} -300 -240 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 -220 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -300 -200 0 0 {name=p2 lab=c}
C {devices/ipin.sym} -300 -180 0 0 {name=p3 lab=vdd}
C {devices/opin.sym} -180 -240 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-maj} -300 -390 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). Mirror carry gate: y = not(a b + c (a + b)), same network up and down, longest stack 2} -300 -345 0 0 0.3 0.3 {}
