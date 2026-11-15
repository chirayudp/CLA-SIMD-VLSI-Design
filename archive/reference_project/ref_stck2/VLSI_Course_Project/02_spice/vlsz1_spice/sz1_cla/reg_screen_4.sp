* reg_screen_4.sp : transitions 200 to 249 chosen by the gate-level screen (odd n), as from/to pairs. Clock period 900 ps, 100 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): CF1 BB0 9F0 950 511 230 771 0A0 B40 BB0 EF0 F00 7B0 280 7E1 0B0 6A1 930 AE1 931 6E1 391 6D0 830 6E0 C20 350 381 C50 A00 541 090 EA0 920 FD1 681 D01 220 2D0 AA0 EF1 940 EE1 951 E60 B10 C40 B00 D30 0B0 DC1 800 9F1 1A0 DA1 2D0 C31 281 600 331 9E1 1B0 4E1 091 F40 780 7F0 950 F11 D20 651 821 F41 1A0 F71 830 1D0 220 5E1 D01 FB0 931 E81 331 590 BA1 171 811 5B1 F00 FB0 280 8F1 A00 470 810 AD1 910 781 950
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 400p 900p)
Va0 a0 0 PWL(0 0 1425p 0 1475p 1.8 5025p 1.8 5075p 0 5925p 0 5975p 1.8 6825p 1.8 6875p 0 7725p 0 7775p 1.8 9525p 1.8 9575p 0 10425p 0 10475p 1.8 12225p 1.8 12275p 0 13125p 0 13175p 1.8 14025p 1.8 14075p 0 15825p 0 15875p 1.8 16725p 1.8 16775p 0 17625p 0 17675p 1.8 18525p 1.8 18575p 0 19425p 0 19475p 1.8 20325p 1.8 20375p 0 23925p 0 23975p 1.8 25725p 1.8 25775p 0 27525p 0 27575p 1.8 28425p 1.8 28475p 0 30225p 0 30275p 1.8 32025p 1.8 32075p 0 32925p 0 32975p 1.8 33825p 1.8 33875p 0 37425p 0 37475p 1.8 38325p 1.8 38375p 0 39225p 0 39275p 1.8 40125p 1.8 40175p 0 41025p 0 41075p 1.8 41925p 1.8 41975p 0 42825p 0 42875p 1.8 44625p 1.8 44675p 0 45525p 0 45575p 1.8 46425p 1.8 46475p 0 47325p 0 47375p 1.8 50025p 1.8 50075p 0 53625p 0 53675p 1.8 56325p 1.8 56375p 0 58125p 0 58175p 1.8 63525p 1.8 63575p 0 65325p 0 65375p 1.8 68025p 1.8 68075p 0 68925p 0 68975p 1.8 69825p 1.8 69875p 0 70725p 0 70775p 1.8 74325p 1.8 74375p 0 75225p 0 75275p 1.8 78825p 1.8 78875p 0 79725p 0 79775p 1.8 82425p 1.8 82475p 0 87825p 0 87875p 1.8)
Va1 a1 0 PWL(0 0 1425p 0 1475p 1.8 2325p 1.8 2375p 0 5025p 0 5075p 1.8 6825p 1.8 6875p 0 7725p 0 7775p 1.8 14025p 1.8 14075p 0 14925p 0 14975p 1.8 15825p 1.8 15875p 0 16725p 0 16775p 1.8 17625p 1.8 17675p 0 18525p 0 18575p 1.8 21225p 1.8 21275p 0 22125p 0 22175p 1.8 23025p 1.8 23075p 0 23925p 0 23975p 1.8 25725p 1.8 25775p 0 26625p 0 26675p 1.8 27525p 1.8 27575p 0 29325p 0 29375p 1.8 30225p 1.8 30275p 0 31125p 0 31175p 1.8 32925p 1.8 32975p 0 33825p 0 33875p 1.8 37425p 1.8 37475p 0 38325p 0 38375p 1.8 39225p 1.8 39275p 0 40125p 0 40175p 1.8 41925p 1.8 41975p 0 42825p 0 42875p 1.8 43725p 1.8 43775p 0 50025p 0 50075p 1.8 50925p 1.8 50975p 0 51825p 0 51875p 1.8 54525p 1.8 54575p 0 58125p 0 58175p 1.8 60825p 1.8 60875p 0 61725p 0 61775p 1.8 62625p 1.8 62675p 0 63525p 0 63575p 1.8 64425p 1.8 64475p 0 65325p 0 65375p 1.8 66225p 1.8 66275p 0 67125p 0 67175p 1.8 68025p 1.8 68075p 0 69825p 0 69875p 1.8 70725p 1.8 70775p 0 72525p 0 72575p 1.8 73425p 1.8 73475p 0 74325p 0 74375p 1.8 76125p 1.8 76175p 0 77025p 0 77075p 1.8 77925p 1.8 77975p 0 80625p 0 80675p 1.8 83325p 1.8 83375p 0 84225p 0 84275p 1.8 85125p 1.8 85175p 0 86925p 0 86975p 1.8 87825p 1.8 87875p 0 88725p 0 88775p 1.8 89625p 1.8 89675p 0)
Va2 a2 0 PWL(0 1.8 1425p 1.8 1475p 0 4125p 0 4175p 1.8 5025p 1.8 5075p 0 5925p 0 5975p 1.8 6825p 1.8 6875p 0 9525p 0 9575p 1.8 12225p 1.8 12275p 0 13125p 0 13175p 1.8 14025p 1.8 14075p 0 14925p 0 14975p 1.8 15825p 1.8 15875p 0 18525p 0 18575p 1.8 19425p 1.8 19475p 0 20325p 0 20375p 1.8 21225p 1.8 21275p 0 22125p 0 22175p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 27525p 0 27575p 1.8 28425p 1.8 28475p 0 29325p 0 29375p 1.8 30225p 1.8 30275p 0 31125p 0 31175p 1.8 33825p 1.8 33875p 0 36525p 0 36575p 1.8 37425p 1.8 37475p 0 38325p 0 38375p 1.8 39225p 1.8 39275p 0 40125p 0 40175p 1.8 41025p 1.8 41075p 0 41925p 0 41975p 1.8 42825p 1.8 42875p 0 43725p 0 43775p 1.8 44625p 1.8 44675p 0 45525p 0 45575p 1.8 46425p 1.8 46475p 0 49125p 0 49175p 1.8 50025p 1.8 50075p 0 50925p 0 50975p 1.8 51825p 1.8 51875p 0 52725p 0 52775p 1.8 53625p 1.8 53675p 0 56325p 0 56375p 1.8 57225p 1.8 57275p 0 58125p 0 58175p 1.8 60825p 1.8 60875p 0 61725p 0 61775p 1.8 64425p 1.8 64475p 0 65325p 0 65375p 1.8 66225p 1.8 66275p 0 67125p 0 67175p 1.8 68025p 1.8 68075p 0 70725p 0 70775p 1.8 73425p 1.8 73475p 0 74325p 0 74375p 1.8 75225p 1.8 75275p 0 76125p 0 76175p 1.8 77025p 1.8 77075p 0 79725p 0 79775p 1.8 82425p 1.8 82475p 0 85125p 0 85175p 1.8 86025p 1.8 86075p 0 88725p 0 88775p 1.8 89625p 1.8 89675p 0)
Va3 a3 0 PWL(0 1.8 4125p 1.8 4175p 0 7725p 0 7775p 1.8 11325p 1.8 11375p 0 15825p 0 15875p 1.8 18525p 1.8 18575p 0 21225p 0 21275p 1.8 22125p 1.8 22175p 0 23025p 0 23075p 1.8 23925p 1.8 23975p 0 25725p 0 25775p 1.8 27525p 1.8 27575p 0 29325p 0 29375p 1.8 32025p 1.8 32075p 0 32925p 0 32975p 1.8 33825p 1.8 33875p 0 35625p 0 35675p 1.8 44625p 1.8 44675p 0 45525p 0 45575p 1.8 48225p 1.8 48275p 0 49125p 0 49175p 1.8 50025p 1.8 50075p 0 50925p 0 50975p 1.8 51825p 1.8 51875p 0 54525p 0 54575p 1.8 55425p 1.8 55475p 0 58125p 0 58175p 1.8 59025p 1.8 59075p 0 60825p 0 60875p 1.8 63525p 1.8 63575p 0 64425p 0 64475p 1.8 66225p 1.8 66275p 0 67125p 0 67175p 1.8 68925p 1.8 68975p 0 71625p 0 71675p 1.8 75225p 1.8 75275p 0 77025p 0 77075p 1.8 77925p 1.8 77975p 0 78825p 0 78875p 1.8 79725p 1.8 79775p 0 80625p 0 80675p 1.8 82425p 1.8 82475p 0 83325p 0 83375p 1.8 85125p 1.8 85175p 0 86025p 0 86075p 1.8 88725p 1.8 88775p 0 89625p 0 89675p 1.8)
Vb0 b0 0 PWL(0 1.8 6825p 1.8 6875p 0 8625p 0 8675p 1.8 10425p 1.8 10475p 0 11325p 0 11375p 1.8 12225p 1.8 12275p 0 14025p 0 14075p 1.8 14925p 1.8 14975p 0 15825p 0 15875p 1.8 16725p 1.8 16775p 0 17625p 0 17675p 1.8 18525p 1.8 18575p 0 19425p 0 19475p 1.8 22125p 1.8 22175p 0 23925p 0 23975p 1.8 24825p 1.8 24875p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 28425p 0 28475p 1.8 29325p 1.8 29375p 0 31125p 0 31175p 1.8 32025p 1.8 32075p 0 34725p 0 34775p 1.8 35625p 1.8 35675p 0 36525p 0 36575p 1.8 37425p 1.8 37475p 0 39225p 0 39275p 1.8 40125p 1.8 40175p 0 41025p 0 41075p 1.8 41925p 1.8 41975p 0 43725p 0 43775p 1.8 45525p 1.8 45575p 0 47325p 0 47375p 1.8 48225p 1.8 48275p 0 50025p 0 50075p 1.8 51825p 1.8 51875p 0 53625p 0 53675p 1.8 54525p 1.8 54575p 0 55425p 0 55475p 1.8 56325p 1.8 56375p 0 57225p 0 57275p 1.8 58125p 1.8 58175p 0 59925p 0 59975p 1.8 62625p 1.8 62675p 0 63525p 0 63575p 1.8 64425p 1.8 64475p 0 67125p 0 67175p 1.8 69825p 1.8 69875p 0 72525p 0 72575p 1.8 74325p 1.8 74375p 0 75225p 0 75275p 1.8 77025p 1.8 77075p 0 77925p 0 77975p 1.8 80625p 1.8 80675p 0 81525p 0 81575p 1.8 82425p 1.8 82475p 0 83325p 0 83375p 1.8 84225p 1.8 84275p 0 85125p 0 85175p 1.8 88725p 1.8 88775p 0 89625p 0 89675p 1.8)
Vb1 b1 0 PWL(0 1.8 3225p 1.8 3275p 0 5025p 0 5075p 1.8 7725p 1.8 7775p 0 8625p 0 8675p 1.8 10425p 1.8 10475p 0 11325p 0 11375p 1.8 12225p 1.8 12275p 0 13125p 0 13175p 1.8 19425p 1.8 19475p 0 21225p 0 21275p 1.8 23925p 1.8 23975p 0 29325p 0 29375p 1.8 31125p 1.8 31175p 0 33825p 0 33875p 1.8 34725p 1.8 34775p 0 35625p 0 35675p 1.8 37425p 1.8 37475p 0 38325p 0 38375p 1.8 39225p 1.8 39275p 0 40125p 0 40175p 1.8 41025p 1.8 41075p 0 43725p 0 43775p 1.8 45525p 1.8 45575p 0 47325p 0 47375p 1.8 50025p 1.8 50075p 0 50925p 0 50975p 1.8 51825p 1.8 51875p 0 53625p 0 53675p 1.8 57225p 1.8 57275p 0 59925p 0 59975p 1.8 60825p 1.8 60875p 0 62625p 0 62675p 1.8 63525p 1.8 63575p 0 64425p 0 64475p 1.8 65325p 1.8 65375p 0 66225p 0 66275p 1.8 68925p 1.8 68975p 0 69825p 0 69875p 1.8 71625p 1.8 71675p 0 72525p 0 72575p 1.8 74325p 1.8 74375p 0 75225p 0 75275p 1.8 76125p 1.8 76175p 0 77025p 0 77075p 1.8 78825p 1.8 78875p 0 79725p 0 79775p 1.8 80625p 1.8 80675p 0 81525p 0 81575p 1.8 82425p 1.8 82475p 0 83325p 0 83375p 1.8 84225p 1.8 84275p 0 85125p 0 85175p 1.8 86025p 1.8 86075p 0)
Vb2 b2 0 PWL(0 1.8 1425p 1.8 1475p 0 2325p 0 2375p 1.8 4125p 1.8 4175p 0 5925p 0 5975p 1.8 6825p 1.8 6875p 0 7725p 0 7775p 1.8 8625p 1.8 8675p 0 9525p 0 9575p 1.8 10425p 1.8 10475p 0 13125p 0 13175p 1.8 14025p 1.8 14075p 0 16725p 0 16775p 1.8 17625p 1.8 17675p 0 18525p 0 18575p 1.8 19425p 1.8 19475p 0 20325p 0 20375p 1.8 21225p 1.8 21275p 0 22125p 0 22175p 1.8 23025p 1.8 23075p 0 23925p 0 23975p 1.8 24825p 1.8 24875p 0 25725p 0 25775p 1.8 26625p 1.8 26675p 0 27525p 0 27575p 1.8 28425p 1.8 28475p 0 31125p 0 31175p 1.8 32025p 1.8 32075p 0 34725p 0 34775p 1.8 35625p 1.8 35675p 0 36525p 0 36575p 1.8 41025p 1.8 41075p 0 41925p 0 41975p 1.8 42825p 1.8 42875p 0 45525p 0 45575p 1.8 46425p 1.8 46475p 0 47325p 0 47375p 1.8 48225p 1.8 48275p 0 50025p 0 50075p 1.8 50925p 1.8 50975p 0 54525p 0 54575p 1.8 55425p 1.8 55475p 0 56325p 0 56375p 1.8 57225p 1.8 57275p 0 58125p 0 58175p 1.8 59025p 1.8 59075p 0 59925p 0 59975p 1.8 61725p 1.8 61775p 0 63525p 0 63575p 1.8 64425p 1.8 64475p 0 65325p 0 65375p 1.8 66225p 1.8 66275p 0 67125p 0 67175p 1.8 68025p 1.8 68075p 0 68925p 0 68975p 1.8 69825p 1.8 69875p 0 70725p 0 70775p 1.8 71625p 1.8 71675p 0 77925p 0 77975p 1.8 78825p 1.8 78875p 0 83325p 0 83375p 1.8 84225p 1.8 84275p 0 85125p 0 85175p 1.8 86025p 1.8 86075p 0 86925p 0 86975p 1.8 87825p 1.8 87875p 0 89625p 0 89675p 1.8)
Vb3 b3 0 PWL(0 1.8 3225p 1.8 3275p 0 6825p 0 6875p 1.8 7725p 1.8 7775p 0 8625p 0 8675p 1.8 10425p 1.8 10475p 0 11325p 0 11375p 1.8 15825p 1.8 15875p 0 16725p 0 16775p 1.8 17625p 1.8 17675p 0 18525p 0 18575p 1.8 21225p 1.8 21275p 0 22125p 0 22175p 1.8 23025p 1.8 23075p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 28425p 0 28475p 1.8 30225p 1.8 30275p 0 31125p 0 31175p 1.8 32925p 1.8 32975p 0 34725p 0 34775p 1.8 37425p 1.8 37475p 0 38325p 0 38375p 1.8 39225p 1.8 39275p 0 44625p 0 44675p 1.8 46425p 1.8 46475p 0 47325p 0 47375p 1.8 50925p 1.8 50975p 0 51825p 0 51875p 1.8 52725p 1.8 52775p 0 54525p 0 54575p 1.8 58125p 1.8 58175p 0 59025p 0 59075p 1.8 60825p 1.8 60875p 0 66225p 0 66275p 1.8 67125p 1.8 67175p 0 68925p 0 68975p 1.8 69825p 1.8 69875p 0 70725p 0 70775p 1.8 71625p 1.8 71675p 0 72525p 0 72575p 1.8 73425p 1.8 73475p 0 74325p 0 74375p 1.8 75225p 1.8 75275p 0 76125p 0 76175p 1.8 77925p 1.8 77975p 0 79725p 0 79775p 1.8 80625p 1.8 80675p 0 81525p 0 81575p 1.8 84225p 1.8 84275p 0 86925p 0 86975p 1.8 87825p 1.8 87875p 0 88725p 0 88775p 1.8 89625p 1.8 89675p 0)
Vc0 c0 0 PWL(0 1.8 1425p 1.8 1475p 0 4125p 0 4175p 1.8 5025p 1.8 5075p 0 5925p 0 5975p 1.8 6825p 1.8 6875p 0 13125p 0 13175p 1.8 14025p 1.8 14075p 0 14925p 0 14975p 1.8 15825p 1.8 15875p 0 16725p 0 16775p 1.8 20325p 1.8 20375p 0 24825p 0 24875p 1.8 25725p 1.8 25775p 0 27525p 0 27575p 1.8 28425p 1.8 28475p 0 31125p 0 31175p 1.8 33825p 1.8 33875p 0 36525p 0 36575p 1.8 37425p 1.8 37475p 0 38325p 0 38375p 1.8 40125p 1.8 40175p 0 45525p 0 45575p 1.8 46425p 1.8 46475p 0 47325p 0 47375p 1.8 48225p 1.8 48275p 0 49125p 0 49175p 1.8 50025p 1.8 50075p 0 50925p 0 50975p 1.8 52725p 1.8 52775p 0 53625p 0 53675p 1.8 55425p 1.8 55475p 0 56325p 0 56375p 1.8 58125p 1.8 58175p 0 61725p 0 61775p 1.8 62625p 1.8 62675p 0 63525p 0 63575p 1.8 66225p 1.8 66275p 0 67125p 0 67175p 1.8 68025p 1.8 68075p 0 70725p 0 70775p 1.8 72525p 1.8 72575p 0 73425p 0 73475p 1.8 76125p 1.8 76175p 0 77025p 0 77075p 1.8 80625p 1.8 80675p 0 83325p 0 83375p 1.8 84225p 1.8 84275p 0 86925p 0 86975p 1.8 87825p 1.8 87875p 0 88725p 0 88775p 1.8 89625p 1.8 89675p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 91900p 0 2p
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
.meas tran v_qs0_38 find v(qs0) at=36910p
.meas tran v_qs1_38 find v(qs1) at=36910p
.meas tran v_qs2_38 find v(qs2) at=36910p
.meas tran v_qs3_38 find v(qs3) at=36910p
.meas tran v_qc4_38 find v(qc4) at=36910p
.meas tran v_qs0_39 find v(qs0) at=37810p
.meas tran v_qs1_39 find v(qs1) at=37810p
.meas tran v_qs2_39 find v(qs2) at=37810p
.meas tran v_qs3_39 find v(qs3) at=37810p
.meas tran v_qc4_39 find v(qc4) at=37810p
.meas tran v_qs0_40 find v(qs0) at=38710p
.meas tran v_qs1_40 find v(qs1) at=38710p
.meas tran v_qs2_40 find v(qs2) at=38710p
.meas tran v_qs3_40 find v(qs3) at=38710p
.meas tran v_qc4_40 find v(qc4) at=38710p
.meas tran v_qs0_41 find v(qs0) at=39610p
.meas tran v_qs1_41 find v(qs1) at=39610p
.meas tran v_qs2_41 find v(qs2) at=39610p
.meas tran v_qs3_41 find v(qs3) at=39610p
.meas tran v_qc4_41 find v(qc4) at=39610p
.meas tran v_qs0_42 find v(qs0) at=40510p
.meas tran v_qs1_42 find v(qs1) at=40510p
.meas tran v_qs2_42 find v(qs2) at=40510p
.meas tran v_qs3_42 find v(qs3) at=40510p
.meas tran v_qc4_42 find v(qc4) at=40510p
.meas tran v_qs0_43 find v(qs0) at=41410p
.meas tran v_qs1_43 find v(qs1) at=41410p
.meas tran v_qs2_43 find v(qs2) at=41410p
.meas tran v_qs3_43 find v(qs3) at=41410p
.meas tran v_qc4_43 find v(qc4) at=41410p
.meas tran v_qs0_44 find v(qs0) at=42310p
.meas tran v_qs1_44 find v(qs1) at=42310p
.meas tran v_qs2_44 find v(qs2) at=42310p
.meas tran v_qs3_44 find v(qs3) at=42310p
.meas tran v_qc4_44 find v(qc4) at=42310p
.meas tran v_qs0_45 find v(qs0) at=43210p
.meas tran v_qs1_45 find v(qs1) at=43210p
.meas tran v_qs2_45 find v(qs2) at=43210p
.meas tran v_qs3_45 find v(qs3) at=43210p
.meas tran v_qc4_45 find v(qc4) at=43210p
.meas tran v_qs0_46 find v(qs0) at=44110p
.meas tran v_qs1_46 find v(qs1) at=44110p
.meas tran v_qs2_46 find v(qs2) at=44110p
.meas tran v_qs3_46 find v(qs3) at=44110p
.meas tran v_qc4_46 find v(qc4) at=44110p
.meas tran v_qs0_47 find v(qs0) at=45010p
.meas tran v_qs1_47 find v(qs1) at=45010p
.meas tran v_qs2_47 find v(qs2) at=45010p
.meas tran v_qs3_47 find v(qs3) at=45010p
.meas tran v_qc4_47 find v(qc4) at=45010p
.meas tran v_qs0_48 find v(qs0) at=45910p
.meas tran v_qs1_48 find v(qs1) at=45910p
.meas tran v_qs2_48 find v(qs2) at=45910p
.meas tran v_qs3_48 find v(qs3) at=45910p
.meas tran v_qc4_48 find v(qc4) at=45910p
.meas tran v_qs0_49 find v(qs0) at=46810p
.meas tran v_qs1_49 find v(qs1) at=46810p
.meas tran v_qs2_49 find v(qs2) at=46810p
.meas tran v_qs3_49 find v(qs3) at=46810p
.meas tran v_qc4_49 find v(qc4) at=46810p
.meas tran v_qs0_50 find v(qs0) at=47710p
.meas tran v_qs1_50 find v(qs1) at=47710p
.meas tran v_qs2_50 find v(qs2) at=47710p
.meas tran v_qs3_50 find v(qs3) at=47710p
.meas tran v_qc4_50 find v(qc4) at=47710p
.meas tran v_qs0_51 find v(qs0) at=48610p
.meas tran v_qs1_51 find v(qs1) at=48610p
.meas tran v_qs2_51 find v(qs2) at=48610p
.meas tran v_qs3_51 find v(qs3) at=48610p
.meas tran v_qc4_51 find v(qc4) at=48610p
.meas tran v_qs0_52 find v(qs0) at=49510p
.meas tran v_qs1_52 find v(qs1) at=49510p
.meas tran v_qs2_52 find v(qs2) at=49510p
.meas tran v_qs3_52 find v(qs3) at=49510p
.meas tran v_qc4_52 find v(qc4) at=49510p
.meas tran v_qs0_53 find v(qs0) at=50410p
.meas tran v_qs1_53 find v(qs1) at=50410p
.meas tran v_qs2_53 find v(qs2) at=50410p
.meas tran v_qs3_53 find v(qs3) at=50410p
.meas tran v_qc4_53 find v(qc4) at=50410p
.meas tran v_qs0_54 find v(qs0) at=51310p
.meas tran v_qs1_54 find v(qs1) at=51310p
.meas tran v_qs2_54 find v(qs2) at=51310p
.meas tran v_qs3_54 find v(qs3) at=51310p
.meas tran v_qc4_54 find v(qc4) at=51310p
.meas tran v_qs0_55 find v(qs0) at=52210p
.meas tran v_qs1_55 find v(qs1) at=52210p
.meas tran v_qs2_55 find v(qs2) at=52210p
.meas tran v_qs3_55 find v(qs3) at=52210p
.meas tran v_qc4_55 find v(qc4) at=52210p
.meas tran v_qs0_56 find v(qs0) at=53110p
.meas tran v_qs1_56 find v(qs1) at=53110p
.meas tran v_qs2_56 find v(qs2) at=53110p
.meas tran v_qs3_56 find v(qs3) at=53110p
.meas tran v_qc4_56 find v(qc4) at=53110p
.meas tran v_qs0_57 find v(qs0) at=54010p
.meas tran v_qs1_57 find v(qs1) at=54010p
.meas tran v_qs2_57 find v(qs2) at=54010p
.meas tran v_qs3_57 find v(qs3) at=54010p
.meas tran v_qc4_57 find v(qc4) at=54010p
.meas tran v_qs0_58 find v(qs0) at=54910p
.meas tran v_qs1_58 find v(qs1) at=54910p
.meas tran v_qs2_58 find v(qs2) at=54910p
.meas tran v_qs3_58 find v(qs3) at=54910p
.meas tran v_qc4_58 find v(qc4) at=54910p
.meas tran v_qs0_59 find v(qs0) at=55810p
.meas tran v_qs1_59 find v(qs1) at=55810p
.meas tran v_qs2_59 find v(qs2) at=55810p
.meas tran v_qs3_59 find v(qs3) at=55810p
.meas tran v_qc4_59 find v(qc4) at=55810p
.meas tran v_qs0_60 find v(qs0) at=56710p
.meas tran v_qs1_60 find v(qs1) at=56710p
.meas tran v_qs2_60 find v(qs2) at=56710p
.meas tran v_qs3_60 find v(qs3) at=56710p
.meas tran v_qc4_60 find v(qc4) at=56710p
.meas tran v_qs0_61 find v(qs0) at=57610p
.meas tran v_qs1_61 find v(qs1) at=57610p
.meas tran v_qs2_61 find v(qs2) at=57610p
.meas tran v_qs3_61 find v(qs3) at=57610p
.meas tran v_qc4_61 find v(qc4) at=57610p
.meas tran v_qs0_62 find v(qs0) at=58510p
.meas tran v_qs1_62 find v(qs1) at=58510p
.meas tran v_qs2_62 find v(qs2) at=58510p
.meas tran v_qs3_62 find v(qs3) at=58510p
.meas tran v_qc4_62 find v(qc4) at=58510p
.meas tran v_qs0_63 find v(qs0) at=59410p
.meas tran v_qs1_63 find v(qs1) at=59410p
.meas tran v_qs2_63 find v(qs2) at=59410p
.meas tran v_qs3_63 find v(qs3) at=59410p
.meas tran v_qc4_63 find v(qc4) at=59410p
.meas tran v_qs0_64 find v(qs0) at=60310p
.meas tran v_qs1_64 find v(qs1) at=60310p
.meas tran v_qs2_64 find v(qs2) at=60310p
.meas tran v_qs3_64 find v(qs3) at=60310p
.meas tran v_qc4_64 find v(qc4) at=60310p
.meas tran v_qs0_65 find v(qs0) at=61210p
.meas tran v_qs1_65 find v(qs1) at=61210p
.meas tran v_qs2_65 find v(qs2) at=61210p
.meas tran v_qs3_65 find v(qs3) at=61210p
.meas tran v_qc4_65 find v(qc4) at=61210p
.meas tran v_qs0_66 find v(qs0) at=62110p
.meas tran v_qs1_66 find v(qs1) at=62110p
.meas tran v_qs2_66 find v(qs2) at=62110p
.meas tran v_qs3_66 find v(qs3) at=62110p
.meas tran v_qc4_66 find v(qc4) at=62110p
.meas tran v_qs0_67 find v(qs0) at=63010p
.meas tran v_qs1_67 find v(qs1) at=63010p
.meas tran v_qs2_67 find v(qs2) at=63010p
.meas tran v_qs3_67 find v(qs3) at=63010p
.meas tran v_qc4_67 find v(qc4) at=63010p
.meas tran v_qs0_68 find v(qs0) at=63910p
.meas tran v_qs1_68 find v(qs1) at=63910p
.meas tran v_qs2_68 find v(qs2) at=63910p
.meas tran v_qs3_68 find v(qs3) at=63910p
.meas tran v_qc4_68 find v(qc4) at=63910p
.meas tran v_qs0_69 find v(qs0) at=64810p
.meas tran v_qs1_69 find v(qs1) at=64810p
.meas tran v_qs2_69 find v(qs2) at=64810p
.meas tran v_qs3_69 find v(qs3) at=64810p
.meas tran v_qc4_69 find v(qc4) at=64810p
.meas tran v_qs0_70 find v(qs0) at=65710p
.meas tran v_qs1_70 find v(qs1) at=65710p
.meas tran v_qs2_70 find v(qs2) at=65710p
.meas tran v_qs3_70 find v(qs3) at=65710p
.meas tran v_qc4_70 find v(qc4) at=65710p
.meas tran v_qs0_71 find v(qs0) at=66610p
.meas tran v_qs1_71 find v(qs1) at=66610p
.meas tran v_qs2_71 find v(qs2) at=66610p
.meas tran v_qs3_71 find v(qs3) at=66610p
.meas tran v_qc4_71 find v(qc4) at=66610p
.meas tran v_qs0_72 find v(qs0) at=67510p
.meas tran v_qs1_72 find v(qs1) at=67510p
.meas tran v_qs2_72 find v(qs2) at=67510p
.meas tran v_qs3_72 find v(qs3) at=67510p
.meas tran v_qc4_72 find v(qc4) at=67510p
.meas tran v_qs0_73 find v(qs0) at=68410p
.meas tran v_qs1_73 find v(qs1) at=68410p
.meas tran v_qs2_73 find v(qs2) at=68410p
.meas tran v_qs3_73 find v(qs3) at=68410p
.meas tran v_qc4_73 find v(qc4) at=68410p
.meas tran v_qs0_74 find v(qs0) at=69310p
.meas tran v_qs1_74 find v(qs1) at=69310p
.meas tran v_qs2_74 find v(qs2) at=69310p
.meas tran v_qs3_74 find v(qs3) at=69310p
.meas tran v_qc4_74 find v(qc4) at=69310p
.meas tran v_qs0_75 find v(qs0) at=70210p
.meas tran v_qs1_75 find v(qs1) at=70210p
.meas tran v_qs2_75 find v(qs2) at=70210p
.meas tran v_qs3_75 find v(qs3) at=70210p
.meas tran v_qc4_75 find v(qc4) at=70210p
.meas tran v_qs0_76 find v(qs0) at=71110p
.meas tran v_qs1_76 find v(qs1) at=71110p
.meas tran v_qs2_76 find v(qs2) at=71110p
.meas tran v_qs3_76 find v(qs3) at=71110p
.meas tran v_qc4_76 find v(qc4) at=71110p
.meas tran v_qs0_77 find v(qs0) at=72010p
.meas tran v_qs1_77 find v(qs1) at=72010p
.meas tran v_qs2_77 find v(qs2) at=72010p
.meas tran v_qs3_77 find v(qs3) at=72010p
.meas tran v_qc4_77 find v(qc4) at=72010p
.meas tran v_qs0_78 find v(qs0) at=72910p
.meas tran v_qs1_78 find v(qs1) at=72910p
.meas tran v_qs2_78 find v(qs2) at=72910p
.meas tran v_qs3_78 find v(qs3) at=72910p
.meas tran v_qc4_78 find v(qc4) at=72910p
.meas tran v_qs0_79 find v(qs0) at=73810p
.meas tran v_qs1_79 find v(qs1) at=73810p
.meas tran v_qs2_79 find v(qs2) at=73810p
.meas tran v_qs3_79 find v(qs3) at=73810p
.meas tran v_qc4_79 find v(qc4) at=73810p
.meas tran v_qs0_80 find v(qs0) at=74710p
.meas tran v_qs1_80 find v(qs1) at=74710p
.meas tran v_qs2_80 find v(qs2) at=74710p
.meas tran v_qs3_80 find v(qs3) at=74710p
.meas tran v_qc4_80 find v(qc4) at=74710p
.meas tran v_qs0_81 find v(qs0) at=75610p
.meas tran v_qs1_81 find v(qs1) at=75610p
.meas tran v_qs2_81 find v(qs2) at=75610p
.meas tran v_qs3_81 find v(qs3) at=75610p
.meas tran v_qc4_81 find v(qc4) at=75610p
.meas tran v_qs0_82 find v(qs0) at=76510p
.meas tran v_qs1_82 find v(qs1) at=76510p
.meas tran v_qs2_82 find v(qs2) at=76510p
.meas tran v_qs3_82 find v(qs3) at=76510p
.meas tran v_qc4_82 find v(qc4) at=76510p
.meas tran v_qs0_83 find v(qs0) at=77410p
.meas tran v_qs1_83 find v(qs1) at=77410p
.meas tran v_qs2_83 find v(qs2) at=77410p
.meas tran v_qs3_83 find v(qs3) at=77410p
.meas tran v_qc4_83 find v(qc4) at=77410p
.meas tran v_qs0_84 find v(qs0) at=78310p
.meas tran v_qs1_84 find v(qs1) at=78310p
.meas tran v_qs2_84 find v(qs2) at=78310p
.meas tran v_qs3_84 find v(qs3) at=78310p
.meas tran v_qc4_84 find v(qc4) at=78310p
.meas tran v_qs0_85 find v(qs0) at=79210p
.meas tran v_qs1_85 find v(qs1) at=79210p
.meas tran v_qs2_85 find v(qs2) at=79210p
.meas tran v_qs3_85 find v(qs3) at=79210p
.meas tran v_qc4_85 find v(qc4) at=79210p
.meas tran v_qs0_86 find v(qs0) at=80110p
.meas tran v_qs1_86 find v(qs1) at=80110p
.meas tran v_qs2_86 find v(qs2) at=80110p
.meas tran v_qs3_86 find v(qs3) at=80110p
.meas tran v_qc4_86 find v(qc4) at=80110p
.meas tran v_qs0_87 find v(qs0) at=81010p
.meas tran v_qs1_87 find v(qs1) at=81010p
.meas tran v_qs2_87 find v(qs2) at=81010p
.meas tran v_qs3_87 find v(qs3) at=81010p
.meas tran v_qc4_87 find v(qc4) at=81010p
.meas tran v_qs0_88 find v(qs0) at=81910p
.meas tran v_qs1_88 find v(qs1) at=81910p
.meas tran v_qs2_88 find v(qs2) at=81910p
.meas tran v_qs3_88 find v(qs3) at=81910p
.meas tran v_qc4_88 find v(qc4) at=81910p
.meas tran v_qs0_89 find v(qs0) at=82810p
.meas tran v_qs1_89 find v(qs1) at=82810p
.meas tran v_qs2_89 find v(qs2) at=82810p
.meas tran v_qs3_89 find v(qs3) at=82810p
.meas tran v_qc4_89 find v(qc4) at=82810p
.meas tran v_qs0_90 find v(qs0) at=83710p
.meas tran v_qs1_90 find v(qs1) at=83710p
.meas tran v_qs2_90 find v(qs2) at=83710p
.meas tran v_qs3_90 find v(qs3) at=83710p
.meas tran v_qc4_90 find v(qc4) at=83710p
.meas tran v_qs0_91 find v(qs0) at=84610p
.meas tran v_qs1_91 find v(qs1) at=84610p
.meas tran v_qs2_91 find v(qs2) at=84610p
.meas tran v_qs3_91 find v(qs3) at=84610p
.meas tran v_qc4_91 find v(qc4) at=84610p
.meas tran v_qs0_92 find v(qs0) at=85510p
.meas tran v_qs1_92 find v(qs1) at=85510p
.meas tran v_qs2_92 find v(qs2) at=85510p
.meas tran v_qs3_92 find v(qs3) at=85510p
.meas tran v_qc4_92 find v(qc4) at=85510p
.meas tran v_qs0_93 find v(qs0) at=86410p
.meas tran v_qs1_93 find v(qs1) at=86410p
.meas tran v_qs2_93 find v(qs2) at=86410p
.meas tran v_qs3_93 find v(qs3) at=86410p
.meas tran v_qc4_93 find v(qc4) at=86410p
.meas tran v_qs0_94 find v(qs0) at=87310p
.meas tran v_qs1_94 find v(qs1) at=87310p
.meas tran v_qs2_94 find v(qs2) at=87310p
.meas tran v_qs3_94 find v(qs3) at=87310p
.meas tran v_qc4_94 find v(qc4) at=87310p
.meas tran v_qs0_95 find v(qs0) at=88210p
.meas tran v_qs1_95 find v(qs1) at=88210p
.meas tran v_qs2_95 find v(qs2) at=88210p
.meas tran v_qs3_95 find v(qs3) at=88210p
.meas tran v_qc4_95 find v(qc4) at=88210p
.meas tran v_qs0_96 find v(qs0) at=89110p
.meas tran v_qs1_96 find v(qs1) at=89110p
.meas tran v_qs2_96 find v(qs2) at=89110p
.meas tran v_qs3_96 find v(qs3) at=89110p
.meas tran v_qc4_96 find v(qc4) at=89110p
.meas tran v_qs0_97 find v(qs0) at=90010p
.meas tran v_qs1_97 find v(qs1) at=90010p
.meas tran v_qs2_97 find v(qs2) at=90010p
.meas tran v_qs3_97 find v(qs3) at=90010p
.meas tran v_qc4_97 find v(qc4) at=90010p
.meas tran v_qs0_98 find v(qs0) at=90910p
.meas tran v_qs1_98 find v(qs1) at=90910p
.meas tran v_qs2_98 find v(qs2) at=90910p
.meas tran v_qs3_98 find v(qs3) at=90910p
.meas tran v_qc4_98 find v(qc4) at=90910p
.meas tran v_qs0_99 find v(qs0) at=91810p
.meas tran v_qs1_99 find v(qs1) at=91810p
.meas tran v_qs2_99 find v(qs2) at=91810p
.meas tran v_qs3_99 find v(qs3) at=91810p
.meas tran v_qc4_99 find v(qc4) at=91810p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=1900p to=2900p
.meas tran tq_ar1_1 when v(xdut.ar1)=0.9 cross=1 from=1900p to=2900p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=1900p to=2900p
.meas tran tq_br2_1 when v(xdut.br2)=0.9 cross=1 from=1900p to=2900p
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
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=2800p to=3800p
.meas tran tq_br2_2 when v(xdut.br2)=0.9 cross=1 from=2800p to=3800p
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
.meas tran tq_br1_3 when v(xdut.br1)=0.9 cross=1 from=3700p to=4700p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=3700p to=4700p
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
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=4600p to=5600p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=4600p to=5600p
.meas tran tq_br2_4 when v(xdut.br2)=0.9 cross=1 from=4600p to=5600p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=4600p to=5600p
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
.meas tran tq_ar1_5 when v(xdut.ar1)=0.9 cross=1 from=5500p to=6500p
.meas tran tq_ar2_5 when v(xdut.ar2)=0.9 cross=1 from=5500p to=6500p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=5500p to=6500p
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
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=6400p to=7400p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=6400p to=7400p
.meas tran tq_cr_6 when v(xdut.cr)=0.9 cross=1 from=6400p to=7400p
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
.meas tran tq_ar1_7 when v(xdut.ar1)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_ar2_7 when v(xdut.ar2)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_br0_7 when v(xdut.br0)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_br2_7 when v(xdut.br2)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=7300p to=8300p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=7300p to=8300p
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
.meas tran tq_ar1_8 when v(xdut.ar1)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_br1_8 when v(xdut.br1)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=8200p to=9200p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=8200p to=9200p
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
.meas tran tq_br0_9 when v(xdut.br0)=0.9 cross=1 from=9100p to=10100p
.meas tran tq_br1_9 when v(xdut.br1)=0.9 cross=1 from=9100p to=10100p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=9100p to=10100p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=9100p to=10100p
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
.meas tran tq_ar2_10 when v(xdut.ar2)=0.9 cross=1 from=10000p to=11000p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=10000p to=11000p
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
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br0_11 when v(xdut.br0)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=10900p to=11900p
.meas tran tq_br3_11 when v(xdut.br3)=0.9 cross=1 from=10900p to=11900p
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
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=11800p to=12800p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=11800p to=12800p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=11800p to=12800p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=11800p to=12800p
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
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=12700p to=13700p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=12700p to=13700p
.meas tran tq_br0_13 when v(xdut.br0)=0.9 cross=1 from=12700p to=13700p
.meas tran tq_br1_13 when v(xdut.br1)=0.9 cross=1 from=12700p to=13700p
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
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=13600p to=14600p
.meas tran tq_ar2_14 when v(xdut.ar2)=0.9 cross=1 from=13600p to=14600p
.meas tran tq_br1_14 when v(xdut.br1)=0.9 cross=1 from=13600p to=14600p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=13600p to=14600p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=13600p to=14600p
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
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_ar2_15 when v(xdut.ar2)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=14500p to=15500p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=14500p to=15500p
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
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=15400p to=16400p
.meas tran tq_cr_16 when v(xdut.cr)=0.9 cross=1 from=15400p to=16400p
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
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_ar1_17 when v(xdut.ar1)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_br3_17 when v(xdut.br3)=0.9 cross=1 from=16300p to=17300p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=16300p to=17300p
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
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_br0_18 when v(xdut.br0)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=17200p to=18200p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=17200p to=18200p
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
.meas tran tq_ar0_19 when v(xdut.ar0)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_ar1_19 when v(xdut.ar1)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_br0_19 when v(xdut.br0)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=18100p to=19100p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=18100p to=19100p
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
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_ar1_20 when v(xdut.ar1)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_ar2_20 when v(xdut.ar2)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_ar3_20 when v(xdut.ar3)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_br0_20 when v(xdut.br0)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_br2_20 when v(xdut.br2)=0.9 cross=1 from=19000p to=20000p
.meas tran tq_br3_20 when v(xdut.br3)=0.9 cross=1 from=19000p to=20000p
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
.meas tran tq_ar0_21 when v(xdut.ar0)=0.9 cross=1 from=19900p to=20900p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=19900p to=20900p
.meas tran tq_br0_21 when v(xdut.br0)=0.9 cross=1 from=19900p to=20900p
.meas tran tq_br1_21 when v(xdut.br1)=0.9 cross=1 from=19900p to=20900p
.meas tran tq_br2_21 when v(xdut.br2)=0.9 cross=1 from=19900p to=20900p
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
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=20800p to=21800p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=20800p to=21800p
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
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_br1_23 when v(xdut.br1)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=21700p to=22700p
.meas tran tq_br3_23 when v(xdut.br3)=0.9 cross=1 from=21700p to=22700p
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
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar2_24 when v(xdut.ar2)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_br0_24 when v(xdut.br0)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_br2_24 when v(xdut.br2)=0.9 cross=1 from=22600p to=23600p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=22600p to=23600p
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
.meas tran tq_ar1_25 when v(xdut.ar1)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br2_25 when v(xdut.br2)=0.9 cross=1 from=23500p to=24500p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=23500p to=24500p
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
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_br2_27 when v(xdut.br2)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_br3_27 when v(xdut.br3)=0.9 cross=1 from=25300p to=26300p
.meas tran tq_cr_27 when v(xdut.cr)=0.9 cross=1 from=25300p to=26300p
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
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=27100p to=28100p
.meas tran tq_br2_29 when v(xdut.br2)=0.9 cross=1 from=27100p to=28100p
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
.meas tran tq_ar1_30 when v(xdut.ar1)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_ar2_30 when v(xdut.ar2)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_ar3_30 when v(xdut.ar3)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_br2_30 when v(xdut.br2)=0.9 cross=1 from=28000p to=29000p
.meas tran tq_cr_30 when v(xdut.cr)=0.9 cross=1 from=28000p to=29000p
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
.meas tran tq_ar0_31 when v(xdut.ar0)=0.9 cross=1 from=28900p to=29900p
.meas tran tq_ar2_31 when v(xdut.ar2)=0.9 cross=1 from=28900p to=29900p
.meas tran tq_br0_31 when v(xdut.br0)=0.9 cross=1 from=28900p to=29900p
.meas tran tq_br2_31 when v(xdut.br2)=0.9 cross=1 from=28900p to=29900p
.meas tran tq_br3_31 when v(xdut.br3)=0.9 cross=1 from=28900p to=29900p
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
.meas tran tq_ar1_32 when v(xdut.ar1)=0.9 cross=1 from=29800p to=30800p
.meas tran tq_ar2_32 when v(xdut.ar2)=0.9 cross=1 from=29800p to=30800p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=29800p to=30800p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=29800p to=30800p
.meas tran tq_br1_32 when v(xdut.br1)=0.9 cross=1 from=29800p to=30800p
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
.meas tran tq_ar1_33 when v(xdut.ar1)=0.9 cross=1 from=30700p to=31700p
.meas tran tq_ar2_33 when v(xdut.ar2)=0.9 cross=1 from=30700p to=31700p
.meas tran tq_br3_33 when v(xdut.br3)=0.9 cross=1 from=30700p to=31700p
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
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_ar2_34 when v(xdut.ar2)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_br0_34 when v(xdut.br0)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_br1_34 when v(xdut.br1)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_br2_34 when v(xdut.br2)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_br3_34 when v(xdut.br3)=0.9 cross=1 from=31600p to=32600p
.meas tran tq_cr_34 when v(xdut.cr)=0.9 cross=1 from=31600p to=32600p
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
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=32500p to=33500p
.meas tran tq_br2_35 when v(xdut.br2)=0.9 cross=1 from=32500p to=33500p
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
.meas tran tq_ar0_36 when v(xdut.ar0)=0.9 cross=1 from=33400p to=34400p
.meas tran tq_ar1_36 when v(xdut.ar1)=0.9 cross=1 from=33400p to=34400p
.meas tran tq_ar3_36 when v(xdut.ar3)=0.9 cross=1 from=33400p to=34400p
.meas tran tq_br3_36 when v(xdut.br3)=0.9 cross=1 from=33400p to=34400p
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
.meas tran tq_ar0_37 when v(xdut.ar0)=0.9 cross=1 from=34300p to=35300p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=34300p to=35300p
.meas tran tq_ar2_37 when v(xdut.ar2)=0.9 cross=1 from=34300p to=35300p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=34300p to=35300p
.meas tran tq_br1_37 when v(xdut.br1)=0.9 cross=1 from=34300p to=35300p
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
.meas tran tq_br0_38 when v(xdut.br0)=0.9 cross=1 from=35200p to=36200p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=35200p to=36200p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=35200p to=36200p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=35200p to=36200p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=35200p to=36200p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=35200p to=36200p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=35200p to=36200p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=35200p to=36200p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=35200p to=36200p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=35200p to=36200p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=35200p to=36200p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=35200p to=36200p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=35200p to=36200p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=35200p to=36200p
.meas tran tq_ar3_39 when v(xdut.ar3)=0.9 cross=1 from=36100p to=37100p
.meas tran tq_br0_39 when v(xdut.br0)=0.9 cross=1 from=36100p to=37100p
.meas tran tq_br1_39 when v(xdut.br1)=0.9 cross=1 from=36100p to=37100p
.meas tran tq_br2_39 when v(xdut.br2)=0.9 cross=1 from=36100p to=37100p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=36100p to=37100p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=36100p to=37100p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=36100p to=37100p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=36100p to=37100p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=36100p to=37100p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=36100p to=37100p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=36100p to=37100p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=36100p to=37100p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=36100p to=37100p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=36100p to=37100p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=37000p to=38000p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=37000p to=38000p
.meas tran tq_br2_40 when v(xdut.br2)=0.9 cross=1 from=37000p to=38000p
.meas tran tq_cr_40 when v(xdut.cr)=0.9 cross=1 from=37000p to=38000p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=37000p to=38000p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=37000p to=38000p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=37000p to=38000p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=37000p to=38000p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=37000p to=38000p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=37000p to=38000p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=37000p to=38000p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=37000p to=38000p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=37000p to=38000p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=37000p to=38000p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_ar2_41 when v(xdut.ar2)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_br0_41 when v(xdut.br0)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_br3_41 when v(xdut.br3)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_cr_41 when v(xdut.cr)=0.9 cross=1 from=37900p to=38900p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=37900p to=38900p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=37900p to=38900p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=37900p to=38900p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=37900p to=38900p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=37900p to=38900p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=37900p to=38900p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=37900p to=38900p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=37900p to=38900p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=37900p to=38900p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=37900p to=38900p
.meas tran tq_ar0_42 when v(xdut.ar0)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_ar1_42 when v(xdut.ar1)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_br1_42 when v(xdut.br1)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_br3_42 when v(xdut.br3)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_cr_42 when v(xdut.cr)=0.9 cross=1 from=38800p to=39800p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=38800p to=39800p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=38800p to=39800p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=38800p to=39800p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=38800p to=39800p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=38800p to=39800p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=38800p to=39800p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=38800p to=39800p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=38800p to=39800p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=38800p to=39800p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=38800p to=39800p
.meas tran tq_ar0_43 when v(xdut.ar0)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_ar1_43 when v(xdut.ar1)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_ar2_43 when v(xdut.ar2)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_br0_43 when v(xdut.br0)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_br1_43 when v(xdut.br1)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_br3_43 when v(xdut.br3)=0.9 cross=1 from=39700p to=40700p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=39700p to=40700p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=39700p to=40700p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=39700p to=40700p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=39700p to=40700p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=39700p to=40700p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=39700p to=40700p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=39700p to=40700p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=39700p to=40700p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=39700p to=40700p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=39700p to=40700p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=40600p to=41600p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=40600p to=41600p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=40600p to=41600p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=40600p to=41600p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=40600p to=41600p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=40600p to=41600p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=40600p to=41600p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=40600p to=41600p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=40600p to=41600p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=40600p to=41600p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=40600p to=41600p
.meas tran tq_ar0_45 when v(xdut.ar0)=0.9 cross=1 from=41500p to=42500p
.meas tran tq_ar2_45 when v(xdut.ar2)=0.9 cross=1 from=41500p to=42500p
.meas tran tq_br0_45 when v(xdut.br0)=0.9 cross=1 from=41500p to=42500p
.meas tran tq_br1_45 when v(xdut.br1)=0.9 cross=1 from=41500p to=42500p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=41500p to=42500p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=41500p to=42500p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=41500p to=42500p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=41500p to=42500p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=41500p to=42500p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=41500p to=42500p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=41500p to=42500p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=41500p to=42500p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=41500p to=42500p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=41500p to=42500p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=41500p to=42500p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=42400p to=43400p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=42400p to=43400p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=42400p to=43400p
.meas tran tq_br0_46 when v(xdut.br0)=0.9 cross=1 from=42400p to=43400p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=42400p to=43400p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=42400p to=43400p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=42400p to=43400p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=42400p to=43400p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=42400p to=43400p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=42400p to=43400p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=42400p to=43400p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=42400p to=43400p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=42400p to=43400p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=42400p to=43400p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=42400p to=43400p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=43300p to=44300p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=43300p to=44300p
.meas tran tq_ar2_47 when v(xdut.ar2)=0.9 cross=1 from=43300p to=44300p
.meas tran tq_br2_47 when v(xdut.br2)=0.9 cross=1 from=43300p to=44300p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=43300p to=44300p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=43300p to=44300p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=43300p to=44300p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=43300p to=44300p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=43300p to=44300p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=43300p to=44300p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=43300p to=44300p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=43300p to=44300p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=43300p to=44300p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=43300p to=44300p
.meas tran tq_ar1_48 when v(xdut.ar1)=0.9 cross=1 from=44200p to=45200p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=44200p to=45200p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=44200p to=45200p
.meas tran tq_br1_48 when v(xdut.br1)=0.9 cross=1 from=44200p to=45200p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=44200p to=45200p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=44200p to=45200p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=44200p to=45200p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=44200p to=45200p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=44200p to=45200p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=44200p to=45200p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=44200p to=45200p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=44200p to=45200p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=44200p to=45200p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=44200p to=45200p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=45100p to=46100p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=45100p to=46100p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=45100p to=46100p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=45100p to=46100p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=45100p to=46100p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=45100p to=46100p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=45100p to=46100p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=45100p to=46100p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=45100p to=46100p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=45100p to=46100p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=45100p to=46100p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=45100p to=46100p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=45100p to=46100p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=45100p to=46100p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_ar3_50 when v(xdut.ar3)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=46000p to=47000p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=46000p to=47000p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=46000p to=47000p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=46000p to=47000p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=46000p to=47000p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=46000p to=47000p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=46000p to=47000p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=46000p to=47000p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=46000p to=47000p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=46000p to=47000p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=46000p to=47000p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=46900p to=47900p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=46900p to=47900p
.meas tran tq_br2_51 when v(xdut.br2)=0.9 cross=1 from=46900p to=47900p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=46900p to=47900p
.meas tran tq_cr_51 when v(xdut.cr)=0.9 cross=1 from=46900p to=47900p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=46900p to=47900p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=46900p to=47900p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=46900p to=47900p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=46900p to=47900p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=46900p to=47900p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=46900p to=47900p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=46900p to=47900p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=46900p to=47900p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=46900p to=47900p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=46900p to=47900p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=47800p to=48800p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=47800p to=48800p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=47800p to=48800p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=47800p to=48800p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=47800p to=48800p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=47800p to=48800p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=47800p to=48800p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=47800p to=48800p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=47800p to=48800p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=47800p to=48800p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=47800p to=48800p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=48700p to=49700p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=48700p to=49700p
.meas tran tq_br2_53 when v(xdut.br2)=0.9 cross=1 from=48700p to=49700p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=48700p to=49700p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=48700p to=49700p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=48700p to=49700p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=48700p to=49700p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=48700p to=49700p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=48700p to=49700p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=48700p to=49700p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=48700p to=49700p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=48700p to=49700p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=48700p to=49700p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=48700p to=49700p
.meas tran tq_ar2_54 when v(xdut.ar2)=0.9 cross=1 from=49600p to=50600p
.meas tran tq_ar3_54 when v(xdut.ar3)=0.9 cross=1 from=49600p to=50600p
.meas tran tq_cr_54 when v(xdut.cr)=0.9 cross=1 from=49600p to=50600p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=49600p to=50600p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=49600p to=50600p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=49600p to=50600p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=49600p to=50600p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=49600p to=50600p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=49600p to=50600p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=49600p to=50600p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=49600p to=50600p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=49600p to=50600p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=49600p to=50600p
.meas tran tq_ar0_55 when v(xdut.ar0)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_ar1_55 when v(xdut.ar1)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_ar2_55 when v(xdut.ar2)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_ar3_55 when v(xdut.ar3)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_br0_55 when v(xdut.br0)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_br1_55 when v(xdut.br1)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=50500p to=51500p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=50500p to=51500p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=50500p to=51500p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=50500p to=51500p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=50500p to=51500p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=50500p to=51500p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=50500p to=51500p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=50500p to=51500p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=50500p to=51500p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=50500p to=51500p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=50500p to=51500p
.meas tran tq_ar1_56 when v(xdut.ar1)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_br1_56 when v(xdut.br1)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_br2_56 when v(xdut.br2)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=51400p to=52400p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=51400p to=52400p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=51400p to=52400p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=51400p to=52400p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=51400p to=52400p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=51400p to=52400p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=51400p to=52400p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=51400p to=52400p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=51400p to=52400p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=51400p to=52400p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=51400p to=52400p
.meas tran tq_ar1_57 when v(xdut.ar1)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_ar2_57 when v(xdut.ar2)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_ar3_57 when v(xdut.ar3)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_br0_57 when v(xdut.br0)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_br3_57 when v(xdut.br3)=0.9 cross=1 from=52300p to=53300p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=52300p to=53300p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=52300p to=53300p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=52300p to=53300p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=52300p to=53300p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=52300p to=53300p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=52300p to=53300p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=52300p to=53300p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=52300p to=53300p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=52300p to=53300p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=52300p to=53300p
.meas tran tq_ar2_58 when v(xdut.ar2)=0.9 cross=1 from=53200p to=54200p
.meas tran tq_br3_58 when v(xdut.br3)=0.9 cross=1 from=53200p to=54200p
.meas tran tq_cr_58 when v(xdut.cr)=0.9 cross=1 from=53200p to=54200p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=53200p to=54200p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=53200p to=54200p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=53200p to=54200p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=53200p to=54200p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=53200p to=54200p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=53200p to=54200p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=53200p to=54200p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=53200p to=54200p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=53200p to=54200p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=53200p to=54200p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=54100p to=55100p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=54100p to=55100p
.meas tran tq_br0_59 when v(xdut.br0)=0.9 cross=1 from=54100p to=55100p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=54100p to=55100p
.meas tran tq_cr_59 when v(xdut.cr)=0.9 cross=1 from=54100p to=55100p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=54100p to=55100p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=54100p to=55100p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=54100p to=55100p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=54100p to=55100p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=54100p to=55100p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=54100p to=55100p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=54100p to=55100p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=54100p to=55100p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=54100p to=55100p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=54100p to=55100p
.meas tran tq_ar1_60 when v(xdut.ar1)=0.9 cross=1 from=55000p to=56000p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=55000p to=56000p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=55000p to=56000p
.meas tran tq_br2_60 when v(xdut.br2)=0.9 cross=1 from=55000p to=56000p
.meas tran tq_br3_60 when v(xdut.br3)=0.9 cross=1 from=55000p to=56000p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=55000p to=56000p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=55000p to=56000p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=55000p to=56000p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=55000p to=56000p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=55000p to=56000p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=55000p to=56000p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=55000p to=56000p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=55000p to=56000p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=55000p to=56000p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=55000p to=56000p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=55900p to=56900p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=55900p to=56900p
.meas tran tq_br2_61 when v(xdut.br2)=0.9 cross=1 from=55900p to=56900p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=55900p to=56900p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=55900p to=56900p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=55900p to=56900p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=55900p to=56900p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=55900p to=56900p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=55900p to=56900p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=55900p to=56900p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=55900p to=56900p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=55900p to=56900p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=55900p to=56900p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=55900p to=56900p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=56800p to=57800p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=56800p to=57800p
.meas tran tq_br0_62 when v(xdut.br0)=0.9 cross=1 from=56800p to=57800p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=56800p to=57800p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=56800p to=57800p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=56800p to=57800p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=56800p to=57800p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=56800p to=57800p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=56800p to=57800p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=56800p to=57800p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=56800p to=57800p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=56800p to=57800p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=56800p to=57800p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=56800p to=57800p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=56800p to=57800p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=57700p to=58700p
.meas tran tq_br0_63 when v(xdut.br0)=0.9 cross=1 from=57700p to=58700p
.meas tran tq_br1_63 when v(xdut.br1)=0.9 cross=1 from=57700p to=58700p
.meas tran tq_br2_63 when v(xdut.br2)=0.9 cross=1 from=57700p to=58700p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=57700p to=58700p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=57700p to=58700p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=57700p to=58700p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=57700p to=58700p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=57700p to=58700p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=57700p to=58700p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=57700p to=58700p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=57700p to=58700p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=57700p to=58700p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=57700p to=58700p
.meas tran tq_ar0_64 when v(xdut.ar0)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_ar1_64 when v(xdut.ar1)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_ar2_64 when v(xdut.ar2)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_br0_64 when v(xdut.br0)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_br2_64 when v(xdut.br2)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=58600p to=59600p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=58600p to=59600p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=58600p to=59600p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=58600p to=59600p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=58600p to=59600p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=58600p to=59600p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=58600p to=59600p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=58600p to=59600p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=58600p to=59600p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=58600p to=59600p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=58600p to=59600p
.meas tran tq_ar3_65 when v(xdut.ar3)=0.9 cross=1 from=59500p to=60500p
.meas tran tq_br2_65 when v(xdut.br2)=0.9 cross=1 from=59500p to=60500p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=59500p to=60500p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=59500p to=60500p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=59500p to=60500p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=59500p to=60500p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=59500p to=60500p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=59500p to=60500p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=59500p to=60500p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=59500p to=60500p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=59500p to=60500p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=59500p to=60500p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=59500p to=60500p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=60400p to=61400p
.meas tran tq_br1_66 when v(xdut.br1)=0.9 cross=1 from=60400p to=61400p
.meas tran tq_br2_66 when v(xdut.br2)=0.9 cross=1 from=60400p to=61400p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=60400p to=61400p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=60400p to=61400p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=60400p to=61400p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=60400p to=61400p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=60400p to=61400p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=60400p to=61400p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=60400p to=61400p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=60400p to=61400p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=60400p to=61400p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=60400p to=61400p
.meas tran tq_ar1_67 when v(xdut.ar1)=0.9 cross=1 from=61300p to=62300p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=61300p to=62300p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=61300p to=62300p
.meas tran tq_br1_67 when v(xdut.br1)=0.9 cross=1 from=61300p to=62300p
.meas tran tq_br3_67 when v(xdut.br3)=0.9 cross=1 from=61300p to=62300p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=61300p to=62300p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=61300p to=62300p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=61300p to=62300p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=61300p to=62300p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=61300p to=62300p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=61300p to=62300p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=61300p to=62300p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=61300p to=62300p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=61300p to=62300p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=61300p to=62300p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=62200p to=63200p
.meas tran tq_ar2_68 when v(xdut.ar2)=0.9 cross=1 from=62200p to=63200p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=62200p to=63200p
.meas tran tq_cr_68 when v(xdut.cr)=0.9 cross=1 from=62200p to=63200p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=62200p to=63200p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=62200p to=63200p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=62200p to=63200p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=62200p to=63200p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=62200p to=63200p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=62200p to=63200p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=62200p to=63200p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=62200p to=63200p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=62200p to=63200p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=62200p to=63200p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=63100p to=64100p
.meas tran tq_br0_69 when v(xdut.br0)=0.9 cross=1 from=63100p to=64100p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=63100p to=64100p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=63100p to=64100p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=63100p to=64100p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=63100p to=64100p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=63100p to=64100p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=63100p to=64100p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=63100p to=64100p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=63100p to=64100p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=63100p to=64100p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=63100p to=64100p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=63100p to=64100p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=63100p to=64100p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_br2_70 when v(xdut.br2)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=64000p to=65000p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=64000p to=65000p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=64000p to=65000p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=64000p to=65000p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=64000p to=65000p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=64000p to=65000p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=64000p to=65000p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=64000p to=65000p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=64000p to=65000p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=64000p to=65000p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=64000p to=65000p
.meas tran tq_ar1_71 when v(xdut.ar1)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_br0_71 when v(xdut.br0)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_br1_71 when v(xdut.br1)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=64900p to=65900p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=64900p to=65900p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=64900p to=65900p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=64900p to=65900p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=64900p to=65900p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=64900p to=65900p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=64900p to=65900p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=64900p to=65900p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=64900p to=65900p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=64900p to=65900p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=64900p to=65900p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=65800p to=66800p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=65800p to=66800p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=65800p to=66800p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=65800p to=66800p
.meas tran tq_br2_72 when v(xdut.br2)=0.9 cross=1 from=65800p to=66800p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=65800p to=66800p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=65800p to=66800p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=65800p to=66800p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=65800p to=66800p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=65800p to=66800p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=65800p to=66800p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=65800p to=66800p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=65800p to=66800p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=65800p to=66800p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=65800p to=66800p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_ar2_73 when v(xdut.ar2)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_ar3_73 when v(xdut.ar3)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_br1_73 when v(xdut.br1)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_br2_73 when v(xdut.br2)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_br3_73 when v(xdut.br3)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=66700p to=67700p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=66700p to=67700p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=66700p to=67700p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=66700p to=67700p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=66700p to=67700p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=66700p to=67700p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=66700p to=67700p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=66700p to=67700p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=66700p to=67700p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=66700p to=67700p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=66700p to=67700p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_ar2_74 when v(xdut.ar2)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_ar3_74 when v(xdut.ar3)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_br0_74 when v(xdut.br0)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_br2_74 when v(xdut.br2)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_br3_74 when v(xdut.br3)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=67600p to=68600p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=67600p to=68600p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=67600p to=68600p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=67600p to=68600p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=67600p to=68600p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=67600p to=68600p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=67600p to=68600p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=67600p to=68600p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=67600p to=68600p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=67600p to=68600p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=67600p to=68600p
.meas tran tq_ar0_75 when v(xdut.ar0)=0.9 cross=1 from=68500p to=69500p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=68500p to=69500p
.meas tran tq_ar2_75 when v(xdut.ar2)=0.9 cross=1 from=68500p to=69500p
.meas tran tq_br2_75 when v(xdut.br2)=0.9 cross=1 from=68500p to=69500p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=68500p to=69500p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=68500p to=69500p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=68500p to=69500p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=68500p to=69500p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=68500p to=69500p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=68500p to=69500p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=68500p to=69500p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=68500p to=69500p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=68500p to=69500p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=68500p to=69500p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=68500p to=69500p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=69400p to=70400p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=69400p to=70400p
.meas tran tq_br1_76 when v(xdut.br1)=0.9 cross=1 from=69400p to=70400p
.meas tran tq_br2_76 when v(xdut.br2)=0.9 cross=1 from=69400p to=70400p
.meas tran tq_br3_76 when v(xdut.br3)=0.9 cross=1 from=69400p to=70400p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=69400p to=70400p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=69400p to=70400p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=69400p to=70400p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=69400p to=70400p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=69400p to=70400p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=69400p to=70400p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=69400p to=70400p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=69400p to=70400p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=69400p to=70400p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=69400p to=70400p
.meas tran tq_ar0_77 when v(xdut.ar0)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_ar1_77 when v(xdut.ar1)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_br0_77 when v(xdut.br0)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_br1_77 when v(xdut.br1)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_br3_77 when v(xdut.br3)=0.9 cross=1 from=70300p to=71300p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=70300p to=71300p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=70300p to=71300p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=70300p to=71300p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=70300p to=71300p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=70300p to=71300p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=70300p to=71300p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=70300p to=71300p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=70300p to=71300p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=70300p to=71300p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=70300p to=71300p
.meas tran tq_ar0_78 when v(xdut.ar0)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_ar2_78 when v(xdut.ar2)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_br2_78 when v(xdut.br2)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_cr_78 when v(xdut.cr)=0.9 cross=1 from=71200p to=72200p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=71200p to=72200p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=71200p to=72200p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=71200p to=72200p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=71200p to=72200p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=71200p to=72200p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=71200p to=72200p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=71200p to=72200p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=71200p to=72200p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=71200p to=72200p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=71200p to=72200p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=72100p to=73100p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=72100p to=73100p
.meas tran tq_br2_79 when v(xdut.br2)=0.9 cross=1 from=72100p to=73100p
.meas tran tq_br3_79 when v(xdut.br3)=0.9 cross=1 from=72100p to=73100p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=72100p to=73100p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=72100p to=73100p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=72100p to=73100p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=72100p to=73100p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=72100p to=73100p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=72100p to=73100p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=72100p to=73100p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=72100p to=73100p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=72100p to=73100p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=72100p to=73100p
.meas tran tq_ar1_80 when v(xdut.ar1)=0.9 cross=1 from=73000p to=74000p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=73000p to=74000p
.meas tran tq_br1_80 when v(xdut.br1)=0.9 cross=1 from=73000p to=74000p
.meas tran tq_br3_80 when v(xdut.br3)=0.9 cross=1 from=73000p to=74000p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=73000p to=74000p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=73000p to=74000p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=73000p to=74000p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=73000p to=74000p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=73000p to=74000p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=73000p to=74000p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=73000p to=74000p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=73000p to=74000p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=73000p to=74000p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=73000p to=74000p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=73000p to=74000p
.meas tran tq_ar1_81 when v(xdut.ar1)=0.9 cross=1 from=73900p to=74900p
.meas tran tq_ar2_81 when v(xdut.ar2)=0.9 cross=1 from=73900p to=74900p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=73900p to=74900p
.meas tran tq_cr_81 when v(xdut.cr)=0.9 cross=1 from=73900p to=74900p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=73900p to=74900p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=73900p to=74900p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=73900p to=74900p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=73900p to=74900p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=73900p to=74900p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=73900p to=74900p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=73900p to=74900p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=73900p to=74900p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=73900p to=74900p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=73900p to=74900p
.meas tran tq_ar0_82 when v(xdut.ar0)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_ar1_82 when v(xdut.ar1)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_br3_82 when v(xdut.br3)=0.9 cross=1 from=74800p to=75800p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=74800p to=75800p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=74800p to=75800p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=74800p to=75800p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=74800p to=75800p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=74800p to=75800p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=74800p to=75800p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=74800p to=75800p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=74800p to=75800p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=74800p to=75800p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=74800p to=75800p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_ar2_83 when v(xdut.ar2)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_ar3_83 when v(xdut.ar3)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_br0_83 when v(xdut.br0)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_br1_83 when v(xdut.br1)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_br3_83 when v(xdut.br3)=0.9 cross=1 from=75700p to=76700p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=75700p to=76700p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=75700p to=76700p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=75700p to=76700p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=75700p to=76700p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=75700p to=76700p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=75700p to=76700p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=75700p to=76700p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=75700p to=76700p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=75700p to=76700p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=75700p to=76700p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=76600p to=77600p
.meas tran tq_ar2_84 when v(xdut.ar2)=0.9 cross=1 from=76600p to=77600p
.meas tran tq_br1_84 when v(xdut.br1)=0.9 cross=1 from=76600p to=77600p
.meas tran tq_br3_84 when v(xdut.br3)=0.9 cross=1 from=76600p to=77600p
.meas tran tq_cr_84 when v(xdut.cr)=0.9 cross=1 from=76600p to=77600p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=76600p to=77600p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=76600p to=77600p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=76600p to=77600p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=76600p to=77600p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=76600p to=77600p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=76600p to=77600p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=76600p to=77600p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=76600p to=77600p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=76600p to=77600p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=76600p to=77600p
.meas tran tq_ar1_85 when v(xdut.ar1)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_ar3_85 when v(xdut.ar3)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_br0_85 when v(xdut.br0)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_cr_85 when v(xdut.cr)=0.9 cross=1 from=77500p to=78500p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=77500p to=78500p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=77500p to=78500p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=77500p to=78500p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=77500p to=78500p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=77500p to=78500p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=77500p to=78500p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=77500p to=78500p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=77500p to=78500p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=77500p to=78500p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=77500p to=78500p
.meas tran tq_ar1_86 when v(xdut.ar1)=0.9 cross=1 from=78400p to=79400p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=78400p to=79400p
.meas tran tq_br0_86 when v(xdut.br0)=0.9 cross=1 from=78400p to=79400p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=78400p to=79400p
.meas tran tq_br3_86 when v(xdut.br3)=0.9 cross=1 from=78400p to=79400p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=78400p to=79400p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=78400p to=79400p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=78400p to=79400p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=78400p to=79400p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=78400p to=79400p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=78400p to=79400p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=78400p to=79400p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=78400p to=79400p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=78400p to=79400p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=78400p to=79400p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=79300p to=80300p
.meas tran tq_ar3_87 when v(xdut.ar3)=0.9 cross=1 from=79300p to=80300p
.meas tran tq_br1_87 when v(xdut.br1)=0.9 cross=1 from=79300p to=80300p
.meas tran tq_br2_87 when v(xdut.br2)=0.9 cross=1 from=79300p to=80300p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=79300p to=80300p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=79300p to=80300p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=79300p to=80300p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=79300p to=80300p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=79300p to=80300p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=79300p to=80300p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=79300p to=80300p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=79300p to=80300p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=79300p to=80300p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=79300p to=80300p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=80200p to=81200p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=80200p to=81200p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=80200p to=81200p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=80200p to=81200p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=80200p to=81200p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=80200p to=81200p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=80200p to=81200p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=80200p to=81200p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=80200p to=81200p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=80200p to=81200p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=80200p to=81200p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=80200p to=81200p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=80200p to=81200p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=80200p to=81200p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=80200p to=81200p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_ar3_89 when v(xdut.ar3)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_br0_89 when v(xdut.br0)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_br1_89 when v(xdut.br1)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=81100p to=82100p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=81100p to=82100p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=81100p to=82100p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=81100p to=82100p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=81100p to=82100p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=81100p to=82100p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=81100p to=82100p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=81100p to=82100p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=81100p to=82100p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=81100p to=82100p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=81100p to=82100p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=82000p to=83000p
.meas tran tq_br1_90 when v(xdut.br1)=0.9 cross=1 from=82000p to=83000p
.meas tran tq_br3_90 when v(xdut.br3)=0.9 cross=1 from=82000p to=83000p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=82000p to=83000p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=82000p to=83000p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=82000p to=83000p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=82000p to=83000p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=82000p to=83000p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=82000p to=83000p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=82000p to=83000p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=82000p to=83000p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=82000p to=83000p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=82000p to=83000p
.meas tran tq_ar0_91 when v(xdut.ar0)=0.9 cross=1 from=82900p to=83900p
.meas tran tq_ar2_91 when v(xdut.ar2)=0.9 cross=1 from=82900p to=83900p
.meas tran tq_ar3_91 when v(xdut.ar3)=0.9 cross=1 from=82900p to=83900p
.meas tran tq_br0_91 when v(xdut.br0)=0.9 cross=1 from=82900p to=83900p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=82900p to=83900p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=82900p to=83900p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=82900p to=83900p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=82900p to=83900p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=82900p to=83900p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=82900p to=83900p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=82900p to=83900p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=82900p to=83900p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=82900p to=83900p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=82900p to=83900p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=82900p to=83900p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_br1_92 when v(xdut.br1)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_br2_92 when v(xdut.br2)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_cr_92 when v(xdut.cr)=0.9 cross=1 from=83800p to=84800p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=83800p to=84800p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=83800p to=84800p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=83800p to=84800p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=83800p to=84800p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=83800p to=84800p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=83800p to=84800p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=83800p to=84800p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=83800p to=84800p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=83800p to=84800p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=83800p to=84800p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_br0_93 when v(xdut.br0)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_br1_93 when v(xdut.br1)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_br2_93 when v(xdut.br2)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_br3_93 when v(xdut.br3)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_cr_93 when v(xdut.cr)=0.9 cross=1 from=84700p to=85700p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=84700p to=85700p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=84700p to=85700p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=84700p to=85700p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=84700p to=85700p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=84700p to=85700p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=84700p to=85700p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=84700p to=85700p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=84700p to=85700p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=84700p to=85700p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=84700p to=85700p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_ar2_94 when v(xdut.ar2)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=85600p to=86600p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=85600p to=86600p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=85600p to=86600p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=85600p to=86600p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=85600p to=86600p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=85600p to=86600p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=85600p to=86600p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=85600p to=86600p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=85600p to=86600p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=85600p to=86600p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=85600p to=86600p
.meas tran tq_ar2_95 when v(xdut.ar2)=0.9 cross=1 from=86500p to=87500p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=86500p to=87500p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=86500p to=87500p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=86500p to=87500p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=86500p to=87500p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=86500p to=87500p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=86500p to=87500p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=86500p to=87500p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=86500p to=87500p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=86500p to=87500p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=86500p to=87500p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=86500p to=87500p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=86500p to=87500p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=86500p to=87500p
.meas tran tq_ar1_96 when v(xdut.ar1)=0.9 cross=1 from=87400p to=88400p
.meas tran tq_br2_96 when v(xdut.br2)=0.9 cross=1 from=87400p to=88400p
.meas tran tq_br3_96 when v(xdut.br3)=0.9 cross=1 from=87400p to=88400p
.meas tran tq_cr_96 when v(xdut.cr)=0.9 cross=1 from=87400p to=88400p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=87400p to=88400p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=87400p to=88400p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=87400p to=88400p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=87400p to=88400p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=87400p to=88400p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=87400p to=88400p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=87400p to=88400p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=87400p to=88400p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=87400p to=88400p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=87400p to=88400p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=88300p to=89300p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=88300p to=89300p
.meas tran tq_br2_97 when v(xdut.br2)=0.9 cross=1 from=88300p to=89300p
.meas tran tq_br3_97 when v(xdut.br3)=0.9 cross=1 from=88300p to=89300p
.meas tran tq_cr_97 when v(xdut.cr)=0.9 cross=1 from=88300p to=89300p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=88300p to=89300p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=88300p to=89300p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=88300p to=89300p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=88300p to=89300p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=88300p to=89300p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=88300p to=89300p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=88300p to=89300p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=88300p to=89300p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=88300p to=89300p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=88300p to=89300p
.meas tran tq_ar1_98 when v(xdut.ar1)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_ar3_98 when v(xdut.ar3)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_br3_98 when v(xdut.br3)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_cr_98 when v(xdut.cr)=0.9 cross=1 from=89200p to=90200p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=89200p to=90200p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=89200p to=90200p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=89200p to=90200p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=89200p to=90200p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=89200p to=90200p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=89200p to=90200p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=89200p to=90200p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=89200p to=90200p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=89200p to=90200p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=89200p to=90200p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_br2_99 when v(xdut.br2)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=90100p to=91100p
.meas tran tq_cr_99 when v(xdut.cr)=0.9 cross=1 from=90100p to=91100p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=90100p to=91100p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=90100p to=91100p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=90100p to=91100p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=90100p to=91100p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=90100p to=91100p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=90100p to=91100p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=90100p to=91100p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=90100p to=91100p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=90100p to=91100p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=90100p to=91100p
.end
