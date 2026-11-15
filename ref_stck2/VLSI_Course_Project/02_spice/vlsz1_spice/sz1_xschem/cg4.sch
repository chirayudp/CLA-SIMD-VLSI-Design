v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {pfet.sym} 0 -600 0 0 {name=MPT3 model=CMOSP w=50 l=2}
C {pfet.sym} 300 -600 0 0 {name=MPG3 model=CMOSP w=10 l=2}
C {pfet.sym} 0 -480 0 0 {name=MPT2 model=CMOSP w=50 l=2}
C {pfet.sym} 600 -480 0 0 {name=MPG2 model=CMOSP w=20 l=2}
C {pfet.sym} 0 -360 0 0 {name=MPT1 model=CMOSP w=50 l=2}
C {pfet.sym} 900 -360 0 0 {name=MPG1 model=CMOSP w=30 l=2}
C {pfet.sym} 0 -240 0 0 {name=MPT0 model=CMOSP w=50 l=2}
C {pfet.sym} 1200 -240 0 0 {name=MPG0 model=CMOSP w=40 l=2}
C {pfet.sym} 0 -120 0 0 {name=MPC model=CMOSP w=50 l=2}
C {nfet.sym} 0 0 0 0 {name=MNC model=CMOSN w=25 l=2}
C {nfet.sym} 0 120 0 0 {name=MNG0 model=CMOSN w=25 l=2}
C {nfet.sym} 300 0 0 0 {name=MNT0 model=CMOSN w=25 l=2}
C {nfet.sym} 0 240 0 0 {name=MNG1 model=CMOSN w=25 l=2}
C {nfet.sym} 600 120 0 0 {name=MNT1 model=CMOSN w=20 l=2}
C {nfet.sym} 0 360 0 0 {name=MNG2 model=CMOSN w=25 l=2}
C {nfet.sym} 900 240 0 0 {name=MNT2 model=CMOSN w=15 l=2}
C {nfet.sym} 0 480 0 0 {name=MNG3 model=CMOSN w=25 l=2}
C {nfet.sym} 1200 360 0 0 {name=MNT3 model=CMOSN w=10 l=2}
N 20 -600 20 -630 {lab=vdd}
N 320 -600 320 -630 {lab=vdd}
N 20 480 20 510 {lab=0}
N 20 -570 20 -510 {lab=m3}
N 20 -450 20 -390 {lab=m2}
N 20 -330 20 -270 {lab=m1}
N 20 -210 20 -150 {lab=m0}
N 20 -90 20 -30 {lab=y}
N 20 30 20 90 {lab=n0}
N 20 150 20 210 {lab=n1}
N 20 270 20 330 {lab=n2}
N 20 390 20 450 {lab=n3}
C {devices/lab_pin.sym} 20 -630 0 1 {name=l140 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -570 0 1 {name=l141 sig_type=std_logic lab=m3}
C {devices/lab_pin.sym} -20 -600 0 0 {name=l142 sig_type=std_logic lab=tb3}
C {devices/lab_pin.sym} 320 -630 0 1 {name=l143 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 320 -570 0 1 {name=l144 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 280 -600 0 0 {name=l145 sig_type=std_logic lab=gb3}
C {devices/lab_pin.sym} 20 -450 0 1 {name=l146 sig_type=std_logic lab=m2}
C {devices/lab_pin.sym} -20 -480 0 0 {name=l147 sig_type=std_logic lab=tb2}
C {devices/lab_pin.sym} 20 -480 0 1 {name=l148 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 620 -510 0 1 {name=l149 sig_type=std_logic lab=m3}
C {devices/lab_pin.sym} 620 -450 0 1 {name=l150 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 580 -480 0 0 {name=l151 sig_type=std_logic lab=gb2}
C {devices/lab_pin.sym} 620 -480 0 1 {name=l152 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -330 0 1 {name=l153 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} -20 -360 0 0 {name=l154 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 20 -360 0 1 {name=l155 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 920 -390 0 1 {name=l156 sig_type=std_logic lab=m2}
C {devices/lab_pin.sym} 920 -330 0 1 {name=l157 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 880 -360 0 0 {name=l158 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 920 -360 0 1 {name=l159 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l160 sig_type=std_logic lab=m0}
C {devices/lab_pin.sym} -20 -240 0 0 {name=l161 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 20 -240 0 1 {name=l162 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 1220 -270 0 1 {name=l163 sig_type=std_logic lab=m1}
C {devices/lab_pin.sym} 1220 -210 0 1 {name=l164 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 1180 -240 0 0 {name=l165 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 1220 -240 0 1 {name=l166 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 -90 0 1 {name=l167 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} -20 -120 0 0 {name=l168 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 -120 0 1 {name=l169 sig_type=std_logic lab=vdd}
C {devices/lab_pin.sym} 20 30 0 1 {name=l170 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l171 sig_type=std_logic lab=c0b}
C {devices/lab_pin.sym} 20 0 0 1 {name=l172 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 150 0 1 {name=l173 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 120 0 0 {name=l174 sig_type=std_logic lab=gb0}
C {devices/lab_pin.sym} 20 120 0 1 {name=l175 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 320 -30 0 1 {name=l176 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 320 30 0 1 {name=l177 sig_type=std_logic lab=n0}
C {devices/lab_pin.sym} 280 0 0 0 {name=l178 sig_type=std_logic lab=tb0}
C {devices/lab_pin.sym} 320 0 0 1 {name=l179 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 270 0 1 {name=l180 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} -20 240 0 0 {name=l181 sig_type=std_logic lab=gb1}
C {devices/lab_pin.sym} 20 240 0 1 {name=l182 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 620 90 0 1 {name=l183 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 620 150 0 1 {name=l184 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 580 120 0 0 {name=l185 sig_type=std_logic lab=tb1}
C {devices/lab_pin.sym} 620 120 0 1 {name=l186 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 20 390 0 1 {name=l187 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} -20 360 0 0 {name=l188 sig_type=std_logic lab=gb2}
C {devices/lab_pin.sym} 20 360 0 1 {name=l189 sig_type=std_logic lab=0}
C {devices/lab_pin.sym} 920 210 0 1 {name=l190 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 920 270 0 1 {name=l191 sig_type=std_logic lab=n2}
C {devices/lab_pin.sym} 880 240 0 0 {name=l192 sig_type=std_logic lab=tb2}
C {devices/lab_pin.sym} 920 240 0 1 {name=l193 sig_type=std_logic lab=0}
C {devices/gnd.sym} 20 510 0 0 {name=l65_cg4 lab=0}
C {devices/lab_pin.sym} -20 480 0 0 {name=l194 sig_type=std_logic lab=gb3}
C {devices/lab_pin.sym} 1220 330 0 1 {name=l195 sig_type=std_logic lab=y}
C {devices/lab_pin.sym} 1220 390 0 1 {name=l196 sig_type=std_logic lab=n3}
C {devices/lab_pin.sym} 1180 360 0 0 {name=l197 sig_type=std_logic lab=tb3}
C {devices/lab_pin.sym} 1220 360 0 1 {name=l198 sig_type=std_logic lab=0}
C {devices/ipin.sym} -300 -600 0 0 {name=p0 lab=gb0}
C {devices/ipin.sym} -300 -580 0 0 {name=p1 lab=gb1}
C {devices/ipin.sym} -300 -560 0 0 {name=p2 lab=gb2}
C {devices/ipin.sym} -300 -540 0 0 {name=p3 lab=gb3}
C {devices/ipin.sym} -300 -520 0 0 {name=p4 lab=tb0}
C {devices/ipin.sym} -300 -500 0 0 {name=p5 lab=tb1}
C {devices/ipin.sym} -300 -480 0 0 {name=p6 lab=tb2}
C {devices/ipin.sym} -300 -460 0 0 {name=p7 lab=tb3}
C {devices/ipin.sym} -300 -440 0 0 {name=p8 lab=c0b}
C {devices/ipin.sym} -300 -420 0 0 {name=p9 lab=vdd}
C {devices/opin.sym} -180 -600 0 0 {name=q0 lab=y}
T {P.Saidarsan-2025102047-Q2-cg4} -300 -750 0 0 0.5 0.5 {}
T {W/L in lambda (0.09 um). c4 = not(gb3 (tb3 + ... gb0 (tb0 + c0b))), one complex gate, longest stack 5} -300 -705 0 0 0.3 0.3 {}
