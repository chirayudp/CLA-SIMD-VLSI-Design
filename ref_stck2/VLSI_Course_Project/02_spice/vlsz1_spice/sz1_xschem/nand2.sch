v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -120 0 0 {name=MP1 model=CMOSP w=10 l=2}
C {pfet.sym} 300 -120 0 0 {name=MP2 model=CMOSP w=10 l=2}
C {nfet.sym} 0 0 0 0 {name=MN1 model=CMOSN w=10 l=2}
C {nfet.sym} 0 120 0 0 {name=MN2 model=CMOSN w=10 l=2}
N 20 -120 20 -150 {lab=vdd}
N 320 -120 320 -150 {lab=vdd}
N 20 120 20 150 {lab=0}
N 20 -90 20 -30 {lab=y}
N 20 30 20 90 {lab=n1}
C {devices/lab_pin.sym} 20 -150 0 1 {name=l13 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l14 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l15 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 -150 0 1 {name=l16 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -90 0 1 {name=l17 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -120 0 0 {name=l18 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 30 0 1 {name=l19 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 0 0 0 {name=l20 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l21 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 150 0 0 {name=l13_nand2 lab=0}
C {devices/lab_pin.sym} -20 120 0 0 {name=l22 sig_type=std_logic lab=a}
C {devices/ipin.sym} -300 -120 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 -100 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -300 -80 0 0 {name=p2 lab=vdd}
C {devices/opin.sym} -180 -120 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-nand2} -300 -270 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). y = not(a b)} -300 -225 0 0 0.3 0.3 {}
