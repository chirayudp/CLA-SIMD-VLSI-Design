v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -240 0 0 {name=MPT0 model=CMOSP w=20 l=2}
C {pfet.sym} 300 -240 0 0 {name=MPG0 model=CMOSP w=10 l=2}
C {pfet.sym} 0 -120 0 0 {name=MPC model=CMOSP w=20 l=2}
C {nfet.sym} 0 0 0 0 {name=MNC model=CMOSN w=10 l=2}
C {nfet.sym} 0 120 0 0 {name=MNG0 model=CMOSN w=10 l=2}
C {nfet.sym} 300 0 0 0 {name=MNT0 model=CMOSN w=10 l=2}
N 20 -240 20 -270 {lab=vdd}
N 320 -240 320 -270 {lab=vdd}
N 20 120 20 150 {lab=0}
N 20 -210 20 -150 {lab=m0}
N 20 -90 20 -30 {lab=y}
N 20 30 20 90 {lab=n0}
C {devices/lab_pin.sym} 20 -270 0 1 {name=l47 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l48 sig_type=std_logic lab=m0}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l49 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 320 -270 0 1 {name=l50 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -210 0 1 {name=l51 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -240 0 0 {name=l52 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l53 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l54 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l55 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l56 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l57 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l58 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 150 0 0 {name=l17_cg1 lab=0}
C {devices/lab_pin.sym} -20 120 0 0 {name=l59 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l60 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 320 30 0 1 {name=l61 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} 280 0 0 0 {name=l62 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 320 0 0 1 {name=l63 sig_type=std_logic lab=0}
C {devices/ipin.sym} -300 -240 0 0 {name=p0 lab=gb0}
C {devices/ipin.sym} -300 -220 0 0 {name=p1 lab=tb0}
C {devices/ipin.sym} -300 -200 0 0 {name=p2 lab=c0b}
C {devices/ipin.sym} -300 -180 0 0 {name=p3 lab=vdd}
C {devices/opin.sym} -180 -240 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-cg1} -300 -390 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). c1 = not(gb0 (tb0 + ... gb0 (tb0 + c0b))), one complex gate, longest stack 2} -300 -345 0 0 0.3 0.3 {}
