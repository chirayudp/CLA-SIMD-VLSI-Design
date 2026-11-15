v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -120 0 0 {name=MP model=CMOSP w=wp l=2}
C {nfet.sym} 0 0 0 0 {name=MN model=CMOSN w=wn l=2}
N 20 -120 20 -150 {lab=vdd}
N 20 0 20 30 {lab=0}
N 20 -90 20 -30 {lab=y}
C {devices/lab_pin.sym} 20 -150 0 1 {name=l1 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l2 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l3 sig_type=std_logic lab=a}
C {devices/gnd.sym} 20 30 0 0 {name=l5_inv lab=0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l4 sig_type=std_logic lab=a}
C {devices/ipin.sym} -300 -120 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 -100 0 0 {name=p1 lab=vdd}
C {devices/opin.sym} -180 -120 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-inv} -300 -270 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). wn, wp are set per instance.} -300 -225 0 0 0.3 0.3 {}
