* reg_power_T751.sp : I.11 power: handout vector then 16 random vectors. Clock period 751 ps, 20 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F00 F01 F00 F01 290 DD0 001 9E1 2E1 610 AE0 490 8A0 B80 360 440 B80 2D0 2A1 B20
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 325.5p 751p)
Va0 a0 0 PWL(0 1.8 3603.5p 1.8 3653.5p 0 4354.5p 0 4404.5p 1.8 5105.5p 1.8 5155.5p 0 5856.5p 0 5906.5p 1.8 6607.5p 1.8 6657.5p 0 10362.5p 0 10412.5p 1.8 11864.5p 1.8 11914.5p 0 12615.5p 0 12665.5p 1.8 13366.5p 1.8 13416.5p 0 14868.5p 0 14918.5p 1.8)
Va1 a1 0 PWL(0 1.8 4354.5p 1.8 4404.5p 0 6607.5p 0 6657.5p 1.8 8860.5p 1.8 8910.5p 0 10362.5p 0 10412.5p 1.8 11864.5p 1.8 11914.5p 0 12615.5p 0 12665.5p 1.8)
Va2 a2 0 PWL(0 1.8 3603.5p 1.8 3653.5p 0 4354.5p 0 4404.5p 1.8 5105.5p 1.8 5155.5p 0 7358.5p 0 7408.5p 1.8 8109.5p 1.8 8159.5p 0 8860.5p 0 8910.5p 1.8 9611.5p 1.8 9661.5p 0 11864.5p 0 11914.5p 1.8 12615.5p 1.8 12665.5p 0)
Va3 a3 0 PWL(0 1.8 3603.5p 1.8 3653.5p 0 4354.5p 0 4404.5p 1.8 5105.5p 1.8 5155.5p 0 5856.5p 0 5906.5p 1.8 6607.5p 1.8 6657.5p 0 8109.5p 0 8159.5p 1.8 8860.5p 1.8 8910.5p 0 9611.5p 0 9661.5p 1.8 11113.5p 1.8 11163.5p 0 12615.5p 0 12665.5p 1.8 13366.5p 1.8 13416.5p 0 14868.5p 0 14918.5p 1.8)
Vb0 b0 0 PWL(0 0 3603.5p 0 3653.5p 1.8 5105.5p 1.8 5155.5p 0 7358.5p 0 7408.5p 1.8 8109.5p 1.8 8159.5p 0 8860.5p 0 8910.5p 1.8 9611.5p 1.8 9661.5p 0 13366.5p 0 13416.5p 1.8 14117.5p 1.8 14167.5p 0)
Vb1 b1 0 PWL(0 0 5856.5p 0 5906.5p 1.8 7358.5p 1.8 7408.5p 0 8109.5p 0 8159.5p 1.8 8860.5p 1.8 8910.5p 0 9611.5p 0 9661.5p 1.8 10362.5p 1.8 10412.5p 0 11113.5p 0 11163.5p 1.8 11864.5p 1.8 11914.5p 0 14117.5p 0 14167.5p 1.8)
Vb2 b2 0 PWL(0 0 4354.5p 0 4404.5p 1.8 5105.5p 1.8 5155.5p 0 5856.5p 0 5906.5p 1.8 7358.5p 1.8 7408.5p 0 8109.5p 0 8159.5p 1.8 8860.5p 1.8 8910.5p 0 11113.5p 0 11163.5p 1.8 12615.5p 1.8 12665.5p 0 13366.5p 0 13416.5p 1.8 14117.5p 1.8 14167.5p 0)
Vb3 b3 0 PWL(0 0 3603.5p 0 3653.5p 1.8 5105.5p 1.8 5155.5p 0 5856.5p 0 5906.5p 1.8 7358.5p 1.8 7408.5p 0 8109.5p 0 8159.5p 1.8 11113.5p 1.8 11163.5p 0 12615.5p 0 12665.5p 1.8 14868.5p 1.8 14918.5p 0)
Vc0 c0 0 PWL(0 0 1350.5p 0 1400.5p 1.8 2101.5p 1.8 2151.5p 0 2852.5p 0 2902.5p 1.8 3603.5p 1.8 3653.5p 0 5105.5p 0 5155.5p 1.8 7358.5p 1.8 7408.5p 0 14117.5p 0 14167.5p 1.8 14868.5p 1.8 14918.5p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 16771p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2426.9p
.meas tran v_qs1_0 find v(qs1) at=2426.9p
.meas tran v_qs2_0 find v(qs2) at=2426.9p
.meas tran v_qs3_0 find v(qs3) at=2426.9p
.meas tran v_qc4_0 find v(qc4) at=2426.9p
.meas tran v_qs0_1 find v(qs0) at=3177.9p
.meas tran v_qs1_1 find v(qs1) at=3177.9p
.meas tran v_qs2_1 find v(qs2) at=3177.9p
.meas tran v_qs3_1 find v(qs3) at=3177.9p
.meas tran v_qc4_1 find v(qc4) at=3177.9p
.meas tran v_qs0_2 find v(qs0) at=3928.9p
.meas tran v_qs1_2 find v(qs1) at=3928.9p
.meas tran v_qs2_2 find v(qs2) at=3928.9p
.meas tran v_qs3_2 find v(qs3) at=3928.9p
.meas tran v_qc4_2 find v(qc4) at=3928.9p
.meas tran v_qs0_3 find v(qs0) at=4679.9p
.meas tran v_qs1_3 find v(qs1) at=4679.9p
.meas tran v_qs2_3 find v(qs2) at=4679.9p
.meas tran v_qs3_3 find v(qs3) at=4679.9p
.meas tran v_qc4_3 find v(qc4) at=4679.9p
.meas tran v_qs0_4 find v(qs0) at=5430.9p
.meas tran v_qs1_4 find v(qs1) at=5430.9p
.meas tran v_qs2_4 find v(qs2) at=5430.9p
.meas tran v_qs3_4 find v(qs3) at=5430.9p
.meas tran v_qc4_4 find v(qc4) at=5430.9p
.meas tran v_qs0_5 find v(qs0) at=6181.9p
.meas tran v_qs1_5 find v(qs1) at=6181.9p
.meas tran v_qs2_5 find v(qs2) at=6181.9p
.meas tran v_qs3_5 find v(qs3) at=6181.9p
.meas tran v_qc4_5 find v(qc4) at=6181.9p
.meas tran v_qs0_6 find v(qs0) at=6932.9p
.meas tran v_qs1_6 find v(qs1) at=6932.9p
.meas tran v_qs2_6 find v(qs2) at=6932.9p
.meas tran v_qs3_6 find v(qs3) at=6932.9p
.meas tran v_qc4_6 find v(qc4) at=6932.9p
.meas tran v_qs0_7 find v(qs0) at=7683.9p
.meas tran v_qs1_7 find v(qs1) at=7683.9p
.meas tran v_qs2_7 find v(qs2) at=7683.9p
.meas tran v_qs3_7 find v(qs3) at=7683.9p
.meas tran v_qc4_7 find v(qc4) at=7683.9p
.meas tran v_qs0_8 find v(qs0) at=8434.9p
.meas tran v_qs1_8 find v(qs1) at=8434.9p
.meas tran v_qs2_8 find v(qs2) at=8434.9p
.meas tran v_qs3_8 find v(qs3) at=8434.9p
.meas tran v_qc4_8 find v(qc4) at=8434.9p
.meas tran v_qs0_9 find v(qs0) at=9185.9p
.meas tran v_qs1_9 find v(qs1) at=9185.9p
.meas tran v_qs2_9 find v(qs2) at=9185.9p
.meas tran v_qs3_9 find v(qs3) at=9185.9p
.meas tran v_qc4_9 find v(qc4) at=9185.9p
.meas tran v_qs0_10 find v(qs0) at=9936.9p
.meas tran v_qs1_10 find v(qs1) at=9936.9p
.meas tran v_qs2_10 find v(qs2) at=9936.9p
.meas tran v_qs3_10 find v(qs3) at=9936.9p
.meas tran v_qc4_10 find v(qc4) at=9936.9p
.meas tran v_qs0_11 find v(qs0) at=10687.9p
.meas tran v_qs1_11 find v(qs1) at=10687.9p
.meas tran v_qs2_11 find v(qs2) at=10687.9p
.meas tran v_qs3_11 find v(qs3) at=10687.9p
.meas tran v_qc4_11 find v(qc4) at=10687.9p
.meas tran v_qs0_12 find v(qs0) at=11438.9p
.meas tran v_qs1_12 find v(qs1) at=11438.9p
.meas tran v_qs2_12 find v(qs2) at=11438.9p
.meas tran v_qs3_12 find v(qs3) at=11438.9p
.meas tran v_qc4_12 find v(qc4) at=11438.9p
.meas tran v_qs0_13 find v(qs0) at=12189.9p
.meas tran v_qs1_13 find v(qs1) at=12189.9p
.meas tran v_qs2_13 find v(qs2) at=12189.9p
.meas tran v_qs3_13 find v(qs3) at=12189.9p
.meas tran v_qc4_13 find v(qc4) at=12189.9p
.meas tran v_qs0_14 find v(qs0) at=12940.9p
.meas tran v_qs1_14 find v(qs1) at=12940.9p
.meas tran v_qs2_14 find v(qs2) at=12940.9p
.meas tran v_qs3_14 find v(qs3) at=12940.9p
.meas tran v_qc4_14 find v(qc4) at=12940.9p
.meas tran v_qs0_15 find v(qs0) at=13691.9p
.meas tran v_qs1_15 find v(qs1) at=13691.9p
.meas tran v_qs2_15 find v(qs2) at=13691.9p
.meas tran v_qs3_15 find v(qs3) at=13691.9p
.meas tran v_qc4_15 find v(qc4) at=13691.9p
.meas tran v_qs0_16 find v(qs0) at=14442.9p
.meas tran v_qs1_16 find v(qs1) at=14442.9p
.meas tran v_qs2_16 find v(qs2) at=14442.9p
.meas tran v_qs3_16 find v(qs3) at=14442.9p
.meas tran v_qc4_16 find v(qc4) at=14442.9p
.meas tran v_qs0_17 find v(qs0) at=15193.9p
.meas tran v_qs1_17 find v(qs1) at=15193.9p
.meas tran v_qs2_17 find v(qs2) at=15193.9p
.meas tran v_qs3_17 find v(qs3) at=15193.9p
.meas tran v_qc4_17 find v(qc4) at=15193.9p
.meas tran v_qs0_18 find v(qs0) at=15944.9p
.meas tran v_qs1_18 find v(qs1) at=15944.9p
.meas tran v_qs2_18 find v(qs2) at=15944.9p
.meas tran v_qs3_18 find v(qs3) at=15944.9p
.meas tran v_qc4_18 find v(qc4) at=15944.9p
.meas tran v_qs0_19 find v(qs0) at=16695.9p
.meas tran v_qs1_19 find v(qs1) at=16695.9p
.meas tran v_qs2_19 find v(qs2) at=16695.9p
.meas tran v_qs3_19 find v(qs3) at=16695.9p
.meas tran v_qc4_19 find v(qc4) at=16695.9p
.meas tran ivdd avg i(Vdd) from=1751p to=16020p
.end
