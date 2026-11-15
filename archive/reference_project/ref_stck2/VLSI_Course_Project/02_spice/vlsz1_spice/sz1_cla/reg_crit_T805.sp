* reg_crit_T805.sp : 12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors. Clock period 805 ps, 78 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): 7A0 B31 6A0 3B1 7C0 B31 6D0 B31 7C1 B21 5E1 3A1 E31 3A1 2E0 B31 E71 3B0 6F1 B21 A70 B31 F11 D20 F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 F20 F00 D01 F01 D01 B01 F01 B01 701 F01 701 000 F01 000 FF1 000 5A0 A51 5A0 0F0 0F1 0F0 1F0 0F0 F00 F01 F00 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 352.5p 805p)
Va0 a0 0 PWL(0 1.8 2182.5p 1.8 2232.5p 0 2987.5p 0 3037.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 10232.5p 1.8 10282.5p 0 11037.5p 0 11087.5p 1.8 11842.5p 1.8 11892.5p 0 12647.5p 0 12697.5p 1.8 13452.5p 1.8 13502.5p 0 14257.5p 0 14307.5p 1.8 15062.5p 1.8 15112.5p 0 15867.5p 0 15917.5p 1.8 16672.5p 1.8 16722.5p 0 17477.5p 0 17527.5p 1.8 23917.5p 1.8 23967.5p 0 24722.5p 0 24772.5p 1.8 25527.5p 1.8 25577.5p 0 26332.5p 0 26382.5p 1.8 27137.5p 1.8 27187.5p 0 27942.5p 0 27992.5p 1.8 37602.5p 1.8 37652.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 41627.5p 0 41677.5p 1.8 42432.5p 1.8 42482.5p 0 43237.5p 0 43287.5p 1.8 44042.5p 1.8 44092.5p 0 46457.5p 0 46507.5p 1.8 47262.5p 1.8 47312.5p 0 48067.5p 0 48117.5p 1.8 50482.5p 1.8 50532.5p 0 53702.5p 0 53752.5p 1.8 55312.5p 1.8 55362.5p 0 56117.5p 0 56167.5p 1.8 56922.5p 1.8 56972.5p 0 58532.5p 0 58582.5p 1.8 60142.5p 1.8 60192.5p 0 61752.5p 0 61802.5p 1.8)
Va1 a1 0 PWL(0 1.8 8622.5p 1.8 8672.5p 0 9427.5p 0 9477.5p 1.8 19087.5p 1.8 19137.5p 0 19892.5p 0 19942.5p 1.8 30357.5p 1.8 30407.5p 0 31162.5p 0 31212.5p 1.8 31967.5p 1.8 32017.5p 0 32772.5p 0 32822.5p 1.8 37602.5p 1.8 37652.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 48067.5p 0 48117.5p 1.8 50482.5p 1.8 50532.5p 0 51287.5p 0 51337.5p 1.8 54507.5p 1.8 54557.5p 0 55312.5p 0 55362.5p 1.8 56117.5p 1.8 56167.5p 0 56922.5p 0 56972.5p 1.8 57727.5p 1.8 57777.5p 0 58532.5p 0 58582.5p 1.8 59337.5p 1.8 59387.5p 0 60142.5p 0 60192.5p 1.8 60947.5p 1.8 60997.5p 0)
Va2 a2 0 PWL(0 1.8 1377.5p 1.8 1427.5p 0 2182.5p 0 2232.5p 1.8 2987.5p 1.8 3037.5p 0 3792.5p 0 3842.5p 1.8 4597.5p 1.8 4647.5p 0 5402.5p 0 5452.5p 1.8 6207.5p 1.8 6257.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 8622.5p 0 8672.5p 1.8 9427.5p 1.8 9477.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0 18282.5p 0 18332.5p 1.8 32772.5p 1.8 32822.5p 0 33577.5p 0 33627.5p 1.8 34382.5p 1.8 34432.5p 0 35187.5p 0 35237.5p 1.8 37602.5p 1.8 37652.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 41627.5p 0 41677.5p 1.8 42432.5p 1.8 42482.5p 0 43237.5p 0 43287.5p 1.8 44042.5p 1.8 44092.5p 0 48067.5p 0 48117.5p 1.8 50482.5p 1.8 50532.5p 0 51287.5p 0 51337.5p 1.8 52092.5p 1.8 52142.5p 0 52897.5p 0 52947.5p 1.8 53702.5p 1.8 53752.5p 0 54507.5p 0 54557.5p 1.8 56117.5p 1.8 56167.5p 0 56922.5p 0 56972.5p 1.8 57727.5p 1.8 57777.5p 0 58532.5p 0 58582.5p 1.8 59337.5p 1.8 59387.5p 0 60142.5p 0 60192.5p 1.8 62557.5p 1.8 62607.5p 0)
Va3 a3 0 PWL(0 0 1377.5p 0 1427.5p 1.8 2182.5p 1.8 2232.5p 0 4597.5p 0 4647.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 7012.5p 1.8 7062.5p 0 7817.5p 0 7867.5p 1.8 8622.5p 1.8 8672.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 12647.5p 0 12697.5p 1.8 14257.5p 1.8 14307.5p 0 15867.5p 0 15917.5p 1.8 35187.5p 1.8 35237.5p 0 35992.5p 0 36042.5p 1.8 36797.5p 1.8 36847.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 48067.5p 0 48117.5p 1.8 51287.5p 1.8 51337.5p 0 52092.5p 0 52142.5p 1.8 53702.5p 1.8 53752.5p 0 56922.5p 0 56972.5p 1.8 57727.5p 1.8 57777.5p 0 61752.5p 0 61802.5p 1.8 62557.5p 1.8 62607.5p 0)
Vb0 b0 0 PWL(0 0 1377.5p 0 1427.5p 1.8 2182.5p 1.8 2232.5p 0 2987.5p 0 3037.5p 1.8 3792.5p 1.8 3842.5p 0 4597.5p 0 4647.5p 1.8 7012.5p 1.8 7062.5p 0 10232.5p 0 10282.5p 1.8 11037.5p 1.8 11087.5p 0 12647.5p 0 12697.5p 1.8 15867.5p 1.8 15917.5p 0 16672.5p 0 16722.5p 1.8 19087.5p 1.8 19137.5p 0 22307.5p 0 22357.5p 1.8 23112.5p 1.8 23162.5p 0 26332.5p 0 26382.5p 1.8 28747.5p 1.8 28797.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 44042.5p 0 44092.5p 1.8 48067.5p 1.8 48117.5p 0 54507.5p 0 54557.5p 1.8 57727.5p 1.8 57777.5p 0 60947.5p 0 60997.5p 1.8)
Vb1 b1 0 PWL(0 1.8 3792.5p 1.8 3842.5p 0 4597.5p 0 4647.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 7012.5p 1.8 7062.5p 0 7817.5p 0 7867.5p 1.8 18282.5p 1.8 18332.5p 0 19087.5p 0 19137.5p 1.8 19892.5p 1.8 19942.5p 0 28747.5p 0 28797.5p 1.8 29552.5p 1.8 29602.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 41627.5p 0 41677.5p 1.8 42432.5p 1.8 42482.5p 0 43237.5p 0 43287.5p 1.8 48067.5p 1.8 48117.5p 0 50482.5p 0 50532.5p 1.8 52092.5p 1.8 52142.5p 0 52897.5p 0 52947.5p 1.8 56117.5p 1.8 56167.5p 0 58532.5p 0 58582.5p 1.8)
Vb2 b2 0 PWL(0 0 3792.5p 0 3842.5p 1.8 4597.5p 1.8 4647.5p 0 5402.5p 0 5452.5p 1.8 6207.5p 1.8 6257.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 8622.5p 0 8672.5p 1.8 9427.5p 1.8 9477.5p 0 11842.5p 0 11892.5p 1.8 12647.5p 1.8 12697.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0 16672.5p 0 16722.5p 1.8 17477.5p 1.8 17527.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 44042.5p 0 44092.5p 1.8 48067.5p 1.8 48117.5p 0 50482.5p 0 50532.5p 1.8 51287.5p 1.8 51337.5p 0 52897.5p 0 52947.5p 1.8 56117.5p 1.8 56167.5p 0 61752.5p 0 61802.5p 1.8 62557.5p 1.8 62607.5p 0)
Vb3 b3 0 PWL(0 1.8 1377.5p 1.8 1427.5p 0 2182.5p 0 2232.5p 1.8 4597.5p 1.8 4647.5p 0 5402.5p 0 5452.5p 1.8 6207.5p 1.8 6257.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 8622.5p 0 8672.5p 1.8 10232.5p 1.8 10282.5p 0 11037.5p 0 11087.5p 1.8 12647.5p 1.8 12697.5p 0 14257.5p 0 14307.5p 1.8 15867.5p 1.8 15917.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 41627.5p 0 41677.5p 1.8 42432.5p 1.8 42482.5p 0 43237.5p 0 43287.5p 1.8 48067.5p 1.8 48117.5p 0 51287.5p 0 51337.5p 1.8 52092.5p 1.8 52142.5p 0 52897.5p 0 52947.5p 1.8 55312.5p 1.8 55362.5p 0 56922.5p 0 56972.5p 1.8 57727.5p 1.8 57777.5p 0 58532.5p 0 58582.5p 1.8)
Vc0 c0 0 PWL(0 0 1377.5p 0 1427.5p 1.8 2182.5p 1.8 2232.5p 0 2987.5p 0 3037.5p 1.8 3792.5p 1.8 3842.5p 0 4597.5p 0 4647.5p 1.8 5402.5p 1.8 5452.5p 0 6207.5p 0 6257.5p 1.8 11842.5p 1.8 11892.5p 0 12647.5p 0 12697.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 16672.5p 1.8 16722.5p 0 17477.5p 0 17527.5p 1.8 19087.5p 1.8 19137.5p 0 20697.5p 0 20747.5p 1.8 21502.5p 1.8 21552.5p 0 23917.5p 0 23967.5p 1.8 28747.5p 1.8 28797.5p 0 30357.5p 0 30407.5p 1.8 37602.5p 1.8 37652.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 40822.5p 1.8 40872.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 44847.5p 0 44897.5p 1.8 45652.5p 1.8 45702.5p 0 48872.5p 0 48922.5p 1.8 49677.5p 1.8 49727.5p 0 50482.5p 0 50532.5p 1.8 52092.5p 1.8 52142.5p 0 52897.5p 0 52947.5p 1.8 54507.5p 1.8 54557.5p 0 56117.5p 0 56167.5p 1.8 56922.5p 1.8 56972.5p 0 57727.5p 0 57777.5p 1.8 60947.5p 1.8 60997.5p 0 61752.5p 0 61802.5p 1.8 62557.5p 1.8 62607.5p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 64595p 0 2p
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
.meas tran v_qs0_20 find v(qs0) at=18629.5p
.meas tran v_qs1_20 find v(qs1) at=18629.5p
.meas tran v_qs2_20 find v(qs2) at=18629.5p
.meas tran v_qs3_20 find v(qs3) at=18629.5p
.meas tran v_qc4_20 find v(qc4) at=18629.5p
.meas tran v_qs0_21 find v(qs0) at=19434.5p
.meas tran v_qs1_21 find v(qs1) at=19434.5p
.meas tran v_qs2_21 find v(qs2) at=19434.5p
.meas tran v_qs3_21 find v(qs3) at=19434.5p
.meas tran v_qc4_21 find v(qc4) at=19434.5p
.meas tran v_qs0_22 find v(qs0) at=20239.5p
.meas tran v_qs1_22 find v(qs1) at=20239.5p
.meas tran v_qs2_22 find v(qs2) at=20239.5p
.meas tran v_qs3_22 find v(qs3) at=20239.5p
.meas tran v_qc4_22 find v(qc4) at=20239.5p
.meas tran v_qs0_23 find v(qs0) at=21044.5p
.meas tran v_qs1_23 find v(qs1) at=21044.5p
.meas tran v_qs2_23 find v(qs2) at=21044.5p
.meas tran v_qs3_23 find v(qs3) at=21044.5p
.meas tran v_qc4_23 find v(qc4) at=21044.5p
.meas tran v_qs0_24 find v(qs0) at=21849.5p
.meas tran v_qs1_24 find v(qs1) at=21849.5p
.meas tran v_qs2_24 find v(qs2) at=21849.5p
.meas tran v_qs3_24 find v(qs3) at=21849.5p
.meas tran v_qc4_24 find v(qc4) at=21849.5p
.meas tran v_qs0_25 find v(qs0) at=22654.5p
.meas tran v_qs1_25 find v(qs1) at=22654.5p
.meas tran v_qs2_25 find v(qs2) at=22654.5p
.meas tran v_qs3_25 find v(qs3) at=22654.5p
.meas tran v_qc4_25 find v(qc4) at=22654.5p
.meas tran v_qs0_26 find v(qs0) at=23459.5p
.meas tran v_qs1_26 find v(qs1) at=23459.5p
.meas tran v_qs2_26 find v(qs2) at=23459.5p
.meas tran v_qs3_26 find v(qs3) at=23459.5p
.meas tran v_qc4_26 find v(qc4) at=23459.5p
.meas tran v_qs0_27 find v(qs0) at=24264.5p
.meas tran v_qs1_27 find v(qs1) at=24264.5p
.meas tran v_qs2_27 find v(qs2) at=24264.5p
.meas tran v_qs3_27 find v(qs3) at=24264.5p
.meas tran v_qc4_27 find v(qc4) at=24264.5p
.meas tran v_qs0_28 find v(qs0) at=25069.5p
.meas tran v_qs1_28 find v(qs1) at=25069.5p
.meas tran v_qs2_28 find v(qs2) at=25069.5p
.meas tran v_qs3_28 find v(qs3) at=25069.5p
.meas tran v_qc4_28 find v(qc4) at=25069.5p
.meas tran v_qs0_29 find v(qs0) at=25874.5p
.meas tran v_qs1_29 find v(qs1) at=25874.5p
.meas tran v_qs2_29 find v(qs2) at=25874.5p
.meas tran v_qs3_29 find v(qs3) at=25874.5p
.meas tran v_qc4_29 find v(qc4) at=25874.5p
.meas tran v_qs0_30 find v(qs0) at=26679.5p
.meas tran v_qs1_30 find v(qs1) at=26679.5p
.meas tran v_qs2_30 find v(qs2) at=26679.5p
.meas tran v_qs3_30 find v(qs3) at=26679.5p
.meas tran v_qc4_30 find v(qc4) at=26679.5p
.meas tran v_qs0_31 find v(qs0) at=27484.5p
.meas tran v_qs1_31 find v(qs1) at=27484.5p
.meas tran v_qs2_31 find v(qs2) at=27484.5p
.meas tran v_qs3_31 find v(qs3) at=27484.5p
.meas tran v_qc4_31 find v(qc4) at=27484.5p
.meas tran v_qs0_32 find v(qs0) at=28289.5p
.meas tran v_qs1_32 find v(qs1) at=28289.5p
.meas tran v_qs2_32 find v(qs2) at=28289.5p
.meas tran v_qs3_32 find v(qs3) at=28289.5p
.meas tran v_qc4_32 find v(qc4) at=28289.5p
.meas tran v_qs0_33 find v(qs0) at=29094.5p
.meas tran v_qs1_33 find v(qs1) at=29094.5p
.meas tran v_qs2_33 find v(qs2) at=29094.5p
.meas tran v_qs3_33 find v(qs3) at=29094.5p
.meas tran v_qc4_33 find v(qc4) at=29094.5p
.meas tran v_qs0_34 find v(qs0) at=29899.5p
.meas tran v_qs1_34 find v(qs1) at=29899.5p
.meas tran v_qs2_34 find v(qs2) at=29899.5p
.meas tran v_qs3_34 find v(qs3) at=29899.5p
.meas tran v_qc4_34 find v(qc4) at=29899.5p
.meas tran v_qs0_35 find v(qs0) at=30704.5p
.meas tran v_qs1_35 find v(qs1) at=30704.5p
.meas tran v_qs2_35 find v(qs2) at=30704.5p
.meas tran v_qs3_35 find v(qs3) at=30704.5p
.meas tran v_qc4_35 find v(qc4) at=30704.5p
.meas tran v_qs0_36 find v(qs0) at=31509.5p
.meas tran v_qs1_36 find v(qs1) at=31509.5p
.meas tran v_qs2_36 find v(qs2) at=31509.5p
.meas tran v_qs3_36 find v(qs3) at=31509.5p
.meas tran v_qc4_36 find v(qc4) at=31509.5p
.meas tran v_qs0_37 find v(qs0) at=32314.5p
.meas tran v_qs1_37 find v(qs1) at=32314.5p
.meas tran v_qs2_37 find v(qs2) at=32314.5p
.meas tran v_qs3_37 find v(qs3) at=32314.5p
.meas tran v_qc4_37 find v(qc4) at=32314.5p
.meas tran v_qs0_38 find v(qs0) at=33119.5p
.meas tran v_qs1_38 find v(qs1) at=33119.5p
.meas tran v_qs2_38 find v(qs2) at=33119.5p
.meas tran v_qs3_38 find v(qs3) at=33119.5p
.meas tran v_qc4_38 find v(qc4) at=33119.5p
.meas tran v_qs0_39 find v(qs0) at=33924.5p
.meas tran v_qs1_39 find v(qs1) at=33924.5p
.meas tran v_qs2_39 find v(qs2) at=33924.5p
.meas tran v_qs3_39 find v(qs3) at=33924.5p
.meas tran v_qc4_39 find v(qc4) at=33924.5p
.meas tran v_qs0_40 find v(qs0) at=34729.5p
.meas tran v_qs1_40 find v(qs1) at=34729.5p
.meas tran v_qs2_40 find v(qs2) at=34729.5p
.meas tran v_qs3_40 find v(qs3) at=34729.5p
.meas tran v_qc4_40 find v(qc4) at=34729.5p
.meas tran v_qs0_41 find v(qs0) at=35534.5p
.meas tran v_qs1_41 find v(qs1) at=35534.5p
.meas tran v_qs2_41 find v(qs2) at=35534.5p
.meas tran v_qs3_41 find v(qs3) at=35534.5p
.meas tran v_qc4_41 find v(qc4) at=35534.5p
.meas tran v_qs0_42 find v(qs0) at=36339.5p
.meas tran v_qs1_42 find v(qs1) at=36339.5p
.meas tran v_qs2_42 find v(qs2) at=36339.5p
.meas tran v_qs3_42 find v(qs3) at=36339.5p
.meas tran v_qc4_42 find v(qc4) at=36339.5p
.meas tran v_qs0_43 find v(qs0) at=37144.5p
.meas tran v_qs1_43 find v(qs1) at=37144.5p
.meas tran v_qs2_43 find v(qs2) at=37144.5p
.meas tran v_qs3_43 find v(qs3) at=37144.5p
.meas tran v_qc4_43 find v(qc4) at=37144.5p
.meas tran v_qs0_44 find v(qs0) at=37949.5p
.meas tran v_qs1_44 find v(qs1) at=37949.5p
.meas tran v_qs2_44 find v(qs2) at=37949.5p
.meas tran v_qs3_44 find v(qs3) at=37949.5p
.meas tran v_qc4_44 find v(qc4) at=37949.5p
.meas tran v_qs0_45 find v(qs0) at=38754.5p
.meas tran v_qs1_45 find v(qs1) at=38754.5p
.meas tran v_qs2_45 find v(qs2) at=38754.5p
.meas tran v_qs3_45 find v(qs3) at=38754.5p
.meas tran v_qc4_45 find v(qc4) at=38754.5p
.meas tran v_qs0_46 find v(qs0) at=39559.5p
.meas tran v_qs1_46 find v(qs1) at=39559.5p
.meas tran v_qs2_46 find v(qs2) at=39559.5p
.meas tran v_qs3_46 find v(qs3) at=39559.5p
.meas tran v_qc4_46 find v(qc4) at=39559.5p
.meas tran v_qs0_47 find v(qs0) at=40364.5p
.meas tran v_qs1_47 find v(qs1) at=40364.5p
.meas tran v_qs2_47 find v(qs2) at=40364.5p
.meas tran v_qs3_47 find v(qs3) at=40364.5p
.meas tran v_qc4_47 find v(qc4) at=40364.5p
.meas tran v_qs0_48 find v(qs0) at=41169.5p
.meas tran v_qs1_48 find v(qs1) at=41169.5p
.meas tran v_qs2_48 find v(qs2) at=41169.5p
.meas tran v_qs3_48 find v(qs3) at=41169.5p
.meas tran v_qc4_48 find v(qc4) at=41169.5p
.meas tran v_qs0_49 find v(qs0) at=41974.5p
.meas tran v_qs1_49 find v(qs1) at=41974.5p
.meas tran v_qs2_49 find v(qs2) at=41974.5p
.meas tran v_qs3_49 find v(qs3) at=41974.5p
.meas tran v_qc4_49 find v(qc4) at=41974.5p
.meas tran v_qs0_50 find v(qs0) at=42779.5p
.meas tran v_qs1_50 find v(qs1) at=42779.5p
.meas tran v_qs2_50 find v(qs2) at=42779.5p
.meas tran v_qs3_50 find v(qs3) at=42779.5p
.meas tran v_qc4_50 find v(qc4) at=42779.5p
.meas tran v_qs0_51 find v(qs0) at=43584.5p
.meas tran v_qs1_51 find v(qs1) at=43584.5p
.meas tran v_qs2_51 find v(qs2) at=43584.5p
.meas tran v_qs3_51 find v(qs3) at=43584.5p
.meas tran v_qc4_51 find v(qc4) at=43584.5p
.meas tran v_qs0_52 find v(qs0) at=44389.5p
.meas tran v_qs1_52 find v(qs1) at=44389.5p
.meas tran v_qs2_52 find v(qs2) at=44389.5p
.meas tran v_qs3_52 find v(qs3) at=44389.5p
.meas tran v_qc4_52 find v(qc4) at=44389.5p
.meas tran v_qs0_53 find v(qs0) at=45194.5p
.meas tran v_qs1_53 find v(qs1) at=45194.5p
.meas tran v_qs2_53 find v(qs2) at=45194.5p
.meas tran v_qs3_53 find v(qs3) at=45194.5p
.meas tran v_qc4_53 find v(qc4) at=45194.5p
.meas tran v_qs0_54 find v(qs0) at=45999.5p
.meas tran v_qs1_54 find v(qs1) at=45999.5p
.meas tran v_qs2_54 find v(qs2) at=45999.5p
.meas tran v_qs3_54 find v(qs3) at=45999.5p
.meas tran v_qc4_54 find v(qc4) at=45999.5p
.meas tran v_qs0_55 find v(qs0) at=46804.5p
.meas tran v_qs1_55 find v(qs1) at=46804.5p
.meas tran v_qs2_55 find v(qs2) at=46804.5p
.meas tran v_qs3_55 find v(qs3) at=46804.5p
.meas tran v_qc4_55 find v(qc4) at=46804.5p
.meas tran v_qs0_56 find v(qs0) at=47609.5p
.meas tran v_qs1_56 find v(qs1) at=47609.5p
.meas tran v_qs2_56 find v(qs2) at=47609.5p
.meas tran v_qs3_56 find v(qs3) at=47609.5p
.meas tran v_qc4_56 find v(qc4) at=47609.5p
.meas tran v_qs0_57 find v(qs0) at=48414.5p
.meas tran v_qs1_57 find v(qs1) at=48414.5p
.meas tran v_qs2_57 find v(qs2) at=48414.5p
.meas tran v_qs3_57 find v(qs3) at=48414.5p
.meas tran v_qc4_57 find v(qc4) at=48414.5p
.meas tran v_qs0_58 find v(qs0) at=49219.5p
.meas tran v_qs1_58 find v(qs1) at=49219.5p
.meas tran v_qs2_58 find v(qs2) at=49219.5p
.meas tran v_qs3_58 find v(qs3) at=49219.5p
.meas tran v_qc4_58 find v(qc4) at=49219.5p
.meas tran v_qs0_59 find v(qs0) at=50024.5p
.meas tran v_qs1_59 find v(qs1) at=50024.5p
.meas tran v_qs2_59 find v(qs2) at=50024.5p
.meas tran v_qs3_59 find v(qs3) at=50024.5p
.meas tran v_qc4_59 find v(qc4) at=50024.5p
.meas tran v_qs0_60 find v(qs0) at=50829.5p
.meas tran v_qs1_60 find v(qs1) at=50829.5p
.meas tran v_qs2_60 find v(qs2) at=50829.5p
.meas tran v_qs3_60 find v(qs3) at=50829.5p
.meas tran v_qc4_60 find v(qc4) at=50829.5p
.meas tran v_qs0_61 find v(qs0) at=51634.5p
.meas tran v_qs1_61 find v(qs1) at=51634.5p
.meas tran v_qs2_61 find v(qs2) at=51634.5p
.meas tran v_qs3_61 find v(qs3) at=51634.5p
.meas tran v_qc4_61 find v(qc4) at=51634.5p
.meas tran v_qs0_62 find v(qs0) at=52439.5p
.meas tran v_qs1_62 find v(qs1) at=52439.5p
.meas tran v_qs2_62 find v(qs2) at=52439.5p
.meas tran v_qs3_62 find v(qs3) at=52439.5p
.meas tran v_qc4_62 find v(qc4) at=52439.5p
.meas tran v_qs0_63 find v(qs0) at=53244.5p
.meas tran v_qs1_63 find v(qs1) at=53244.5p
.meas tran v_qs2_63 find v(qs2) at=53244.5p
.meas tran v_qs3_63 find v(qs3) at=53244.5p
.meas tran v_qc4_63 find v(qc4) at=53244.5p
.meas tran v_qs0_64 find v(qs0) at=54049.5p
.meas tran v_qs1_64 find v(qs1) at=54049.5p
.meas tran v_qs2_64 find v(qs2) at=54049.5p
.meas tran v_qs3_64 find v(qs3) at=54049.5p
.meas tran v_qc4_64 find v(qc4) at=54049.5p
.meas tran v_qs0_65 find v(qs0) at=54854.5p
.meas tran v_qs1_65 find v(qs1) at=54854.5p
.meas tran v_qs2_65 find v(qs2) at=54854.5p
.meas tran v_qs3_65 find v(qs3) at=54854.5p
.meas tran v_qc4_65 find v(qc4) at=54854.5p
.meas tran v_qs0_66 find v(qs0) at=55659.5p
.meas tran v_qs1_66 find v(qs1) at=55659.5p
.meas tran v_qs2_66 find v(qs2) at=55659.5p
.meas tran v_qs3_66 find v(qs3) at=55659.5p
.meas tran v_qc4_66 find v(qc4) at=55659.5p
.meas tran v_qs0_67 find v(qs0) at=56464.5p
.meas tran v_qs1_67 find v(qs1) at=56464.5p
.meas tran v_qs2_67 find v(qs2) at=56464.5p
.meas tran v_qs3_67 find v(qs3) at=56464.5p
.meas tran v_qc4_67 find v(qc4) at=56464.5p
.meas tran v_qs0_68 find v(qs0) at=57269.5p
.meas tran v_qs1_68 find v(qs1) at=57269.5p
.meas tran v_qs2_68 find v(qs2) at=57269.5p
.meas tran v_qs3_68 find v(qs3) at=57269.5p
.meas tran v_qc4_68 find v(qc4) at=57269.5p
.meas tran v_qs0_69 find v(qs0) at=58074.5p
.meas tran v_qs1_69 find v(qs1) at=58074.5p
.meas tran v_qs2_69 find v(qs2) at=58074.5p
.meas tran v_qs3_69 find v(qs3) at=58074.5p
.meas tran v_qc4_69 find v(qc4) at=58074.5p
.meas tran v_qs0_70 find v(qs0) at=58879.5p
.meas tran v_qs1_70 find v(qs1) at=58879.5p
.meas tran v_qs2_70 find v(qs2) at=58879.5p
.meas tran v_qs3_70 find v(qs3) at=58879.5p
.meas tran v_qc4_70 find v(qc4) at=58879.5p
.meas tran v_qs0_71 find v(qs0) at=59684.5p
.meas tran v_qs1_71 find v(qs1) at=59684.5p
.meas tran v_qs2_71 find v(qs2) at=59684.5p
.meas tran v_qs3_71 find v(qs3) at=59684.5p
.meas tran v_qc4_71 find v(qc4) at=59684.5p
.meas tran v_qs0_72 find v(qs0) at=60489.5p
.meas tran v_qs1_72 find v(qs1) at=60489.5p
.meas tran v_qs2_72 find v(qs2) at=60489.5p
.meas tran v_qs3_72 find v(qs3) at=60489.5p
.meas tran v_qc4_72 find v(qc4) at=60489.5p
.meas tran v_qs0_73 find v(qs0) at=61294.5p
.meas tran v_qs1_73 find v(qs1) at=61294.5p
.meas tran v_qs2_73 find v(qs2) at=61294.5p
.meas tran v_qs3_73 find v(qs3) at=61294.5p
.meas tran v_qc4_73 find v(qc4) at=61294.5p
.meas tran v_qs0_74 find v(qs0) at=62099.5p
.meas tran v_qs1_74 find v(qs1) at=62099.5p
.meas tran v_qs2_74 find v(qs2) at=62099.5p
.meas tran v_qs3_74 find v(qs3) at=62099.5p
.meas tran v_qc4_74 find v(qc4) at=62099.5p
.meas tran v_qs0_75 find v(qs0) at=62904.5p
.meas tran v_qs1_75 find v(qs1) at=62904.5p
.meas tran v_qs2_75 find v(qs2) at=62904.5p
.meas tran v_qs3_75 find v(qs3) at=62904.5p
.meas tran v_qc4_75 find v(qc4) at=62904.5p
.meas tran v_qs0_76 find v(qs0) at=63709.5p
.meas tran v_qs1_76 find v(qs1) at=63709.5p
.meas tran v_qs2_76 find v(qs2) at=63709.5p
.meas tran v_qs3_76 find v(qs3) at=63709.5p
.meas tran v_qc4_76 find v(qc4) at=63709.5p
.meas tran v_qs0_77 find v(qs0) at=64514.5p
.meas tran v_qs1_77 find v(qs1) at=64514.5p
.meas tran v_qs2_77 find v(qs2) at=64514.5p
.meas tran v_qs3_77 find v(qs3) at=64514.5p
.meas tran v_qc4_77 find v(qc4) at=64514.5p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_ar3_1 when v(xdut.ar3)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_br0_1 when v(xdut.br0)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1805p to=2710p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_ar0_2 when v(xdut.ar0)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_ar2_2 when v(xdut.ar2)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_ar3_2 when v(xdut.ar3)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_br0_2 when v(xdut.br0)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_br3_2 when v(xdut.br3)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2610p to=3515p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_ar2_3 when v(xdut.ar2)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_cr_3 when v(xdut.cr)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3415p to=4320p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_br1_4 when v(xdut.br1)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_br2_4 when v(xdut.br2)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4220p to=5125p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_ar2_5 when v(xdut.ar2)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_ar3_5 when v(xdut.ar3)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_br0_5 when v(xdut.br0)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_br2_5 when v(xdut.br2)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_br3_5 when v(xdut.br3)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=5025p to=5930p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar3_6 when v(xdut.ar3)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br1_6 when v(xdut.br1)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_cr_6 when v(xdut.cr)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=5830p to=6735p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_ar2_7 when v(xdut.ar2)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_br1_7 when v(xdut.br1)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_br2_7 when v(xdut.br2)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=6635p to=7540p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br1_8 when v(xdut.br1)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=7440p to=8345p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_br1_9 when v(xdut.br1)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=8245p to=9150p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_ar2_10 when v(xdut.ar2)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_ar3_10 when v(xdut.ar3)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=9050p to=9955p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=9855p to=10760p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_ar2_12 when v(xdut.ar2)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=10660p to=11565p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_ar3_13 when v(xdut.ar3)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_br0_13 when v(xdut.br0)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=11465p to=12370p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=12270p to=13175p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_br3_15 when v(xdut.br3)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=13075p to=13980p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=13880p to=14785p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_br3_17 when v(xdut.br3)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=14685p to=15590p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=15490p to=16395p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar0_19 when v(xdut.ar0)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br0_19 when v(xdut.br0)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=16295p to=17200p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_br0_20 when v(xdut.br0)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_br2_20 when v(xdut.br2)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_cr_20 when v(xdut.cr)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=17100p to=18005p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_ar0_21 when v(xdut.ar0)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_br2_21 when v(xdut.br2)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=17905p to=18810p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=18710p to=19615p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_br1_23 when v(xdut.br1)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_cr_23 when v(xdut.cr)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=19515p to=20420p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_br1_24 when v(xdut.br1)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=20320p to=21225p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=21125p to=22030p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_cr_26 when v(xdut.cr)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=21930p to=22835p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=22735p to=23640p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=22735p to=23640p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=23540p to=24445p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_cr_29 when v(xdut.cr)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=24345p to=25250p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=25150p to=26055p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_ar0_31 when v(xdut.ar0)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=25955p to=26860p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=25955p to=26860p
.meas tran tq_ar0_32 when v(xdut.ar0)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=26760p to=27665p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=27565p to=28470p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=28370p to=29275p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=28370p to=29275p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_cr_35 when v(xdut.cr)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=29175p to=30080p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_br1_36 when v(xdut.br1)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=29980p to=30885p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=29980p to=30885p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_cr_37 when v(xdut.cr)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=30785p to=31690p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_ar1_38 when v(xdut.ar1)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=31590p to=32495p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_ar1_39 when v(xdut.ar1)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=32395p to=33300p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_ar1_40 when v(xdut.ar1)=0.9 cross=1 from=33200p to=34105p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=33200p to=34105p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=33200p to=34105p
.meas tran tq_ar2_41 when v(xdut.ar2)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=34005p to=34910p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=34005p to=34910p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=34810p to=35715p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_ar2_43 when v(xdut.ar2)=0.9 cross=1 from=35615p to=36520p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=35615p to=36520p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=35615p to=36520p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=36420p to=37325p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=37225p to=38130p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=37225p to=38130p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=38030p to=38935p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_ar2_47 when v(xdut.ar2)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_ar3_47 when v(xdut.ar3)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=38835p to=39740p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_ar0_48 when v(xdut.ar0)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_ar1_48 when v(xdut.ar1)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_ar3_48 when v(xdut.ar3)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_cr_48 when v(xdut.cr)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=39640p to=40545p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_ar1_49 when v(xdut.ar1)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br0_49 when v(xdut.br0)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br2_49 when v(xdut.br2)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_cr_49 when v(xdut.cr)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=40445p to=41350p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_ar1_50 when v(xdut.ar1)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_ar3_50 when v(xdut.ar3)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=41250p to=42155p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_br1_51 when v(xdut.br1)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=42055p to=42960p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_ar1_52 when v(xdut.ar1)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_ar2_52 when v(xdut.ar2)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_ar3_52 when v(xdut.ar3)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=42860p to=43765p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar1_53 when v(xdut.ar1)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br2_53 when v(xdut.br2)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=43665p to=44570p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_ar2_54 when v(xdut.ar2)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_br2_54 when v(xdut.br2)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=44470p to=45375p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=45275p to=46180p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=46080p to=46985p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=46885p to=47790p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=46885p to=47790p
.meas tran tq_ar0_58 when v(xdut.ar0)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=47690p to=48595p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=47690p to=48595p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_ar3_59 when v(xdut.ar3)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br0_59 when v(xdut.br0)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br3_59 when v(xdut.br3)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=48495p to=49400p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=49300p to=50205p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=50105p to=51010p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=50105p to=51010p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_ar1_62 when v(xdut.ar1)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_br1_62 when v(xdut.br1)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=50910p to=51815p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_ar1_63 when v(xdut.ar1)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_ar3_63 when v(xdut.ar3)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_br2_63 when v(xdut.br2)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_br3_63 when v(xdut.br3)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=51715p to=52620p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_ar2_64 when v(xdut.ar2)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_br1_64 when v(xdut.br1)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=52520p to=53425p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_br2_65 when v(xdut.br2)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=53325p to=54230p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_ar0_66 when v(xdut.ar0)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=54130p to=55035p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar1_67 when v(xdut.ar1)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=54935p to=55840p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_ar0_68 when v(xdut.ar0)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_br3_68 when v(xdut.br3)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=55740p to=56645p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_ar0_69 when v(xdut.ar0)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_ar2_69 when v(xdut.ar2)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_br2_69 when v(xdut.br2)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=56545p to=57450p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_br3_70 when v(xdut.br3)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=57350p to=58255p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar1_71 when v(xdut.ar1)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_br0_71 when v(xdut.br0)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_br3_71 when v(xdut.br3)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_cr_71 when v(xdut.cr)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=58155p to=59060p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=58960p to=59865p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_ar2_73 when v(xdut.ar2)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=59765p to=60670p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_ar0_74 when v(xdut.ar0)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_ar2_74 when v(xdut.ar2)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=60570p to=61475p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_br0_75 when v(xdut.br0)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=61375p to=62280p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_br2_76 when v(xdut.br2)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=62180p to=63085p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=62985p to=63890p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=62985p to=63890p
.end
