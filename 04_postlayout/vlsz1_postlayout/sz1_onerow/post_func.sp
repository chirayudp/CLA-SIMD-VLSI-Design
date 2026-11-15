* post_func.sp : POST-LAYOUT (extracted) functional test, handout vector then 16 random vectors. Clock period 1256 ps, 20 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F01 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 578p 1256p)
Va0 a0 0 PWL(0 1.8 5371p 1.8 5421p 0 10395p 0 10445p 1.8 12907p 1.8 12957p 0 14163p 0 14213p 1.8 15419p 1.8 15469p 0 17931p 0 17981p 1.8 20443p 1.8 20493p 0 22955p 0 23005p 1.8)
Va1 a1 0 PWL(0 1.8 5371p 1.8 5421p 0 6627p 0 6677p 1.8 11651p 1.8 11701p 0 12907p 0 12957p 1.8 14163p 1.8 14213p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 17931p 0 17981p 1.8 19187p 1.8 19237p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0)
Va2 a2 0 PWL(0 1.8 5371p 1.8 5421p 0 6627p 0 6677p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 10395p 1.8 10445p 0 11651p 0 11701p 1.8 14163p 1.8 14213p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 17931p 0 17981p 1.8 19187p 1.8 19237p 0 20443p 0 20493p 1.8 24211p 1.8 24261p 0)
Va3 a3 0 PWL(0 1.8 6627p 1.8 6677p 0 7883p 0 7933p 1.8 10395p 1.8 10445p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0)
Vb0 b0 0 PWL(0 0 11651p 0 11701p 1.8 16675p 1.8 16725p 0 21699p 0 21749p 1.8)
Vb1 b1 0 PWL(0 0 5371p 0 5421p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 14163p 1.8 14213p 0 17931p 0 17981p 1.8)
Vb2 b2 0 PWL(0 0 5371p 0 5421p 1.8 6627p 1.8 6677p 0 9139p 0 9189p 1.8 14163p 1.8 14213p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0)
Vb3 b3 0 PWL(0 0 6627p 0 6677p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 12907p 1.8 12957p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 17931p 0 17981p 1.8)
Vc0 c0 0 PWL(0 0 1603p 0 1653p 1.8 2859p 1.8 2909p 0 4115p 0 4165p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 11651p 1.8 11701p 0 14163p 0 14213p 1.8 15419p 1.8 15469p 0 16675p 0 16725p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 27376p 0 2p
.meas tran v_qs0_0 find v(qs0) at=3386.4p
.meas tran v_qs1_0 find v(qs1) at=3386.4p
.meas tran v_qs2_0 find v(qs2) at=3386.4p
.meas tran v_qs3_0 find v(qs3) at=3386.4p
.meas tran v_qc4_0 find v(qc4) at=3386.4p
.meas tran v_qs0_1 find v(qs0) at=4642.4p
.meas tran v_qs1_1 find v(qs1) at=4642.4p
.meas tran v_qs2_1 find v(qs2) at=4642.4p
.meas tran v_qs3_1 find v(qs3) at=4642.4p
.meas tran v_qc4_1 find v(qc4) at=4642.4p
.meas tran v_qs0_2 find v(qs0) at=5898.4p
.meas tran v_qs1_2 find v(qs1) at=5898.4p
.meas tran v_qs2_2 find v(qs2) at=5898.4p
.meas tran v_qs3_2 find v(qs3) at=5898.4p
.meas tran v_qc4_2 find v(qc4) at=5898.4p
.meas tran v_qs0_3 find v(qs0) at=7154.4p
.meas tran v_qs1_3 find v(qs1) at=7154.4p
.meas tran v_qs2_3 find v(qs2) at=7154.4p
.meas tran v_qs3_3 find v(qs3) at=7154.4p
.meas tran v_qc4_3 find v(qc4) at=7154.4p
.meas tran v_qs0_4 find v(qs0) at=8410.4p
.meas tran v_qs1_4 find v(qs1) at=8410.4p
.meas tran v_qs2_4 find v(qs2) at=8410.4p
.meas tran v_qs3_4 find v(qs3) at=8410.4p
.meas tran v_qc4_4 find v(qc4) at=8410.4p
.meas tran v_qs0_5 find v(qs0) at=9666.4p
.meas tran v_qs1_5 find v(qs1) at=9666.4p
.meas tran v_qs2_5 find v(qs2) at=9666.4p
.meas tran v_qs3_5 find v(qs3) at=9666.4p
.meas tran v_qc4_5 find v(qc4) at=9666.4p
.meas tran v_qs0_6 find v(qs0) at=10922.4p
.meas tran v_qs1_6 find v(qs1) at=10922.4p
.meas tran v_qs2_6 find v(qs2) at=10922.4p
.meas tran v_qs3_6 find v(qs3) at=10922.4p
.meas tran v_qc4_6 find v(qc4) at=10922.4p
.meas tran v_qs0_7 find v(qs0) at=12178.4p
.meas tran v_qs1_7 find v(qs1) at=12178.4p
.meas tran v_qs2_7 find v(qs2) at=12178.4p
.meas tran v_qs3_7 find v(qs3) at=12178.4p
.meas tran v_qc4_7 find v(qc4) at=12178.4p
.meas tran v_qs0_8 find v(qs0) at=13434.4p
.meas tran v_qs1_8 find v(qs1) at=13434.4p
.meas tran v_qs2_8 find v(qs2) at=13434.4p
.meas tran v_qs3_8 find v(qs3) at=13434.4p
.meas tran v_qc4_8 find v(qc4) at=13434.4p
.meas tran v_qs0_9 find v(qs0) at=14690.4p
.meas tran v_qs1_9 find v(qs1) at=14690.4p
.meas tran v_qs2_9 find v(qs2) at=14690.4p
.meas tran v_qs3_9 find v(qs3) at=14690.4p
.meas tran v_qc4_9 find v(qc4) at=14690.4p
.meas tran v_qs0_10 find v(qs0) at=15946.4p
.meas tran v_qs1_10 find v(qs1) at=15946.4p
.meas tran v_qs2_10 find v(qs2) at=15946.4p
.meas tran v_qs3_10 find v(qs3) at=15946.4p
.meas tran v_qc4_10 find v(qc4) at=15946.4p
.meas tran v_qs0_11 find v(qs0) at=17202.4p
.meas tran v_qs1_11 find v(qs1) at=17202.4p
.meas tran v_qs2_11 find v(qs2) at=17202.4p
.meas tran v_qs3_11 find v(qs3) at=17202.4p
.meas tran v_qc4_11 find v(qc4) at=17202.4p
.meas tran v_qs0_12 find v(qs0) at=18458.4p
.meas tran v_qs1_12 find v(qs1) at=18458.4p
.meas tran v_qs2_12 find v(qs2) at=18458.4p
.meas tran v_qs3_12 find v(qs3) at=18458.4p
.meas tran v_qc4_12 find v(qc4) at=18458.4p
.meas tran v_qs0_13 find v(qs0) at=19714.4p
.meas tran v_qs1_13 find v(qs1) at=19714.4p
.meas tran v_qs2_13 find v(qs2) at=19714.4p
.meas tran v_qs3_13 find v(qs3) at=19714.4p
.meas tran v_qc4_13 find v(qc4) at=19714.4p
.meas tran v_qs0_14 find v(qs0) at=20970.4p
.meas tran v_qs1_14 find v(qs1) at=20970.4p
.meas tran v_qs2_14 find v(qs2) at=20970.4p
.meas tran v_qs3_14 find v(qs3) at=20970.4p
.meas tran v_qc4_14 find v(qc4) at=20970.4p
.meas tran v_qs0_15 find v(qs0) at=22226.4p
.meas tran v_qs1_15 find v(qs1) at=22226.4p
.meas tran v_qs2_15 find v(qs2) at=22226.4p
.meas tran v_qs3_15 find v(qs3) at=22226.4p
.meas tran v_qc4_15 find v(qc4) at=22226.4p
.meas tran v_qs0_16 find v(qs0) at=23482.4p
.meas tran v_qs1_16 find v(qs1) at=23482.4p
.meas tran v_qs2_16 find v(qs2) at=23482.4p
.meas tran v_qs3_16 find v(qs3) at=23482.4p
.meas tran v_qc4_16 find v(qc4) at=23482.4p
.meas tran v_qs0_17 find v(qs0) at=24738.4p
.meas tran v_qs1_17 find v(qs1) at=24738.4p
.meas tran v_qs2_17 find v(qs2) at=24738.4p
.meas tran v_qs3_17 find v(qs3) at=24738.4p
.meas tran v_qc4_17 find v(qc4) at=24738.4p
.meas tran v_qs0_18 find v(qs0) at=25994.4p
.meas tran v_qs1_18 find v(qs1) at=25994.4p
.meas tran v_qs2_18 find v(qs2) at=25994.4p
.meas tran v_qs3_18 find v(qs3) at=25994.4p
.meas tran v_qc4_18 find v(qc4) at=25994.4p
.meas tran v_qs0_19 find v(qs0) at=27250.4p
.meas tran v_qs1_19 find v(qs1) at=27250.4p
.meas tran v_qs2_19 find v(qs2) at=27250.4p
.meas tran v_qs3_19 find v(qs3) at=27250.4p
.meas tran v_qc4_19 find v(qc4) at=27250.4p
.end
