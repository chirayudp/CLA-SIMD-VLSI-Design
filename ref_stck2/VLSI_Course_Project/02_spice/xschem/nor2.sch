v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -240 0 0 {name=MP1 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -120 0 0 {name=MP2 model=CMOSP w=20 l=2}
C {nfet.sym} 0 0 0 0 {name=MN1 model=CMOSN w=5 l=2}
C {nfet.sym} 300 0 0 0 {name=MN2 model=CMOSN w=5 l=2}
N 20 -240 20 -270 {lab=vdd}
N 20 0 20 30 {lab=0}
N 320 0 320 30 {lab=0}
N 20 -210 20 -150 {lab=m}
N 20 -90 20 -30 {lab=y}
C {devices/lab_pin.sym} 20 -270 0 1 {name=l23 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l24 sig_type=std_logic lab=m}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l25 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l26 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l27 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l28 sig_type=std_logic lab=vdd}
C {devices/gnd.sym} 20 30 0 0 {name=l9_nor2 lab=0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l29 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l30 sig_type=std_logic lab=y}
C {devices/gnd.sym} 320 30 0 0 {name=l13_nor2 lab=0}
C {devices/lab_pin.sym} 280 0 0 0 {name=l31 sig_type=std_logic lab=b}
C {devices/ipin.sym} -300 -240 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 -220 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -300 -200 0 0 {name=p2 lab=vdd}
C {devices/opin.sym} -180 -240 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-nor2} -300 -390 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). y = not(a + b)} -300 -345 0 0 0.3 0.3 {}
