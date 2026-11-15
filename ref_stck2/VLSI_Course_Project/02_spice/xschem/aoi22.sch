v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -240 0 0 {name=MP1 model=CMOSP w=20 l=2}
C {pfet.sym} 300 -240 0 0 {name=MP2 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -120 0 0 {name=MP3 model=CMOSP w=20 l=2}
C {pfet.sym} 300 -120 0 0 {name=MP4 model=CMOSP w=20 l=2}
C {nfet.sym} 0 0 0 0 {name=MN1 model=CMOSN w=10 l=2}
C {nfet.sym} 0 120 0 0 {name=MN2 model=CMOSN w=10 l=2}
C {nfet.sym} 300 0 0 0 {name=MN3 model=CMOSN w=10 l=2}
C {nfet.sym} 300 120 0 0 {name=MN4 model=CMOSN w=10 l=2}
N 20 -240 20 -270 {lab=vdd}
N 320 -240 320 -270 {lab=vdd}
N 20 120 20 150 {lab=0}
N 320 120 320 150 {lab=0}
N 20 -210 20 -150 {lab=m}
N 320 -210 320 -150 {lab=m}
N 20 -90 20 -30 {lab=y}
N 320 -90 320 -30 {lab=y}
N 20 30 20 90 {lab=n1}
N 320 30 320 90 {lab=n2}
C {devices/lab_pin.sym} 20 -270 0 1 {name=l63 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l64 sig_type=std_logic lab=m}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l65 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 -270 0 1 {name=l66 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -210 0 1 {name=l67 sig_type=std_logic lab=m}
C {devices/lab_pin.sym} 280 -240 0 0 {name=l68 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l69 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l70 sig_type=std_logic lab=c}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l71 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -90 0 1 {name=l72 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -120 0 0 {name=l73 sig_type=std_logic lab=d}
C {devices/lab_pin.sym} 320 -120 0 1 {name=l74 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l75 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 0 0 0 {name=l76 sig_type=std_logic lab=b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l77 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 150 0 0 {name=l21_aoi22 lab=0}
C {devices/lab_pin.sym} -20 120 0 0 {name=l78 sig_type=std_logic lab=a}
C {devices/lab_pin.sym} 320 30 0 1 {name=l79 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 280 0 0 0 {name=l80 sig_type=std_logic lab=d}
C {devices/lab_pin.sym} 320 0 0 1 {name=l81 sig_type=std_logic lab=0}
C {devices/gnd.sym} 320 150 0 0 {name=l29_aoi22 lab=0}
C {devices/lab_pin.sym} 280 120 0 0 {name=l82 sig_type=std_logic lab=c}
C {devices/ipin.sym} -300 -240 0 0 {name=p0 lab=a}
C {devices/ipin.sym} -300 -220 0 0 {name=p1 lab=b}
C {devices/ipin.sym} -300 -200 0 0 {name=p2 lab=c}
C {devices/ipin.sym} -300 -180 0 0 {name=p3 lab=d}
C {devices/ipin.sym} -300 -160 0 0 {name=p4 lab=vdd}
C {devices/opin.sym} -180 -240 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-aoi22} -300 -390 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). y = not(a b + c d)} -300 -345 0 0 0.3 0.3 {}
