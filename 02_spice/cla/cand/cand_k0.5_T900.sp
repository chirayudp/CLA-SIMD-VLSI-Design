* cand_k0.5_T900.sp : sizing candidate k=0.5. Clock period 900 ps, 38 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 F20 F00 D01 F01 D01 B01 F01 B01 701 F01 701 000 F01 000 FF1 000 5A0 A51 5A0 0F0 0F1 0F0 1F0 0F0 F00 F01 F00
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/cla/cand/cla_k0.5.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 400p 900p)
Va0 a0 0 PWL(0 1.8 5025p 1.8 5075p 0 5925p 0 5975p 1.8 6825p 1.8 6875p 0 7725p 0 7775p 1.8 8625p 1.8 8675p 0 9525p 0 9575p 1.8 20325p 1.8 20375p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 26625p 0 26675p 1.8 27525p 1.8 27575p 0 30225p 0 30275p 1.8 31125p 1.8 31175p 0 32025p 0 32075p 1.8)
Va1 a1 0 PWL(0 1.8 12225p 1.8 12275p 0 13125p 0 13175p 1.8 14025p 1.8 14075p 0 14925p 0 14975p 1.8 20325p 1.8 20375p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 32025p 0 32075p 1.8)
Va2 a2 0 PWL(0 1.8 14925p 1.8 14975p 0 15825p 0 15875p 1.8 16725p 1.8 16775p 0 17625p 0 17675p 1.8 20325p 1.8 20375p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 26625p 0 26675p 1.8 27525p 1.8 27575p 0 32025p 0 32075p 1.8)
Va3 a3 0 PWL(0 1.8 17625p 1.8 17675p 0 18525p 0 18575p 1.8 19425p 1.8 19475p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 32025p 0 32075p 1.8)
Vb0 b0 0 PWL(0 0 3225p 0 3275p 1.8 4125p 1.8 4175p 0 7725p 0 7775p 1.8 10425p 1.8 10475p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 27525p 0 27575p 1.8 32025p 1.8 32075p 0)
Vb1 b1 0 PWL(0 0 10425p 0 10475p 1.8 11325p 1.8 11375p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 26625p 0 26675p 1.8 32025p 1.8 32075p 0)
Vb2 b2 0 PWL(0 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 27525p 0 27575p 1.8 32025p 1.8 32075p 0)
Vb3 b3 0 PWL(0 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 26625p 0 26675p 1.8 32025p 1.8 32075p 0)
Vc0 c0 0 PWL(0 0 1425p 0 1475p 1.8 2325p 1.8 2375p 0 5025p 0 5075p 1.8 10425p 1.8 10475p 0 12225p 0 12275p 1.8 20325p 1.8 20375p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 28425p 0 28475p 1.8 29325p 1.8 29375p 0 32925p 0 32975p 1.8 33825p 1.8 33875p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 36100p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2710p
.meas tran v_qs1_0 find v(qs1) at=2710p
.meas tran v_qs2_0 find v(qs2) at=2710p
.meas tran v_qs3_0 find v(qs3) at=2710p
.meas tran v_qc4_0 find v(qc4) at=2710p
.meas tran v_qs0_1 find v(qs0) at=3610p
.meas tran v_qs1_1 find v(qs1) at=3610p
.meas tran v_qs2_1 find v(qs2) at=3610p
.meas tran v_qs3_1 find v(qs3) at=3610p
.meas tran v_qc4_1 find v(qc4) at=3610p
.meas tran v_qs0_2 find v(qs0) at=4510p
.meas tran v_qs1_2 find v(qs1) at=4510p
.meas tran v_qs2_2 find v(qs2) at=4510p
.meas tran v_qs3_2 find v(qs3) at=4510p
.meas tran v_qc4_2 find v(qc4) at=4510p
.meas tran v_qs0_3 find v(qs0) at=5410p
.meas tran v_qs1_3 find v(qs1) at=5410p
.meas tran v_qs2_3 find v(qs2) at=5410p
.meas tran v_qs3_3 find v(qs3) at=5410p
.meas tran v_qc4_3 find v(qc4) at=5410p
.meas tran v_qs0_4 find v(qs0) at=6310p
.meas tran v_qs1_4 find v(qs1) at=6310p
.meas tran v_qs2_4 find v(qs2) at=6310p
.meas tran v_qs3_4 find v(qs3) at=6310p
.meas tran v_qc4_4 find v(qc4) at=6310p
.meas tran v_qs0_5 find v(qs0) at=7210p
.meas tran v_qs1_5 find v(qs1) at=7210p
.meas tran v_qs2_5 find v(qs2) at=7210p
.meas tran v_qs3_5 find v(qs3) at=7210p
.meas tran v_qc4_5 find v(qc4) at=7210p
.meas tran v_qs0_6 find v(qs0) at=8110p
.meas tran v_qs1_6 find v(qs1) at=8110p
.meas tran v_qs2_6 find v(qs2) at=8110p
.meas tran v_qs3_6 find v(qs3) at=8110p
.meas tran v_qc4_6 find v(qc4) at=8110p
.meas tran v_qs0_7 find v(qs0) at=9010p
.meas tran v_qs1_7 find v(qs1) at=9010p
.meas tran v_qs2_7 find v(qs2) at=9010p
.meas tran v_qs3_7 find v(qs3) at=9010p
.meas tran v_qc4_7 find v(qc4) at=9010p
.meas tran v_qs0_8 find v(qs0) at=9910p
.meas tran v_qs1_8 find v(qs1) at=9910p
.meas tran v_qs2_8 find v(qs2) at=9910p
.meas tran v_qs3_8 find v(qs3) at=9910p
.meas tran v_qc4_8 find v(qc4) at=9910p
.meas tran v_qs0_9 find v(qs0) at=10810p
.meas tran v_qs1_9 find v(qs1) at=10810p
.meas tran v_qs2_9 find v(qs2) at=10810p
.meas tran v_qs3_9 find v(qs3) at=10810p
.meas tran v_qc4_9 find v(qc4) at=10810p
.meas tran v_qs0_10 find v(qs0) at=11710p
.meas tran v_qs1_10 find v(qs1) at=11710p
.meas tran v_qs2_10 find v(qs2) at=11710p
.meas tran v_qs3_10 find v(qs3) at=11710p
.meas tran v_qc4_10 find v(qc4) at=11710p
.meas tran v_qs0_11 find v(qs0) at=12610p
.meas tran v_qs1_11 find v(qs1) at=12610p
.meas tran v_qs2_11 find v(qs2) at=12610p
.meas tran v_qs3_11 find v(qs3) at=12610p
.meas tran v_qc4_11 find v(qc4) at=12610p
.meas tran v_qs0_12 find v(qs0) at=13510p
.meas tran v_qs1_12 find v(qs1) at=13510p
.meas tran v_qs2_12 find v(qs2) at=13510p
.meas tran v_qs3_12 find v(qs3) at=13510p
.meas tran v_qc4_12 find v(qc4) at=13510p
.meas tran v_qs0_13 find v(qs0) at=14410p
.meas tran v_qs1_13 find v(qs1) at=14410p
.meas tran v_qs2_13 find v(qs2) at=14410p
.meas tran v_qs3_13 find v(qs3) at=14410p
.meas tran v_qc4_13 find v(qc4) at=14410p
.meas tran v_qs0_14 find v(qs0) at=15310p
.meas tran v_qs1_14 find v(qs1) at=15310p
.meas tran v_qs2_14 find v(qs2) at=15310p
.meas tran v_qs3_14 find v(qs3) at=15310p
.meas tran v_qc4_14 find v(qc4) at=15310p
.meas tran v_qs0_15 find v(qs0) at=16210p
.meas tran v_qs1_15 find v(qs1) at=16210p
.meas tran v_qs2_15 find v(qs2) at=16210p
.meas tran v_qs3_15 find v(qs3) at=16210p
.meas tran v_qc4_15 find v(qc4) at=16210p
.meas tran v_qs0_16 find v(qs0) at=17110p
.meas tran v_qs1_16 find v(qs1) at=17110p
.meas tran v_qs2_16 find v(qs2) at=17110p
.meas tran v_qs3_16 find v(qs3) at=17110p
.meas tran v_qc4_16 find v(qc4) at=17110p
.meas tran v_qs0_17 find v(qs0) at=18010p
.meas tran v_qs1_17 find v(qs1) at=18010p
.meas tran v_qs2_17 find v(qs2) at=18010p
.meas tran v_qs3_17 find v(qs3) at=18010p
.meas tran v_qc4_17 find v(qc4) at=18010p
.meas tran v_qs0_18 find v(qs0) at=18910p
.meas tran v_qs1_18 find v(qs1) at=18910p
.meas tran v_qs2_18 find v(qs2) at=18910p
.meas tran v_qs3_18 find v(qs3) at=18910p
.meas tran v_qc4_18 find v(qc4) at=18910p
.meas tran v_qs0_19 find v(qs0) at=19810p
.meas tran v_qs1_19 find v(qs1) at=19810p
.meas tran v_qs2_19 find v(qs2) at=19810p
.meas tran v_qs3_19 find v(qs3) at=19810p
.meas tran v_qc4_19 find v(qc4) at=19810p
.meas tran v_qs0_20 find v(qs0) at=20710p
.meas tran v_qs1_20 find v(qs1) at=20710p
.meas tran v_qs2_20 find v(qs2) at=20710p
.meas tran v_qs3_20 find v(qs3) at=20710p
.meas tran v_qc4_20 find v(qc4) at=20710p
.meas tran v_qs0_21 find v(qs0) at=21610p
.meas tran v_qs1_21 find v(qs1) at=21610p
.meas tran v_qs2_21 find v(qs2) at=21610p
.meas tran v_qs3_21 find v(qs3) at=21610p
.meas tran v_qc4_21 find v(qc4) at=21610p
.meas tran v_qs0_22 find v(qs0) at=22510p
.meas tran v_qs1_22 find v(qs1) at=22510p
.meas tran v_qs2_22 find v(qs2) at=22510p
.meas tran v_qs3_22 find v(qs3) at=22510p
.meas tran v_qc4_22 find v(qc4) at=22510p
.meas tran v_qs0_23 find v(qs0) at=23410p
.meas tran v_qs1_23 find v(qs1) at=23410p
.meas tran v_qs2_23 find v(qs2) at=23410p
.meas tran v_qs3_23 find v(qs3) at=23410p
.meas tran v_qc4_23 find v(qc4) at=23410p
.meas tran v_qs0_24 find v(qs0) at=24310p
.meas tran v_qs1_24 find v(qs1) at=24310p
.meas tran v_qs2_24 find v(qs2) at=24310p
.meas tran v_qs3_24 find v(qs3) at=24310p
.meas tran v_qc4_24 find v(qc4) at=24310p
.meas tran v_qs0_25 find v(qs0) at=25210p
.meas tran v_qs1_25 find v(qs1) at=25210p
.meas tran v_qs2_25 find v(qs2) at=25210p
.meas tran v_qs3_25 find v(qs3) at=25210p
.meas tran v_qc4_25 find v(qc4) at=25210p
.meas tran v_qs0_26 find v(qs0) at=26110p
.meas tran v_qs1_26 find v(qs1) at=26110p
.meas tran v_qs2_26 find v(qs2) at=26110p
.meas tran v_qs3_26 find v(qs3) at=26110p
.meas tran v_qc4_26 find v(qc4) at=26110p
.meas tran v_qs0_27 find v(qs0) at=27010p
.meas tran v_qs1_27 find v(qs1) at=27010p
.meas tran v_qs2_27 find v(qs2) at=27010p
.meas tran v_qs3_27 find v(qs3) at=27010p
.meas tran v_qc4_27 find v(qc4) at=27010p
.meas tran v_qs0_28 find v(qs0) at=27910p
.meas tran v_qs1_28 find v(qs1) at=27910p
.meas tran v_qs2_28 find v(qs2) at=27910p
.meas tran v_qs3_28 find v(qs3) at=27910p
.meas tran v_qc4_28 find v(qc4) at=27910p
.meas tran v_qs0_29 find v(qs0) at=28810p
.meas tran v_qs1_29 find v(qs1) at=28810p
.meas tran v_qs2_29 find v(qs2) at=28810p
.meas tran v_qs3_29 find v(qs3) at=28810p
.meas tran v_qc4_29 find v(qc4) at=28810p
.meas tran v_qs0_30 find v(qs0) at=29710p
.meas tran v_qs1_30 find v(qs1) at=29710p
.meas tran v_qs2_30 find v(qs2) at=29710p
.meas tran v_qs3_30 find v(qs3) at=29710p
.meas tran v_qc4_30 find v(qc4) at=29710p
.meas tran v_qs0_31 find v(qs0) at=30610p
.meas tran v_qs1_31 find v(qs1) at=30610p
.meas tran v_qs2_31 find v(qs2) at=30610p
.meas tran v_qs3_31 find v(qs3) at=30610p
.meas tran v_qc4_31 find v(qc4) at=30610p
.meas tran v_qs0_32 find v(qs0) at=31510p
.meas tran v_qs1_32 find v(qs1) at=31510p
.meas tran v_qs2_32 find v(qs2) at=31510p
.meas tran v_qs3_32 find v(qs3) at=31510p
.meas tran v_qc4_32 find v(qc4) at=31510p
.meas tran v_qs0_33 find v(qs0) at=32410p
.meas tran v_qs1_33 find v(qs1) at=32410p
.meas tran v_qs2_33 find v(qs2) at=32410p
.meas tran v_qs3_33 find v(qs3) at=32410p
.meas tran v_qc4_33 find v(qc4) at=32410p
.meas tran v_qs0_34 find v(qs0) at=33310p
.meas tran v_qs1_34 find v(qs1) at=33310p
.meas tran v_qs2_34 find v(qs2) at=33310p
.meas tran v_qs3_34 find v(qs3) at=33310p
.meas tran v_qc4_34 find v(qc4) at=33310p
.meas tran v_qs0_35 find v(qs0) at=34210p
.meas tran v_qs1_35 find v(qs1) at=34210p
.meas tran v_qs2_35 find v(qs2) at=34210p
.meas tran v_qs3_35 find v(qs3) at=34210p
.meas tran v_qc4_35 find v(qc4) at=34210p
.meas tran v_qs0_36 find v(qs0) at=35110p
.meas tran v_qs1_36 find v(qs1) at=35110p
.meas tran v_qs2_36 find v(qs2) at=35110p
.meas tran v_qs3_36 find v(qs3) at=35110p
.meas tran v_qc4_36 find v(qc4) at=35110p
.meas tran v_qs0_37 find v(qs0) at=36010p
.meas tran v_qs1_37 find v(qs1) at=36010p
.meas tran v_qs2_37 find v(qs2) at=36010p
.meas tran v_qs3_37 find v(qs3) at=36010p
.meas tran v_qc4_37 find v(qc4) at=36010p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=1900p to=2900p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1900p to=2900p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1900p to=2900p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1900p to=2900p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1900p to=2900p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1900p to=2900p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1900p to=2900p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1900p to=2900p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1900p to=2900p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1900p to=2900p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1900p to=2900p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2800p to=3800p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2800p to=3800p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2800p to=3800p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2800p to=3800p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2800p to=3800p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2800p to=3800p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2800p to=3800p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2800p to=3800p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2800p to=3800p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2800p to=3800p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2800p to=3800p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=3700p to=4700p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3700p to=4700p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3700p to=4700p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3700p to=4700p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3700p to=4700p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3700p to=4700p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3700p to=4700p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3700p to=4700p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3700p to=4700p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3700p to=4700p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3700p to=4700p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=4600p to=5600p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4600p to=5600p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4600p to=5600p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4600p to=5600p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4600p to=5600p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4600p to=5600p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4600p to=5600p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4600p to=5600p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4600p to=5600p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4600p to=5600p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4600p to=5600p
.meas tran tq_ar0_5 when v(xdut.ar0)=0.9 cross=1 from=5500p to=6500p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=5500p to=6500p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=5500p to=6500p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=5500p to=6500p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=5500p to=6500p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=5500p to=6500p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=5500p to=6500p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=5500p to=6500p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=5500p to=6500p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=5500p to=6500p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=5500p to=6500p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=5500p to=6500p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=6400p to=7400p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=6400p to=7400p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=6400p to=7400p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=6400p to=7400p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=6400p to=7400p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=6400p to=7400p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=6400p to=7400p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=6400p to=7400p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=6400p to=7400p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=6400p to=7400p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=6400p to=7400p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=7300p to=8300p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=7300p to=8300p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=7300p to=8300p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=7300p to=8300p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=7300p to=8300p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=7300p to=8300p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=7300p to=8300p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=7300p to=8300p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=7300p to=8300p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=7300p to=8300p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=8200p to=9200p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=8200p to=9200p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=8200p to=9200p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=8200p to=9200p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=8200p to=9200p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=8200p to=9200p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=8200p to=9200p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=8200p to=9200p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=8200p to=9200p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=8200p to=9200p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=9100p to=10100p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=9100p to=10100p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=9100p to=10100p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=9100p to=10100p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=9100p to=10100p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=9100p to=10100p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=9100p to=10100p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=9100p to=10100p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=9100p to=10100p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=9100p to=10100p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=9100p to=10100p
.meas tran tq_ar0_10 when v(xdut.ar0)=0.9 cross=1 from=10000p to=11000p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=10000p to=11000p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=10000p to=11000p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=10000p to=11000p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=10000p to=11000p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=10000p to=11000p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=10000p to=11000p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=10000p to=11000p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=10000p to=11000p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=10000p to=11000p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=10000p to=11000p
.meas tran tq_br0_11 when v(xdut.br0)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=10900p to=11900p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=10900p to=11900p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=10900p to=11900p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=10900p to=11900p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=10900p to=11900p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=10900p to=11900p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=10900p to=11900p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=10900p to=11900p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=10900p to=11900p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=10900p to=11900p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=11800p to=12800p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=11800p to=12800p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=11800p to=12800p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=11800p to=12800p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=11800p to=12800p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=11800p to=12800p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=11800p to=12800p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=11800p to=12800p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=11800p to=12800p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=11800p to=12800p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=11800p to=12800p
.meas tran tq_ar1_13 when v(xdut.ar1)=0.9 cross=1 from=12700p to=13700p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=12700p to=13700p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=12700p to=13700p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=12700p to=13700p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=12700p to=13700p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=12700p to=13700p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=12700p to=13700p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=12700p to=13700p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=12700p to=13700p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=12700p to=13700p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=12700p to=13700p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=12700p to=13700p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=13600p to=14600p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=13600p to=14600p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=13600p to=14600p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=13600p to=14600p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=13600p to=14600p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=13600p to=14600p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=13600p to=14600p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=13600p to=14600p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=13600p to=14600p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=13600p to=14600p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=13600p to=14600p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=14500p to=15500p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=14500p to=15500p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=14500p to=15500p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=14500p to=15500p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=14500p to=15500p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=14500p to=15500p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=14500p to=15500p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=14500p to=15500p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=14500p to=15500p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=14500p to=15500p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_ar1_16 when v(xdut.ar1)=0.9 cross=1 from=15400p to=16400p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=15400p to=16400p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=15400p to=16400p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=15400p to=16400p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=15400p to=16400p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=15400p to=16400p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=15400p to=16400p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=15400p to=16400p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=15400p to=16400p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=15400p to=16400p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=15400p to=16400p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=15400p to=16400p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=16300p to=17300p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=16300p to=17300p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=16300p to=17300p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=16300p to=17300p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=16300p to=17300p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=16300p to=17300p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=16300p to=17300p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=16300p to=17300p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=16300p to=17300p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=16300p to=17300p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=17200p to=18200p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=17200p to=18200p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=17200p to=18200p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=17200p to=18200p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=17200p to=18200p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=17200p to=18200p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=17200p to=18200p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=17200p to=18200p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=17200p to=18200p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=17200p to=18200p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=18100p to=19100p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=18100p to=19100p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=18100p to=19100p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=18100p to=19100p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=18100p to=19100p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=18100p to=19100p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=18100p to=19100p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=18100p to=19100p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=18100p to=19100p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=18100p to=19100p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_ar3_20 when v(xdut.ar3)=0.9 cross=1 from=19000p to=20000p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=19000p to=20000p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=19000p to=20000p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=19000p to=20000p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=19000p to=20000p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=19000p to=20000p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=19000p to=20000p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=19000p to=20000p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=19000p to=20000p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=19000p to=20000p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=19900p to=20900p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=19900p to=20900p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=19900p to=20900p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=19900p to=20900p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=19900p to=20900p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=19900p to=20900p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=19900p to=20900p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=19900p to=20900p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=19900p to=20900p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=19900p to=20900p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=19900p to=20900p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=20800p to=21800p
.meas tran tq_ar1_22 when v(xdut.ar1)=0.9 cross=1 from=20800p to=21800p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=20800p to=21800p
.meas tran tq_cr_22 when v(xdut.cr)=0.9 cross=1 from=20800p to=21800p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=20800p to=21800p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=20800p to=21800p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=20800p to=21800p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=20800p to=21800p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=20800p to=21800p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=20800p to=21800p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=20800p to=21800p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=20800p to=21800p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=20800p to=21800p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=20800p to=21800p
.meas tran tq_ar0_23 when v(xdut.ar0)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_cr_23 when v(xdut.cr)=0.9 cross=1 from=21700p to=22700p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=21700p to=22700p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=21700p to=22700p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=21700p to=22700p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=21700p to=22700p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=21700p to=22700p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=21700p to=22700p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=21700p to=22700p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=21700p to=22700p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=21700p to=22700p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar2_24 when v(xdut.ar2)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=22600p to=23600p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=22600p to=23600p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=22600p to=23600p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=22600p to=23600p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=22600p to=23600p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=22600p to=23600p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=22600p to=23600p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=22600p to=23600p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=22600p to=23600p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=22600p to=23600p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar0_25 when v(xdut.ar0)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_ar1_25 when v(xdut.ar1)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_ar2_25 when v(xdut.ar2)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br0_25 when v(xdut.br0)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br2_25 when v(xdut.br2)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=23500p to=24500p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=23500p to=24500p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=23500p to=24500p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=23500p to=24500p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=23500p to=24500p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=23500p to=24500p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=23500p to=24500p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=23500p to=24500p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=23500p to=24500p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=23500p to=24500p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_ar1_26 when v(xdut.ar1)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_ar2_26 when v(xdut.ar2)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_ar3_26 when v(xdut.ar3)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_br0_26 when v(xdut.br0)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_br1_26 when v(xdut.br1)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_br2_26 when v(xdut.br2)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_br3_26 when v(xdut.br3)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_cr_26 when v(xdut.cr)=0.9 cross=1 from=24400p to=25400p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=24400p to=25400p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=24400p to=25400p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=24400p to=25400p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=24400p to=25400p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=24400p to=25400p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=24400p to=25400p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=24400p to=25400p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=24400p to=25400p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=24400p to=25400p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=24400p to=25400p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_ar2_27 when v(xdut.ar2)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_br1_27 when v(xdut.br1)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_br3_27 when v(xdut.br3)=0.9 cross=1 from=25300p to=26300p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=25300p to=26300p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=25300p to=26300p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=25300p to=26300p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=25300p to=26300p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=25300p to=26300p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=25300p to=26300p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=25300p to=26300p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=25300p to=26300p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=25300p to=26300p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_ar0_28 when v(xdut.ar0)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_ar1_28 when v(xdut.ar1)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_ar2_28 when v(xdut.ar2)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_ar3_28 when v(xdut.ar3)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_br1_28 when v(xdut.br1)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_br3_28 when v(xdut.br3)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_cr_28 when v(xdut.cr)=0.9 cross=1 from=26200p to=27200p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=26200p to=27200p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=26200p to=27200p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=26200p to=27200p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=26200p to=27200p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=26200p to=27200p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=26200p to=27200p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=26200p to=27200p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=26200p to=27200p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=26200p to=27200p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=26200p to=27200p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_ar3_29 when v(xdut.ar3)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br2_29 when v(xdut.br2)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br3_29 when v(xdut.br3)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_cr_29 when v(xdut.cr)=0.9 cross=1 from=27100p to=28100p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=27100p to=28100p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=27100p to=28100p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=27100p to=28100p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=27100p to=28100p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=27100p to=28100p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=27100p to=28100p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=27100p to=28100p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=27100p to=28100p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=27100p to=28100p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_ar2_30 when v(xdut.ar2)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_br0_30 when v(xdut.br0)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_br2_30 when v(xdut.br2)=0.9 cross=1 from=28000p to=29000p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=28000p to=29000p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=28000p to=29000p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=28000p to=29000p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=28000p to=29000p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=28000p to=29000p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=28000p to=29000p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=28000p to=29000p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=28000p to=29000p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=28000p to=29000p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=28900p to=29900p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=28900p to=29900p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=28900p to=29900p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=28900p to=29900p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=28900p to=29900p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=28900p to=29900p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=28900p to=29900p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=28900p to=29900p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=28900p to=29900p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=28900p to=29900p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=28900p to=29900p
.meas tran tq_cr_32 when v(xdut.cr)=0.9 cross=1 from=29800p to=30800p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=29800p to=30800p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=29800p to=30800p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=29800p to=30800p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=29800p to=30800p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=29800p to=30800p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=29800p to=30800p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=29800p to=30800p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=29800p to=30800p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=29800p to=30800p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=29800p to=30800p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=30700p to=31700p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=30700p to=31700p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=30700p to=31700p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=30700p to=31700p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=30700p to=31700p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=30700p to=31700p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=30700p to=31700p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=30700p to=31700p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=30700p to=31700p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=30700p to=31700p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=30700p to=31700p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=31600p to=32600p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=31600p to=32600p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=31600p to=32600p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=31600p to=32600p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=31600p to=32600p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=31600p to=32600p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=31600p to=32600p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=31600p to=32600p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=31600p to=32600p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=31600p to=32600p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_ar1_35 when v(xdut.ar1)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_ar2_35 when v(xdut.ar2)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br2_35 when v(xdut.br2)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br3_35 when v(xdut.br3)=0.9 cross=1 from=32500p to=33500p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=32500p to=33500p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=32500p to=33500p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=32500p to=33500p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=32500p to=33500p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=32500p to=33500p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=32500p to=33500p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=32500p to=33500p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=32500p to=33500p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=32500p to=33500p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_cr_36 when v(xdut.cr)=0.9 cross=1 from=33400p to=34400p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=33400p to=34400p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=33400p to=34400p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=33400p to=34400p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=33400p to=34400p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=33400p to=34400p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=33400p to=34400p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=33400p to=34400p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=33400p to=34400p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=33400p to=34400p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=33400p to=34400p
.meas tran tq_cr_37 when v(xdut.cr)=0.9 cross=1 from=34300p to=35300p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=34300p to=35300p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=34300p to=35300p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=34300p to=35300p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=34300p to=35300p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=34300p to=35300p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=34300p to=35300p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=34300p to=35300p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=34300p to=35300p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=34300p to=35300p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=34300p to=35300p
.end
