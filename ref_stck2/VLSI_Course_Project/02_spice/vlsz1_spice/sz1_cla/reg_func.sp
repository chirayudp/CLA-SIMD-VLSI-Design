* reg_func.sp : functional test, handout vector then 16 random vectors. Clock period 805 ps, 20 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F01 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 352.5p 805p)
Va0 a0 0 PWL(0 1.8 3792.5p 1.8 3842.5p 0 7012.5p 0 7062.5p 1.8 8622.5p 1.8 8672.5p 0 9427.5p 0 9477.5p 1.8 10232.5p 1.8 10282.5p 0 11842.5p 0 11892.5p 1.8 13452.5p 1.8 13502.5p 0 15062.5p 0 15112.5p 1.8)
Va1 a1 0 PWL(0 1.8 3792.5p 1.8 3842.5p 0 4597.5p 0 4647.5p 1.8 7817.5p 1.8 7867.5p 0 8622.5p 0 8672.5p 1.8 9427.5p 1.8 9477.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 11842.5p 0 11892.5p 1.8 12647.5p 1.8 12697.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0)
Va2 a2 0 PWL(0 1.8 3792.5p 1.8 3842.5p 0 4597.5p 0 4647.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 7012.5p 1.8 7062.5p 0 7817.5p 0 7867.5p 1.8 9427.5p 1.8 9477.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 11842.5p 0 11892.5p 1.8 12647.5p 1.8 12697.5p 0 13452.5p 0 13502.5p 1.8 15867.5p 1.8 15917.5p 0)
Va3 a3 0 PWL(0 1.8 4597.5p 1.8 4647.5p 0 5402.5p 0 5452.5p 1.8 7012.5p 1.8 7062.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0)
Vb0 b0 0 PWL(0 0 7817.5p 0 7867.5p 1.8 11037.5p 1.8 11087.5p 0 14257.5p 0 14307.5p 1.8)
Vb1 b1 0 PWL(0 0 3792.5p 0 3842.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 9427.5p 1.8 9477.5p 0 11842.5p 0 11892.5p 1.8)
Vb2 b2 0 PWL(0 0 3792.5p 0 3842.5p 1.8 4597.5p 1.8 4647.5p 0 6207.5p 0 6257.5p 1.8 9427.5p 1.8 9477.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0)
Vb3 b3 0 PWL(0 0 4597.5p 0 4647.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 8622.5p 1.8 8672.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 11842.5p 0 11892.5p 1.8)
Vc0 c0 0 PWL(0 0 1377.5p 0 1427.5p 1.8 2182.5p 1.8 2232.5p 0 2987.5p 0 3037.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 7817.5p 1.8 7867.5p 0 9427.5p 0 9477.5p 1.8 10232.5p 1.8 10282.5p 0 11037.5p 0 11087.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 17905p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2529.5p
.meas tran v_qs1_0 find v(qs1) at=2529.5p
.meas tran v_qs2_0 find v(qs2) at=2529.5p
.meas tran v_qs3_0 find v(qs3) at=2529.5p
.meas tran v_qc4_0 find v(qc4) at=2529.5p
.meas tran v_qs0_1 find v(qs0) at=3334.5p
.meas tran v_qs1_1 find v(qs1) at=3334.5p
.meas tran v_qs2_1 find v(qs2) at=3334.5p
.meas tran v_qs3_1 find v(qs3) at=3334.5p
.meas tran v_qc4_1 find v(qc4) at=3334.5p
.meas tran v_qs0_2 find v(qs0) at=4139.5p
.meas tran v_qs1_2 find v(qs1) at=4139.5p
.meas tran v_qs2_2 find v(qs2) at=4139.5p
.meas tran v_qs3_2 find v(qs3) at=4139.5p
.meas tran v_qc4_2 find v(qc4) at=4139.5p
.meas tran v_qs0_3 find v(qs0) at=4944.5p
.meas tran v_qs1_3 find v(qs1) at=4944.5p
.meas tran v_qs2_3 find v(qs2) at=4944.5p
.meas tran v_qs3_3 find v(qs3) at=4944.5p
.meas tran v_qc4_3 find v(qc4) at=4944.5p
.meas tran v_qs0_4 find v(qs0) at=5749.5p
.meas tran v_qs1_4 find v(qs1) at=5749.5p
.meas tran v_qs2_4 find v(qs2) at=5749.5p
.meas tran v_qs3_4 find v(qs3) at=5749.5p
.meas tran v_qc4_4 find v(qc4) at=5749.5p
.meas tran v_qs0_5 find v(qs0) at=6554.5p
.meas tran v_qs1_5 find v(qs1) at=6554.5p
.meas tran v_qs2_5 find v(qs2) at=6554.5p
.meas tran v_qs3_5 find v(qs3) at=6554.5p
.meas tran v_qc4_5 find v(qc4) at=6554.5p
.meas tran v_qs0_6 find v(qs0) at=7359.5p
.meas tran v_qs1_6 find v(qs1) at=7359.5p
.meas tran v_qs2_6 find v(qs2) at=7359.5p
.meas tran v_qs3_6 find v(qs3) at=7359.5p
.meas tran v_qc4_6 find v(qc4) at=7359.5p
.meas tran v_qs0_7 find v(qs0) at=8164.5p
.meas tran v_qs1_7 find v(qs1) at=8164.5p
.meas tran v_qs2_7 find v(qs2) at=8164.5p
.meas tran v_qs3_7 find v(qs3) at=8164.5p
.meas tran v_qc4_7 find v(qc4) at=8164.5p
.meas tran v_qs0_8 find v(qs0) at=8969.5p
.meas tran v_qs1_8 find v(qs1) at=8969.5p
.meas tran v_qs2_8 find v(qs2) at=8969.5p
.meas tran v_qs3_8 find v(qs3) at=8969.5p
.meas tran v_qc4_8 find v(qc4) at=8969.5p
.meas tran v_qs0_9 find v(qs0) at=9774.5p
.meas tran v_qs1_9 find v(qs1) at=9774.5p
.meas tran v_qs2_9 find v(qs2) at=9774.5p
.meas tran v_qs3_9 find v(qs3) at=9774.5p
.meas tran v_qc4_9 find v(qc4) at=9774.5p
.meas tran v_qs0_10 find v(qs0) at=10579.5p
.meas tran v_qs1_10 find v(qs1) at=10579.5p
.meas tran v_qs2_10 find v(qs2) at=10579.5p
.meas tran v_qs3_10 find v(qs3) at=10579.5p
.meas tran v_qc4_10 find v(qc4) at=10579.5p
.meas tran v_qs0_11 find v(qs0) at=11384.5p
.meas tran v_qs1_11 find v(qs1) at=11384.5p
.meas tran v_qs2_11 find v(qs2) at=11384.5p
.meas tran v_qs3_11 find v(qs3) at=11384.5p
.meas tran v_qc4_11 find v(qc4) at=11384.5p
.meas tran v_qs0_12 find v(qs0) at=12189.5p
.meas tran v_qs1_12 find v(qs1) at=12189.5p
.meas tran v_qs2_12 find v(qs2) at=12189.5p
.meas tran v_qs3_12 find v(qs3) at=12189.5p
.meas tran v_qc4_12 find v(qc4) at=12189.5p
.meas tran v_qs0_13 find v(qs0) at=12994.5p
.meas tran v_qs1_13 find v(qs1) at=12994.5p
.meas tran v_qs2_13 find v(qs2) at=12994.5p
.meas tran v_qs3_13 find v(qs3) at=12994.5p
.meas tran v_qc4_13 find v(qc4) at=12994.5p
.meas tran v_qs0_14 find v(qs0) at=13799.5p
.meas tran v_qs1_14 find v(qs1) at=13799.5p
.meas tran v_qs2_14 find v(qs2) at=13799.5p
.meas tran v_qs3_14 find v(qs3) at=13799.5p
.meas tran v_qc4_14 find v(qc4) at=13799.5p
.meas tran v_qs0_15 find v(qs0) at=14604.5p
.meas tran v_qs1_15 find v(qs1) at=14604.5p
.meas tran v_qs2_15 find v(qs2) at=14604.5p
.meas tran v_qs3_15 find v(qs3) at=14604.5p
.meas tran v_qc4_15 find v(qc4) at=14604.5p
.meas tran v_qs0_16 find v(qs0) at=15409.5p
.meas tran v_qs1_16 find v(qs1) at=15409.5p
.meas tran v_qs2_16 find v(qs2) at=15409.5p
.meas tran v_qs3_16 find v(qs3) at=15409.5p
.meas tran v_qc4_16 find v(qc4) at=15409.5p
.meas tran v_qs0_17 find v(qs0) at=16214.5p
.meas tran v_qs1_17 find v(qs1) at=16214.5p
.meas tran v_qs2_17 find v(qs2) at=16214.5p
.meas tran v_qs3_17 find v(qs3) at=16214.5p
.meas tran v_qc4_17 find v(qc4) at=16214.5p
.meas tran v_qs0_18 find v(qs0) at=17019.5p
.meas tran v_qs1_18 find v(qs1) at=17019.5p
.meas tran v_qs2_18 find v(qs2) at=17019.5p
.meas tran v_qs3_18 find v(qs3) at=17019.5p
.meas tran v_qc4_18 find v(qc4) at=17019.5p
.meas tran v_qs0_19 find v(qs0) at=17824.5p
.meas tran v_qs1_19 find v(qs1) at=17824.5p
.meas tran v_qs2_19 find v(qs2) at=17824.5p
.meas tran v_qs3_19 find v(qs3) at=17824.5p
.meas tran v_qc4_19 find v(qc4) at=17824.5p
.end
