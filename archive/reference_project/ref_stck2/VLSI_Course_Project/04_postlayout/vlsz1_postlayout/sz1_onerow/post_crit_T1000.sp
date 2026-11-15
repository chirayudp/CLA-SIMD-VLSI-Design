* post_crit_T1000.sp : POST-LAYOUT (extracted) 12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors. Clock period 1000 ps, 78 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): 7A0 B31 6A0 3B1 7C0 B31 6D0 B31 7C1 B21 5E1 3A1 E31 3A1 2E0 B31 E71 3B0 6F1 B21 A70 B31 F11 D20 F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 F20 F00 D01 F01 D01 B01 F01 B01 701 F01 701 000 F01 000 FF1 000 5A0 A51 5A0 0F0 0F1 0F0 1F0 0F0 F00 F01 F00 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 450p 1000p)
Va0 a0 0 PWL(0 1.8 2475p 1.8 2525p 0 3475p 0 3525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 12475p 1.8 12525p 0 13475p 0 13525p 1.8 14475p 1.8 14525p 0 15475p 0 15525p 1.8 16475p 1.8 16525p 0 17475p 0 17525p 1.8 18475p 1.8 18525p 0 19475p 0 19525p 1.8 20475p 1.8 20525p 0 21475p 0 21525p 1.8 29475p 1.8 29525p 0 30475p 0 30525p 1.8 31475p 1.8 31525p 0 32475p 0 32525p 1.8 33475p 1.8 33525p 0 34475p 0 34525p 1.8 46475p 1.8 46525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 51475p 0 51525p 1.8 52475p 1.8 52525p 0 53475p 0 53525p 1.8 54475p 1.8 54525p 0 57475p 0 57525p 1.8 58475p 1.8 58525p 0 59475p 0 59525p 1.8 62475p 1.8 62525p 0 66475p 0 66525p 1.8 68475p 1.8 68525p 0 69475p 0 69525p 1.8 70475p 1.8 70525p 0 72475p 0 72525p 1.8 74475p 1.8 74525p 0 76475p 0 76525p 1.8)
Va1 a1 0 PWL(0 1.8 10475p 1.8 10525p 0 11475p 0 11525p 1.8 23475p 1.8 23525p 0 24475p 0 24525p 1.8 37475p 1.8 37525p 0 38475p 0 38525p 1.8 39475p 1.8 39525p 0 40475p 0 40525p 1.8 46475p 1.8 46525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 59475p 0 59525p 1.8 62475p 1.8 62525p 0 63475p 0 63525p 1.8 67475p 1.8 67525p 0 68475p 0 68525p 1.8 69475p 1.8 69525p 0 70475p 0 70525p 1.8 71475p 1.8 71525p 0 72475p 0 72525p 1.8 73475p 1.8 73525p 0 74475p 0 74525p 1.8 75475p 1.8 75525p 0)
Va2 a2 0 PWL(0 1.8 1475p 1.8 1525p 0 2475p 0 2525p 1.8 3475p 1.8 3525p 0 4475p 0 4525p 1.8 5475p 1.8 5525p 0 6475p 0 6525p 1.8 7475p 1.8 7525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 11475p 1.8 11525p 0 12475p 0 12525p 1.8 13475p 1.8 13525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0 22475p 0 22525p 1.8 40475p 1.8 40525p 0 41475p 0 41525p 1.8 42475p 1.8 42525p 0 43475p 0 43525p 1.8 46475p 1.8 46525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 51475p 0 51525p 1.8 52475p 1.8 52525p 0 53475p 0 53525p 1.8 54475p 1.8 54525p 0 59475p 0 59525p 1.8 62475p 1.8 62525p 0 63475p 0 63525p 1.8 64475p 1.8 64525p 0 65475p 0 65525p 1.8 66475p 1.8 66525p 0 67475p 0 67525p 1.8 69475p 1.8 69525p 0 70475p 0 70525p 1.8 71475p 1.8 71525p 0 72475p 0 72525p 1.8 73475p 1.8 73525p 0 74475p 0 74525p 1.8 77475p 1.8 77525p 0)
Va3 a3 0 PWL(0 0 1475p 0 1525p 1.8 2475p 1.8 2525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 8475p 1.8 8525p 0 9475p 0 9525p 1.8 10475p 1.8 10525p 0 12475p 0 12525p 1.8 13475p 1.8 13525p 0 15475p 0 15525p 1.8 17475p 1.8 17525p 0 19475p 0 19525p 1.8 43475p 1.8 43525p 0 44475p 0 44525p 1.8 45475p 1.8 45525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 59475p 0 59525p 1.8 63475p 1.8 63525p 0 64475p 0 64525p 1.8 66475p 1.8 66525p 0 70475p 0 70525p 1.8 71475p 1.8 71525p 0 76475p 0 76525p 1.8 77475p 1.8 77525p 0)
Vb0 b0 0 PWL(0 0 1475p 0 1525p 1.8 2475p 1.8 2525p 0 3475p 0 3525p 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 8475p 1.8 8525p 0 12475p 0 12525p 1.8 13475p 1.8 13525p 0 15475p 0 15525p 1.8 19475p 1.8 19525p 0 20475p 0 20525p 1.8 23475p 1.8 23525p 0 27475p 0 27525p 1.8 28475p 1.8 28525p 0 32475p 0 32525p 1.8 35475p 1.8 35525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 54475p 0 54525p 1.8 59475p 1.8 59525p 0 67475p 0 67525p 1.8 71475p 1.8 71525p 0 75475p 0 75525p 1.8)
Vb1 b1 0 PWL(0 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 8475p 1.8 8525p 0 9475p 0 9525p 1.8 22475p 1.8 22525p 0 23475p 0 23525p 1.8 24475p 1.8 24525p 0 35475p 0 35525p 1.8 36475p 1.8 36525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 51475p 0 51525p 1.8 52475p 1.8 52525p 0 53475p 0 53525p 1.8 59475p 1.8 59525p 0 62475p 0 62525p 1.8 64475p 1.8 64525p 0 65475p 0 65525p 1.8 69475p 1.8 69525p 0 72475p 0 72525p 1.8)
Vb2 b2 0 PWL(0 0 4475p 0 4525p 1.8 5475p 1.8 5525p 0 6475p 0 6525p 1.8 7475p 1.8 7525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 11475p 1.8 11525p 0 14475p 0 14525p 1.8 15475p 1.8 15525p 0 16475p 0 16525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 19475p 1.8 19525p 0 20475p 0 20525p 1.8 21475p 1.8 21525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 54475p 0 54525p 1.8 59475p 1.8 59525p 0 62475p 0 62525p 1.8 63475p 1.8 63525p 0 65475p 0 65525p 1.8 69475p 1.8 69525p 0 76475p 0 76525p 1.8 77475p 1.8 77525p 0)
Vb3 b3 0 PWL(0 1.8 1475p 1.8 1525p 0 2475p 0 2525p 1.8 5475p 1.8 5525p 0 6475p 0 6525p 1.8 7475p 1.8 7525p 0 8475p 0 8525p 1.8 9475p 1.8 9525p 0 10475p 0 10525p 1.8 12475p 1.8 12525p 0 13475p 0 13525p 1.8 15475p 1.8 15525p 0 17475p 0 17525p 1.8 19475p 1.8 19525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 51475p 0 51525p 1.8 52475p 1.8 52525p 0 53475p 0 53525p 1.8 59475p 1.8 59525p 0 63475p 0 63525p 1.8 64475p 1.8 64525p 0 65475p 0 65525p 1.8 68475p 1.8 68525p 0 70475p 0 70525p 1.8 71475p 1.8 71525p 0 72475p 0 72525p 1.8)
Vc0 c0 0 PWL(0 0 1475p 0 1525p 1.8 2475p 1.8 2525p 0 3475p 0 3525p 1.8 4475p 1.8 4525p 0 5475p 0 5525p 1.8 6475p 1.8 6525p 0 7475p 0 7525p 1.8 14475p 1.8 14525p 0 15475p 0 15525p 1.8 17475p 1.8 17525p 0 18475p 0 18525p 1.8 20475p 1.8 20525p 0 21475p 0 21525p 1.8 23475p 1.8 23525p 0 25475p 0 25525p 1.8 26475p 1.8 26525p 0 29475p 0 29525p 1.8 35475p 1.8 35525p 0 37475p 0 37525p 1.8 46475p 1.8 46525p 0 47475p 0 47525p 1.8 48475p 1.8 48525p 0 49475p 0 49525p 1.8 50475p 1.8 50525p 0 52475p 0 52525p 1.8 53475p 1.8 53525p 0 55475p 0 55525p 1.8 56475p 1.8 56525p 0 60475p 0 60525p 1.8 61475p 1.8 61525p 0 62475p 0 62525p 1.8 64475p 1.8 64525p 0 65475p 0 65525p 1.8 67475p 1.8 67525p 0 69475p 0 69525p 1.8 70475p 1.8 70525p 0 71475p 0 71525p 1.8 75475p 1.8 75525p 0 76475p 0 76525p 1.8 77475p 1.8 77525p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 80000p 0 2p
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
.meas tran v_qs0_20 find v(qs0) at=22900p
.meas tran v_qs1_20 find v(qs1) at=22900p
.meas tran v_qs2_20 find v(qs2) at=22900p
.meas tran v_qs3_20 find v(qs3) at=22900p
.meas tran v_qc4_20 find v(qc4) at=22900p
.meas tran v_qs0_21 find v(qs0) at=23900p
.meas tran v_qs1_21 find v(qs1) at=23900p
.meas tran v_qs2_21 find v(qs2) at=23900p
.meas tran v_qs3_21 find v(qs3) at=23900p
.meas tran v_qc4_21 find v(qc4) at=23900p
.meas tran v_qs0_22 find v(qs0) at=24900p
.meas tran v_qs1_22 find v(qs1) at=24900p
.meas tran v_qs2_22 find v(qs2) at=24900p
.meas tran v_qs3_22 find v(qs3) at=24900p
.meas tran v_qc4_22 find v(qc4) at=24900p
.meas tran v_qs0_23 find v(qs0) at=25900p
.meas tran v_qs1_23 find v(qs1) at=25900p
.meas tran v_qs2_23 find v(qs2) at=25900p
.meas tran v_qs3_23 find v(qs3) at=25900p
.meas tran v_qc4_23 find v(qc4) at=25900p
.meas tran v_qs0_24 find v(qs0) at=26900p
.meas tran v_qs1_24 find v(qs1) at=26900p
.meas tran v_qs2_24 find v(qs2) at=26900p
.meas tran v_qs3_24 find v(qs3) at=26900p
.meas tran v_qc4_24 find v(qc4) at=26900p
.meas tran v_qs0_25 find v(qs0) at=27900p
.meas tran v_qs1_25 find v(qs1) at=27900p
.meas tran v_qs2_25 find v(qs2) at=27900p
.meas tran v_qs3_25 find v(qs3) at=27900p
.meas tran v_qc4_25 find v(qc4) at=27900p
.meas tran v_qs0_26 find v(qs0) at=28900p
.meas tran v_qs1_26 find v(qs1) at=28900p
.meas tran v_qs2_26 find v(qs2) at=28900p
.meas tran v_qs3_26 find v(qs3) at=28900p
.meas tran v_qc4_26 find v(qc4) at=28900p
.meas tran v_qs0_27 find v(qs0) at=29900p
.meas tran v_qs1_27 find v(qs1) at=29900p
.meas tran v_qs2_27 find v(qs2) at=29900p
.meas tran v_qs3_27 find v(qs3) at=29900p
.meas tran v_qc4_27 find v(qc4) at=29900p
.meas tran v_qs0_28 find v(qs0) at=30900p
.meas tran v_qs1_28 find v(qs1) at=30900p
.meas tran v_qs2_28 find v(qs2) at=30900p
.meas tran v_qs3_28 find v(qs3) at=30900p
.meas tran v_qc4_28 find v(qc4) at=30900p
.meas tran v_qs0_29 find v(qs0) at=31900p
.meas tran v_qs1_29 find v(qs1) at=31900p
.meas tran v_qs2_29 find v(qs2) at=31900p
.meas tran v_qs3_29 find v(qs3) at=31900p
.meas tran v_qc4_29 find v(qc4) at=31900p
.meas tran v_qs0_30 find v(qs0) at=32900p
.meas tran v_qs1_30 find v(qs1) at=32900p
.meas tran v_qs2_30 find v(qs2) at=32900p
.meas tran v_qs3_30 find v(qs3) at=32900p
.meas tran v_qc4_30 find v(qc4) at=32900p
.meas tran v_qs0_31 find v(qs0) at=33900p
.meas tran v_qs1_31 find v(qs1) at=33900p
.meas tran v_qs2_31 find v(qs2) at=33900p
.meas tran v_qs3_31 find v(qs3) at=33900p
.meas tran v_qc4_31 find v(qc4) at=33900p
.meas tran v_qs0_32 find v(qs0) at=34900p
.meas tran v_qs1_32 find v(qs1) at=34900p
.meas tran v_qs2_32 find v(qs2) at=34900p
.meas tran v_qs3_32 find v(qs3) at=34900p
.meas tran v_qc4_32 find v(qc4) at=34900p
.meas tran v_qs0_33 find v(qs0) at=35900p
.meas tran v_qs1_33 find v(qs1) at=35900p
.meas tran v_qs2_33 find v(qs2) at=35900p
.meas tran v_qs3_33 find v(qs3) at=35900p
.meas tran v_qc4_33 find v(qc4) at=35900p
.meas tran v_qs0_34 find v(qs0) at=36900p
.meas tran v_qs1_34 find v(qs1) at=36900p
.meas tran v_qs2_34 find v(qs2) at=36900p
.meas tran v_qs3_34 find v(qs3) at=36900p
.meas tran v_qc4_34 find v(qc4) at=36900p
.meas tran v_qs0_35 find v(qs0) at=37900p
.meas tran v_qs1_35 find v(qs1) at=37900p
.meas tran v_qs2_35 find v(qs2) at=37900p
.meas tran v_qs3_35 find v(qs3) at=37900p
.meas tran v_qc4_35 find v(qc4) at=37900p
.meas tran v_qs0_36 find v(qs0) at=38900p
.meas tran v_qs1_36 find v(qs1) at=38900p
.meas tran v_qs2_36 find v(qs2) at=38900p
.meas tran v_qs3_36 find v(qs3) at=38900p
.meas tran v_qc4_36 find v(qc4) at=38900p
.meas tran v_qs0_37 find v(qs0) at=39900p
.meas tran v_qs1_37 find v(qs1) at=39900p
.meas tran v_qs2_37 find v(qs2) at=39900p
.meas tran v_qs3_37 find v(qs3) at=39900p
.meas tran v_qc4_37 find v(qc4) at=39900p
.meas tran v_qs0_38 find v(qs0) at=40900p
.meas tran v_qs1_38 find v(qs1) at=40900p
.meas tran v_qs2_38 find v(qs2) at=40900p
.meas tran v_qs3_38 find v(qs3) at=40900p
.meas tran v_qc4_38 find v(qc4) at=40900p
.meas tran v_qs0_39 find v(qs0) at=41900p
.meas tran v_qs1_39 find v(qs1) at=41900p
.meas tran v_qs2_39 find v(qs2) at=41900p
.meas tran v_qs3_39 find v(qs3) at=41900p
.meas tran v_qc4_39 find v(qc4) at=41900p
.meas tran v_qs0_40 find v(qs0) at=42900p
.meas tran v_qs1_40 find v(qs1) at=42900p
.meas tran v_qs2_40 find v(qs2) at=42900p
.meas tran v_qs3_40 find v(qs3) at=42900p
.meas tran v_qc4_40 find v(qc4) at=42900p
.meas tran v_qs0_41 find v(qs0) at=43900p
.meas tran v_qs1_41 find v(qs1) at=43900p
.meas tran v_qs2_41 find v(qs2) at=43900p
.meas tran v_qs3_41 find v(qs3) at=43900p
.meas tran v_qc4_41 find v(qc4) at=43900p
.meas tran v_qs0_42 find v(qs0) at=44900p
.meas tran v_qs1_42 find v(qs1) at=44900p
.meas tran v_qs2_42 find v(qs2) at=44900p
.meas tran v_qs3_42 find v(qs3) at=44900p
.meas tran v_qc4_42 find v(qc4) at=44900p
.meas tran v_qs0_43 find v(qs0) at=45900p
.meas tran v_qs1_43 find v(qs1) at=45900p
.meas tran v_qs2_43 find v(qs2) at=45900p
.meas tran v_qs3_43 find v(qs3) at=45900p
.meas tran v_qc4_43 find v(qc4) at=45900p
.meas tran v_qs0_44 find v(qs0) at=46900p
.meas tran v_qs1_44 find v(qs1) at=46900p
.meas tran v_qs2_44 find v(qs2) at=46900p
.meas tran v_qs3_44 find v(qs3) at=46900p
.meas tran v_qc4_44 find v(qc4) at=46900p
.meas tran v_qs0_45 find v(qs0) at=47900p
.meas tran v_qs1_45 find v(qs1) at=47900p
.meas tran v_qs2_45 find v(qs2) at=47900p
.meas tran v_qs3_45 find v(qs3) at=47900p
.meas tran v_qc4_45 find v(qc4) at=47900p
.meas tran v_qs0_46 find v(qs0) at=48900p
.meas tran v_qs1_46 find v(qs1) at=48900p
.meas tran v_qs2_46 find v(qs2) at=48900p
.meas tran v_qs3_46 find v(qs3) at=48900p
.meas tran v_qc4_46 find v(qc4) at=48900p
.meas tran v_qs0_47 find v(qs0) at=49900p
.meas tran v_qs1_47 find v(qs1) at=49900p
.meas tran v_qs2_47 find v(qs2) at=49900p
.meas tran v_qs3_47 find v(qs3) at=49900p
.meas tran v_qc4_47 find v(qc4) at=49900p
.meas tran v_qs0_48 find v(qs0) at=50900p
.meas tran v_qs1_48 find v(qs1) at=50900p
.meas tran v_qs2_48 find v(qs2) at=50900p
.meas tran v_qs3_48 find v(qs3) at=50900p
.meas tran v_qc4_48 find v(qc4) at=50900p
.meas tran v_qs0_49 find v(qs0) at=51900p
.meas tran v_qs1_49 find v(qs1) at=51900p
.meas tran v_qs2_49 find v(qs2) at=51900p
.meas tran v_qs3_49 find v(qs3) at=51900p
.meas tran v_qc4_49 find v(qc4) at=51900p
.meas tran v_qs0_50 find v(qs0) at=52900p
.meas tran v_qs1_50 find v(qs1) at=52900p
.meas tran v_qs2_50 find v(qs2) at=52900p
.meas tran v_qs3_50 find v(qs3) at=52900p
.meas tran v_qc4_50 find v(qc4) at=52900p
.meas tran v_qs0_51 find v(qs0) at=53900p
.meas tran v_qs1_51 find v(qs1) at=53900p
.meas tran v_qs2_51 find v(qs2) at=53900p
.meas tran v_qs3_51 find v(qs3) at=53900p
.meas tran v_qc4_51 find v(qc4) at=53900p
.meas tran v_qs0_52 find v(qs0) at=54900p
.meas tran v_qs1_52 find v(qs1) at=54900p
.meas tran v_qs2_52 find v(qs2) at=54900p
.meas tran v_qs3_52 find v(qs3) at=54900p
.meas tran v_qc4_52 find v(qc4) at=54900p
.meas tran v_qs0_53 find v(qs0) at=55900p
.meas tran v_qs1_53 find v(qs1) at=55900p
.meas tran v_qs2_53 find v(qs2) at=55900p
.meas tran v_qs3_53 find v(qs3) at=55900p
.meas tran v_qc4_53 find v(qc4) at=55900p
.meas tran v_qs0_54 find v(qs0) at=56900p
.meas tran v_qs1_54 find v(qs1) at=56900p
.meas tran v_qs2_54 find v(qs2) at=56900p
.meas tran v_qs3_54 find v(qs3) at=56900p
.meas tran v_qc4_54 find v(qc4) at=56900p
.meas tran v_qs0_55 find v(qs0) at=57900p
.meas tran v_qs1_55 find v(qs1) at=57900p
.meas tran v_qs2_55 find v(qs2) at=57900p
.meas tran v_qs3_55 find v(qs3) at=57900p
.meas tran v_qc4_55 find v(qc4) at=57900p
.meas tran v_qs0_56 find v(qs0) at=58900p
.meas tran v_qs1_56 find v(qs1) at=58900p
.meas tran v_qs2_56 find v(qs2) at=58900p
.meas tran v_qs3_56 find v(qs3) at=58900p
.meas tran v_qc4_56 find v(qc4) at=58900p
.meas tran v_qs0_57 find v(qs0) at=59900p
.meas tran v_qs1_57 find v(qs1) at=59900p
.meas tran v_qs2_57 find v(qs2) at=59900p
.meas tran v_qs3_57 find v(qs3) at=59900p
.meas tran v_qc4_57 find v(qc4) at=59900p
.meas tran v_qs0_58 find v(qs0) at=60900p
.meas tran v_qs1_58 find v(qs1) at=60900p
.meas tran v_qs2_58 find v(qs2) at=60900p
.meas tran v_qs3_58 find v(qs3) at=60900p
.meas tran v_qc4_58 find v(qc4) at=60900p
.meas tran v_qs0_59 find v(qs0) at=61900p
.meas tran v_qs1_59 find v(qs1) at=61900p
.meas tran v_qs2_59 find v(qs2) at=61900p
.meas tran v_qs3_59 find v(qs3) at=61900p
.meas tran v_qc4_59 find v(qc4) at=61900p
.meas tran v_qs0_60 find v(qs0) at=62900p
.meas tran v_qs1_60 find v(qs1) at=62900p
.meas tran v_qs2_60 find v(qs2) at=62900p
.meas tran v_qs3_60 find v(qs3) at=62900p
.meas tran v_qc4_60 find v(qc4) at=62900p
.meas tran v_qs0_61 find v(qs0) at=63900p
.meas tran v_qs1_61 find v(qs1) at=63900p
.meas tran v_qs2_61 find v(qs2) at=63900p
.meas tran v_qs3_61 find v(qs3) at=63900p
.meas tran v_qc4_61 find v(qc4) at=63900p
.meas tran v_qs0_62 find v(qs0) at=64900p
.meas tran v_qs1_62 find v(qs1) at=64900p
.meas tran v_qs2_62 find v(qs2) at=64900p
.meas tran v_qs3_62 find v(qs3) at=64900p
.meas tran v_qc4_62 find v(qc4) at=64900p
.meas tran v_qs0_63 find v(qs0) at=65900p
.meas tran v_qs1_63 find v(qs1) at=65900p
.meas tran v_qs2_63 find v(qs2) at=65900p
.meas tran v_qs3_63 find v(qs3) at=65900p
.meas tran v_qc4_63 find v(qc4) at=65900p
.meas tran v_qs0_64 find v(qs0) at=66900p
.meas tran v_qs1_64 find v(qs1) at=66900p
.meas tran v_qs2_64 find v(qs2) at=66900p
.meas tran v_qs3_64 find v(qs3) at=66900p
.meas tran v_qc4_64 find v(qc4) at=66900p
.meas tran v_qs0_65 find v(qs0) at=67900p
.meas tran v_qs1_65 find v(qs1) at=67900p
.meas tran v_qs2_65 find v(qs2) at=67900p
.meas tran v_qs3_65 find v(qs3) at=67900p
.meas tran v_qc4_65 find v(qc4) at=67900p
.meas tran v_qs0_66 find v(qs0) at=68900p
.meas tran v_qs1_66 find v(qs1) at=68900p
.meas tran v_qs2_66 find v(qs2) at=68900p
.meas tran v_qs3_66 find v(qs3) at=68900p
.meas tran v_qc4_66 find v(qc4) at=68900p
.meas tran v_qs0_67 find v(qs0) at=69900p
.meas tran v_qs1_67 find v(qs1) at=69900p
.meas tran v_qs2_67 find v(qs2) at=69900p
.meas tran v_qs3_67 find v(qs3) at=69900p
.meas tran v_qc4_67 find v(qc4) at=69900p
.meas tran v_qs0_68 find v(qs0) at=70900p
.meas tran v_qs1_68 find v(qs1) at=70900p
.meas tran v_qs2_68 find v(qs2) at=70900p
.meas tran v_qs3_68 find v(qs3) at=70900p
.meas tran v_qc4_68 find v(qc4) at=70900p
.meas tran v_qs0_69 find v(qs0) at=71900p
.meas tran v_qs1_69 find v(qs1) at=71900p
.meas tran v_qs2_69 find v(qs2) at=71900p
.meas tran v_qs3_69 find v(qs3) at=71900p
.meas tran v_qc4_69 find v(qc4) at=71900p
.meas tran v_qs0_70 find v(qs0) at=72900p
.meas tran v_qs1_70 find v(qs1) at=72900p
.meas tran v_qs2_70 find v(qs2) at=72900p
.meas tran v_qs3_70 find v(qs3) at=72900p
.meas tran v_qc4_70 find v(qc4) at=72900p
.meas tran v_qs0_71 find v(qs0) at=73900p
.meas tran v_qs1_71 find v(qs1) at=73900p
.meas tran v_qs2_71 find v(qs2) at=73900p
.meas tran v_qs3_71 find v(qs3) at=73900p
.meas tran v_qc4_71 find v(qc4) at=73900p
.meas tran v_qs0_72 find v(qs0) at=74900p
.meas tran v_qs1_72 find v(qs1) at=74900p
.meas tran v_qs2_72 find v(qs2) at=74900p
.meas tran v_qs3_72 find v(qs3) at=74900p
.meas tran v_qc4_72 find v(qc4) at=74900p
.meas tran v_qs0_73 find v(qs0) at=75900p
.meas tran v_qs1_73 find v(qs1) at=75900p
.meas tran v_qs2_73 find v(qs2) at=75900p
.meas tran v_qs3_73 find v(qs3) at=75900p
.meas tran v_qc4_73 find v(qc4) at=75900p
.meas tran v_qs0_74 find v(qs0) at=76900p
.meas tran v_qs1_74 find v(qs1) at=76900p
.meas tran v_qs2_74 find v(qs2) at=76900p
.meas tran v_qs3_74 find v(qs3) at=76900p
.meas tran v_qc4_74 find v(qc4) at=76900p
.meas tran v_qs0_75 find v(qs0) at=77900p
.meas tran v_qs1_75 find v(qs1) at=77900p
.meas tran v_qs2_75 find v(qs2) at=77900p
.meas tran v_qs3_75 find v(qs3) at=77900p
.meas tran v_qc4_75 find v(qc4) at=77900p
.meas tran v_qs0_76 find v(qs0) at=78900p
.meas tran v_qs1_76 find v(qs1) at=78900p
.meas tran v_qs2_76 find v(qs2) at=78900p
.meas tran v_qs3_76 find v(qs3) at=78900p
.meas tran v_qc4_76 find v(qc4) at=78900p
.meas tran v_qs0_77 find v(qs0) at=79900p
.meas tran v_qs1_77 find v(qs1) at=79900p
.meas tran v_qs2_77 find v(qs2) at=79900p
.meas tran v_qs3_77 find v(qs3) at=79900p
.meas tran v_qc4_77 find v(qc4) at=79900p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_ar3_1 when v(xdut.ar3)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_br0_1 when v(xdut.br0)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=2000p to=3100p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=2000p to=3100p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=2000p to=3100p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=2000p to=3100p
.meas tran tq_ar0_2 when v(xdut.ar0)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_ar2_2 when v(xdut.ar2)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_ar3_2 when v(xdut.ar3)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_br0_2 when v(xdut.br0)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_br3_2 when v(xdut.br3)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=3000p to=4100p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=3000p to=4100p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=3000p to=4100p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=3000p to=4100p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_ar2_3 when v(xdut.ar2)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_cr_3 when v(xdut.cr)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=4000p to=5100p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=4000p to=5100p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=4000p to=5100p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=4000p to=5100p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_br1_4 when v(xdut.br1)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_br2_4 when v(xdut.br2)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=5000p to=6100p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=5000p to=6100p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=5000p to=6100p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=5000p to=6100p
.meas tran tq_ar2_5 when v(xdut.ar2)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_ar3_5 when v(xdut.ar3)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_br0_5 when v(xdut.br0)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_br2_5 when v(xdut.br2)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_br3_5 when v(xdut.br3)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=6000p to=7100p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=6000p to=7100p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=6000p to=7100p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=6000p to=7100p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar3_6 when v(xdut.ar3)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br1_6 when v(xdut.br1)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_cr_6 when v(xdut.cr)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=7000p to=8100p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=7000p to=8100p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=7000p to=8100p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=7000p to=8100p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_ar2_7 when v(xdut.ar2)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_br1_7 when v(xdut.br1)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_br2_7 when v(xdut.br2)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=8000p to=9100p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=8000p to=9100p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=8000p to=9100p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=8000p to=9100p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br1_8 when v(xdut.br1)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=9000p to=10100p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=9000p to=10100p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=9000p to=10100p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=9000p to=10100p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_br1_9 when v(xdut.br1)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=10000p to=11100p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=10000p to=11100p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=10000p to=11100p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=10000p to=11100p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_ar2_10 when v(xdut.ar2)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_ar3_10 when v(xdut.ar3)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=11000p to=12100p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=11000p to=12100p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=11000p to=12100p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=11000p to=12100p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=12000p to=13100p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=12000p to=13100p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=12000p to=13100p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=12000p to=13100p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_ar2_12 when v(xdut.ar2)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=13000p to=14100p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=13000p to=14100p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=13000p to=14100p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=13000p to=14100p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_ar3_13 when v(xdut.ar3)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_br0_13 when v(xdut.br0)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=14000p to=15100p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=14000p to=15100p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=14000p to=15100p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=14000p to=15100p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=15000p to=16100p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=15000p to=16100p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=15000p to=16100p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=15000p to=16100p
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_br3_15 when v(xdut.br3)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=16000p to=17100p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=16000p to=17100p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=16000p to=17100p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=16000p to=17100p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=17000p to=18100p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=17000p to=18100p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=17000p to=18100p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=17000p to=18100p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_br3_17 when v(xdut.br3)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=18000p to=19100p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=18000p to=19100p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=18000p to=19100p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=18000p to=19100p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=19000p to=20100p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=19000p to=20100p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=19000p to=20100p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=19000p to=20100p
.meas tran tq_ar0_19 when v(xdut.ar0)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br0_19 when v(xdut.br0)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=20000p to=21100p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=20000p to=21100p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=20000p to=21100p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=20000p to=21100p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_br0_20 when v(xdut.br0)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_br2_20 when v(xdut.br2)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_cr_20 when v(xdut.cr)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=21000p to=22100p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=21000p to=22100p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=21000p to=22100p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=21000p to=22100p
.meas tran tq_ar0_21 when v(xdut.ar0)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_br2_21 when v(xdut.br2)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=22000p to=23100p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=22000p to=23100p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=22000p to=23100p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=22000p to=23100p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=23000p to=24100p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=23000p to=24100p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=23000p to=24100p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=23000p to=24100p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_br1_23 when v(xdut.br1)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_cr_23 when v(xdut.cr)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=24000p to=25100p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=24000p to=25100p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=24000p to=25100p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=24000p to=25100p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_br1_24 when v(xdut.br1)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=25000p to=26100p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=25000p to=26100p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=25000p to=26100p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=25000p to=26100p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=26000p to=27100p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=26000p to=27100p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=26000p to=27100p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=26000p to=27100p
.meas tran tq_cr_26 when v(xdut.cr)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=27000p to=28100p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=27000p to=28100p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=27000p to=28100p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=27000p to=28100p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=28000p to=29100p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=28000p to=29100p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=28000p to=29100p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=28000p to=29100p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=29000p to=30100p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=29000p to=30100p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=29000p to=30100p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=29000p to=30100p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_cr_29 when v(xdut.cr)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=30000p to=31100p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=30000p to=31100p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=30000p to=31100p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=30000p to=31100p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=31000p to=32100p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=31000p to=32100p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=31000p to=32100p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=31000p to=32100p
.meas tran tq_ar0_31 when v(xdut.ar0)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=32000p to=33100p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=32000p to=33100p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=32000p to=33100p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=32000p to=33100p
.meas tran tq_ar0_32 when v(xdut.ar0)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=33000p to=34100p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=33000p to=34100p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=33000p to=34100p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=33000p to=34100p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=34000p to=35100p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=34000p to=35100p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=34000p to=35100p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=34000p to=35100p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=35000p to=36100p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=35000p to=36100p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=35000p to=36100p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=35000p to=36100p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_cr_35 when v(xdut.cr)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=36000p to=37100p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=36000p to=37100p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=36000p to=37100p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=36000p to=37100p
.meas tran tq_br1_36 when v(xdut.br1)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=37000p to=38100p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=37000p to=38100p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=37000p to=38100p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=37000p to=38100p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_cr_37 when v(xdut.cr)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=38000p to=39100p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=38000p to=39100p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=38000p to=39100p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=38000p to=39100p
.meas tran tq_ar1_38 when v(xdut.ar1)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=39000p to=40100p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=39000p to=40100p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=39000p to=40100p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=39000p to=40100p
.meas tran tq_ar1_39 when v(xdut.ar1)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=40000p to=41100p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=40000p to=41100p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=40000p to=41100p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=40000p to=41100p
.meas tran tq_ar1_40 when v(xdut.ar1)=0.9 cross=1 from=41000p to=42100p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=41000p to=42100p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=41000p to=42100p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=41000p to=42100p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=41000p to=42100p
.meas tran tq_ar2_41 when v(xdut.ar2)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=42000p to=43100p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=42000p to=43100p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=42000p to=43100p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=42000p to=43100p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=43000p to=44100p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=43000p to=44100p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=43000p to=44100p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=43000p to=44100p
.meas tran tq_ar2_43 when v(xdut.ar2)=0.9 cross=1 from=44000p to=45100p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=44000p to=45100p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=44000p to=45100p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=44000p to=45100p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=44000p to=45100p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=45000p to=46100p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=45000p to=46100p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=45000p to=46100p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=45000p to=46100p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=46000p to=47100p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=46000p to=47100p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=46000p to=47100p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=46000p to=47100p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=47000p to=48100p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=47000p to=48100p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=47000p to=48100p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=47000p to=48100p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_ar2_47 when v(xdut.ar2)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_ar3_47 when v(xdut.ar3)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=48000p to=49100p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=48000p to=49100p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=48000p to=49100p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=48000p to=49100p
.meas tran tq_ar0_48 when v(xdut.ar0)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_ar1_48 when v(xdut.ar1)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_ar3_48 when v(xdut.ar3)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_cr_48 when v(xdut.cr)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=49000p to=50100p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=49000p to=50100p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=49000p to=50100p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=49000p to=50100p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_ar1_49 when v(xdut.ar1)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br0_49 when v(xdut.br0)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br2_49 when v(xdut.br2)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_cr_49 when v(xdut.cr)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=50000p to=51100p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=50000p to=51100p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=50000p to=51100p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=50000p to=51100p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_ar1_50 when v(xdut.ar1)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_ar3_50 when v(xdut.ar3)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=51000p to=52100p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=51000p to=52100p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=51000p to=52100p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=51000p to=52100p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_br1_51 when v(xdut.br1)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=52000p to=53100p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=52000p to=53100p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=52000p to=53100p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=52000p to=53100p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_ar1_52 when v(xdut.ar1)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_ar2_52 when v(xdut.ar2)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_ar3_52 when v(xdut.ar3)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=53000p to=54100p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=53000p to=54100p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=53000p to=54100p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=53000p to=54100p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar1_53 when v(xdut.ar1)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br2_53 when v(xdut.br2)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=54000p to=55100p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=54000p to=55100p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=54000p to=55100p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=54000p to=55100p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_ar2_54 when v(xdut.ar2)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_br2_54 when v(xdut.br2)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=55000p to=56100p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=55000p to=56100p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=55000p to=56100p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=55000p to=56100p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=56000p to=57100p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=56000p to=57100p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=56000p to=57100p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=56000p to=57100p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=57000p to=58100p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=57000p to=58100p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=57000p to=58100p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=57000p to=58100p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=58000p to=59100p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=58000p to=59100p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=58000p to=59100p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=58000p to=59100p
.meas tran tq_ar0_58 when v(xdut.ar0)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=59000p to=60100p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=59000p to=60100p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=59000p to=60100p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=59000p to=60100p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_ar3_59 when v(xdut.ar3)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br0_59 when v(xdut.br0)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_br3_59 when v(xdut.br3)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=60000p to=61100p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=60000p to=61100p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=60000p to=61100p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=60000p to=61100p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=61000p to=62100p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=61000p to=62100p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=61000p to=62100p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=61000p to=62100p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=62000p to=63100p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=62000p to=63100p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=62000p to=63100p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=62000p to=63100p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_ar1_62 when v(xdut.ar1)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_br1_62 when v(xdut.br1)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=63000p to=64100p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=63000p to=64100p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=63000p to=64100p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=63000p to=64100p
.meas tran tq_ar1_63 when v(xdut.ar1)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_ar3_63 when v(xdut.ar3)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_br2_63 when v(xdut.br2)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_br3_63 when v(xdut.br3)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=64000p to=65100p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=64000p to=65100p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=64000p to=65100p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=64000p to=65100p
.meas tran tq_ar2_64 when v(xdut.ar2)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_br1_64 when v(xdut.br1)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=65000p to=66100p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=65000p to=66100p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=65000p to=66100p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=65000p to=66100p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_br2_65 when v(xdut.br2)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=66000p to=67100p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=66000p to=67100p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=66000p to=67100p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=66000p to=67100p
.meas tran tq_ar0_66 when v(xdut.ar0)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=67000p to=68100p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=67000p to=68100p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=67000p to=68100p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=67000p to=68100p
.meas tran tq_ar1_67 when v(xdut.ar1)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=68000p to=69100p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=68000p to=69100p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=68000p to=69100p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=68000p to=69100p
.meas tran tq_ar0_68 when v(xdut.ar0)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_br3_68 when v(xdut.br3)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=69000p to=70100p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=69000p to=70100p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=69000p to=70100p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=69000p to=70100p
.meas tran tq_ar0_69 when v(xdut.ar0)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_ar2_69 when v(xdut.ar2)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_br2_69 when v(xdut.br2)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=70000p to=71100p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=70000p to=71100p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=70000p to=71100p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=70000p to=71100p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_br3_70 when v(xdut.br3)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=71000p to=72100p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=71000p to=72100p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=71000p to=72100p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=71000p to=72100p
.meas tran tq_ar1_71 when v(xdut.ar1)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_br0_71 when v(xdut.br0)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_br3_71 when v(xdut.br3)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_cr_71 when v(xdut.cr)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=72000p to=73100p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=72000p to=73100p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=72000p to=73100p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=72000p to=73100p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=73000p to=74100p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=73000p to=74100p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=73000p to=74100p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=73000p to=74100p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_ar2_73 when v(xdut.ar2)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=74000p to=75100p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=74000p to=75100p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=74000p to=75100p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=74000p to=75100p
.meas tran tq_ar0_74 when v(xdut.ar0)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_ar2_74 when v(xdut.ar2)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=75000p to=76100p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=75000p to=76100p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=75000p to=76100p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=75000p to=76100p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_br0_75 when v(xdut.br0)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=76000p to=77100p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=76000p to=77100p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=76000p to=77100p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=76000p to=77100p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_br2_76 when v(xdut.br2)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=77000p to=78100p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=77000p to=78100p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=77000p to=78100p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=77000p to=78100p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=78000p to=79100p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=78000p to=79100p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=78000p to=79100p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=78000p to=79100p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=78000p to=79100p
.end
