* post_power_T1000.sp : POST-LAYOUT (extracted) I.11 power: handout vector then 16 random vectors. Clock period 1000 ps, 20 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F01 290 DD0 001 9E1 2E1 610 AE0 490 8A0 B80 360 440 B80 2D0 2A1 B20
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 450p 1000p)
Va0 a0 0 PWL(0 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 8475p 1.8 8525p 0 13475p 0 13525p 1.8 15475p 1.8 15525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 19475p 0 19525p 1.8)
Va1 a1 0 PWL(0 1.8 5475p 1.8 5525p 0 8475p 0 8525p 1.8 11475p 1.8 11525p 0 13475p 0 13525p 1.8 15475p 1.8 15525p 0 16475p 0 16525p 1.8)
Va2 a2 0 PWL(0 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 9475p 0 9525p 1.8 10475p 1.8 10525p 0 11475p 0 11525p 1.8 12475p 1.8 12525p 0 15475p 0 15525p 1.8 16475p 1.8 16525p 0)
Va3 a3 0 PWL(0 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 8475p 1.8 8525p 0 10475p 0 10525p 1.8 11475p 1.8 11525p 0 12475p 0 12525p 1.8 14475p 1.8 14525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 19475p 0 19525p 1.8)
Vb0 b0 0 PWL(0 0 4475p 0 4525p 1.8 6475p 1.8 6525p 0 9475p 0 9525p 1.8 10475p 1.8 10525p 0 11475p 0 11525p 1.8 12475p 1.8 12525p 0 17475p 0 17525p 1.8 18475p 1.8 18525p 0)
Vb1 b1 0 PWL(0 0 7475p 0 7525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 11475p 1.8 11525p 0 12475p 0 12525p 1.8 13475p 1.8 13525p 0 14475p 0 14525p 1.8 15475p 1.8 15525p 0 18475p 0 18525p 1.8)
Vb2 b2 0 PWL(0 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 11475p 1.8 11525p 0 14475p 0 14525p 1.8 16475p 1.8 16525p 0 17475p 0 17525p 1.8 18475p 1.8 18525p 0)
Vb3 b3 0 PWL(0 0 4475p 0 4525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 14475p 1.8 14525p 0 16475p 0 16525p 1.8 19475p 1.8 19525p 0)
Vc0 c0 0 PWL(0 0 1475p 0 1525p 1.8 2475p 1.8 2525p 0 3475p 0 3525p 1.8 4475p 1.8 4525p 0 6475p 0 6525p 1.8 9475p 1.8 9525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 22000p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2900p
.meas tran v_qs1_0 find v(qs1) at=2900p
.meas tran v_qs2_0 find v(qs2) at=2900p
.meas tran v_qs3_0 find v(qs3) at=2900p
.meas tran v_qc4_0 find v(qc4) at=2900p
.meas tran v_qs0_1 find v(qs0) at=3900p
.meas tran v_qs1_1 find v(qs1) at=3900p
.meas tran v_qs2_1 find v(qs2) at=3900p
.meas tran v_qs3_1 find v(qs3) at=3900p
.meas tran v_qc4_1 find v(qc4) at=3900p
.meas tran v_qs0_2 find v(qs0) at=4900p
.meas tran v_qs1_2 find v(qs1) at=4900p
.meas tran v_qs2_2 find v(qs2) at=4900p
.meas tran v_qs3_2 find v(qs3) at=4900p
.meas tran v_qc4_2 find v(qc4) at=4900p
.meas tran v_qs0_3 find v(qs0) at=5900p
.meas tran v_qs1_3 find v(qs1) at=5900p
.meas tran v_qs2_3 find v(qs2) at=5900p
.meas tran v_qs3_3 find v(qs3) at=5900p
.meas tran v_qc4_3 find v(qc4) at=5900p
.meas tran v_qs0_4 find v(qs0) at=6900p
.meas tran v_qs1_4 find v(qs1) at=6900p
.meas tran v_qs2_4 find v(qs2) at=6900p
.meas tran v_qs3_4 find v(qs3) at=6900p
.meas tran v_qc4_4 find v(qc4) at=6900p
.meas tran v_qs0_5 find v(qs0) at=7900p
.meas tran v_qs1_5 find v(qs1) at=7900p
.meas tran v_qs2_5 find v(qs2) at=7900p
.meas tran v_qs3_5 find v(qs3) at=7900p
.meas tran v_qc4_5 find v(qc4) at=7900p
.meas tran v_qs0_6 find v(qs0) at=8900p
.meas tran v_qs1_6 find v(qs1) at=8900p
.meas tran v_qs2_6 find v(qs2) at=8900p
.meas tran v_qs3_6 find v(qs3) at=8900p
.meas tran v_qc4_6 find v(qc4) at=8900p
.meas tran v_qs0_7 find v(qs0) at=9900p
.meas tran v_qs1_7 find v(qs1) at=9900p
.meas tran v_qs2_7 find v(qs2) at=9900p
.meas tran v_qs3_7 find v(qs3) at=9900p
.meas tran v_qc4_7 find v(qc4) at=9900p
.meas tran v_qs0_8 find v(qs0) at=10900p
.meas tran v_qs1_8 find v(qs1) at=10900p
.meas tran v_qs2_8 find v(qs2) at=10900p
.meas tran v_qs3_8 find v(qs3) at=10900p
.meas tran v_qc4_8 find v(qc4) at=10900p
.meas tran v_qs0_9 find v(qs0) at=11900p
.meas tran v_qs1_9 find v(qs1) at=11900p
.meas tran v_qs2_9 find v(qs2) at=11900p
.meas tran v_qs3_9 find v(qs3) at=11900p
.meas tran v_qc4_9 find v(qc4) at=11900p
.meas tran v_qs0_10 find v(qs0) at=12900p
.meas tran v_qs1_10 find v(qs1) at=12900p
.meas tran v_qs2_10 find v(qs2) at=12900p
.meas tran v_qs3_10 find v(qs3) at=12900p
.meas tran v_qc4_10 find v(qc4) at=12900p
.meas tran v_qs0_11 find v(qs0) at=13900p
.meas tran v_qs1_11 find v(qs1) at=13900p
.meas tran v_qs2_11 find v(qs2) at=13900p
.meas tran v_qs3_11 find v(qs3) at=13900p
.meas tran v_qc4_11 find v(qc4) at=13900p
.meas tran v_qs0_12 find v(qs0) at=14900p
.meas tran v_qs1_12 find v(qs1) at=14900p
.meas tran v_qs2_12 find v(qs2) at=14900p
.meas tran v_qs3_12 find v(qs3) at=14900p
.meas tran v_qc4_12 find v(qc4) at=14900p
.meas tran v_qs0_13 find v(qs0) at=15900p
.meas tran v_qs1_13 find v(qs1) at=15900p
.meas tran v_qs2_13 find v(qs2) at=15900p
.meas tran v_qs3_13 find v(qs3) at=15900p
.meas tran v_qc4_13 find v(qc4) at=15900p
.meas tran v_qs0_14 find v(qs0) at=16900p
.meas tran v_qs1_14 find v(qs1) at=16900p
.meas tran v_qs2_14 find v(qs2) at=16900p
.meas tran v_qs3_14 find v(qs3) at=16900p
.meas tran v_qc4_14 find v(qc4) at=16900p
.meas tran v_qs0_15 find v(qs0) at=17900p
.meas tran v_qs1_15 find v(qs1) at=17900p
.meas tran v_qs2_15 find v(qs2) at=17900p
.meas tran v_qs3_15 find v(qs3) at=17900p
.meas tran v_qc4_15 find v(qc4) at=17900p
.meas tran v_qs0_16 find v(qs0) at=18900p
.meas tran v_qs1_16 find v(qs1) at=18900p
.meas tran v_qs2_16 find v(qs2) at=18900p
.meas tran v_qs3_16 find v(qs3) at=18900p
.meas tran v_qc4_16 find v(qc4) at=18900p
.meas tran v_qs0_17 find v(qs0) at=19900p
.meas tran v_qs1_17 find v(qs1) at=19900p
.meas tran v_qs2_17 find v(qs2) at=19900p
.meas tran v_qs3_17 find v(qs3) at=19900p
.meas tran v_qc4_17 find v(qc4) at=19900p
.meas tran v_qs0_18 find v(qs0) at=20900p
.meas tran v_qs1_18 find v(qs1) at=20900p
.meas tran v_qs2_18 find v(qs2) at=20900p
.meas tran v_qs3_18 find v(qs3) at=20900p
.meas tran v_qc4_18 find v(qc4) at=20900p
.meas tran v_qs0_19 find v(qs0) at=21900p
.meas tran v_qs1_19 find v(qs1) at=21900p
.meas tran v_qs2_19 find v(qs2) at=21900p
.meas tran v_qs3_19 find v(qs3) at=21900p
.meas tran v_qc4_19 find v(qc4) at=21900p
.meas tran ivdd avg i(Vdd) from=2000p to=21000p
.end
