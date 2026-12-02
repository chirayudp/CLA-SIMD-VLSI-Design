* post_func_pwrseq_T845.74.sp : POST-LAYOUT (extracted) Priority 1 check at handout fmax period 845.74 ps (HAND+RAND 20 vecs). Clock period 845.74 ps, 20 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F01 290 DD0 001 9E1 2E1 610 AE0 490 8A0 B80 360 440 B80 2D0 2A1 B20
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 372.87p 845.74p)
Va0 a0 0 PWL(0 1.8 3935.09p 1.8 3985.09p 0 4780.83p 0 4830.83p 1.8 5626.57p 1.8 5676.57p 0 6472.31p 0 6522.31p 1.8 7318.05p 1.8 7368.05p 0 11546.8p 0 11596.8p 1.8 13238.2p 1.8 13288.2p 0 14084p 0 14134p 1.8 14929.7p 1.8 14979.7p 0 16621.2p 0 16671.2p 1.8)
Va1 a1 0 PWL(0 1.8 4780.83p 1.8 4830.83p 0 7318.05p 0 7368.05p 1.8 9855.27p 1.8 9905.27p 0 11546.8p 0 11596.8p 1.8 13238.2p 1.8 13288.2p 0 14084p 0 14134p 1.8)
Va2 a2 0 PWL(0 1.8 3935.09p 1.8 3985.09p 0 4780.83p 0 4830.83p 1.8 5626.57p 1.8 5676.57p 0 8163.79p 0 8213.79p 1.8 9009.53p 1.8 9059.53p 0 9855.27p 0 9905.27p 1.8 10701p 1.8 10751p 0 13238.2p 0 13288.2p 1.8 14084p 1.8 14134p 0)
Va3 a3 0 PWL(0 1.8 3935.09p 1.8 3985.09p 0 4780.83p 0 4830.83p 1.8 5626.57p 1.8 5676.57p 0 6472.31p 0 6522.31p 1.8 7318.05p 1.8 7368.05p 0 9009.53p 0 9059.53p 1.8 9855.27p 1.8 9905.27p 0 10701p 0 10751p 1.8 12392.5p 1.8 12442.5p 0 14084p 0 14134p 1.8 14929.7p 1.8 14979.7p 0 16621.2p 0 16671.2p 1.8)
Vb0 b0 0 PWL(0 0 3935.09p 0 3985.09p 1.8 5626.57p 1.8 5676.57p 0 8163.79p 0 8213.79p 1.8 9009.53p 1.8 9059.53p 0 9855.27p 0 9905.27p 1.8 10701p 1.8 10751p 0 14929.7p 0 14979.7p 1.8 15775.4p 1.8 15825.4p 0)
Vb1 b1 0 PWL(0 0 6472.31p 0 6522.31p 1.8 8163.79p 1.8 8213.79p 0 9009.53p 0 9059.53p 1.8 9855.27p 1.8 9905.27p 0 10701p 0 10751p 1.8 11546.8p 1.8 11596.8p 0 12392.5p 0 12442.5p 1.8 13238.2p 1.8 13288.2p 0 15775.4p 0 15825.4p 1.8)
Vb2 b2 0 PWL(0 0 4780.83p 0 4830.83p 1.8 5626.57p 1.8 5676.57p 0 6472.31p 0 6522.31p 1.8 8163.79p 1.8 8213.79p 0 9009.53p 0 9059.53p 1.8 9855.27p 1.8 9905.27p 0 12392.5p 0 12442.5p 1.8 14084p 1.8 14134p 0 14929.7p 0 14979.7p 1.8 15775.4p 1.8 15825.4p 0)
Vb3 b3 0 PWL(0 0 3935.09p 0 3985.09p 1.8 5626.57p 1.8 5676.57p 0 6472.31p 0 6522.31p 1.8 8163.79p 1.8 8213.79p 0 9009.53p 0 9059.53p 1.8 12392.5p 1.8 12442.5p 0 14084p 0 14134p 1.8 16621.2p 1.8 16671.2p 0)
Vc0 c0 0 PWL(0 0 1397.87p 0 1447.87p 1.8 2243.61p 1.8 2293.61p 0 3089.35p 0 3139.35p 1.8 3935.09p 1.8 3985.09p 0 5626.57p 0 5676.57p 1.8 8163.79p 1.8 8213.79p 0 15775.4p 0 15825.4p 1.8 16621.2p 1.8 16671.2p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 18760.5p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2606.91p
.meas tran v_qs1_0 find v(qs1) at=2606.91p
.meas tran v_qs2_0 find v(qs2) at=2606.91p
.meas tran v_qs3_0 find v(qs3) at=2606.91p
.meas tran v_qc4_0 find v(qc4) at=2606.91p
.meas tran v_qs0_1 find v(qs0) at=3452.65p
.meas tran v_qs1_1 find v(qs1) at=3452.65p
.meas tran v_qs2_1 find v(qs2) at=3452.65p
.meas tran v_qs3_1 find v(qs3) at=3452.65p
.meas tran v_qc4_1 find v(qc4) at=3452.65p
.meas tran v_qs0_2 find v(qs0) at=4298.39p
.meas tran v_qs1_2 find v(qs1) at=4298.39p
.meas tran v_qs2_2 find v(qs2) at=4298.39p
.meas tran v_qs3_2 find v(qs3) at=4298.39p
.meas tran v_qc4_2 find v(qc4) at=4298.39p
.meas tran v_qs0_3 find v(qs0) at=5144.13p
.meas tran v_qs1_3 find v(qs1) at=5144.13p
.meas tran v_qs2_3 find v(qs2) at=5144.13p
.meas tran v_qs3_3 find v(qs3) at=5144.13p
.meas tran v_qc4_3 find v(qc4) at=5144.13p
.meas tran v_qs0_4 find v(qs0) at=5989.87p
.meas tran v_qs1_4 find v(qs1) at=5989.87p
.meas tran v_qs2_4 find v(qs2) at=5989.87p
.meas tran v_qs3_4 find v(qs3) at=5989.87p
.meas tran v_qc4_4 find v(qc4) at=5989.87p
.meas tran v_qs0_5 find v(qs0) at=6835.61p
.meas tran v_qs1_5 find v(qs1) at=6835.61p
.meas tran v_qs2_5 find v(qs2) at=6835.61p
.meas tran v_qs3_5 find v(qs3) at=6835.61p
.meas tran v_qc4_5 find v(qc4) at=6835.61p
.meas tran v_qs0_6 find v(qs0) at=7681.35p
.meas tran v_qs1_6 find v(qs1) at=7681.35p
.meas tran v_qs2_6 find v(qs2) at=7681.35p
.meas tran v_qs3_6 find v(qs3) at=7681.35p
.meas tran v_qc4_6 find v(qc4) at=7681.35p
.meas tran v_qs0_7 find v(qs0) at=8527.09p
.meas tran v_qs1_7 find v(qs1) at=8527.09p
.meas tran v_qs2_7 find v(qs2) at=8527.09p
.meas tran v_qs3_7 find v(qs3) at=8527.09p
.meas tran v_qc4_7 find v(qc4) at=8527.09p
.meas tran v_qs0_8 find v(qs0) at=9372.83p
.meas tran v_qs1_8 find v(qs1) at=9372.83p
.meas tran v_qs2_8 find v(qs2) at=9372.83p
.meas tran v_qs3_8 find v(qs3) at=9372.83p
.meas tran v_qc4_8 find v(qc4) at=9372.83p
.meas tran v_qs0_9 find v(qs0) at=10218.6p
.meas tran v_qs1_9 find v(qs1) at=10218.6p
.meas tran v_qs2_9 find v(qs2) at=10218.6p
.meas tran v_qs3_9 find v(qs3) at=10218.6p
.meas tran v_qc4_9 find v(qc4) at=10218.6p
.meas tran v_qs0_10 find v(qs0) at=11064.3p
.meas tran v_qs1_10 find v(qs1) at=11064.3p
.meas tran v_qs2_10 find v(qs2) at=11064.3p
.meas tran v_qs3_10 find v(qs3) at=11064.3p
.meas tran v_qc4_10 find v(qc4) at=11064.3p
.meas tran v_qs0_11 find v(qs0) at=11910p
.meas tran v_qs1_11 find v(qs1) at=11910p
.meas tran v_qs2_11 find v(qs2) at=11910p
.meas tran v_qs3_11 find v(qs3) at=11910p
.meas tran v_qc4_11 find v(qc4) at=11910p
.meas tran v_qs0_12 find v(qs0) at=12755.8p
.meas tran v_qs1_12 find v(qs1) at=12755.8p
.meas tran v_qs2_12 find v(qs2) at=12755.8p
.meas tran v_qs3_12 find v(qs3) at=12755.8p
.meas tran v_qc4_12 find v(qc4) at=12755.8p
.meas tran v_qs0_13 find v(qs0) at=13601.5p
.meas tran v_qs1_13 find v(qs1) at=13601.5p
.meas tran v_qs2_13 find v(qs2) at=13601.5p
.meas tran v_qs3_13 find v(qs3) at=13601.5p
.meas tran v_qc4_13 find v(qc4) at=13601.5p
.meas tran v_qs0_14 find v(qs0) at=14447.3p
.meas tran v_qs1_14 find v(qs1) at=14447.3p
.meas tran v_qs2_14 find v(qs2) at=14447.3p
.meas tran v_qs3_14 find v(qs3) at=14447.3p
.meas tran v_qc4_14 find v(qc4) at=14447.3p
.meas tran v_qs0_15 find v(qs0) at=15293p
.meas tran v_qs1_15 find v(qs1) at=15293p
.meas tran v_qs2_15 find v(qs2) at=15293p
.meas tran v_qs3_15 find v(qs3) at=15293p
.meas tran v_qc4_15 find v(qc4) at=15293p
.meas tran v_qs0_16 find v(qs0) at=16138.7p
.meas tran v_qs1_16 find v(qs1) at=16138.7p
.meas tran v_qs2_16 find v(qs2) at=16138.7p
.meas tran v_qs3_16 find v(qs3) at=16138.7p
.meas tran v_qc4_16 find v(qc4) at=16138.7p
.meas tran v_qs0_17 find v(qs0) at=16984.5p
.meas tran v_qs1_17 find v(qs1) at=16984.5p
.meas tran v_qs2_17 find v(qs2) at=16984.5p
.meas tran v_qs3_17 find v(qs3) at=16984.5p
.meas tran v_qc4_17 find v(qc4) at=16984.5p
.meas tran v_qs0_18 find v(qs0) at=17830.2p
.meas tran v_qs1_18 find v(qs1) at=17830.2p
.meas tran v_qs2_18 find v(qs2) at=17830.2p
.meas tran v_qs3_18 find v(qs3) at=17830.2p
.meas tran v_qc4_18 find v(qc4) at=17830.2p
.meas tran v_qs0_19 find v(qs0) at=18676p
.meas tran v_qs1_19 find v(qs1) at=18676p
.meas tran v_qs2_19 find v(qs2) at=18676p
.meas tran v_qs3_19 find v(qs3) at=18676p
.meas tran v_qc4_19 find v(qc4) at=18676p
.meas tran ivdd avg i(Vdd) from=1845.74p to=17914.8p
.end
