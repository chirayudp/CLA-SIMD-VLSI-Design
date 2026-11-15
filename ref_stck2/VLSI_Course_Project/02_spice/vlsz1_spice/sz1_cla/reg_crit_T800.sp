* reg_crit.sp : critical-path transitions. Clock period 800 ps, 22 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 000 F01 000 FF1 000 5A0 A51 5A0 F00 F01 F00
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 350p 800p)
Va0 a0 0 PWL(0 1.8 4575p 1.8 4625p 0 5375p 0 5425p 1.8 6175p 1.8 6225p 0 6975p 0 7025p 1.8 7775p 1.8 7825p 0 8575p 0 8625p 1.8 9375p 1.8 9425p 0 10175p 0 10225p 1.8 10975p 1.8 11025p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 13375p 0 13425p 1.8 14175p 1.8 14225p 0 14975p 0 15025p 1.8)
Va1 a1 0 PWL(0 1.8 9375p 1.8 9425p 0 10175p 0 10225p 1.8 10975p 1.8 11025p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 14175p 0 14225p 1.8 14975p 1.8 15025p 0 15775p 0 15825p 1.8)
Va2 a2 0 PWL(0 1.8 9375p 1.8 9425p 0 10175p 0 10225p 1.8 10975p 1.8 11025p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 13375p 0 13425p 1.8 14175p 1.8 14225p 0 14975p 0 15025p 1.8)
Va3 a3 0 PWL(0 1.8 9375p 1.8 9425p 0 10175p 0 10225p 1.8 10975p 1.8 11025p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 14175p 0 14225p 1.8 14975p 1.8 15025p 0 15775p 0 15825p 1.8)
Vb0 b0 0 PWL(0 0 2975p 0 3025p 1.8 3775p 1.8 3825p 0 6975p 0 7025p 1.8 9375p 1.8 9425p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 14175p 0 14225p 1.8 14975p 1.8 15025p 0)
Vb1 b1 0 PWL(0 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 13375p 0 13425p 1.8 14175p 1.8 14225p 0 14975p 0 15025p 1.8 15775p 1.8 15825p 0)
Vb2 b2 0 PWL(0 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 14175p 0 14225p 1.8 14975p 1.8 15025p 0)
Vb3 b3 0 PWL(0 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 13375p 0 13425p 1.8 14175p 1.8 14225p 0 14975p 0 15025p 1.8 15775p 1.8 15825p 0)
Vc0 c0 0 PWL(0 0 1375p 0 1425p 1.8 2175p 1.8 2225p 0 4575p 0 4625p 1.8 9375p 1.8 9425p 0 10175p 0 10225p 1.8 10975p 1.8 11025p 0 11775p 0 11825p 1.8 12575p 1.8 12625p 0 14175p 0 14225p 1.8 14975p 1.8 15025p 0 16575p 0 16625p 1.8 17375p 1.8 17425p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg k=0.5 ki=2
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 19400p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2520p
.meas tran v_qs1_0 find v(qs1) at=2520p
.meas tran v_qs2_0 find v(qs2) at=2520p
.meas tran v_qs3_0 find v(qs3) at=2520p
.meas tran v_qc4_0 find v(qc4) at=2520p
.meas tran v_qs0_1 find v(qs0) at=3320p
.meas tran v_qs1_1 find v(qs1) at=3320p
.meas tran v_qs2_1 find v(qs2) at=3320p
.meas tran v_qs3_1 find v(qs3) at=3320p
.meas tran v_qc4_1 find v(qc4) at=3320p
.meas tran v_qs0_2 find v(qs0) at=4120p
.meas tran v_qs1_2 find v(qs1) at=4120p
.meas tran v_qs2_2 find v(qs2) at=4120p
.meas tran v_qs3_2 find v(qs3) at=4120p
.meas tran v_qc4_2 find v(qc4) at=4120p
.meas tran v_qs0_3 find v(qs0) at=4920p
.meas tran v_qs1_3 find v(qs1) at=4920p
.meas tran v_qs2_3 find v(qs2) at=4920p
.meas tran v_qs3_3 find v(qs3) at=4920p
.meas tran v_qc4_3 find v(qc4) at=4920p
.meas tran v_qs0_4 find v(qs0) at=5720p
.meas tran v_qs1_4 find v(qs1) at=5720p
.meas tran v_qs2_4 find v(qs2) at=5720p
.meas tran v_qs3_4 find v(qs3) at=5720p
.meas tran v_qc4_4 find v(qc4) at=5720p
.meas tran v_qs0_5 find v(qs0) at=6520p
.meas tran v_qs1_5 find v(qs1) at=6520p
.meas tran v_qs2_5 find v(qs2) at=6520p
.meas tran v_qs3_5 find v(qs3) at=6520p
.meas tran v_qc4_5 find v(qc4) at=6520p
.meas tran v_qs0_6 find v(qs0) at=7320p
.meas tran v_qs1_6 find v(qs1) at=7320p
.meas tran v_qs2_6 find v(qs2) at=7320p
.meas tran v_qs3_6 find v(qs3) at=7320p
.meas tran v_qc4_6 find v(qc4) at=7320p
.meas tran v_qs0_7 find v(qs0) at=8120p
.meas tran v_qs1_7 find v(qs1) at=8120p
.meas tran v_qs2_7 find v(qs2) at=8120p
.meas tran v_qs3_7 find v(qs3) at=8120p
.meas tran v_qc4_7 find v(qc4) at=8120p
.meas tran v_qs0_8 find v(qs0) at=8920p
.meas tran v_qs1_8 find v(qs1) at=8920p
.meas tran v_qs2_8 find v(qs2) at=8920p
.meas tran v_qs3_8 find v(qs3) at=8920p
.meas tran v_qc4_8 find v(qc4) at=8920p
.meas tran v_qs0_9 find v(qs0) at=9720p
.meas tran v_qs1_9 find v(qs1) at=9720p
.meas tran v_qs2_9 find v(qs2) at=9720p
.meas tran v_qs3_9 find v(qs3) at=9720p
.meas tran v_qc4_9 find v(qc4) at=9720p
.meas tran v_qs0_10 find v(qs0) at=10520p
.meas tran v_qs1_10 find v(qs1) at=10520p
.meas tran v_qs2_10 find v(qs2) at=10520p
.meas tran v_qs3_10 find v(qs3) at=10520p
.meas tran v_qc4_10 find v(qc4) at=10520p
.meas tran v_qs0_11 find v(qs0) at=11320p
.meas tran v_qs1_11 find v(qs1) at=11320p
.meas tran v_qs2_11 find v(qs2) at=11320p
.meas tran v_qs3_11 find v(qs3) at=11320p
.meas tran v_qc4_11 find v(qc4) at=11320p
.meas tran v_qs0_12 find v(qs0) at=12120p
.meas tran v_qs1_12 find v(qs1) at=12120p
.meas tran v_qs2_12 find v(qs2) at=12120p
.meas tran v_qs3_12 find v(qs3) at=12120p
.meas tran v_qc4_12 find v(qc4) at=12120p
.meas tran v_qs0_13 find v(qs0) at=12920p
.meas tran v_qs1_13 find v(qs1) at=12920p
.meas tran v_qs2_13 find v(qs2) at=12920p
.meas tran v_qs3_13 find v(qs3) at=12920p
.meas tran v_qc4_13 find v(qc4) at=12920p
.meas tran v_qs0_14 find v(qs0) at=13720p
.meas tran v_qs1_14 find v(qs1) at=13720p
.meas tran v_qs2_14 find v(qs2) at=13720p
.meas tran v_qs3_14 find v(qs3) at=13720p
.meas tran v_qc4_14 find v(qc4) at=13720p
.meas tran v_qs0_15 find v(qs0) at=14520p
.meas tran v_qs1_15 find v(qs1) at=14520p
.meas tran v_qs2_15 find v(qs2) at=14520p
.meas tran v_qs3_15 find v(qs3) at=14520p
.meas tran v_qc4_15 find v(qc4) at=14520p
.meas tran v_qs0_16 find v(qs0) at=15320p
.meas tran v_qs1_16 find v(qs1) at=15320p
.meas tran v_qs2_16 find v(qs2) at=15320p
.meas tran v_qs3_16 find v(qs3) at=15320p
.meas tran v_qc4_16 find v(qc4) at=15320p
.meas tran v_qs0_17 find v(qs0) at=16120p
.meas tran v_qs1_17 find v(qs1) at=16120p
.meas tran v_qs2_17 find v(qs2) at=16120p
.meas tran v_qs3_17 find v(qs3) at=16120p
.meas tran v_qc4_17 find v(qc4) at=16120p
.meas tran v_qs0_18 find v(qs0) at=16920p
.meas tran v_qs1_18 find v(qs1) at=16920p
.meas tran v_qs2_18 find v(qs2) at=16920p
.meas tran v_qs3_18 find v(qs3) at=16920p
.meas tran v_qc4_18 find v(qc4) at=16920p
.meas tran v_qs0_19 find v(qs0) at=17720p
.meas tran v_qs1_19 find v(qs1) at=17720p
.meas tran v_qs2_19 find v(qs2) at=17720p
.meas tran v_qs3_19 find v(qs3) at=17720p
.meas tran v_qc4_19 find v(qc4) at=17720p
.meas tran v_qs0_20 find v(qs0) at=18520p
.meas tran v_qs1_20 find v(qs1) at=18520p
.meas tran v_qs2_20 find v(qs2) at=18520p
.meas tran v_qs3_20 find v(qs3) at=18520p
.meas tran v_qc4_20 find v(qc4) at=18520p
.meas tran v_qs0_21 find v(qs0) at=19320p
.meas tran v_qs1_21 find v(qs1) at=19320p
.meas tran v_qs2_21 find v(qs2) at=19320p
.meas tran v_qs3_21 find v(qs3) at=19320p
.meas tran v_qc4_21 find v(qc4) at=19320p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=1800p to=2700p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1800p to=2700p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1800p to=2700p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1800p to=2700p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1800p to=2700p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1800p to=2700p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1800p to=2700p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1800p to=2700p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1800p to=2700p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1800p to=2700p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1800p to=2700p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2600p to=3500p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2600p to=3500p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2600p to=3500p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2600p to=3500p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2600p to=3500p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2600p to=3500p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2600p to=3500p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2600p to=3500p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2600p to=3500p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2600p to=3500p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2600p to=3500p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=3400p to=4300p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3400p to=4300p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3400p to=4300p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3400p to=4300p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3400p to=4300p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3400p to=4300p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3400p to=4300p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3400p to=4300p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3400p to=4300p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3400p to=4300p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3400p to=4300p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=4200p to=5100p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4200p to=5100p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4200p to=5100p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4200p to=5100p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4200p to=5100p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4200p to=5100p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4200p to=5100p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4200p to=5100p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4200p to=5100p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4200p to=5100p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4200p to=5100p
.meas tran tq_ar0_5 when v(xdut.ar0)=0.9 cross=1 from=5000p to=5900p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=5000p to=5900p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=5000p to=5900p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=5000p to=5900p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=5000p to=5900p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=5000p to=5900p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=5000p to=5900p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=5000p to=5900p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=5000p to=5900p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=5000p to=5900p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=5000p to=5900p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=5000p to=5900p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=5800p to=6700p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=5800p to=6700p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=5800p to=6700p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=5800p to=6700p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=5800p to=6700p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=5800p to=6700p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=5800p to=6700p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=5800p to=6700p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=5800p to=6700p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=5800p to=6700p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=5800p to=6700p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=6600p to=7500p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=6600p to=7500p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=6600p to=7500p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=6600p to=7500p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=6600p to=7500p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=6600p to=7500p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=6600p to=7500p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=6600p to=7500p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=6600p to=7500p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=6600p to=7500p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=6600p to=7500p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=7400p to=8300p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=7400p to=8300p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=7400p to=8300p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=7400p to=8300p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=7400p to=8300p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=7400p to=8300p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=7400p to=8300p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=7400p to=8300p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=7400p to=8300p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=7400p to=8300p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=7400p to=8300p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=7400p to=8300p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=8200p to=9100p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=8200p to=9100p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=8200p to=9100p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=8200p to=9100p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=8200p to=9100p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=8200p to=9100p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=8200p to=9100p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=8200p to=9100p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=8200p to=9100p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=8200p to=9100p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=8200p to=9100p
.meas tran tq_ar0_10 when v(xdut.ar0)=0.9 cross=1 from=9000p to=9900p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=9000p to=9900p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=9000p to=9900p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=9000p to=9900p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=9000p to=9900p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=9000p to=9900p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=9000p to=9900p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=9000p to=9900p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=9000p to=9900p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=9000p to=9900p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=9000p to=9900p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_br0_11 when v(xdut.br0)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=9800p to=10700p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=9800p to=10700p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=9800p to=10700p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=9800p to=10700p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=9800p to=10700p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=9800p to=10700p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=9800p to=10700p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=9800p to=10700p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=9800p to=10700p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=9800p to=10700p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=9800p to=10700p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=10600p to=11500p
.meas tran tq_ar1_12 when v(xdut.ar1)=0.9 cross=1 from=10600p to=11500p
.meas tran tq_ar2_12 when v(xdut.ar2)=0.9 cross=1 from=10600p to=11500p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=10600p to=11500p
.meas tran tq_cr_12 when v(xdut.cr)=0.9 cross=1 from=10600p to=11500p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=10600p to=11500p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=10600p to=11500p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=10600p to=11500p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=10600p to=11500p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=10600p to=11500p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=10600p to=11500p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=10600p to=11500p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=10600p to=11500p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=10600p to=11500p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=10600p to=11500p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=11400p to=12300p
.meas tran tq_ar1_13 when v(xdut.ar1)=0.9 cross=1 from=11400p to=12300p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=11400p to=12300p
.meas tran tq_ar3_13 when v(xdut.ar3)=0.9 cross=1 from=11400p to=12300p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=11400p to=12300p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=11400p to=12300p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=11400p to=12300p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=11400p to=12300p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=11400p to=12300p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=11400p to=12300p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=11400p to=12300p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=11400p to=12300p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=11400p to=12300p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=11400p to=12300p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=11400p to=12300p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_ar2_14 when v(xdut.ar2)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_br0_14 when v(xdut.br0)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_br1_14 when v(xdut.br1)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_br3_14 when v(xdut.br3)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=12200p to=13100p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=12200p to=13100p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=12200p to=13100p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=12200p to=13100p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=12200p to=13100p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=12200p to=13100p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=12200p to=13100p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=12200p to=13100p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=12200p to=13100p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=12200p to=13100p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=12200p to=13100p
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_ar2_15 when v(xdut.ar2)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_br1_15 when v(xdut.br1)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_br3_15 when v(xdut.br3)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=13000p to=13900p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=13000p to=13900p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=13000p to=13900p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=13000p to=13900p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=13000p to=13900p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=13000p to=13900p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=13000p to=13900p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=13000p to=13900p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=13000p to=13900p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=13000p to=13900p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=13000p to=13900p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=13800p to=14700p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=13800p to=14700p
.meas tran tq_br1_16 when v(xdut.br1)=0.9 cross=1 from=13800p to=14700p
.meas tran tq_br3_16 when v(xdut.br3)=0.9 cross=1 from=13800p to=14700p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=13800p to=14700p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=13800p to=14700p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=13800p to=14700p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=13800p to=14700p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=13800p to=14700p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=13800p to=14700p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=13800p to=14700p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=13800p to=14700p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=13800p to=14700p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=13800p to=14700p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_ar1_17 when v(xdut.ar1)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_br3_17 when v(xdut.br3)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=14600p to=15500p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=14600p to=15500p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=14600p to=15500p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=14600p to=15500p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=14600p to=15500p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=14600p to=15500p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=14600p to=15500p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=14600p to=15500p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=14600p to=15500p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=14600p to=15500p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=14600p to=15500p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_br0_18 when v(xdut.br0)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=15400p to=16300p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=15400p to=16300p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=15400p to=16300p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=15400p to=16300p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=15400p to=16300p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=15400p to=16300p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=15400p to=16300p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=15400p to=16300p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=15400p to=16300p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=15400p to=16300p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=15400p to=16300p
.meas tran tq_ar1_19 when v(xdut.ar1)=0.9 cross=1 from=16200p to=17100p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=16200p to=17100p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=16200p to=17100p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=16200p to=17100p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=16200p to=17100p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=16200p to=17100p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=16200p to=17100p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=16200p to=17100p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=16200p to=17100p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=16200p to=17100p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=16200p to=17100p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=16200p to=17100p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=16200p to=17100p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=16200p to=17100p
.meas tran tq_cr_20 when v(xdut.cr)=0.9 cross=1 from=17000p to=17900p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=17000p to=17900p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=17000p to=17900p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=17000p to=17900p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=17000p to=17900p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=17000p to=17900p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=17000p to=17900p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=17000p to=17900p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=17000p to=17900p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=17000p to=17900p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=17000p to=17900p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=17800p to=18700p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=17800p to=18700p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=17800p to=18700p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=17800p to=18700p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=17800p to=18700p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=17800p to=18700p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=17800p to=18700p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=17800p to=18700p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=17800p to=18700p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=17800p to=18700p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=17800p to=18700p
.end
