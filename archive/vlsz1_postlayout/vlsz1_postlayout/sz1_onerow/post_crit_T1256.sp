* post_crit_T1256.sp : POST-LAYOUT (extracted) 12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors. Clock period 1256 ps, 78 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): 7A0 B31 6A0 3B1 7C0 B31 6D0 B31 7C1 B21 5E1 3A1 E31 3A1 2E0 B31 E71 3B0 6F1 B21 A70 B31 F11 D20 F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 F20 F00 D01 F01 D01 B01 F01 B01 701 F01 701 000 F01 000 FF1 000 5A0 A51 5A0 0F0 0F1 0F0 1F0 0F0 F00 F01 F00 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 578p 1256p)
Va0 a0 0 PWL(0 1.8 2859p 1.8 2909p 0 4115p 0 4165p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 15419p 1.8 15469p 0 16675p 0 16725p 1.8 17931p 1.8 17981p 0 19187p 0 19237p 1.8 20443p 1.8 20493p 0 21699p 0 21749p 1.8 22955p 1.8 23005p 0 24211p 0 24261p 1.8 25467p 1.8 25517p 0 26723p 0 26773p 1.8 36771p 1.8 36821p 0 38027p 0 38077p 1.8 39283p 1.8 39333p 0 40539p 0 40589p 1.8 41795p 1.8 41845p 0 43051p 0 43101p 1.8 58123p 1.8 58173p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 64403p 0 64453p 1.8 65659p 1.8 65709p 0 66915p 0 66965p 1.8 68171p 1.8 68221p 0 71939p 0 71989p 1.8 73195p 1.8 73245p 0 74451p 0 74501p 1.8 78219p 1.8 78269p 0 83243p 0 83293p 1.8 85755p 1.8 85805p 0 87011p 0 87061p 1.8 88267p 1.8 88317p 0 90779p 0 90829p 1.8 93291p 1.8 93341p 0 95803p 0 95853p 1.8)
Va1 a1 0 PWL(0 1.8 12907p 1.8 12957p 0 14163p 0 14213p 1.8 29235p 1.8 29285p 0 30491p 0 30541p 1.8 46819p 1.8 46869p 0 48075p 0 48125p 1.8 49331p 1.8 49381p 0 50587p 0 50637p 1.8 58123p 1.8 58173p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 74451p 0 74501p 1.8 78219p 1.8 78269p 0 79475p 0 79525p 1.8 84499p 1.8 84549p 0 85755p 0 85805p 1.8 87011p 1.8 87061p 0 88267p 0 88317p 1.8 89523p 1.8 89573p 0 90779p 0 90829p 1.8 92035p 1.8 92085p 0 93291p 0 93341p 1.8 94547p 1.8 94597p 0)
Va2 a2 0 PWL(0 1.8 1603p 1.8 1653p 0 2859p 0 2909p 1.8 4115p 1.8 4165p 0 5371p 0 5421p 1.8 6627p 1.8 6677p 0 7883p 0 7933p 1.8 9139p 1.8 9189p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 12907p 0 12957p 1.8 14163p 1.8 14213p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0 27979p 0 28029p 1.8 50587p 1.8 50637p 0 51843p 0 51893p 1.8 53099p 1.8 53149p 0 54355p 0 54405p 1.8 58123p 1.8 58173p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 64403p 0 64453p 1.8 65659p 1.8 65709p 0 66915p 0 66965p 1.8 68171p 1.8 68221p 0 74451p 0 74501p 1.8 78219p 1.8 78269p 0 79475p 0 79525p 1.8 80731p 1.8 80781p 0 81987p 0 82037p 1.8 83243p 1.8 83293p 0 84499p 0 84549p 1.8 87011p 1.8 87061p 0 88267p 0 88317p 1.8 89523p 1.8 89573p 0 90779p 0 90829p 1.8 92035p 1.8 92085p 0 93291p 0 93341p 1.8 97059p 1.8 97109p 0)
Va3 a3 0 PWL(0 0 1603p 0 1653p 1.8 2859p 1.8 2909p 0 6627p 0 6677p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 10395p 1.8 10445p 0 11651p 0 11701p 1.8 12907p 1.8 12957p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 19187p 0 19237p 1.8 21699p 1.8 21749p 0 24211p 0 24261p 1.8 54355p 1.8 54405p 0 55611p 0 55661p 1.8 56867p 1.8 56917p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 74451p 0 74501p 1.8 79475p 1.8 79525p 0 80731p 0 80781p 1.8 83243p 1.8 83293p 0 88267p 0 88317p 1.8 89523p 1.8 89573p 0 95803p 0 95853p 1.8 97059p 1.8 97109p 0)
Vb0 b0 0 PWL(0 0 1603p 0 1653p 1.8 2859p 1.8 2909p 0 4115p 0 4165p 1.8 5371p 1.8 5421p 0 6627p 0 6677p 1.8 10395p 1.8 10445p 0 15419p 0 15469p 1.8 16675p 1.8 16725p 0 19187p 0 19237p 1.8 24211p 1.8 24261p 0 25467p 0 25517p 1.8 29235p 1.8 29285p 0 34259p 0 34309p 1.8 35515p 1.8 35565p 0 40539p 0 40589p 1.8 44307p 1.8 44357p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 68171p 0 68221p 1.8 74451p 1.8 74501p 0 84499p 0 84549p 1.8 89523p 1.8 89573p 0 94547p 0 94597p 1.8)
Vb1 b1 0 PWL(0 1.8 5371p 1.8 5421p 0 6627p 0 6677p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 10395p 1.8 10445p 0 11651p 0 11701p 1.8 27979p 1.8 28029p 0 29235p 0 29285p 1.8 30491p 1.8 30541p 0 44307p 0 44357p 1.8 45563p 1.8 45613p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 64403p 0 64453p 1.8 65659p 1.8 65709p 0 66915p 0 66965p 1.8 74451p 1.8 74501p 0 78219p 0 78269p 1.8 80731p 1.8 80781p 0 81987p 0 82037p 1.8 87011p 1.8 87061p 0 90779p 0 90829p 1.8)
Vb2 b2 0 PWL(0 0 5371p 0 5421p 1.8 6627p 1.8 6677p 0 7883p 0 7933p 1.8 9139p 1.8 9189p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 12907p 0 12957p 1.8 14163p 1.8 14213p 0 17931p 0 17981p 1.8 19187p 1.8 19237p 0 20443p 0 20493p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 24211p 1.8 24261p 0 25467p 0 25517p 1.8 26723p 1.8 26773p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 68171p 0 68221p 1.8 74451p 1.8 74501p 0 78219p 0 78269p 1.8 79475p 1.8 79525p 0 81987p 0 82037p 1.8 87011p 1.8 87061p 0 95803p 0 95853p 1.8 97059p 1.8 97109p 0)
Vb3 b3 0 PWL(0 1.8 1603p 1.8 1653p 0 2859p 0 2909p 1.8 6627p 1.8 6677p 0 7883p 0 7933p 1.8 9139p 1.8 9189p 0 10395p 0 10445p 1.8 11651p 1.8 11701p 0 12907p 0 12957p 1.8 15419p 1.8 15469p 0 16675p 0 16725p 1.8 19187p 1.8 19237p 0 21699p 0 21749p 1.8 24211p 1.8 24261p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 64403p 0 64453p 1.8 65659p 1.8 65709p 0 66915p 0 66965p 1.8 74451p 1.8 74501p 0 79475p 0 79525p 1.8 80731p 1.8 80781p 0 81987p 0 82037p 1.8 85755p 1.8 85805p 0 88267p 0 88317p 1.8 89523p 1.8 89573p 0 90779p 0 90829p 1.8)
Vc0 c0 0 PWL(0 0 1603p 0 1653p 1.8 2859p 1.8 2909p 0 4115p 0 4165p 1.8 5371p 1.8 5421p 0 6627p 0 6677p 1.8 7883p 1.8 7933p 0 9139p 0 9189p 1.8 17931p 1.8 17981p 0 19187p 0 19237p 1.8 21699p 1.8 21749p 0 22955p 0 23005p 1.8 25467p 1.8 25517p 0 26723p 0 26773p 1.8 29235p 1.8 29285p 0 31747p 0 31797p 1.8 33003p 1.8 33053p 0 36771p 0 36821p 1.8 44307p 1.8 44357p 0 46819p 0 46869p 1.8 58123p 1.8 58173p 0 59379p 0 59429p 1.8 60635p 1.8 60685p 0 61891p 0 61941p 1.8 63147p 1.8 63197p 0 65659p 0 65709p 1.8 66915p 1.8 66965p 0 69427p 0 69477p 1.8 70683p 1.8 70733p 0 75707p 0 75757p 1.8 76963p 1.8 77013p 0 78219p 0 78269p 1.8 80731p 1.8 80781p 0 81987p 0 82037p 1.8 84499p 1.8 84549p 0 87011p 0 87061p 1.8 88267p 1.8 88317p 0 89523p 0 89573p 1.8 94547p 1.8 94597p 0 95803p 0 95853p 1.8 97059p 1.8 97109p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 100224p 0 2p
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
.meas tran v_qs0_20 find v(qs0) at=28506.4p
.meas tran v_qs1_20 find v(qs1) at=28506.4p
.meas tran v_qs2_20 find v(qs2) at=28506.4p
.meas tran v_qs3_20 find v(qs3) at=28506.4p
.meas tran v_qc4_20 find v(qc4) at=28506.4p
.meas tran v_qs0_21 find v(qs0) at=29762.4p
.meas tran v_qs1_21 find v(qs1) at=29762.4p
.meas tran v_qs2_21 find v(qs2) at=29762.4p
.meas tran v_qs3_21 find v(qs3) at=29762.4p
.meas tran v_qc4_21 find v(qc4) at=29762.4p
.meas tran v_qs0_22 find v(qs0) at=31018.4p
.meas tran v_qs1_22 find v(qs1) at=31018.4p
.meas tran v_qs2_22 find v(qs2) at=31018.4p
.meas tran v_qs3_22 find v(qs3) at=31018.4p
.meas tran v_qc4_22 find v(qc4) at=31018.4p
.meas tran v_qs0_23 find v(qs0) at=32274.4p
.meas tran v_qs1_23 find v(qs1) at=32274.4p
.meas tran v_qs2_23 find v(qs2) at=32274.4p
.meas tran v_qs3_23 find v(qs3) at=32274.4p
.meas tran v_qc4_23 find v(qc4) at=32274.4p
.meas tran v_qs0_24 find v(qs0) at=33530.4p
.meas tran v_qs1_24 find v(qs1) at=33530.4p
.meas tran v_qs2_24 find v(qs2) at=33530.4p
.meas tran v_qs3_24 find v(qs3) at=33530.4p
.meas tran v_qc4_24 find v(qc4) at=33530.4p
.meas tran v_qs0_25 find v(qs0) at=34786.4p
.meas tran v_qs1_25 find v(qs1) at=34786.4p
.meas tran v_qs2_25 find v(qs2) at=34786.4p
.meas tran v_qs3_25 find v(qs3) at=34786.4p
.meas tran v_qc4_25 find v(qc4) at=34786.4p
.meas tran v_qs0_26 find v(qs0) at=36042.4p
.meas tran v_qs1_26 find v(qs1) at=36042.4p
.meas tran v_qs2_26 find v(qs2) at=36042.4p
.meas tran v_qs3_26 find v(qs3) at=36042.4p
.meas tran v_qc4_26 find v(qc4) at=36042.4p
.meas tran v_qs0_27 find v(qs0) at=37298.4p
.meas tran v_qs1_27 find v(qs1) at=37298.4p
.meas tran v_qs2_27 find v(qs2) at=37298.4p
.meas tran v_qs3_27 find v(qs3) at=37298.4p
.meas tran v_qc4_27 find v(qc4) at=37298.4p
.meas tran v_qs0_28 find v(qs0) at=38554.4p
.meas tran v_qs1_28 find v(qs1) at=38554.4p
.meas tran v_qs2_28 find v(qs2) at=38554.4p
.meas tran v_qs3_28 find v(qs3) at=38554.4p
.meas tran v_qc4_28 find v(qc4) at=38554.4p
.meas tran v_qs0_29 find v(qs0) at=39810.4p
.meas tran v_qs1_29 find v(qs1) at=39810.4p
.meas tran v_qs2_29 find v(qs2) at=39810.4p
.meas tran v_qs3_29 find v(qs3) at=39810.4p
.meas tran v_qc4_29 find v(qc4) at=39810.4p
.meas tran v_qs0_30 find v(qs0) at=41066.4p
.meas tran v_qs1_30 find v(qs1) at=41066.4p
.meas tran v_qs2_30 find v(qs2) at=41066.4p
.meas tran v_qs3_30 find v(qs3) at=41066.4p
.meas tran v_qc4_30 find v(qc4) at=41066.4p
.meas tran v_qs0_31 find v(qs0) at=42322.4p
.meas tran v_qs1_31 find v(qs1) at=42322.4p
.meas tran v_qs2_31 find v(qs2) at=42322.4p
.meas tran v_qs3_31 find v(qs3) at=42322.4p
.meas tran v_qc4_31 find v(qc4) at=42322.4p
.meas tran v_qs0_32 find v(qs0) at=43578.4p
.meas tran v_qs1_32 find v(qs1) at=43578.4p
.meas tran v_qs2_32 find v(qs2) at=43578.4p
.meas tran v_qs3_32 find v(qs3) at=43578.4p
.meas tran v_qc4_32 find v(qc4) at=43578.4p
.meas tran v_qs0_33 find v(qs0) at=44834.4p
.meas tran v_qs1_33 find v(qs1) at=44834.4p
.meas tran v_qs2_33 find v(qs2) at=44834.4p
.meas tran v_qs3_33 find v(qs3) at=44834.4p
.meas tran v_qc4_33 find v(qc4) at=44834.4p
.meas tran v_qs0_34 find v(qs0) at=46090.4p
.meas tran v_qs1_34 find v(qs1) at=46090.4p
.meas tran v_qs2_34 find v(qs2) at=46090.4p
.meas tran v_qs3_34 find v(qs3) at=46090.4p
.meas tran v_qc4_34 find v(qc4) at=46090.4p
.meas tran v_qs0_35 find v(qs0) at=47346.4p
.meas tran v_qs1_35 find v(qs1) at=47346.4p
.meas tran v_qs2_35 find v(qs2) at=47346.4p
.meas tran v_qs3_35 find v(qs3) at=47346.4p
.meas tran v_qc4_35 find v(qc4) at=47346.4p
.meas tran v_qs0_36 find v(qs0) at=48602.4p
.meas tran v_qs1_36 find v(qs1) at=48602.4p
.meas tran v_qs2_36 find v(qs2) at=48602.4p
.meas tran v_qs3_36 find v(qs3) at=48602.4p
.meas tran v_qc4_36 find v(qc4) at=48602.4p
.meas tran v_qs0_37 find v(qs0) at=49858.4p
.meas tran v_qs1_37 find v(qs1) at=49858.4p
.meas tran v_qs2_37 find v(qs2) at=49858.4p
.meas tran v_qs3_37 find v(qs3) at=49858.4p
.meas tran v_qc4_37 find v(qc4) at=49858.4p
.meas tran v_qs0_38 find v(qs0) at=51114.4p
.meas tran v_qs1_38 find v(qs1) at=51114.4p
.meas tran v_qs2_38 find v(qs2) at=51114.4p
.meas tran v_qs3_38 find v(qs3) at=51114.4p
.meas tran v_qc4_38 find v(qc4) at=51114.4p
.meas tran v_qs0_39 find v(qs0) at=52370.4p
.meas tran v_qs1_39 find v(qs1) at=52370.4p
.meas tran v_qs2_39 find v(qs2) at=52370.4p
.meas tran v_qs3_39 find v(qs3) at=52370.4p
.meas tran v_qc4_39 find v(qc4) at=52370.4p
.meas tran v_qs0_40 find v(qs0) at=53626.4p
.meas tran v_qs1_40 find v(qs1) at=53626.4p
.meas tran v_qs2_40 find v(qs2) at=53626.4p
.meas tran v_qs3_40 find v(qs3) at=53626.4p
.meas tran v_qc4_40 find v(qc4) at=53626.4p
.meas tran v_qs0_41 find v(qs0) at=54882.4p
.meas tran v_qs1_41 find v(qs1) at=54882.4p
.meas tran v_qs2_41 find v(qs2) at=54882.4p
.meas tran v_qs3_41 find v(qs3) at=54882.4p
.meas tran v_qc4_41 find v(qc4) at=54882.4p
.meas tran v_qs0_42 find v(qs0) at=56138.4p
.meas tran v_qs1_42 find v(qs1) at=56138.4p
.meas tran v_qs2_42 find v(qs2) at=56138.4p
.meas tran v_qs3_42 find v(qs3) at=56138.4p
.meas tran v_qc4_42 find v(qc4) at=56138.4p
.meas tran v_qs0_43 find v(qs0) at=57394.4p
.meas tran v_qs1_43 find v(qs1) at=57394.4p
.meas tran v_qs2_43 find v(qs2) at=57394.4p
.meas tran v_qs3_43 find v(qs3) at=57394.4p
.meas tran v_qc4_43 find v(qc4) at=57394.4p
.meas tran v_qs0_44 find v(qs0) at=58650.4p
.meas tran v_qs1_44 find v(qs1) at=58650.4p
.meas tran v_qs2_44 find v(qs2) at=58650.4p
.meas tran v_qs3_44 find v(qs3) at=58650.4p
.meas tran v_qc4_44 find v(qc4) at=58650.4p
.meas tran v_qs0_45 find v(qs0) at=59906.4p
.meas tran v_qs1_45 find v(qs1) at=59906.4p
.meas tran v_qs2_45 find v(qs2) at=59906.4p
.meas tran v_qs3_45 find v(qs3) at=59906.4p
.meas tran v_qc4_45 find v(qc4) at=59906.4p
.meas tran v_qs0_46 find v(qs0) at=61162.4p
.meas tran v_qs1_46 find v(qs1) at=61162.4p
.meas tran v_qs2_46 find v(qs2) at=61162.4p
.meas tran v_qs3_46 find v(qs3) at=61162.4p
.meas tran v_qc4_46 find v(qc4) at=61162.4p
.meas tran v_qs0_47 find v(qs0) at=62418.4p
.meas tran v_qs1_47 find v(qs1) at=62418.4p
.meas tran v_qs2_47 find v(qs2) at=62418.4p
.meas tran v_qs3_47 find v(qs3) at=62418.4p
.meas tran v_qc4_47 find v(qc4) at=62418.4p
.meas tran v_qs0_48 find v(qs0) at=63674.4p
.meas tran v_qs1_48 find v(qs1) at=63674.4p
.meas tran v_qs2_48 find v(qs2) at=63674.4p
.meas tran v_qs3_48 find v(qs3) at=63674.4p
.meas tran v_qc4_48 find v(qc4) at=63674.4p
.meas tran v_qs0_49 find v(qs0) at=64930.4p
.meas tran v_qs1_49 find v(qs1) at=64930.4p
.meas tran v_qs2_49 find v(qs2) at=64930.4p
.meas tran v_qs3_49 find v(qs3) at=64930.4p
.meas tran v_qc4_49 find v(qc4) at=64930.4p
.meas tran v_qs0_50 find v(qs0) at=66186.4p
.meas tran v_qs1_50 find v(qs1) at=66186.4p
.meas tran v_qs2_50 find v(qs2) at=66186.4p
.meas tran v_qs3_50 find v(qs3) at=66186.4p
.meas tran v_qc4_50 find v(qc4) at=66186.4p
.meas tran v_qs0_51 find v(qs0) at=67442.4p
.meas tran v_qs1_51 find v(qs1) at=67442.4p
.meas tran v_qs2_51 find v(qs2) at=67442.4p
.meas tran v_qs3_51 find v(qs3) at=67442.4p
.meas tran v_qc4_51 find v(qc4) at=67442.4p
.meas tran v_qs0_52 find v(qs0) at=68698.4p
.meas tran v_qs1_52 find v(qs1) at=68698.4p
.meas tran v_qs2_52 find v(qs2) at=68698.4p
.meas tran v_qs3_52 find v(qs3) at=68698.4p
.meas tran v_qc4_52 find v(qc4) at=68698.4p
.meas tran v_qs0_53 find v(qs0) at=69954.4p
.meas tran v_qs1_53 find v(qs1) at=69954.4p
.meas tran v_qs2_53 find v(qs2) at=69954.4p
.meas tran v_qs3_53 find v(qs3) at=69954.4p
.meas tran v_qc4_53 find v(qc4) at=69954.4p
.meas tran v_qs0_54 find v(qs0) at=71210.4p
.meas tran v_qs1_54 find v(qs1) at=71210.4p
.meas tran v_qs2_54 find v(qs2) at=71210.4p
.meas tran v_qs3_54 find v(qs3) at=71210.4p
.meas tran v_qc4_54 find v(qc4) at=71210.4p
.meas tran v_qs0_55 find v(qs0) at=72466.4p
.meas tran v_qs1_55 find v(qs1) at=72466.4p
.meas tran v_qs2_55 find v(qs2) at=72466.4p
.meas tran v_qs3_55 find v(qs3) at=72466.4p
.meas tran v_qc4_55 find v(qc4) at=72466.4p
.meas tran v_qs0_56 find v(qs0) at=73722.4p
.meas tran v_qs1_56 find v(qs1) at=73722.4p
.meas tran v_qs2_56 find v(qs2) at=73722.4p
.meas tran v_qs3_56 find v(qs3) at=73722.4p
.meas tran v_qc4_56 find v(qc4) at=73722.4p
.meas tran v_qs0_57 find v(qs0) at=74978.4p
.meas tran v_qs1_57 find v(qs1) at=74978.4p
.meas tran v_qs2_57 find v(qs2) at=74978.4p
.meas tran v_qs3_57 find v(qs3) at=74978.4p
.meas tran v_qc4_57 find v(qc4) at=74978.4p
.meas tran v_qs0_58 find v(qs0) at=76234.4p
.meas tran v_qs1_58 find v(qs1) at=76234.4p
.meas tran v_qs2_58 find v(qs2) at=76234.4p
.meas tran v_qs3_58 find v(qs3) at=76234.4p
.meas tran v_qc4_58 find v(qc4) at=76234.4p
.meas tran v_qs0_59 find v(qs0) at=77490.4p
.meas tran v_qs1_59 find v(qs1) at=77490.4p
.meas tran v_qs2_59 find v(qs2) at=77490.4p
.meas tran v_qs3_59 find v(qs3) at=77490.4p
.meas tran v_qc4_59 find v(qc4) at=77490.4p
.meas tran v_qs0_60 find v(qs0) at=78746.4p
.meas tran v_qs1_60 find v(qs1) at=78746.4p
.meas tran v_qs2_60 find v(qs2) at=78746.4p
.meas tran v_qs3_60 find v(qs3) at=78746.4p
.meas tran v_qc4_60 find v(qc4) at=78746.4p
.meas tran v_qs0_61 find v(qs0) at=80002.4p
.meas tran v_qs1_61 find v(qs1) at=80002.4p
.meas tran v_qs2_61 find v(qs2) at=80002.4p
.meas tran v_qs3_61 find v(qs3) at=80002.4p
.meas tran v_qc4_61 find v(qc4) at=80002.4p
.meas tran v_qs0_62 find v(qs0) at=81258.4p
.meas tran v_qs1_62 find v(qs1) at=81258.4p
.meas tran v_qs2_62 find v(qs2) at=81258.4p
.meas tran v_qs3_62 find v(qs3) at=81258.4p
.meas tran v_qc4_62 find v(qc4) at=81258.4p
.meas tran v_qs0_63 find v(qs0) at=82514.4p
.meas tran v_qs1_63 find v(qs1) at=82514.4p
.meas tran v_qs2_63 find v(qs2) at=82514.4p
.meas tran v_qs3_63 find v(qs3) at=82514.4p
.meas tran v_qc4_63 find v(qc4) at=82514.4p
.meas tran v_qs0_64 find v(qs0) at=83770.4p
.meas tran v_qs1_64 find v(qs1) at=83770.4p
.meas tran v_qs2_64 find v(qs2) at=83770.4p
.meas tran v_qs3_64 find v(qs3) at=83770.4p
.meas tran v_qc4_64 find v(qc4) at=83770.4p
.meas tran v_qs0_65 find v(qs0) at=85026.4p
.meas tran v_qs1_65 find v(qs1) at=85026.4p
.meas tran v_qs2_65 find v(qs2) at=85026.4p
.meas tran v_qs3_65 find v(qs3) at=85026.4p
.meas tran v_qc4_65 find v(qc4) at=85026.4p
.meas tran v_qs0_66 find v(qs0) at=86282.4p
.meas tran v_qs1_66 find v(qs1) at=86282.4p
.meas tran v_qs2_66 find v(qs2) at=86282.4p
.meas tran v_qs3_66 find v(qs3) at=86282.4p
.meas tran v_qc4_66 find v(qc4) at=86282.4p
.meas tran v_qs0_67 find v(qs0) at=87538.4p
.meas tran v_qs1_67 find v(qs1) at=87538.4p
.meas tran v_qs2_67 find v(qs2) at=87538.4p
.meas tran v_qs3_67 find v(qs3) at=87538.4p
.meas tran v_qc4_67 find v(qc4) at=87538.4p
.meas tran v_qs0_68 find v(qs0) at=88794.4p
.meas tran v_qs1_68 find v(qs1) at=88794.4p
.meas tran v_qs2_68 find v(qs2) at=88794.4p
.meas tran v_qs3_68 find v(qs3) at=88794.4p
.meas tran v_qc4_68 find v(qc4) at=88794.4p
.meas tran v_qs0_69 find v(qs0) at=90050.4p
.meas tran v_qs1_69 find v(qs1) at=90050.4p
.meas tran v_qs2_69 find v(qs2) at=90050.4p
.meas tran v_qs3_69 find v(qs3) at=90050.4p
.meas tran v_qc4_69 find v(qc4) at=90050.4p
.meas tran v_qs0_70 find v(qs0) at=91306.4p
.meas tran v_qs1_70 find v(qs1) at=91306.4p
.meas tran v_qs2_70 find v(qs2) at=91306.4p
.meas tran v_qs3_70 find v(qs3) at=91306.4p
.meas tran v_qc4_70 find v(qc4) at=91306.4p
.meas tran v_qs0_71 find v(qs0) at=92562.4p
.meas tran v_qs1_71 find v(qs1) at=92562.4p
.meas tran v_qs2_71 find v(qs2) at=92562.4p
.meas tran v_qs3_71 find v(qs3) at=92562.4p
.meas tran v_qc4_71 find v(qc4) at=92562.4p
.meas tran v_qs0_72 find v(qs0) at=93818.4p
.meas tran v_qs1_72 find v(qs1) at=93818.4p
.meas tran v_qs2_72 find v(qs2) at=93818.4p
.meas tran v_qs3_72 find v(qs3) at=93818.4p
.meas tran v_qc4_72 find v(qc4) at=93818.4p
.meas tran v_qs0_73 find v(qs0) at=95074.4p
.meas tran v_qs1_73 find v(qs1) at=95074.4p
.meas tran v_qs2_73 find v(qs2) at=95074.4p
.meas tran v_qs3_73 find v(qs3) at=95074.4p
.meas tran v_qc4_73 find v(qc4) at=95074.4p
.meas tran v_qs0_74 find v(qs0) at=96330.4p
.meas tran v_qs1_74 find v(qs1) at=96330.4p
.meas tran v_qs2_74 find v(qs2) at=96330.4p
.meas tran v_qs3_74 find v(qs3) at=96330.4p
.meas tran v_qc4_74 find v(qc4) at=96330.4p
.meas tran v_qs0_75 find v(qs0) at=97586.4p
.meas tran v_qs1_75 find v(qs1) at=97586.4p
.meas tran v_qs2_75 find v(qs2) at=97586.4p
.meas tran v_qs3_75 find v(qs3) at=97586.4p
.meas tran v_qc4_75 find v(qc4) at=97586.4p
.meas tran v_qs0_76 find v(qs0) at=98842.4p
.meas tran v_qs1_76 find v(qs1) at=98842.4p
.meas tran v_qs2_76 find v(qs2) at=98842.4p
.meas tran v_qs3_76 find v(qs3) at=98842.4p
.meas tran v_qc4_76 find v(qc4) at=98842.4p
.meas tran v_qs0_77 find v(qs0) at=100098p
.meas tran v_qs1_77 find v(qs1) at=100098p
.meas tran v_qs2_77 find v(qs2) at=100098p
.meas tran v_qs3_77 find v(qs3) at=100098p
.meas tran v_qc4_77 find v(qc4) at=100098p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_ar3_1 when v(xdut.ar3)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_br0_1 when v(xdut.br0)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=2256p to=3612p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=2256p to=3612p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=2256p to=3612p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=2256p to=3612p
.meas tran tq_ar0_2 when v(xdut.ar0)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_ar2_2 when v(xdut.ar2)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_ar3_2 when v(xdut.ar3)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_br0_2 when v(xdut.br0)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_br3_2 when v(xdut.br3)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=3512p to=4868p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=3512p to=4868p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=3512p to=4868p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=3512p to=4868p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_ar2_3 when v(xdut.ar2)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_cr_3 when v(xdut.cr)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=4768p to=6124p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=4768p to=6124p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=4768p to=6124p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=4768p to=6124p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_br1_4 when v(xdut.br1)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_br2_4 when v(xdut.br2)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=6024p to=7380p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=6024p to=7380p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=6024p to=7380p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=6024p to=7380p
.meas tran tq_ar2_5 when v(xdut.ar2)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_ar3_5 when v(xdut.ar3)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_br0_5 when v(xdut.br0)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_br2_5 when v(xdut.br2)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_br3_5 when v(xdut.br3)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=7280p to=8636p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=7280p to=8636p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=7280p to=8636p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=7280p to=8636p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar3_6 when v(xdut.ar3)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br1_6 when v(xdut.br1)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_cr_6 when v(xdut.cr)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=8536p to=9892p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=8536p to=9892p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=8536p to=9892p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=8536p to=9892p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_ar2_7 when v(xdut.ar2)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_br1_7 when v(xdut.br1)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_br2_7 when v(xdut.br2)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=9792p to=11148p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=9792p to=11148p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=9792p to=11148p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=9792p to=11148p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br1_8 when v(xdut.br1)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=11048p to=12404p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=11048p to=12404p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=11048p to=12404p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=11048p to=12404p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_br1_9 when v(xdut.br1)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=12304p to=13660p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=12304p to=13660p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=12304p to=13660p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=12304p to=13660p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_ar2_10 when v(xdut.ar2)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_ar3_10 when v(xdut.ar3)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=13560p to=14916p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=13560p to=14916p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=13560p to=14916p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=13560p to=14916p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=14816p to=16172p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=14816p to=16172p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=14816p to=16172p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=14816p to=16172p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_ar2_12 when v(xdut.ar2)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=16072p to=17428p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=16072p to=17428p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=16072p to=17428p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=16072p to=17428p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_ar3_13 when v(xdut.ar3)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_br0_13 when v(xdut.br0)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=17328p to=18684p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=17328p to=18684p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=17328p to=18684p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=17328p to=18684p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=18584p to=19940p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=18584p to=19940p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=18584p to=19940p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=18584p to=19940p
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_br3_15 when v(xdut.br3)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=19840p to=21196p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=19840p to=21196p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=19840p to=21196p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=19840p to=21196p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=21096p to=22452p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=21096p to=22452p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=21096p to=22452p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=21096p to=22452p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_br3_17 when v(xdut.br3)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=22352p to=23708p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=22352p to=23708p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=22352p to=23708p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=22352p to=23708p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=23608p to=24964p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=23608p to=24964p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=23608p to=24964p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=23608p to=24964p
.meas tran tq_ar0_19 when v(xdut.ar0)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br0_19 when v(xdut.br0)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=24864p to=26220p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=24864p to=26220p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=24864p to=26220p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=24864p to=26220p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_br0_20 when v(xdut.br0)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_br2_20 when v(xdut.br2)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_cr_20 when v(xdut.cr)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=26120p to=27476p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=26120p to=27476p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=26120p to=27476p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=26120p to=27476p
.meas tran tq_ar0_21 when v(xdut.ar0)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_br2_21 when v(xdut.br2)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=27376p to=28732p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=27376p to=28732p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=27376p to=28732p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=27376p to=28732p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=28632p to=29988p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=28632p to=29988p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=28632p to=29988p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=28632p to=29988p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_br1_23 when v(xdut.br1)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_cr_23 when v(xdut.cr)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=29888p to=31244p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=29888p to=31244p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=29888p to=31244p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=29888p to=31244p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_br1_24 when v(xdut.br1)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=31144p to=32500p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=31144p to=32500p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=31144p to=32500p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=31144p to=32500p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=32400p to=33756p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=32400p to=33756p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=32400p to=33756p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=32400p to=33756p
.meas tran tq_cr_26 when v(xdut.cr)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=33656p to=35012p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=33656p to=35012p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=33656p to=35012p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=33656p to=35012p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=34912p to=36268p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=34912p to=36268p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=34912p to=36268p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=34912p to=36268p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=36168p to=37524p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=36168p to=37524p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=36168p to=37524p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=36168p to=37524p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_cr_29 when v(xdut.cr)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=37424p to=38780p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=37424p to=38780p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=37424p to=38780p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=37424p to=38780p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=38680p to=40036p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=38680p to=40036p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=38680p to=40036p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=38680p to=40036p
.meas tran tq_ar0_31 when v(xdut.ar0)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=39936p to=41292p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=39936p to=41292p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=39936p to=41292p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=39936p to=41292p
.meas tran tq_ar0_32 when v(xdut.ar0)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=41192p to=42548p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=41192p to=42548p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=41192p to=42548p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=41192p to=42548p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=42448p to=43804p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=42448p to=43804p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=42448p to=43804p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=42448p to=43804p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=43704p to=45060p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=43704p to=45060p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=43704p to=45060p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=43704p to=45060p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_cr_35 when v(xdut.cr)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=44960p to=46316p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=44960p to=46316p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=44960p to=46316p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=44960p to=46316p
.meas tran tq_br1_36 when v(xdut.br1)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=46216p to=47572p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=46216p to=47572p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=46216p to=47572p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=46216p to=47572p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_cr_37 when v(xdut.cr)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=47472p to=48828p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=47472p to=48828p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=47472p to=48828p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=47472p to=48828p
.meas tran tq_ar1_38 when v(xdut.ar1)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=48728p to=50084p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=48728p to=50084p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=48728p to=50084p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=48728p to=50084p
.meas tran tq_ar1_39 when v(xdut.ar1)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=49984p to=51340p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=49984p to=51340p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=49984p to=51340p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=49984p to=51340p
.meas tran tq_ar1_40 when v(xdut.ar1)=0.9 cross=1 from=51240p to=52596p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=51240p to=52596p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=51240p to=52596p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=51240p to=52596p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=51240p to=52596p
.meas tran tq_ar2_41 when v(xdut.ar2)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=52496p to=53852p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=52496p to=53852p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=52496p to=53852p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=52496p to=53852p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=53752p to=55108p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=53752p to=55108p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=53752p to=55108p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=53752p to=55108p
.meas tran tq_ar2_43 when v(xdut.ar2)=0.9 cross=1 from=55008p to=56364p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=55008p to=56364p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=55008p to=56364p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=55008p to=56364p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=55008p to=56364p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=56264p to=57620p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=56264p to=57620p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=56264p to=57620p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=56264p to=57620p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=57520p to=58876p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=57520p to=58876p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=57520p to=58876p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=57520p to=58876p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=58776p to=60132p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=58776p to=60132p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=58776p to=60132p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=58776p to=60132p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_ar2_47 when v(xdut.ar2)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_ar3_47 when v(xdut.ar3)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=60032p to=61388p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=60032p to=61388p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=60032p to=61388p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=60032p to=61388p
.meas tran tq_ar0_48 when v(xdut.ar0)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_ar1_48 when v(xdut.ar1)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_ar3_48 when v(xdut.ar3)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_cr_48 when v(xdut.cr)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=61288p to=62644p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=61288p to=62644p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=61288p to=62644p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=61288p to=62644p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_ar1_49 when v(xdut.ar1)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br0_49 when v(xdut.br0)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br2_49 when v(xdut.br2)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_cr_49 when v(xdut.cr)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=62544p to=63900p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=62544p to=63900p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=62544p to=63900p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=62544p to=63900p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_ar1_50 when v(xdut.ar1)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_ar3_50 when v(xdut.ar3)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=63800p to=65156p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=63800p to=65156p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=63800p to=65156p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=63800p to=65156p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_br1_51 when v(xdut.br1)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=65056p to=66412p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=65056p to=66412p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=65056p to=66412p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=65056p to=66412p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_ar1_52 when v(xdut.ar1)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_ar2_52 when v(xdut.ar2)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_ar3_52 when v(xdut.ar3)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=66312p to=67668p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=66312p to=67668p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=66312p to=67668p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=66312p to=67668p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar1_53 when v(xdut.ar1)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br2_53 when v(xdut.br2)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=67568p to=68924p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=67568p to=68924p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=67568p to=68924p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=67568p to=68924p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_ar2_54 when v(xdut.ar2)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_br2_54 when v(xdut.br2)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=68824p to=70180p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=68824p to=70180p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=68824p to=70180p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=68824p to=70180p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=70080p to=71436p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=70080p to=71436p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=70080p to=71436p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=70080p to=71436p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=71336p to=72692p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=71336p to=72692p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=71336p to=72692p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=71336p to=72692p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=72592p to=73948p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=72592p to=73948p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=72592p to=73948p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=72592p to=73948p
.meas tran tq_ar0_58 when v(xdut.ar0)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=73848p to=75204p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=73848p to=75204p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=73848p to=75204p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=73848p to=75204p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_ar3_59 when v(xdut.ar3)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br0_59 when v(xdut.br0)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_br3_59 when v(xdut.br3)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=75104p to=76460p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=75104p to=76460p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=75104p to=76460p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=75104p to=76460p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=76360p to=77716p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=76360p to=77716p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=76360p to=77716p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=76360p to=77716p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=77616p to=78972p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=77616p to=78972p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=77616p to=78972p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=77616p to=78972p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_ar1_62 when v(xdut.ar1)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_br1_62 when v(xdut.br1)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=78872p to=80228p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=78872p to=80228p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=78872p to=80228p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=78872p to=80228p
.meas tran tq_ar1_63 when v(xdut.ar1)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_ar3_63 when v(xdut.ar3)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_br2_63 when v(xdut.br2)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_br3_63 when v(xdut.br3)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=80128p to=81484p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=80128p to=81484p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=80128p to=81484p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=80128p to=81484p
.meas tran tq_ar2_64 when v(xdut.ar2)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_br1_64 when v(xdut.br1)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=81384p to=82740p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=81384p to=82740p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=81384p to=82740p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=81384p to=82740p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_br2_65 when v(xdut.br2)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=82640p to=83996p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=82640p to=83996p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=82640p to=83996p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=82640p to=83996p
.meas tran tq_ar0_66 when v(xdut.ar0)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=83896p to=85252p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=83896p to=85252p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=83896p to=85252p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=83896p to=85252p
.meas tran tq_ar1_67 when v(xdut.ar1)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=85152p to=86508p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=85152p to=86508p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=85152p to=86508p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=85152p to=86508p
.meas tran tq_ar0_68 when v(xdut.ar0)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_br3_68 when v(xdut.br3)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=86408p to=87764p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=86408p to=87764p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=86408p to=87764p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=86408p to=87764p
.meas tran tq_ar0_69 when v(xdut.ar0)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_ar2_69 when v(xdut.ar2)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_br2_69 when v(xdut.br2)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=87664p to=89020p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=87664p to=89020p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=87664p to=89020p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=87664p to=89020p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_br3_70 when v(xdut.br3)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=88920p to=90276p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=88920p to=90276p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=88920p to=90276p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=88920p to=90276p
.meas tran tq_ar1_71 when v(xdut.ar1)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_br0_71 when v(xdut.br0)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_br3_71 when v(xdut.br3)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_cr_71 when v(xdut.cr)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=90176p to=91532p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=90176p to=91532p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=90176p to=91532p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=90176p to=91532p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=91432p to=92788p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=91432p to=92788p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=91432p to=92788p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=91432p to=92788p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_ar2_73 when v(xdut.ar2)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=92688p to=94044p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=92688p to=94044p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=92688p to=94044p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=92688p to=94044p
.meas tran tq_ar0_74 when v(xdut.ar0)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_ar2_74 when v(xdut.ar2)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=93944p to=95300p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=93944p to=95300p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=93944p to=95300p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=93944p to=95300p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_br0_75 when v(xdut.br0)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=95200p to=96556p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=95200p to=96556p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=95200p to=96556p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=95200p to=96556p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_br2_76 when v(xdut.br2)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=96456p to=97812p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=96456p to=97812p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=96456p to=97812p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=96456p to=97812p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=97712p to=99068p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=97712p to=99068p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=97712p to=99068p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=97712p to=99068p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=97712p to=99068p
.end
