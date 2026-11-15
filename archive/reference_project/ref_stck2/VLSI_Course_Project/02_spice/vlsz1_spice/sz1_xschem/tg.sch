v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 0 0 0 {name=MP model=CMOSP w=wp l=2}
C {nfet.sym} 300 0 0 0 {name=MN model=CMOSN w=wn l=2}
C {devices/lab_pin.sym} 20 -30 0 1 {name=l5 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 20 30 0 1 {name=l6 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} -20 0 0 0 {name=l7 sig_type=std_logic lab=cp}
C {devices/lab_pin.sym} 20 0 0 1 {name=l8 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l9 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 30 0 1 {name=l10 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 280 0 0 0 {name=l11 sig_type=std_logic lab=cn}
C {devices/lab_pin.sym} 320 0 0 1 {name=l12 sig_type=std_logic lab=0}
C {devices/ipin.sym} -300 0 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 20 0 0 {name=p1 lab=cn}
C {devices/ipin.sym} -300 40 0 0 {name=p2 lab=cp}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=vdd}
C {devices/opin.sym} -180 0 0 0 {name=q0 lab=b}
T {P.Saidarsan-2025102047-Q2-tg} -300 -150 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). On when cn = 1 and cp = 0.} -300 -105 0 0 0.3 0.3 {}
