* post_screen_1.sp : POST-LAYOUT (extracted) post-layout screen chunk 1, 100 random vectors (seed 12). Clock period 1300 ps, 100 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): F81 4C0 BF1 E70 4E1 5A0 160 AC0 010 2D1 3D0 A50 521 DF1 C00 681 BC1 380 AB1 501 D10 7D0 C60 750 811 8F1 1E1 6A1 EF1 751 B50 701 A50 010 3B0 0A1 371 FB1 E51 911 AE0 980 000 8D0 761 F11 1D1 2C0 BB1 500 010 D61 3B0 981 361 721 BA0 A40 990 DB0 061 EF0 1A1 7A0 701 B80 D90 4A0 EC0 EE0 7D1 E10 9B0 AF1 950 F70 8F0 DB1 D91 A40 811 DD1 AD1 FC1 550 831 1B1 490 090 050 561 651 031 F61 300 CF1 EB1 D01 041 B31
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 600p 1300p)
Va0 a0 0 PWL(0 1.8 1625p 1.8 1675p 0 2925p 0 2975p 1.8 4225p 1.8 4275p 0 6825p 0 6875p 1.8 9425p 1.8 9475p 0 13325p 0 13375p 1.8 14625p 1.8 14675p 0 15925p 0 15975p 1.8 18525p 1.8 18575p 0 21125p 0 21175p 1.8 23725p 1.8 23775p 0 25025p 0 25075p 1.8 28925p 1.8 28975p 0 30225p 0 30275p 1.8 31525p 1.8 31575p 0 34125p 0 34175p 1.8 35425p 1.8 35475p 0 38025p 0 38075p 1.8 41925p 1.8 41975p 0 44525p 0 44575p 1.8 45825p 1.8 45875p 0 47125p 0 47175p 1.8 49725p 1.8 49775p 0 51025p 0 51075p 1.8 52325p 1.8 52375p 0 53625p 0 53675p 1.8 54925p 1.8 54975p 0 57525p 0 57575p 1.8 61425p 1.8 61475p 0 62725p 0 62775p 1.8 65325p 1.8 65375p 0 66625p 0 66675p 1.8 74425p 1.8 74475p 0 75725p 0 75775p 1.8 78325p 1.8 78375p 0 80925p 0 80975p 1.8 87425p 1.8 87475p 0 91325p 0 91375p 1.8 92625p 1.8 92675p 0 93925p 0 93975p 1.8 95225p 1.8 95275p 0 96525p 0 96575p 1.8 99125p 1.8 99175p 0 100425p 0 100475p 1.8 103025p 1.8 103075p 0 105625p 0 105675p 1.8 106925p 1.8 106975p 0 108225p 0 108275p 1.8 110825p 1.8 110875p 0 112125p 0 112175p 1.8 113425p 1.8 113475p 0 117325p 0 117375p 1.8 118625p 1.8 118675p 0 121225p 0 121275p 1.8 123825p 1.8 123875p 0 126425p 0 126475p 1.8 127725p 1.8 127775p 0 129025p 0 129075p 1.8)
Va1 a1 0 PWL(0 1.8 1625p 1.8 1675p 0 2925p 0 2975p 1.8 5525p 1.8 5575p 0 9425p 0 9475p 1.8 10725p 1.8 10775p 0 12025p 0 12075p 1.8 15925p 1.8 15975p 0 19825p 0 19875p 1.8 25025p 1.8 25075p 0 27625p 0 27675p 1.8 28925p 1.8 28975p 0 30225p 0 30275p 1.8 31525p 1.8 31575p 0 35425p 0 35475p 1.8 43225p 1.8 43275p 0 44525p 0 44575p 1.8 45825p 1.8 45875p 0 47125p 0 47175p 1.8 51025p 1.8 51075p 0 52325p 0 52375p 1.8 53625p 1.8 53675p 0 57525p 0 57575p 1.8 60125p 1.8 60175p 0 61425p 0 61475p 1.8 64025p 1.8 64075p 0 67925p 0 67975p 1.8 69225p 1.8 69275p 0 70525p 0 70575p 1.8 75725p 1.8 75775p 0 79625p 0 79675p 1.8 80925p 1.8 80975p 0 82225p 0 82275p 1.8 86125p 1.8 86175p 0 88725p 0 88775p 1.8 93925p 1.8 93975p 0 95225p 0 95275p 1.8 96525p 1.8 96575p 0 97825p 0 97875p 1.8 99125p 1.8 99175p 0 103025p 0 103075p 1.8 104325p 1.8 104375p 0 106925p 0 106975p 1.8 109525p 1.8 109575p 0 118625p 0 118675p 1.8 119925p 1.8 119975p 0 121225p 0 121275p 1.8 123825p 1.8 123875p 0 125125p 0 125175p 1.8 126425p 1.8 126475p 0 129025p 0 129075p 1.8)
Va2 a2 0 PWL(0 1.8 2925p 1.8 2975p 0 4225p 0 4275p 1.8 8125p 1.8 8175p 0 15925p 0 15975p 1.8 21125p 1.8 21175p 0 25025p 0 25075p 1.8 31525p 1.8 31575p 0 35425p 0 35475p 1.8 39325p 1.8 39375p 0 40625p 0 40675p 1.8 41925p 1.8 41975p 0 48425p 0 48475p 1.8 51025p 1.8 51075p 0 57525p 0 57575p 1.8 60125p 1.8 60175p 0 64025p 0 64075p 1.8 65325p 1.8 65375p 0 66625p 0 66675p 1.8 67925p 1.8 67975p 0 71825p 0 71875p 1.8 73125p 1.8 73175p 0 77025p 0 77075p 1.8 78325p 1.8 78375p 0 79625p 0 79675p 1.8 80925p 1.8 80975p 0 82225p 0 82275p 1.8 84825p 1.8 84875p 0 86125p 0 86175p 1.8 93925p 1.8 93975p 0 97825p 0 97875p 1.8 99125p 1.8 99175p 0 100425p 0 100475p 1.8 103025p 1.8 103075p 0 105625p 0 105675p 1.8 106925p 1.8 106975p 0 108225p 0 108275p 1.8 110825p 1.8 110875p 0 113425p 0 113475p 1.8 114725p 1.8 114775p 0 117325p 0 117375p 1.8 119925p 1.8 119975p 0 121225p 0 121275p 1.8 122525p 1.8 122575p 0 123825p 0 123875p 1.8 127725p 1.8 127775p 0)
Va3 a3 0 PWL(0 1.8 1625p 1.8 1675p 0 2925p 0 2975p 1.8 5525p 1.8 5575p 0 9425p 0 9475p 1.8 10725p 1.8 10775p 0 14625p 0 14675p 1.8 15925p 1.8 15975p 0 17225p 0 17275p 1.8 19825p 1.8 19875p 0 21125p 0 21175p 1.8 22425p 1.8 22475p 0 23725p 0 23775p 1.8 25025p 1.8 25075p 0 26325p 0 26375p 1.8 27625p 1.8 27675p 0 28925p 0 28975p 1.8 30225p 1.8 30275p 0 31525p 0 31575p 1.8 34125p 1.8 34175p 0 36725p 0 36775p 1.8 38025p 1.8 38075p 0 39325p 0 39375p 1.8 40625p 1.8 40675p 0 41925p 0 41975p 1.8 43225p 1.8 43275p 0 48425p 0 48475p 1.8 54925p 1.8 54975p 0 56225p 0 56275p 1.8 57525p 1.8 57575p 0 58825p 0 58875p 1.8 60125p 1.8 60175p 0 62725p 0 62775p 1.8 64025p 1.8 64075p 0 66625p 0 66675p 1.8 67925p 1.8 67975p 0 69225p 0 69275p 1.8 70525p 1.8 70575p 0 73125p 0 73175p 1.8 78325p 1.8 78375p 0 79625p 0 79675p 1.8 80925p 1.8 80975p 0 84825p 0 84875p 1.8 87425p 1.8 87475p 0 88725p 0 88775p 1.8 91325p 1.8 91375p 0 92625p 0 92675p 1.8 109525p 1.8 109575p 0 110825p 0 110875p 1.8 112125p 1.8 112175p 0 121225p 0 121275p 1.8 122525p 1.8 122575p 0 123825p 0 123875p 1.8 127725p 1.8 127775p 0 129025p 0 129075p 1.8)
Vb0 b0 0 PWL(0 0 2925p 0 2975p 1.8 5525p 1.8 5575p 0 10725p 0 10775p 1.8 15925p 1.8 15975p 0 17225p 0 17275p 1.8 18525p 1.8 18575p 0 23725p 0 23775p 1.8 25025p 1.8 25075p 0 26325p 0 26375p 1.8 28925p 1.8 28975p 0 30225p 0 30275p 1.8 34125p 1.8 34175p 0 36725p 0 36775p 1.8 40625p 1.8 40675p 0 41925p 0 41975p 1.8 45825p 1.8 45875p 0 47125p 0 47175p 1.8 52325p 1.8 52375p 0 56225p 0 56275p 1.8 57525p 1.8 57575p 0 58825p 0 58875p 1.8 61425p 1.8 61475p 0 62725p 0 62775p 1.8 64025p 1.8 64075p 0 65325p 0 65375p 1.8 66625p 1.8 66675p 0 67925p 0 67975p 1.8 69225p 1.8 69275p 0 75725p 0 75775p 1.8 78325p 1.8 78375p 0 79625p 0 79675p 1.8 80925p 1.8 80975p 0 86125p 0 86175p 1.8 87425p 1.8 87475p 0 91325p 0 91375p 1.8 103025p 1.8 103075p 0 104325p 0 104375p 1.8 108225p 1.8 108275p 0 109525p 0 109575p 1.8 117325p 1.8 117375p 0 118625p 0 118675p 1.8 121225p 1.8 121275p 0 123825p 0 123875p 1.8 126425p 1.8 126475p 0 129025p 0 129075p 1.8)
Vb1 b1 0 PWL(0 0 2925p 0 2975p 1.8 9425p 1.8 9475p 0 15925p 0 15975p 1.8 18525p 1.8 18575p 0 23725p 0 23775p 1.8 25025p 1.8 25075p 0 28925p 0 28975p 1.8 30225p 1.8 30275p 0 32825p 0 32875p 1.8 38025p 1.8 38075p 0 44525p 0 44575p 1.8 49725p 1.8 49775p 0 52325p 0 52375p 1.8 53625p 1.8 53675p 0 57525p 0 57575p 1.8 58825p 1.8 58875p 0 62725p 0 62775p 1.8 64025p 1.8 64075p 0 66625p 0 66675p 1.8 69225p 1.8 69275p 0 70525p 0 70575p 1.8 74425p 1.8 74475p 0 77025p 0 77075p 1.8 83525p 1.8 83575p 0 87425p 0 87475p 1.8 88725p 1.8 88775p 0 90025p 0 90075p 1.8 91325p 1.8 91375p 0 93925p 0 93975p 1.8 96525p 1.8 96575p 0 97825p 0 97875p 1.8 101725p 1.8 101775p 0 110825p 0 110875p 1.8 113425p 1.8 113475p 0 117325p 0 117375p 1.8 118625p 1.8 118675p 0 119925p 0 119975p 1.8 122525p 1.8 122575p 0 123825p 0 123875p 1.8 126425p 1.8 126475p 0 129025p 0 129075p 1.8)
Vb2 b2 0 PWL(0 0 1625p 0 1675p 1.8 6825p 1.8 6875p 0 8125p 0 8175p 1.8 10725p 1.8 10775p 0 12025p 0 12075p 1.8 15925p 1.8 15975p 0 17225p 0 17275p 1.8 18525p 1.8 18575p 0 21125p 0 21175p 1.8 22425p 1.8 22475p 0 27625p 0 27675p 1.8 31525p 1.8 31575p 0 32825p 0 32875p 1.8 35425p 1.8 35475p 0 36725p 0 36775p 1.8 40625p 1.8 40675p 0 41925p 0 41975p 1.8 43225p 1.8 43275p 0 47125p 0 47175p 1.8 48425p 1.8 48475p 0 49725p 0 49775p 1.8 51025p 1.8 51075p 0 52325p 0 52375p 1.8 53625p 1.8 53675p 0 56225p 0 56275p 1.8 58825p 1.8 58875p 0 60125p 0 60175p 1.8 62725p 1.8 62775p 0 66625p 0 66675p 1.8 67925p 1.8 67975p 0 70525p 0 70575p 1.8 71825p 1.8 71875p 0 74425p 0 74475p 1.8 75725p 1.8 75775p 0 78325p 0 78375p 1.8 80925p 1.8 80975p 0 88725p 0 88775p 1.8 92625p 1.8 92675p 0 95225p 0 95275p 1.8 100425p 1.8 100475p 0 103025p 0 103075p 1.8 104325p 1.8 104375p 0 105625p 0 105675p 1.8 110825p 1.8 110875p 0 116025p 0 116075p 1.8 119925p 1.8 119975p 0 121225p 0 121275p 1.8 122525p 1.8 122575p 0 123825p 0 123875p 1.8 125125p 1.8 125175p 0 127725p 0 127775p 1.8 129025p 1.8 129075p 0)
Vb3 b3 0 PWL(0 1.8 4225p 1.8 4275p 0 5525p 0 5575p 1.8 8125p 1.8 8175p 0 9425p 0 9475p 1.8 10725p 1.8 10775p 0 12025p 0 12075p 1.8 14625p 1.8 14675p 0 17225p 0 17275p 1.8 18525p 1.8 18575p 0 19825p 0 19875p 1.8 25025p 1.8 25075p 0 27625p 0 27675p 1.8 28925p 1.8 28975p 0 32825p 0 32875p 1.8 38025p 1.8 38075p 0 44525p 0 44575p 1.8 47125p 1.8 47175p 0 48425p 0 48475p 1.8 49725p 1.8 49775p 0 52325p 0 52375p 1.8 54925p 1.8 54975p 0 56225p 0 56275p 1.8 57525p 1.8 57575p 0 60125p 0 60175p 1.8 64025p 1.8 64075p 0 67925p 0 67975p 1.8 70525p 1.8 70575p 0 73125p 0 73175p 1.8 74425p 1.8 74475p 0 75725p 0 75775p 1.8 78325p 1.8 78375p 0 79625p 0 79675p 1.8 83525p 1.8 83575p 0 84825p 0 84875p 1.8 92625p 1.8 92675p 0 93925p 0 93975p 1.8 96525p 1.8 96575p 0 99125p 0 99175p 1.8 103025p 1.8 103075p 0 105625p 0 105675p 1.8 109525p 1.8 109575p 0 112125p 0 112175p 1.8 116025p 1.8 116075p 0 123825p 0 123875p 1.8 126425p 1.8 126475p 0)
Vc0 c0 0 PWL(0 1.8 1625p 1.8 1675p 0 2925p 0 2975p 1.8 4225p 1.8 4275p 0 5525p 0 5575p 1.8 6825p 1.8 6875p 0 12025p 0 12075p 1.8 13325p 1.8 13375p 0 15925p 0 15975p 1.8 18525p 1.8 18575p 0 19825p 0 19875p 1.8 22425p 1.8 22475p 0 23725p 0 23775p 1.8 26325p 1.8 26375p 0 31525p 0 31575p 1.8 39325p 1.8 39375p 0 40625p 0 40675p 1.8 41925p 1.8 41975p 0 45825p 0 45875p 1.8 52325p 1.8 52375p 0 57525p 0 57575p 1.8 61425p 1.8 61475p 0 62725p 0 62775p 1.8 64025p 1.8 64075p 0 66625p 0 66675p 1.8 67925p 1.8 67975p 0 69225p 0 69275p 1.8 73125p 1.8 73175p 0 78325p 0 78375p 1.8 79625p 1.8 79675p 0 80925p 0 80975p 1.8 82225p 1.8 82275p 0 83525p 0 83575p 1.8 84825p 1.8 84875p 0 91325p 0 91375p 1.8 92625p 1.8 92675p 0 95225p 0 95275p 1.8 96525p 1.8 96575p 0 100425p 0 100475p 1.8 103025p 1.8 103075p 0 104325p 0 104375p 1.8 109525p 1.8 109575p 0 110825p 0 110875p 1.8 113425p 1.8 113475p 0 117325p 0 117375p 1.8 122525p 1.8 122575p 0 123825p 0 123875p 1.8)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 132300p 0 2p
.meas tran v_qs0_0 find v(qs0) at=3470p
.meas tran v_qs1_0 find v(qs1) at=3470p
.meas tran v_qs2_0 find v(qs2) at=3470p
.meas tran v_qs3_0 find v(qs3) at=3470p
.meas tran v_qc4_0 find v(qc4) at=3470p
.meas tran v_qs0_1 find v(qs0) at=4770p
.meas tran v_qs1_1 find v(qs1) at=4770p
.meas tran v_qs2_1 find v(qs2) at=4770p
.meas tran v_qs3_1 find v(qs3) at=4770p
.meas tran v_qc4_1 find v(qc4) at=4770p
.meas tran v_qs0_2 find v(qs0) at=6070p
.meas tran v_qs1_2 find v(qs1) at=6070p
.meas tran v_qs2_2 find v(qs2) at=6070p
.meas tran v_qs3_2 find v(qs3) at=6070p
.meas tran v_qc4_2 find v(qc4) at=6070p
.meas tran v_qs0_3 find v(qs0) at=7370p
.meas tran v_qs1_3 find v(qs1) at=7370p
.meas tran v_qs2_3 find v(qs2) at=7370p
.meas tran v_qs3_3 find v(qs3) at=7370p
.meas tran v_qc4_3 find v(qc4) at=7370p
.meas tran v_qs0_4 find v(qs0) at=8670p
.meas tran v_qs1_4 find v(qs1) at=8670p
.meas tran v_qs2_4 find v(qs2) at=8670p
.meas tran v_qs3_4 find v(qs3) at=8670p
.meas tran v_qc4_4 find v(qc4) at=8670p
.meas tran v_qs0_5 find v(qs0) at=9970p
.meas tran v_qs1_5 find v(qs1) at=9970p
.meas tran v_qs2_5 find v(qs2) at=9970p
.meas tran v_qs3_5 find v(qs3) at=9970p
.meas tran v_qc4_5 find v(qc4) at=9970p
.meas tran v_qs0_6 find v(qs0) at=11270p
.meas tran v_qs1_6 find v(qs1) at=11270p
.meas tran v_qs2_6 find v(qs2) at=11270p
.meas tran v_qs3_6 find v(qs3) at=11270p
.meas tran v_qc4_6 find v(qc4) at=11270p
.meas tran v_qs0_7 find v(qs0) at=12570p
.meas tran v_qs1_7 find v(qs1) at=12570p
.meas tran v_qs2_7 find v(qs2) at=12570p
.meas tran v_qs3_7 find v(qs3) at=12570p
.meas tran v_qc4_7 find v(qc4) at=12570p
.meas tran v_qs0_8 find v(qs0) at=13870p
.meas tran v_qs1_8 find v(qs1) at=13870p
.meas tran v_qs2_8 find v(qs2) at=13870p
.meas tran v_qs3_8 find v(qs3) at=13870p
.meas tran v_qc4_8 find v(qc4) at=13870p
.meas tran v_qs0_9 find v(qs0) at=15170p
.meas tran v_qs1_9 find v(qs1) at=15170p
.meas tran v_qs2_9 find v(qs2) at=15170p
.meas tran v_qs3_9 find v(qs3) at=15170p
.meas tran v_qc4_9 find v(qc4) at=15170p
.meas tran v_qs0_10 find v(qs0) at=16470p
.meas tran v_qs1_10 find v(qs1) at=16470p
.meas tran v_qs2_10 find v(qs2) at=16470p
.meas tran v_qs3_10 find v(qs3) at=16470p
.meas tran v_qc4_10 find v(qc4) at=16470p
.meas tran v_qs0_11 find v(qs0) at=17770p
.meas tran v_qs1_11 find v(qs1) at=17770p
.meas tran v_qs2_11 find v(qs2) at=17770p
.meas tran v_qs3_11 find v(qs3) at=17770p
.meas tran v_qc4_11 find v(qc4) at=17770p
.meas tran v_qs0_12 find v(qs0) at=19070p
.meas tran v_qs1_12 find v(qs1) at=19070p
.meas tran v_qs2_12 find v(qs2) at=19070p
.meas tran v_qs3_12 find v(qs3) at=19070p
.meas tran v_qc4_12 find v(qc4) at=19070p
.meas tran v_qs0_13 find v(qs0) at=20370p
.meas tran v_qs1_13 find v(qs1) at=20370p
.meas tran v_qs2_13 find v(qs2) at=20370p
.meas tran v_qs3_13 find v(qs3) at=20370p
.meas tran v_qc4_13 find v(qc4) at=20370p
.meas tran v_qs0_14 find v(qs0) at=21670p
.meas tran v_qs1_14 find v(qs1) at=21670p
.meas tran v_qs2_14 find v(qs2) at=21670p
.meas tran v_qs3_14 find v(qs3) at=21670p
.meas tran v_qc4_14 find v(qc4) at=21670p
.meas tran v_qs0_15 find v(qs0) at=22970p
.meas tran v_qs1_15 find v(qs1) at=22970p
.meas tran v_qs2_15 find v(qs2) at=22970p
.meas tran v_qs3_15 find v(qs3) at=22970p
.meas tran v_qc4_15 find v(qc4) at=22970p
.meas tran v_qs0_16 find v(qs0) at=24270p
.meas tran v_qs1_16 find v(qs1) at=24270p
.meas tran v_qs2_16 find v(qs2) at=24270p
.meas tran v_qs3_16 find v(qs3) at=24270p
.meas tran v_qc4_16 find v(qc4) at=24270p
.meas tran v_qs0_17 find v(qs0) at=25570p
.meas tran v_qs1_17 find v(qs1) at=25570p
.meas tran v_qs2_17 find v(qs2) at=25570p
.meas tran v_qs3_17 find v(qs3) at=25570p
.meas tran v_qc4_17 find v(qc4) at=25570p
.meas tran v_qs0_18 find v(qs0) at=26870p
.meas tran v_qs1_18 find v(qs1) at=26870p
.meas tran v_qs2_18 find v(qs2) at=26870p
.meas tran v_qs3_18 find v(qs3) at=26870p
.meas tran v_qc4_18 find v(qc4) at=26870p
.meas tran v_qs0_19 find v(qs0) at=28170p
.meas tran v_qs1_19 find v(qs1) at=28170p
.meas tran v_qs2_19 find v(qs2) at=28170p
.meas tran v_qs3_19 find v(qs3) at=28170p
.meas tran v_qc4_19 find v(qc4) at=28170p
.meas tran v_qs0_20 find v(qs0) at=29470p
.meas tran v_qs1_20 find v(qs1) at=29470p
.meas tran v_qs2_20 find v(qs2) at=29470p
.meas tran v_qs3_20 find v(qs3) at=29470p
.meas tran v_qc4_20 find v(qc4) at=29470p
.meas tran v_qs0_21 find v(qs0) at=30770p
.meas tran v_qs1_21 find v(qs1) at=30770p
.meas tran v_qs2_21 find v(qs2) at=30770p
.meas tran v_qs3_21 find v(qs3) at=30770p
.meas tran v_qc4_21 find v(qc4) at=30770p
.meas tran v_qs0_22 find v(qs0) at=32070p
.meas tran v_qs1_22 find v(qs1) at=32070p
.meas tran v_qs2_22 find v(qs2) at=32070p
.meas tran v_qs3_22 find v(qs3) at=32070p
.meas tran v_qc4_22 find v(qc4) at=32070p
.meas tran v_qs0_23 find v(qs0) at=33370p
.meas tran v_qs1_23 find v(qs1) at=33370p
.meas tran v_qs2_23 find v(qs2) at=33370p
.meas tran v_qs3_23 find v(qs3) at=33370p
.meas tran v_qc4_23 find v(qc4) at=33370p
.meas tran v_qs0_24 find v(qs0) at=34670p
.meas tran v_qs1_24 find v(qs1) at=34670p
.meas tran v_qs2_24 find v(qs2) at=34670p
.meas tran v_qs3_24 find v(qs3) at=34670p
.meas tran v_qc4_24 find v(qc4) at=34670p
.meas tran v_qs0_25 find v(qs0) at=35970p
.meas tran v_qs1_25 find v(qs1) at=35970p
.meas tran v_qs2_25 find v(qs2) at=35970p
.meas tran v_qs3_25 find v(qs3) at=35970p
.meas tran v_qc4_25 find v(qc4) at=35970p
.meas tran v_qs0_26 find v(qs0) at=37270p
.meas tran v_qs1_26 find v(qs1) at=37270p
.meas tran v_qs2_26 find v(qs2) at=37270p
.meas tran v_qs3_26 find v(qs3) at=37270p
.meas tran v_qc4_26 find v(qc4) at=37270p
.meas tran v_qs0_27 find v(qs0) at=38570p
.meas tran v_qs1_27 find v(qs1) at=38570p
.meas tran v_qs2_27 find v(qs2) at=38570p
.meas tran v_qs3_27 find v(qs3) at=38570p
.meas tran v_qc4_27 find v(qc4) at=38570p
.meas tran v_qs0_28 find v(qs0) at=39870p
.meas tran v_qs1_28 find v(qs1) at=39870p
.meas tran v_qs2_28 find v(qs2) at=39870p
.meas tran v_qs3_28 find v(qs3) at=39870p
.meas tran v_qc4_28 find v(qc4) at=39870p
.meas tran v_qs0_29 find v(qs0) at=41170p
.meas tran v_qs1_29 find v(qs1) at=41170p
.meas tran v_qs2_29 find v(qs2) at=41170p
.meas tran v_qs3_29 find v(qs3) at=41170p
.meas tran v_qc4_29 find v(qc4) at=41170p
.meas tran v_qs0_30 find v(qs0) at=42470p
.meas tran v_qs1_30 find v(qs1) at=42470p
.meas tran v_qs2_30 find v(qs2) at=42470p
.meas tran v_qs3_30 find v(qs3) at=42470p
.meas tran v_qc4_30 find v(qc4) at=42470p
.meas tran v_qs0_31 find v(qs0) at=43770p
.meas tran v_qs1_31 find v(qs1) at=43770p
.meas tran v_qs2_31 find v(qs2) at=43770p
.meas tran v_qs3_31 find v(qs3) at=43770p
.meas tran v_qc4_31 find v(qc4) at=43770p
.meas tran v_qs0_32 find v(qs0) at=45070p
.meas tran v_qs1_32 find v(qs1) at=45070p
.meas tran v_qs2_32 find v(qs2) at=45070p
.meas tran v_qs3_32 find v(qs3) at=45070p
.meas tran v_qc4_32 find v(qc4) at=45070p
.meas tran v_qs0_33 find v(qs0) at=46370p
.meas tran v_qs1_33 find v(qs1) at=46370p
.meas tran v_qs2_33 find v(qs2) at=46370p
.meas tran v_qs3_33 find v(qs3) at=46370p
.meas tran v_qc4_33 find v(qc4) at=46370p
.meas tran v_qs0_34 find v(qs0) at=47670p
.meas tran v_qs1_34 find v(qs1) at=47670p
.meas tran v_qs2_34 find v(qs2) at=47670p
.meas tran v_qs3_34 find v(qs3) at=47670p
.meas tran v_qc4_34 find v(qc4) at=47670p
.meas tran v_qs0_35 find v(qs0) at=48970p
.meas tran v_qs1_35 find v(qs1) at=48970p
.meas tran v_qs2_35 find v(qs2) at=48970p
.meas tran v_qs3_35 find v(qs3) at=48970p
.meas tran v_qc4_35 find v(qc4) at=48970p
.meas tran v_qs0_36 find v(qs0) at=50270p
.meas tran v_qs1_36 find v(qs1) at=50270p
.meas tran v_qs2_36 find v(qs2) at=50270p
.meas tran v_qs3_36 find v(qs3) at=50270p
.meas tran v_qc4_36 find v(qc4) at=50270p
.meas tran v_qs0_37 find v(qs0) at=51570p
.meas tran v_qs1_37 find v(qs1) at=51570p
.meas tran v_qs2_37 find v(qs2) at=51570p
.meas tran v_qs3_37 find v(qs3) at=51570p
.meas tran v_qc4_37 find v(qc4) at=51570p
.meas tran v_qs0_38 find v(qs0) at=52870p
.meas tran v_qs1_38 find v(qs1) at=52870p
.meas tran v_qs2_38 find v(qs2) at=52870p
.meas tran v_qs3_38 find v(qs3) at=52870p
.meas tran v_qc4_38 find v(qc4) at=52870p
.meas tran v_qs0_39 find v(qs0) at=54170p
.meas tran v_qs1_39 find v(qs1) at=54170p
.meas tran v_qs2_39 find v(qs2) at=54170p
.meas tran v_qs3_39 find v(qs3) at=54170p
.meas tran v_qc4_39 find v(qc4) at=54170p
.meas tran v_qs0_40 find v(qs0) at=55470p
.meas tran v_qs1_40 find v(qs1) at=55470p
.meas tran v_qs2_40 find v(qs2) at=55470p
.meas tran v_qs3_40 find v(qs3) at=55470p
.meas tran v_qc4_40 find v(qc4) at=55470p
.meas tran v_qs0_41 find v(qs0) at=56770p
.meas tran v_qs1_41 find v(qs1) at=56770p
.meas tran v_qs2_41 find v(qs2) at=56770p
.meas tran v_qs3_41 find v(qs3) at=56770p
.meas tran v_qc4_41 find v(qc4) at=56770p
.meas tran v_qs0_42 find v(qs0) at=58070p
.meas tran v_qs1_42 find v(qs1) at=58070p
.meas tran v_qs2_42 find v(qs2) at=58070p
.meas tran v_qs3_42 find v(qs3) at=58070p
.meas tran v_qc4_42 find v(qc4) at=58070p
.meas tran v_qs0_43 find v(qs0) at=59370p
.meas tran v_qs1_43 find v(qs1) at=59370p
.meas tran v_qs2_43 find v(qs2) at=59370p
.meas tran v_qs3_43 find v(qs3) at=59370p
.meas tran v_qc4_43 find v(qc4) at=59370p
.meas tran v_qs0_44 find v(qs0) at=60670p
.meas tran v_qs1_44 find v(qs1) at=60670p
.meas tran v_qs2_44 find v(qs2) at=60670p
.meas tran v_qs3_44 find v(qs3) at=60670p
.meas tran v_qc4_44 find v(qc4) at=60670p
.meas tran v_qs0_45 find v(qs0) at=61970p
.meas tran v_qs1_45 find v(qs1) at=61970p
.meas tran v_qs2_45 find v(qs2) at=61970p
.meas tran v_qs3_45 find v(qs3) at=61970p
.meas tran v_qc4_45 find v(qc4) at=61970p
.meas tran v_qs0_46 find v(qs0) at=63270p
.meas tran v_qs1_46 find v(qs1) at=63270p
.meas tran v_qs2_46 find v(qs2) at=63270p
.meas tran v_qs3_46 find v(qs3) at=63270p
.meas tran v_qc4_46 find v(qc4) at=63270p
.meas tran v_qs0_47 find v(qs0) at=64570p
.meas tran v_qs1_47 find v(qs1) at=64570p
.meas tran v_qs2_47 find v(qs2) at=64570p
.meas tran v_qs3_47 find v(qs3) at=64570p
.meas tran v_qc4_47 find v(qc4) at=64570p
.meas tran v_qs0_48 find v(qs0) at=65870p
.meas tran v_qs1_48 find v(qs1) at=65870p
.meas tran v_qs2_48 find v(qs2) at=65870p
.meas tran v_qs3_48 find v(qs3) at=65870p
.meas tran v_qc4_48 find v(qc4) at=65870p
.meas tran v_qs0_49 find v(qs0) at=67170p
.meas tran v_qs1_49 find v(qs1) at=67170p
.meas tran v_qs2_49 find v(qs2) at=67170p
.meas tran v_qs3_49 find v(qs3) at=67170p
.meas tran v_qc4_49 find v(qc4) at=67170p
.meas tran v_qs0_50 find v(qs0) at=68470p
.meas tran v_qs1_50 find v(qs1) at=68470p
.meas tran v_qs2_50 find v(qs2) at=68470p
.meas tran v_qs3_50 find v(qs3) at=68470p
.meas tran v_qc4_50 find v(qc4) at=68470p
.meas tran v_qs0_51 find v(qs0) at=69770p
.meas tran v_qs1_51 find v(qs1) at=69770p
.meas tran v_qs2_51 find v(qs2) at=69770p
.meas tran v_qs3_51 find v(qs3) at=69770p
.meas tran v_qc4_51 find v(qc4) at=69770p
.meas tran v_qs0_52 find v(qs0) at=71070p
.meas tran v_qs1_52 find v(qs1) at=71070p
.meas tran v_qs2_52 find v(qs2) at=71070p
.meas tran v_qs3_52 find v(qs3) at=71070p
.meas tran v_qc4_52 find v(qc4) at=71070p
.meas tran v_qs0_53 find v(qs0) at=72370p
.meas tran v_qs1_53 find v(qs1) at=72370p
.meas tran v_qs2_53 find v(qs2) at=72370p
.meas tran v_qs3_53 find v(qs3) at=72370p
.meas tran v_qc4_53 find v(qc4) at=72370p
.meas tran v_qs0_54 find v(qs0) at=73670p
.meas tran v_qs1_54 find v(qs1) at=73670p
.meas tran v_qs2_54 find v(qs2) at=73670p
.meas tran v_qs3_54 find v(qs3) at=73670p
.meas tran v_qc4_54 find v(qc4) at=73670p
.meas tran v_qs0_55 find v(qs0) at=74970p
.meas tran v_qs1_55 find v(qs1) at=74970p
.meas tran v_qs2_55 find v(qs2) at=74970p
.meas tran v_qs3_55 find v(qs3) at=74970p
.meas tran v_qc4_55 find v(qc4) at=74970p
.meas tran v_qs0_56 find v(qs0) at=76270p
.meas tran v_qs1_56 find v(qs1) at=76270p
.meas tran v_qs2_56 find v(qs2) at=76270p
.meas tran v_qs3_56 find v(qs3) at=76270p
.meas tran v_qc4_56 find v(qc4) at=76270p
.meas tran v_qs0_57 find v(qs0) at=77570p
.meas tran v_qs1_57 find v(qs1) at=77570p
.meas tran v_qs2_57 find v(qs2) at=77570p
.meas tran v_qs3_57 find v(qs3) at=77570p
.meas tran v_qc4_57 find v(qc4) at=77570p
.meas tran v_qs0_58 find v(qs0) at=78870p
.meas tran v_qs1_58 find v(qs1) at=78870p
.meas tran v_qs2_58 find v(qs2) at=78870p
.meas tran v_qs3_58 find v(qs3) at=78870p
.meas tran v_qc4_58 find v(qc4) at=78870p
.meas tran v_qs0_59 find v(qs0) at=80170p
.meas tran v_qs1_59 find v(qs1) at=80170p
.meas tran v_qs2_59 find v(qs2) at=80170p
.meas tran v_qs3_59 find v(qs3) at=80170p
.meas tran v_qc4_59 find v(qc4) at=80170p
.meas tran v_qs0_60 find v(qs0) at=81470p
.meas tran v_qs1_60 find v(qs1) at=81470p
.meas tran v_qs2_60 find v(qs2) at=81470p
.meas tran v_qs3_60 find v(qs3) at=81470p
.meas tran v_qc4_60 find v(qc4) at=81470p
.meas tran v_qs0_61 find v(qs0) at=82770p
.meas tran v_qs1_61 find v(qs1) at=82770p
.meas tran v_qs2_61 find v(qs2) at=82770p
.meas tran v_qs3_61 find v(qs3) at=82770p
.meas tran v_qc4_61 find v(qc4) at=82770p
.meas tran v_qs0_62 find v(qs0) at=84070p
.meas tran v_qs1_62 find v(qs1) at=84070p
.meas tran v_qs2_62 find v(qs2) at=84070p
.meas tran v_qs3_62 find v(qs3) at=84070p
.meas tran v_qc4_62 find v(qc4) at=84070p
.meas tran v_qs0_63 find v(qs0) at=85370p
.meas tran v_qs1_63 find v(qs1) at=85370p
.meas tran v_qs2_63 find v(qs2) at=85370p
.meas tran v_qs3_63 find v(qs3) at=85370p
.meas tran v_qc4_63 find v(qc4) at=85370p
.meas tran v_qs0_64 find v(qs0) at=86670p
.meas tran v_qs1_64 find v(qs1) at=86670p
.meas tran v_qs2_64 find v(qs2) at=86670p
.meas tran v_qs3_64 find v(qs3) at=86670p
.meas tran v_qc4_64 find v(qc4) at=86670p
.meas tran v_qs0_65 find v(qs0) at=87970p
.meas tran v_qs1_65 find v(qs1) at=87970p
.meas tran v_qs2_65 find v(qs2) at=87970p
.meas tran v_qs3_65 find v(qs3) at=87970p
.meas tran v_qc4_65 find v(qc4) at=87970p
.meas tran v_qs0_66 find v(qs0) at=89270p
.meas tran v_qs1_66 find v(qs1) at=89270p
.meas tran v_qs2_66 find v(qs2) at=89270p
.meas tran v_qs3_66 find v(qs3) at=89270p
.meas tran v_qc4_66 find v(qc4) at=89270p
.meas tran v_qs0_67 find v(qs0) at=90570p
.meas tran v_qs1_67 find v(qs1) at=90570p
.meas tran v_qs2_67 find v(qs2) at=90570p
.meas tran v_qs3_67 find v(qs3) at=90570p
.meas tran v_qc4_67 find v(qc4) at=90570p
.meas tran v_qs0_68 find v(qs0) at=91870p
.meas tran v_qs1_68 find v(qs1) at=91870p
.meas tran v_qs2_68 find v(qs2) at=91870p
.meas tran v_qs3_68 find v(qs3) at=91870p
.meas tran v_qc4_68 find v(qc4) at=91870p
.meas tran v_qs0_69 find v(qs0) at=93170p
.meas tran v_qs1_69 find v(qs1) at=93170p
.meas tran v_qs2_69 find v(qs2) at=93170p
.meas tran v_qs3_69 find v(qs3) at=93170p
.meas tran v_qc4_69 find v(qc4) at=93170p
.meas tran v_qs0_70 find v(qs0) at=94470p
.meas tran v_qs1_70 find v(qs1) at=94470p
.meas tran v_qs2_70 find v(qs2) at=94470p
.meas tran v_qs3_70 find v(qs3) at=94470p
.meas tran v_qc4_70 find v(qc4) at=94470p
.meas tran v_qs0_71 find v(qs0) at=95770p
.meas tran v_qs1_71 find v(qs1) at=95770p
.meas tran v_qs2_71 find v(qs2) at=95770p
.meas tran v_qs3_71 find v(qs3) at=95770p
.meas tran v_qc4_71 find v(qc4) at=95770p
.meas tran v_qs0_72 find v(qs0) at=97070p
.meas tran v_qs1_72 find v(qs1) at=97070p
.meas tran v_qs2_72 find v(qs2) at=97070p
.meas tran v_qs3_72 find v(qs3) at=97070p
.meas tran v_qc4_72 find v(qc4) at=97070p
.meas tran v_qs0_73 find v(qs0) at=98370p
.meas tran v_qs1_73 find v(qs1) at=98370p
.meas tran v_qs2_73 find v(qs2) at=98370p
.meas tran v_qs3_73 find v(qs3) at=98370p
.meas tran v_qc4_73 find v(qc4) at=98370p
.meas tran v_qs0_74 find v(qs0) at=99670p
.meas tran v_qs1_74 find v(qs1) at=99670p
.meas tran v_qs2_74 find v(qs2) at=99670p
.meas tran v_qs3_74 find v(qs3) at=99670p
.meas tran v_qc4_74 find v(qc4) at=99670p
.meas tran v_qs0_75 find v(qs0) at=100970p
.meas tran v_qs1_75 find v(qs1) at=100970p
.meas tran v_qs2_75 find v(qs2) at=100970p
.meas tran v_qs3_75 find v(qs3) at=100970p
.meas tran v_qc4_75 find v(qc4) at=100970p
.meas tran v_qs0_76 find v(qs0) at=102270p
.meas tran v_qs1_76 find v(qs1) at=102270p
.meas tran v_qs2_76 find v(qs2) at=102270p
.meas tran v_qs3_76 find v(qs3) at=102270p
.meas tran v_qc4_76 find v(qc4) at=102270p
.meas tran v_qs0_77 find v(qs0) at=103570p
.meas tran v_qs1_77 find v(qs1) at=103570p
.meas tran v_qs2_77 find v(qs2) at=103570p
.meas tran v_qs3_77 find v(qs3) at=103570p
.meas tran v_qc4_77 find v(qc4) at=103570p
.meas tran v_qs0_78 find v(qs0) at=104870p
.meas tran v_qs1_78 find v(qs1) at=104870p
.meas tran v_qs2_78 find v(qs2) at=104870p
.meas tran v_qs3_78 find v(qs3) at=104870p
.meas tran v_qc4_78 find v(qc4) at=104870p
.meas tran v_qs0_79 find v(qs0) at=106170p
.meas tran v_qs1_79 find v(qs1) at=106170p
.meas tran v_qs2_79 find v(qs2) at=106170p
.meas tran v_qs3_79 find v(qs3) at=106170p
.meas tran v_qc4_79 find v(qc4) at=106170p
.meas tran v_qs0_80 find v(qs0) at=107470p
.meas tran v_qs1_80 find v(qs1) at=107470p
.meas tran v_qs2_80 find v(qs2) at=107470p
.meas tran v_qs3_80 find v(qs3) at=107470p
.meas tran v_qc4_80 find v(qc4) at=107470p
.meas tran v_qs0_81 find v(qs0) at=108770p
.meas tran v_qs1_81 find v(qs1) at=108770p
.meas tran v_qs2_81 find v(qs2) at=108770p
.meas tran v_qs3_81 find v(qs3) at=108770p
.meas tran v_qc4_81 find v(qc4) at=108770p
.meas tran v_qs0_82 find v(qs0) at=110070p
.meas tran v_qs1_82 find v(qs1) at=110070p
.meas tran v_qs2_82 find v(qs2) at=110070p
.meas tran v_qs3_82 find v(qs3) at=110070p
.meas tran v_qc4_82 find v(qc4) at=110070p
.meas tran v_qs0_83 find v(qs0) at=111370p
.meas tran v_qs1_83 find v(qs1) at=111370p
.meas tran v_qs2_83 find v(qs2) at=111370p
.meas tran v_qs3_83 find v(qs3) at=111370p
.meas tran v_qc4_83 find v(qc4) at=111370p
.meas tran v_qs0_84 find v(qs0) at=112670p
.meas tran v_qs1_84 find v(qs1) at=112670p
.meas tran v_qs2_84 find v(qs2) at=112670p
.meas tran v_qs3_84 find v(qs3) at=112670p
.meas tran v_qc4_84 find v(qc4) at=112670p
.meas tran v_qs0_85 find v(qs0) at=113970p
.meas tran v_qs1_85 find v(qs1) at=113970p
.meas tran v_qs2_85 find v(qs2) at=113970p
.meas tran v_qs3_85 find v(qs3) at=113970p
.meas tran v_qc4_85 find v(qc4) at=113970p
.meas tran v_qs0_86 find v(qs0) at=115270p
.meas tran v_qs1_86 find v(qs1) at=115270p
.meas tran v_qs2_86 find v(qs2) at=115270p
.meas tran v_qs3_86 find v(qs3) at=115270p
.meas tran v_qc4_86 find v(qc4) at=115270p
.meas tran v_qs0_87 find v(qs0) at=116570p
.meas tran v_qs1_87 find v(qs1) at=116570p
.meas tran v_qs2_87 find v(qs2) at=116570p
.meas tran v_qs3_87 find v(qs3) at=116570p
.meas tran v_qc4_87 find v(qc4) at=116570p
.meas tran v_qs0_88 find v(qs0) at=117870p
.meas tran v_qs1_88 find v(qs1) at=117870p
.meas tran v_qs2_88 find v(qs2) at=117870p
.meas tran v_qs3_88 find v(qs3) at=117870p
.meas tran v_qc4_88 find v(qc4) at=117870p
.meas tran v_qs0_89 find v(qs0) at=119170p
.meas tran v_qs1_89 find v(qs1) at=119170p
.meas tran v_qs2_89 find v(qs2) at=119170p
.meas tran v_qs3_89 find v(qs3) at=119170p
.meas tran v_qc4_89 find v(qc4) at=119170p
.meas tran v_qs0_90 find v(qs0) at=120470p
.meas tran v_qs1_90 find v(qs1) at=120470p
.meas tran v_qs2_90 find v(qs2) at=120470p
.meas tran v_qs3_90 find v(qs3) at=120470p
.meas tran v_qc4_90 find v(qc4) at=120470p
.meas tran v_qs0_91 find v(qs0) at=121770p
.meas tran v_qs1_91 find v(qs1) at=121770p
.meas tran v_qs2_91 find v(qs2) at=121770p
.meas tran v_qs3_91 find v(qs3) at=121770p
.meas tran v_qc4_91 find v(qc4) at=121770p
.meas tran v_qs0_92 find v(qs0) at=123070p
.meas tran v_qs1_92 find v(qs1) at=123070p
.meas tran v_qs2_92 find v(qs2) at=123070p
.meas tran v_qs3_92 find v(qs3) at=123070p
.meas tran v_qc4_92 find v(qc4) at=123070p
.meas tran v_qs0_93 find v(qs0) at=124370p
.meas tran v_qs1_93 find v(qs1) at=124370p
.meas tran v_qs2_93 find v(qs2) at=124370p
.meas tran v_qs3_93 find v(qs3) at=124370p
.meas tran v_qc4_93 find v(qc4) at=124370p
.meas tran v_qs0_94 find v(qs0) at=125670p
.meas tran v_qs1_94 find v(qs1) at=125670p
.meas tran v_qs2_94 find v(qs2) at=125670p
.meas tran v_qs3_94 find v(qs3) at=125670p
.meas tran v_qc4_94 find v(qc4) at=125670p
.meas tran v_qs0_95 find v(qs0) at=126970p
.meas tran v_qs1_95 find v(qs1) at=126970p
.meas tran v_qs2_95 find v(qs2) at=126970p
.meas tran v_qs3_95 find v(qs3) at=126970p
.meas tran v_qc4_95 find v(qc4) at=126970p
.meas tran v_qs0_96 find v(qs0) at=128270p
.meas tran v_qs1_96 find v(qs1) at=128270p
.meas tran v_qs2_96 find v(qs2) at=128270p
.meas tran v_qs3_96 find v(qs3) at=128270p
.meas tran v_qc4_96 find v(qc4) at=128270p
.meas tran v_qs0_97 find v(qs0) at=129570p
.meas tran v_qs1_97 find v(qs1) at=129570p
.meas tran v_qs2_97 find v(qs2) at=129570p
.meas tran v_qs3_97 find v(qs3) at=129570p
.meas tran v_qc4_97 find v(qc4) at=129570p
.meas tran v_qs0_98 find v(qs0) at=130870p
.meas tran v_qs1_98 find v(qs1) at=130870p
.meas tran v_qs2_98 find v(qs2) at=130870p
.meas tran v_qs3_98 find v(qs3) at=130870p
.meas tran v_qc4_98 find v(qc4) at=130870p
.meas tran v_qs0_99 find v(qs0) at=132170p
.meas tran v_qs1_99 find v(qs1) at=132170p
.meas tran v_qs2_99 find v(qs2) at=132170p
.meas tran v_qs3_99 find v(qs3) at=132170p
.meas tran v_qc4_99 find v(qc4) at=132170p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=2300p to=3700p
.meas tran tq_ar1_1 when v(xdut.ar1)=0.9 cross=1 from=2300p to=3700p
.meas tran tq_ar3_1 when v(xdut.ar3)=0.9 cross=1 from=2300p to=3700p
.meas tran tq_br2_1 when v(xdut.br2)=0.9 cross=1 from=2300p to=3700p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=2300p to=3700p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=2300p to=3700p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=2300p to=3700p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=2300p to=3700p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=2300p to=3700p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=2300p to=3700p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=2300p to=3700p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=2300p to=3700p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=2300p to=3700p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=2300p to=3700p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=2300p to=3700p
.meas tran tq_ar0_2 when v(xdut.ar0)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_ar2_2 when v(xdut.ar2)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_ar3_2 when v(xdut.ar3)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_br0_2 when v(xdut.br0)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_br1_2 when v(xdut.br1)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=3600p to=5000p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=3600p to=5000p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=3600p to=5000p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=3600p to=5000p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=3600p to=5000p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=3600p to=5000p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=3600p to=5000p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=3600p to=5000p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=3600p to=5000p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=3600p to=5000p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=3600p to=5000p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=4900p to=6300p
.meas tran tq_ar2_3 when v(xdut.ar2)=0.9 cross=1 from=4900p to=6300p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=4900p to=6300p
.meas tran tq_cr_3 when v(xdut.cr)=0.9 cross=1 from=4900p to=6300p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=4900p to=6300p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=4900p to=6300p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=4900p to=6300p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=4900p to=6300p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=4900p to=6300p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=4900p to=6300p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=4900p to=6300p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=4900p to=6300p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=4900p to=6300p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=4900p to=6300p
.meas tran tq_ar1_4 when v(xdut.ar1)=0.9 cross=1 from=6200p to=7600p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=6200p to=7600p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=6200p to=7600p
.meas tran tq_br3_4 when v(xdut.br3)=0.9 cross=1 from=6200p to=7600p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=6200p to=7600p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=6200p to=7600p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=6200p to=7600p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=6200p to=7600p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=6200p to=7600p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=6200p to=7600p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=6200p to=7600p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=6200p to=7600p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=6200p to=7600p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=6200p to=7600p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=6200p to=7600p
.meas tran tq_ar0_5 when v(xdut.ar0)=0.9 cross=1 from=7500p to=8900p
.meas tran tq_br2_5 when v(xdut.br2)=0.9 cross=1 from=7500p to=8900p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=7500p to=8900p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=7500p to=8900p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=7500p to=8900p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=7500p to=8900p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=7500p to=8900p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=7500p to=8900p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=7500p to=8900p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=7500p to=8900p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=7500p to=8900p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=7500p to=8900p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=7500p to=8900p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=8800p to=10200p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=8800p to=10200p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=8800p to=10200p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=8800p to=10200p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=8800p to=10200p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=8800p to=10200p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=8800p to=10200p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=8800p to=10200p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=8800p to=10200p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=8800p to=10200p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=8800p to=10200p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=8800p to=10200p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=8800p to=10200p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=10100p to=11500p
.meas tran tq_ar1_7 when v(xdut.ar1)=0.9 cross=1 from=10100p to=11500p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=10100p to=11500p
.meas tran tq_br1_7 when v(xdut.br1)=0.9 cross=1 from=10100p to=11500p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=10100p to=11500p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=10100p to=11500p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=10100p to=11500p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=10100p to=11500p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=10100p to=11500p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=10100p to=11500p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=10100p to=11500p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=10100p to=11500p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=10100p to=11500p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=10100p to=11500p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=10100p to=11500p
.meas tran tq_ar1_8 when v(xdut.ar1)=0.9 cross=1 from=11400p to=12800p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=11400p to=12800p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=11400p to=12800p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=11400p to=12800p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=11400p to=12800p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=11400p to=12800p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=11400p to=12800p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=11400p to=12800p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=11400p to=12800p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=11400p to=12800p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=11400p to=12800p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=11400p to=12800p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=11400p to=12800p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=11400p to=12800p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=11400p to=12800p
.meas tran tq_ar1_9 when v(xdut.ar1)=0.9 cross=1 from=12700p to=14100p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=12700p to=14100p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=12700p to=14100p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=12700p to=14100p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=12700p to=14100p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=12700p to=14100p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=12700p to=14100p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=12700p to=14100p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=12700p to=14100p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=12700p to=14100p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=12700p to=14100p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=12700p to=14100p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=12700p to=14100p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=12700p to=14100p
.meas tran tq_ar0_10 when v(xdut.ar0)=0.9 cross=1 from=14000p to=15400p
.meas tran tq_cr_10 when v(xdut.cr)=0.9 cross=1 from=14000p to=15400p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=14000p to=15400p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=14000p to=15400p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=14000p to=15400p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=14000p to=15400p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=14000p to=15400p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=14000p to=15400p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=14000p to=15400p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=14000p to=15400p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=14000p to=15400p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=14000p to=15400p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=15300p to=16700p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=15300p to=16700p
.meas tran tq_br3_11 when v(xdut.br3)=0.9 cross=1 from=15300p to=16700p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=15300p to=16700p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=15300p to=16700p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=15300p to=16700p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=15300p to=16700p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=15300p to=16700p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=15300p to=16700p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=15300p to=16700p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=15300p to=16700p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=15300p to=16700p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=15300p to=16700p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_ar1_12 when v(xdut.ar1)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_ar2_12 when v(xdut.ar2)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_br2_12 when v(xdut.br2)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_cr_12 when v(xdut.cr)=0.9 cross=1 from=16600p to=18000p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=16600p to=18000p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=16600p to=18000p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=16600p to=18000p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=16600p to=18000p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=16600p to=18000p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=16600p to=18000p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=16600p to=18000p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=16600p to=18000p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=16600p to=18000p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=16600p to=18000p
.meas tran tq_ar3_13 when v(xdut.ar3)=0.9 cross=1 from=17900p to=19300p
.meas tran tq_br0_13 when v(xdut.br0)=0.9 cross=1 from=17900p to=19300p
.meas tran tq_br2_13 when v(xdut.br2)=0.9 cross=1 from=17900p to=19300p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=17900p to=19300p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=17900p to=19300p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=17900p to=19300p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=17900p to=19300p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=17900p to=19300p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=17900p to=19300p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=17900p to=19300p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=17900p to=19300p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=17900p to=19300p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=17900p to=19300p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=17900p to=19300p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_br0_14 when v(xdut.br0)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_br1_14 when v(xdut.br1)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_br3_14 when v(xdut.br3)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=19200p to=20600p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=19200p to=20600p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=19200p to=20600p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=19200p to=20600p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=19200p to=20600p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=19200p to=20600p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=19200p to=20600p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=19200p to=20600p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=19200p to=20600p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=19200p to=20600p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=19200p to=20600p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=20500p to=21900p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=20500p to=21900p
.meas tran tq_br3_15 when v(xdut.br3)=0.9 cross=1 from=20500p to=21900p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=20500p to=21900p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=20500p to=21900p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=20500p to=21900p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=20500p to=21900p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=20500p to=21900p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=20500p to=21900p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=20500p to=21900p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=20500p to=21900p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=20500p to=21900p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=20500p to=21900p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=20500p to=21900p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=21800p to=23200p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=21800p to=23200p
.meas tran tq_ar3_16 when v(xdut.ar3)=0.9 cross=1 from=21800p to=23200p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=21800p to=23200p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=21800p to=23200p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=21800p to=23200p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=21800p to=23200p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=21800p to=23200p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=21800p to=23200p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=21800p to=23200p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=21800p to=23200p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=21800p to=23200p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=21800p to=23200p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=21800p to=23200p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=23100p to=24500p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=23100p to=24500p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=23100p to=24500p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=23100p to=24500p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=23100p to=24500p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=23100p to=24500p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=23100p to=24500p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=23100p to=24500p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=23100p to=24500p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=23100p to=24500p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=23100p to=24500p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=23100p to=24500p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=23100p to=24500p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=24400p to=25800p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=24400p to=25800p
.meas tran tq_br0_18 when v(xdut.br0)=0.9 cross=1 from=24400p to=25800p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=24400p to=25800p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=24400p to=25800p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=24400p to=25800p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=24400p to=25800p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=24400p to=25800p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=24400p to=25800p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=24400p to=25800p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=24400p to=25800p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=24400p to=25800p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=24400p to=25800p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=24400p to=25800p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=24400p to=25800p
.meas tran tq_ar0_19 when v(xdut.ar0)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_ar1_19 when v(xdut.ar1)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_br0_19 when v(xdut.br0)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=25700p to=27100p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=25700p to=27100p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=25700p to=27100p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=25700p to=27100p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=25700p to=27100p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=25700p to=27100p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=25700p to=27100p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=25700p to=27100p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=25700p to=27100p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=25700p to=27100p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=25700p to=27100p
.meas tran tq_ar3_20 when v(xdut.ar3)=0.9 cross=1 from=27000p to=28400p
.meas tran tq_br0_20 when v(xdut.br0)=0.9 cross=1 from=27000p to=28400p
.meas tran tq_cr_20 when v(xdut.cr)=0.9 cross=1 from=27000p to=28400p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=27000p to=28400p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=27000p to=28400p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=27000p to=28400p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=27000p to=28400p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=27000p to=28400p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=27000p to=28400p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=27000p to=28400p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=27000p to=28400p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=27000p to=28400p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=27000p to=28400p
.meas tran tq_ar1_21 when v(xdut.ar1)=0.9 cross=1 from=28300p to=29700p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=28300p to=29700p
.meas tran tq_br2_21 when v(xdut.br2)=0.9 cross=1 from=28300p to=29700p
.meas tran tq_br3_21 when v(xdut.br3)=0.9 cross=1 from=28300p to=29700p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=28300p to=29700p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=28300p to=29700p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=28300p to=29700p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=28300p to=29700p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=28300p to=29700p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=28300p to=29700p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=28300p to=29700p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=28300p to=29700p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=28300p to=29700p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=28300p to=29700p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_ar1_22 when v(xdut.ar1)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_br0_22 when v(xdut.br0)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=29600p to=31000p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=29600p to=31000p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=29600p to=31000p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=29600p to=31000p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=29600p to=31000p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=29600p to=31000p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=29600p to=31000p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=29600p to=31000p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=29600p to=31000p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=29600p to=31000p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=29600p to=31000p
.meas tran tq_ar0_23 when v(xdut.ar0)=0.9 cross=1 from=30900p to=32300p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=30900p to=32300p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=30900p to=32300p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=30900p to=32300p
.meas tran tq_br1_23 when v(xdut.br1)=0.9 cross=1 from=30900p to=32300p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=30900p to=32300p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=30900p to=32300p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=30900p to=32300p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=30900p to=32300p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=30900p to=32300p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=30900p to=32300p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=30900p to=32300p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=30900p to=32300p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=30900p to=32300p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=30900p to=32300p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_ar2_24 when v(xdut.ar2)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_br2_24 when v(xdut.br2)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=32200p to=33600p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=32200p to=33600p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=32200p to=33600p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=32200p to=33600p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=32200p to=33600p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=32200p to=33600p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=32200p to=33600p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=32200p to=33600p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=32200p to=33600p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=32200p to=33600p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=32200p to=33600p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=33500p to=34900p
.meas tran tq_br2_25 when v(xdut.br2)=0.9 cross=1 from=33500p to=34900p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=33500p to=34900p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=33500p to=34900p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=33500p to=34900p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=33500p to=34900p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=33500p to=34900p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=33500p to=34900p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=33500p to=34900p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=33500p to=34900p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=33500p to=34900p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=33500p to=34900p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=33500p to=34900p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=34800p to=36200p
.meas tran tq_ar3_26 when v(xdut.ar3)=0.9 cross=1 from=34800p to=36200p
.meas tran tq_br0_26 when v(xdut.br0)=0.9 cross=1 from=34800p to=36200p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=34800p to=36200p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=34800p to=36200p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=34800p to=36200p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=34800p to=36200p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=34800p to=36200p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=34800p to=36200p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=34800p to=36200p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=34800p to=36200p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=34800p to=36200p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=34800p to=36200p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=36100p to=37500p
.meas tran tq_ar1_27 when v(xdut.ar1)=0.9 cross=1 from=36100p to=37500p
.meas tran tq_ar2_27 when v(xdut.ar2)=0.9 cross=1 from=36100p to=37500p
.meas tran tq_br2_27 when v(xdut.br2)=0.9 cross=1 from=36100p to=37500p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=36100p to=37500p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=36100p to=37500p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=36100p to=37500p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=36100p to=37500p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=36100p to=37500p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=36100p to=37500p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=36100p to=37500p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=36100p to=37500p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=36100p to=37500p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=36100p to=37500p
.meas tran tq_ar3_28 when v(xdut.ar3)=0.9 cross=1 from=37400p to=38800p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=37400p to=38800p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=37400p to=38800p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=37400p to=38800p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=37400p to=38800p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=37400p to=38800p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=37400p to=38800p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=37400p to=38800p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=37400p to=38800p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=37400p to=38800p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=37400p to=38800p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=37400p to=38800p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=37400p to=38800p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=38700p to=40100p
.meas tran tq_ar3_29 when v(xdut.ar3)=0.9 cross=1 from=38700p to=40100p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=38700p to=40100p
.meas tran tq_br3_29 when v(xdut.br3)=0.9 cross=1 from=38700p to=40100p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=38700p to=40100p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=38700p to=40100p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=38700p to=40100p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=38700p to=40100p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=38700p to=40100p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=38700p to=40100p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=38700p to=40100p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=38700p to=40100p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=38700p to=40100p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=38700p to=40100p
.meas tran tq_ar2_30 when v(xdut.ar2)=0.9 cross=1 from=40000p to=41400p
.meas tran tq_ar3_30 when v(xdut.ar3)=0.9 cross=1 from=40000p to=41400p
.meas tran tq_cr_30 when v(xdut.cr)=0.9 cross=1 from=40000p to=41400p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=40000p to=41400p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=40000p to=41400p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=40000p to=41400p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=40000p to=41400p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=40000p to=41400p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=40000p to=41400p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=40000p to=41400p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=40000p to=41400p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=40000p to=41400p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=40000p to=41400p
.meas tran tq_ar2_31 when v(xdut.ar2)=0.9 cross=1 from=41300p to=42700p
.meas tran tq_ar3_31 when v(xdut.ar3)=0.9 cross=1 from=41300p to=42700p
.meas tran tq_br0_31 when v(xdut.br0)=0.9 cross=1 from=41300p to=42700p
.meas tran tq_br2_31 when v(xdut.br2)=0.9 cross=1 from=41300p to=42700p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=41300p to=42700p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=41300p to=42700p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=41300p to=42700p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=41300p to=42700p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=41300p to=42700p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=41300p to=42700p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=41300p to=42700p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=41300p to=42700p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=41300p to=42700p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=41300p to=42700p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=41300p to=42700p
.meas tran tq_ar0_32 when v(xdut.ar0)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_ar2_32 when v(xdut.ar2)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_br2_32 when v(xdut.br2)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_cr_32 when v(xdut.cr)=0.9 cross=1 from=42600p to=44000p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=42600p to=44000p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=42600p to=44000p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=42600p to=44000p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=42600p to=44000p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=42600p to=44000p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=42600p to=44000p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=42600p to=44000p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=42600p to=44000p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=42600p to=44000p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=42600p to=44000p
.meas tran tq_ar1_33 when v(xdut.ar1)=0.9 cross=1 from=43900p to=45300p
.meas tran tq_ar3_33 when v(xdut.ar3)=0.9 cross=1 from=43900p to=45300p
.meas tran tq_br2_33 when v(xdut.br2)=0.9 cross=1 from=43900p to=45300p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=43900p to=45300p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=43900p to=45300p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=43900p to=45300p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=43900p to=45300p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=43900p to=45300p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=43900p to=45300p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=43900p to=45300p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=43900p to=45300p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=43900p to=45300p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=43900p to=45300p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=45200p to=46600p
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=45200p to=46600p
.meas tran tq_br1_34 when v(xdut.br1)=0.9 cross=1 from=45200p to=46600p
.meas tran tq_br3_34 when v(xdut.br3)=0.9 cross=1 from=45200p to=46600p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=45200p to=46600p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=45200p to=46600p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=45200p to=46600p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=45200p to=46600p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=45200p to=46600p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=45200p to=46600p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=45200p to=46600p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=45200p to=46600p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=45200p to=46600p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=45200p to=46600p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=46500p to=47900p
.meas tran tq_ar1_35 when v(xdut.ar1)=0.9 cross=1 from=46500p to=47900p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=46500p to=47900p
.meas tran tq_cr_35 when v(xdut.cr)=0.9 cross=1 from=46500p to=47900p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=46500p to=47900p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=46500p to=47900p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=46500p to=47900p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=46500p to=47900p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=46500p to=47900p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=46500p to=47900p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=46500p to=47900p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=46500p to=47900p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=46500p to=47900p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=46500p to=47900p
.meas tran tq_ar0_36 when v(xdut.ar0)=0.9 cross=1 from=47800p to=49200p
.meas tran tq_ar1_36 when v(xdut.ar1)=0.9 cross=1 from=47800p to=49200p
.meas tran tq_br0_36 when v(xdut.br0)=0.9 cross=1 from=47800p to=49200p
.meas tran tq_br2_36 when v(xdut.br2)=0.9 cross=1 from=47800p to=49200p
.meas tran tq_br3_36 when v(xdut.br3)=0.9 cross=1 from=47800p to=49200p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=47800p to=49200p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=47800p to=49200p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=47800p to=49200p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=47800p to=49200p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=47800p to=49200p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=47800p to=49200p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=47800p to=49200p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=47800p to=49200p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=47800p to=49200p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=47800p to=49200p
.meas tran tq_ar2_37 when v(xdut.ar2)=0.9 cross=1 from=49100p to=50500p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=49100p to=50500p
.meas tran tq_br2_37 when v(xdut.br2)=0.9 cross=1 from=49100p to=50500p
.meas tran tq_br3_37 when v(xdut.br3)=0.9 cross=1 from=49100p to=50500p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=49100p to=50500p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=49100p to=50500p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=49100p to=50500p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=49100p to=50500p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=49100p to=50500p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=49100p to=50500p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=49100p to=50500p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=49100p to=50500p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=49100p to=50500p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=49100p to=50500p
.meas tran tq_ar0_38 when v(xdut.ar0)=0.9 cross=1 from=50400p to=51800p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=50400p to=51800p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=50400p to=51800p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=50400p to=51800p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=50400p to=51800p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=50400p to=51800p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=50400p to=51800p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=50400p to=51800p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=50400p to=51800p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=50400p to=51800p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=50400p to=51800p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=50400p to=51800p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=50400p to=51800p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=50400p to=51800p
.meas tran tq_ar0_39 when v(xdut.ar0)=0.9 cross=1 from=51700p to=53100p
.meas tran tq_ar1_39 when v(xdut.ar1)=0.9 cross=1 from=51700p to=53100p
.meas tran tq_ar2_39 when v(xdut.ar2)=0.9 cross=1 from=51700p to=53100p
.meas tran tq_br2_39 when v(xdut.br2)=0.9 cross=1 from=51700p to=53100p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=51700p to=53100p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=51700p to=53100p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=51700p to=53100p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=51700p to=53100p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=51700p to=53100p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=51700p to=53100p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=51700p to=53100p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=51700p to=53100p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=51700p to=53100p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=51700p to=53100p
.meas tran tq_ar0_40 when v(xdut.ar0)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_ar1_40 when v(xdut.ar1)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_br1_40 when v(xdut.br1)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_br2_40 when v(xdut.br2)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_br3_40 when v(xdut.br3)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_cr_40 when v(xdut.cr)=0.9 cross=1 from=53000p to=54400p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=53000p to=54400p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=53000p to=54400p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=53000p to=54400p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=53000p to=54400p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=53000p to=54400p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=53000p to=54400p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=53000p to=54400p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=53000p to=54400p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=53000p to=54400p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=53000p to=54400p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=54300p to=55700p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=54300p to=55700p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=54300p to=55700p
.meas tran tq_br2_41 when v(xdut.br2)=0.9 cross=1 from=54300p to=55700p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=54300p to=55700p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=54300p to=55700p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=54300p to=55700p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=54300p to=55700p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=54300p to=55700p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=54300p to=55700p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=54300p to=55700p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=54300p to=55700p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=54300p to=55700p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=54300p to=55700p
.meas tran tq_ar0_42 when v(xdut.ar0)=0.9 cross=1 from=55600p to=57000p
.meas tran tq_ar3_42 when v(xdut.ar3)=0.9 cross=1 from=55600p to=57000p
.meas tran tq_br3_42 when v(xdut.br3)=0.9 cross=1 from=55600p to=57000p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=55600p to=57000p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=55600p to=57000p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=55600p to=57000p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=55600p to=57000p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=55600p to=57000p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=55600p to=57000p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=55600p to=57000p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=55600p to=57000p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=55600p to=57000p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=55600p to=57000p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=56900p to=58300p
.meas tran tq_br0_43 when v(xdut.br0)=0.9 cross=1 from=56900p to=58300p
.meas tran tq_br2_43 when v(xdut.br2)=0.9 cross=1 from=56900p to=58300p
.meas tran tq_br3_43 when v(xdut.br3)=0.9 cross=1 from=56900p to=58300p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=56900p to=58300p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=56900p to=58300p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=56900p to=58300p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=56900p to=58300p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=56900p to=58300p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=56900p to=58300p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=56900p to=58300p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=56900p to=58300p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=56900p to=58300p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=56900p to=58300p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_br3_44 when v(xdut.br3)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=58200p to=59600p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=58200p to=59600p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=58200p to=59600p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=58200p to=59600p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=58200p to=59600p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=58200p to=59600p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=58200p to=59600p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=58200p to=59600p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=58200p to=59600p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=58200p to=59600p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=58200p to=59600p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=59500p to=60900p
.meas tran tq_br0_45 when v(xdut.br0)=0.9 cross=1 from=59500p to=60900p
.meas tran tq_br1_45 when v(xdut.br1)=0.9 cross=1 from=59500p to=60900p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=59500p to=60900p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=59500p to=60900p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=59500p to=60900p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=59500p to=60900p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=59500p to=60900p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=59500p to=60900p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=59500p to=60900p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=59500p to=60900p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=59500p to=60900p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=59500p to=60900p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=59500p to=60900p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=60800p to=62200p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=60800p to=62200p
.meas tran tq_ar3_46 when v(xdut.ar3)=0.9 cross=1 from=60800p to=62200p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=60800p to=62200p
.meas tran tq_br3_46 when v(xdut.br3)=0.9 cross=1 from=60800p to=62200p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=60800p to=62200p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=60800p to=62200p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=60800p to=62200p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=60800p to=62200p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=60800p to=62200p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=60800p to=62200p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=60800p to=62200p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=60800p to=62200p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=60800p to=62200p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=60800p to=62200p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=62100p to=63500p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=62100p to=63500p
.meas tran tq_br0_47 when v(xdut.br0)=0.9 cross=1 from=62100p to=63500p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=62100p to=63500p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=62100p to=63500p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=62100p to=63500p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=62100p to=63500p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=62100p to=63500p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=62100p to=63500p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=62100p to=63500p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=62100p to=63500p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=62100p to=63500p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=62100p to=63500p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=62100p to=63500p
.meas tran tq_ar0_48 when v(xdut.ar0)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_ar3_48 when v(xdut.ar3)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_br1_48 when v(xdut.br1)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_br2_48 when v(xdut.br2)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_cr_48 when v(xdut.cr)=0.9 cross=1 from=63400p to=64800p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=63400p to=64800p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=63400p to=64800p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=63400p to=64800p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=63400p to=64800p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=63400p to=64800p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=63400p to=64800p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=63400p to=64800p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=63400p to=64800p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=63400p to=64800p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=63400p to=64800p
.meas tran tq_ar1_49 when v(xdut.ar1)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_br0_49 when v(xdut.br0)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_cr_49 when v(xdut.cr)=0.9 cross=1 from=64700p to=66100p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=64700p to=66100p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=64700p to=66100p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=64700p to=66100p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=64700p to=66100p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=64700p to=66100p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=64700p to=66100p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=64700p to=66100p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=64700p to=66100p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=64700p to=66100p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=64700p to=66100p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=66000p to=67400p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=66000p to=67400p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=66000p to=67400p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=66000p to=67400p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=66000p to=67400p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=66000p to=67400p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=66000p to=67400p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=66000p to=67400p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=66000p to=67400p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=66000p to=67400p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=66000p to=67400p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=66000p to=67400p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=66000p to=67400p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_ar3_51 when v(xdut.ar3)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_br0_51 when v(xdut.br0)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_br1_51 when v(xdut.br1)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_br2_51 when v(xdut.br2)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_cr_51 when v(xdut.cr)=0.9 cross=1 from=67300p to=68700p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=67300p to=68700p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=67300p to=68700p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=67300p to=68700p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=67300p to=68700p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=67300p to=68700p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=67300p to=68700p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=67300p to=68700p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=67300p to=68700p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=67300p to=68700p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=67300p to=68700p
.meas tran tq_ar1_52 when v(xdut.ar1)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_ar2_52 when v(xdut.ar2)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_ar3_52 when v(xdut.ar3)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=68600p to=70000p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=68600p to=70000p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=68600p to=70000p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=68600p to=70000p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=68600p to=70000p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=68600p to=70000p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=68600p to=70000p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=68600p to=70000p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=68600p to=70000p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=68600p to=70000p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=68600p to=70000p
.meas tran tq_ar1_53 when v(xdut.ar1)=0.9 cross=1 from=69900p to=71300p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=69900p to=71300p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=69900p to=71300p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=69900p to=71300p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=69900p to=71300p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=69900p to=71300p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=69900p to=71300p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=69900p to=71300p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=69900p to=71300p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=69900p to=71300p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=69900p to=71300p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=69900p to=71300p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=69900p to=71300p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=69900p to=71300p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=69900p to=71300p
.meas tran tq_ar1_54 when v(xdut.ar1)=0.9 cross=1 from=71200p to=72600p
.meas tran tq_ar3_54 when v(xdut.ar3)=0.9 cross=1 from=71200p to=72600p
.meas tran tq_br1_54 when v(xdut.br1)=0.9 cross=1 from=71200p to=72600p
.meas tran tq_br2_54 when v(xdut.br2)=0.9 cross=1 from=71200p to=72600p
.meas tran tq_br3_54 when v(xdut.br3)=0.9 cross=1 from=71200p to=72600p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=71200p to=72600p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=71200p to=72600p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=71200p to=72600p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=71200p to=72600p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=71200p to=72600p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=71200p to=72600p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=71200p to=72600p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=71200p to=72600p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=71200p to=72600p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=71200p to=72600p
.meas tran tq_ar2_55 when v(xdut.ar2)=0.9 cross=1 from=72500p to=73900p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=72500p to=73900p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=72500p to=73900p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=72500p to=73900p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=72500p to=73900p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=72500p to=73900p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=72500p to=73900p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=72500p to=73900p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=72500p to=73900p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=72500p to=73900p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=72500p to=73900p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=72500p to=73900p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=73800p to=75200p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=73800p to=75200p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=73800p to=75200p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=73800p to=75200p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=73800p to=75200p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=73800p to=75200p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=73800p to=75200p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=73800p to=75200p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=73800p to=75200p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=73800p to=75200p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=73800p to=75200p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=73800p to=75200p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=73800p to=75200p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=73800p to=75200p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=75100p to=76500p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=75100p to=76500p
.meas tran tq_br2_57 when v(xdut.br2)=0.9 cross=1 from=75100p to=76500p
.meas tran tq_br3_57 when v(xdut.br3)=0.9 cross=1 from=75100p to=76500p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=75100p to=76500p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=75100p to=76500p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=75100p to=76500p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=75100p to=76500p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=75100p to=76500p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=75100p to=76500p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=75100p to=76500p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=75100p to=76500p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=75100p to=76500p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=75100p to=76500p
.meas tran tq_ar0_58 when v(xdut.ar0)=0.9 cross=1 from=76400p to=77800p
.meas tran tq_ar1_58 when v(xdut.ar1)=0.9 cross=1 from=76400p to=77800p
.meas tran tq_br0_58 when v(xdut.br0)=0.9 cross=1 from=76400p to=77800p
.meas tran tq_br2_58 when v(xdut.br2)=0.9 cross=1 from=76400p to=77800p
.meas tran tq_br3_58 when v(xdut.br3)=0.9 cross=1 from=76400p to=77800p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=76400p to=77800p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=76400p to=77800p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=76400p to=77800p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=76400p to=77800p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=76400p to=77800p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=76400p to=77800p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=76400p to=77800p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=76400p to=77800p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=76400p to=77800p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=76400p to=77800p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=77700p to=79100p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=77700p to=79100p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=77700p to=79100p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=77700p to=79100p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=77700p to=79100p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=77700p to=79100p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=77700p to=79100p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=77700p to=79100p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=77700p to=79100p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=77700p to=79100p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=77700p to=79100p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=77700p to=79100p
.meas tran tq_ar0_60 when v(xdut.ar0)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_ar2_60 when v(xdut.ar2)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_br2_60 when v(xdut.br2)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_br3_60 when v(xdut.br3)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=79000p to=80400p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=79000p to=80400p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=79000p to=80400p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=79000p to=80400p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=79000p to=80400p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=79000p to=80400p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=79000p to=80400p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=79000p to=80400p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=79000p to=80400p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=79000p to=80400p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=79000p to=80400p
.meas tran tq_ar1_61 when v(xdut.ar1)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_ar2_61 when v(xdut.ar2)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_br3_61 when v(xdut.br3)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=80300p to=81700p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=80300p to=81700p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=80300p to=81700p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=80300p to=81700p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=80300p to=81700p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=80300p to=81700p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=80300p to=81700p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=80300p to=81700p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=80300p to=81700p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=80300p to=81700p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=80300p to=81700p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_ar1_62 when v(xdut.ar1)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_ar3_62 when v(xdut.ar3)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_br0_62 when v(xdut.br0)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=81600p to=83000p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=81600p to=83000p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=81600p to=83000p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=81600p to=83000p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=81600p to=83000p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=81600p to=83000p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=81600p to=83000p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=81600p to=83000p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=81600p to=83000p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=81600p to=83000p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=81600p to=83000p
.meas tran tq_ar1_63 when v(xdut.ar1)=0.9 cross=1 from=82900p to=84300p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=82900p to=84300p
.meas tran tq_cr_63 when v(xdut.cr)=0.9 cross=1 from=82900p to=84300p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=82900p to=84300p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=82900p to=84300p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=82900p to=84300p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=82900p to=84300p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=82900p to=84300p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=82900p to=84300p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=82900p to=84300p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=82900p to=84300p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=82900p to=84300p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=82900p to=84300p
.meas tran tq_br1_64 when v(xdut.br1)=0.9 cross=1 from=84200p to=85600p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=84200p to=85600p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=84200p to=85600p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=84200p to=85600p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=84200p to=85600p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=84200p to=85600p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=84200p to=85600p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=84200p to=85600p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=84200p to=85600p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=84200p to=85600p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=84200p to=85600p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=84200p to=85600p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=84200p to=85600p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=85500p to=86900p
.meas tran tq_ar3_65 when v(xdut.ar3)=0.9 cross=1 from=85500p to=86900p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=85500p to=86900p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=85500p to=86900p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=85500p to=86900p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=85500p to=86900p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=85500p to=86900p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=85500p to=86900p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=85500p to=86900p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=85500p to=86900p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=85500p to=86900p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=85500p to=86900p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=85500p to=86900p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=85500p to=86900p
.meas tran tq_ar1_66 when v(xdut.ar1)=0.9 cross=1 from=86800p to=88200p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=86800p to=88200p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=86800p to=88200p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=86800p to=88200p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=86800p to=88200p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=86800p to=88200p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=86800p to=88200p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=86800p to=88200p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=86800p to=88200p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=86800p to=88200p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=86800p to=88200p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=86800p to=88200p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=86800p to=88200p
.meas tran tq_ar0_67 when v(xdut.ar0)=0.9 cross=1 from=88100p to=89500p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=88100p to=89500p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=88100p to=89500p
.meas tran tq_br1_67 when v(xdut.br1)=0.9 cross=1 from=88100p to=89500p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=88100p to=89500p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=88100p to=89500p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=88100p to=89500p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=88100p to=89500p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=88100p to=89500p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=88100p to=89500p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=88100p to=89500p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=88100p to=89500p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=88100p to=89500p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=88100p to=89500p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=89400p to=90800p
.meas tran tq_ar3_68 when v(xdut.ar3)=0.9 cross=1 from=89400p to=90800p
.meas tran tq_br1_68 when v(xdut.br1)=0.9 cross=1 from=89400p to=90800p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=89400p to=90800p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=89400p to=90800p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=89400p to=90800p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=89400p to=90800p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=89400p to=90800p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=89400p to=90800p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=89400p to=90800p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=89400p to=90800p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=89400p to=90800p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=89400p to=90800p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=89400p to=90800p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=90700p to=92100p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=90700p to=92100p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=90700p to=92100p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=90700p to=92100p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=90700p to=92100p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=90700p to=92100p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=90700p to=92100p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=90700p to=92100p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=90700p to=92100p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=90700p to=92100p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=90700p to=92100p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=92000p to=93400p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=92000p to=93400p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=92000p to=93400p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=92000p to=93400p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=92000p to=93400p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=92000p to=93400p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=92000p to=93400p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=92000p to=93400p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=92000p to=93400p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=92000p to=93400p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=92000p to=93400p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=92000p to=93400p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=92000p to=93400p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=92000p to=93400p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=92000p to=93400p
.meas tran tq_ar0_71 when v(xdut.ar0)=0.9 cross=1 from=93300p to=94700p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=93300p to=94700p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=93300p to=94700p
.meas tran tq_br3_71 when v(xdut.br3)=0.9 cross=1 from=93300p to=94700p
.meas tran tq_cr_71 when v(xdut.cr)=0.9 cross=1 from=93300p to=94700p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=93300p to=94700p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=93300p to=94700p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=93300p to=94700p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=93300p to=94700p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=93300p to=94700p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=93300p to=94700p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=93300p to=94700p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=93300p to=94700p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=93300p to=94700p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=93300p to=94700p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=94600p to=96000p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=94600p to=96000p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=94600p to=96000p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=94600p to=96000p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=94600p to=96000p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=94600p to=96000p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=94600p to=96000p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=94600p to=96000p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=94600p to=96000p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=94600p to=96000p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=94600p to=96000p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=94600p to=96000p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=94600p to=96000p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=94600p to=96000p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=94600p to=96000p
.meas tran tq_ar0_73 when v(xdut.ar0)=0.9 cross=1 from=95900p to=97300p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=95900p to=97300p
.meas tran tq_br2_73 when v(xdut.br2)=0.9 cross=1 from=95900p to=97300p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=95900p to=97300p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=95900p to=97300p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=95900p to=97300p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=95900p to=97300p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=95900p to=97300p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=95900p to=97300p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=95900p to=97300p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=95900p to=97300p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=95900p to=97300p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=95900p to=97300p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=95900p to=97300p
.meas tran tq_ar0_74 when v(xdut.ar0)=0.9 cross=1 from=97200p to=98600p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=97200p to=98600p
.meas tran tq_br1_74 when v(xdut.br1)=0.9 cross=1 from=97200p to=98600p
.meas tran tq_br3_74 when v(xdut.br3)=0.9 cross=1 from=97200p to=98600p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=97200p to=98600p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=97200p to=98600p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=97200p to=98600p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=97200p to=98600p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=97200p to=98600p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=97200p to=98600p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=97200p to=98600p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=97200p to=98600p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=97200p to=98600p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=97200p to=98600p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=97200p to=98600p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=98500p to=99900p
.meas tran tq_ar2_75 when v(xdut.ar2)=0.9 cross=1 from=98500p to=99900p
.meas tran tq_br1_75 when v(xdut.br1)=0.9 cross=1 from=98500p to=99900p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=98500p to=99900p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=98500p to=99900p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=98500p to=99900p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=98500p to=99900p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=98500p to=99900p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=98500p to=99900p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=98500p to=99900p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=98500p to=99900p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=98500p to=99900p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=98500p to=99900p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=99800p to=101200p
.meas tran tq_ar1_76 when v(xdut.ar1)=0.9 cross=1 from=99800p to=101200p
.meas tran tq_ar2_76 when v(xdut.ar2)=0.9 cross=1 from=99800p to=101200p
.meas tran tq_br3_76 when v(xdut.br3)=0.9 cross=1 from=99800p to=101200p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=99800p to=101200p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=99800p to=101200p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=99800p to=101200p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=99800p to=101200p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=99800p to=101200p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=99800p to=101200p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=99800p to=101200p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=99800p to=101200p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=99800p to=101200p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=99800p to=101200p
.meas tran tq_ar0_77 when v(xdut.ar0)=0.9 cross=1 from=101100p to=102500p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=101100p to=102500p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=101100p to=102500p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=101100p to=102500p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=101100p to=102500p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=101100p to=102500p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=101100p to=102500p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=101100p to=102500p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=101100p to=102500p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=101100p to=102500p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=101100p to=102500p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=101100p to=102500p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=101100p to=102500p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=101100p to=102500p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=102400p to=103800p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=102400p to=103800p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=102400p to=103800p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=102400p to=103800p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=102400p to=103800p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=102400p to=103800p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=102400p to=103800p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=102400p to=103800p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=102400p to=103800p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=102400p to=103800p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=102400p to=103800p
.meas tran tq_ar0_79 when v(xdut.ar0)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_ar1_79 when v(xdut.ar1)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_br0_79 when v(xdut.br0)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_br2_79 when v(xdut.br2)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_br3_79 when v(xdut.br3)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=103700p to=105100p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=103700p to=105100p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=103700p to=105100p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=103700p to=105100p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=103700p to=105100p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=103700p to=105100p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=103700p to=105100p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=103700p to=105100p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=103700p to=105100p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=103700p to=105100p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=103700p to=105100p
.meas tran tq_ar1_80 when v(xdut.ar1)=0.9 cross=1 from=105000p to=106400p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=105000p to=106400p
.meas tran tq_br2_80 when v(xdut.br2)=0.9 cross=1 from=105000p to=106400p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=105000p to=106400p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=105000p to=106400p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=105000p to=106400p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=105000p to=106400p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=105000p to=106400p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=105000p to=106400p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=105000p to=106400p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=105000p to=106400p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=105000p to=106400p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=105000p to=106400p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=105000p to=106400p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=106300p to=107700p
.meas tran tq_ar2_81 when v(xdut.ar2)=0.9 cross=1 from=106300p to=107700p
.meas tran tq_br2_81 when v(xdut.br2)=0.9 cross=1 from=106300p to=107700p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=106300p to=107700p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=106300p to=107700p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=106300p to=107700p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=106300p to=107700p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=106300p to=107700p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=106300p to=107700p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=106300p to=107700p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=106300p to=107700p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=106300p to=107700p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=106300p to=107700p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=106300p to=107700p
.meas tran tq_ar0_82 when v(xdut.ar0)=0.9 cross=1 from=107600p to=109000p
.meas tran tq_ar1_82 when v(xdut.ar1)=0.9 cross=1 from=107600p to=109000p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=107600p to=109000p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=107600p to=109000p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=107600p to=109000p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=107600p to=109000p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=107600p to=109000p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=107600p to=109000p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=107600p to=109000p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=107600p to=109000p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=107600p to=109000p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=107600p to=109000p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=107600p to=109000p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=108900p to=110300p
.meas tran tq_ar2_83 when v(xdut.ar2)=0.9 cross=1 from=108900p to=110300p
.meas tran tq_br0_83 when v(xdut.br0)=0.9 cross=1 from=108900p to=110300p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=108900p to=110300p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=108900p to=110300p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=108900p to=110300p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=108900p to=110300p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=108900p to=110300p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=108900p to=110300p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=108900p to=110300p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=108900p to=110300p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=108900p to=110300p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=108900p to=110300p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=110200p to=111600p
.meas tran tq_ar3_84 when v(xdut.ar3)=0.9 cross=1 from=110200p to=111600p
.meas tran tq_br0_84 when v(xdut.br0)=0.9 cross=1 from=110200p to=111600p
.meas tran tq_br3_84 when v(xdut.br3)=0.9 cross=1 from=110200p to=111600p
.meas tran tq_cr_84 when v(xdut.cr)=0.9 cross=1 from=110200p to=111600p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=110200p to=111600p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=110200p to=111600p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=110200p to=111600p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=110200p to=111600p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=110200p to=111600p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=110200p to=111600p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=110200p to=111600p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=110200p to=111600p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=110200p to=111600p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=110200p to=111600p
.meas tran tq_ar0_85 when v(xdut.ar0)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_ar3_85 when v(xdut.ar3)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_cr_85 when v(xdut.cr)=0.9 cross=1 from=111500p to=112900p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=111500p to=112900p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=111500p to=112900p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=111500p to=112900p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=111500p to=112900p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=111500p to=112900p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=111500p to=112900p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=111500p to=112900p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=111500p to=112900p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=111500p to=112900p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=111500p to=112900p
.meas tran tq_ar0_86 when v(xdut.ar0)=0.9 cross=1 from=112800p to=114200p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=112800p to=114200p
.meas tran tq_br3_86 when v(xdut.br3)=0.9 cross=1 from=112800p to=114200p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=112800p to=114200p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=112800p to=114200p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=112800p to=114200p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=112800p to=114200p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=112800p to=114200p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=112800p to=114200p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=112800p to=114200p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=112800p to=114200p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=112800p to=114200p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=112800p to=114200p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=114100p to=115500p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=114100p to=115500p
.meas tran tq_br1_87 when v(xdut.br1)=0.9 cross=1 from=114100p to=115500p
.meas tran tq_cr_87 when v(xdut.cr)=0.9 cross=1 from=114100p to=115500p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=114100p to=115500p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=114100p to=115500p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=114100p to=115500p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=114100p to=115500p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=114100p to=115500p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=114100p to=115500p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=114100p to=115500p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=114100p to=115500p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=114100p to=115500p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=114100p to=115500p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=115400p to=116800p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=115400p to=116800p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=115400p to=116800p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=115400p to=116800p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=115400p to=116800p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=115400p to=116800p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=115400p to=116800p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=115400p to=116800p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=115400p to=116800p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=115400p to=116800p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=115400p to=116800p
.meas tran tq_br2_89 when v(xdut.br2)=0.9 cross=1 from=116700p to=118100p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=116700p to=118100p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=116700p to=118100p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=116700p to=118100p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=116700p to=118100p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=116700p to=118100p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=116700p to=118100p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=116700p to=118100p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=116700p to=118100p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=116700p to=118100p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=116700p to=118100p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=116700p to=118100p
.meas tran tq_ar0_90 when v(xdut.ar0)=0.9 cross=1 from=118000p to=119400p
.meas tran tq_ar2_90 when v(xdut.ar2)=0.9 cross=1 from=118000p to=119400p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=118000p to=119400p
.meas tran tq_br1_90 when v(xdut.br1)=0.9 cross=1 from=118000p to=119400p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=118000p to=119400p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=118000p to=119400p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=118000p to=119400p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=118000p to=119400p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=118000p to=119400p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=118000p to=119400p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=118000p to=119400p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=118000p to=119400p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=118000p to=119400p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=118000p to=119400p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=118000p to=119400p
.meas tran tq_ar0_91 when v(xdut.ar0)=0.9 cross=1 from=119300p to=120700p
.meas tran tq_ar1_91 when v(xdut.ar1)=0.9 cross=1 from=119300p to=120700p
.meas tran tq_br0_91 when v(xdut.br0)=0.9 cross=1 from=119300p to=120700p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=119300p to=120700p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=119300p to=120700p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=119300p to=120700p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=119300p to=120700p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=119300p to=120700p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=119300p to=120700p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=119300p to=120700p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=119300p to=120700p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=119300p to=120700p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=119300p to=120700p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=119300p to=120700p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=120600p to=122000p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=120600p to=122000p
.meas tran tq_br1_92 when v(xdut.br1)=0.9 cross=1 from=120600p to=122000p
.meas tran tq_br2_92 when v(xdut.br2)=0.9 cross=1 from=120600p to=122000p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=120600p to=122000p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=120600p to=122000p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=120600p to=122000p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=120600p to=122000p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=120600p to=122000p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=120600p to=122000p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=120600p to=122000p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=120600p to=122000p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=120600p to=122000p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=120600p to=122000p
.meas tran tq_ar0_93 when v(xdut.ar0)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_ar2_93 when v(xdut.ar2)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_ar3_93 when v(xdut.ar3)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_br0_93 when v(xdut.br0)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_br2_93 when v(xdut.br2)=0.9 cross=1 from=121900p to=123300p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=121900p to=123300p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=121900p to=123300p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=121900p to=123300p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=121900p to=123300p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=121900p to=123300p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=121900p to=123300p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=121900p to=123300p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=121900p to=123300p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=121900p to=123300p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=121900p to=123300p
.meas tran tq_ar2_94 when v(xdut.ar2)=0.9 cross=1 from=123200p to=124600p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=123200p to=124600p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=123200p to=124600p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=123200p to=124600p
.meas tran tq_cr_94 when v(xdut.cr)=0.9 cross=1 from=123200p to=124600p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=123200p to=124600p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=123200p to=124600p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=123200p to=124600p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=123200p to=124600p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=123200p to=124600p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=123200p to=124600p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=123200p to=124600p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=123200p to=124600p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=123200p to=124600p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=123200p to=124600p
.meas tran tq_ar0_95 when v(xdut.ar0)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_ar1_95 when v(xdut.ar1)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_ar2_95 when v(xdut.ar2)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_br0_95 when v(xdut.br0)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_br3_95 when v(xdut.br3)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_cr_95 when v(xdut.cr)=0.9 cross=1 from=124500p to=125900p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=124500p to=125900p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=124500p to=125900p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=124500p to=125900p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=124500p to=125900p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=124500p to=125900p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=124500p to=125900p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=124500p to=125900p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=124500p to=125900p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=124500p to=125900p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=124500p to=125900p
.meas tran tq_ar1_96 when v(xdut.ar1)=0.9 cross=1 from=125800p to=127200p
.meas tran tq_br2_96 when v(xdut.br2)=0.9 cross=1 from=125800p to=127200p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=125800p to=127200p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=125800p to=127200p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=125800p to=127200p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=125800p to=127200p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=125800p to=127200p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=125800p to=127200p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=125800p to=127200p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=125800p to=127200p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=125800p to=127200p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=125800p to=127200p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=127100p to=128500p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=127100p to=128500p
.meas tran tq_br0_97 when v(xdut.br0)=0.9 cross=1 from=127100p to=128500p
.meas tran tq_br1_97 when v(xdut.br1)=0.9 cross=1 from=127100p to=128500p
.meas tran tq_br3_97 when v(xdut.br3)=0.9 cross=1 from=127100p to=128500p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=127100p to=128500p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=127100p to=128500p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=127100p to=128500p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=127100p to=128500p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=127100p to=128500p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=127100p to=128500p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=127100p to=128500p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=127100p to=128500p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=127100p to=128500p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=127100p to=128500p
.meas tran tq_ar0_98 when v(xdut.ar0)=0.9 cross=1 from=128400p to=129800p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=128400p to=129800p
.meas tran tq_ar3_98 when v(xdut.ar3)=0.9 cross=1 from=128400p to=129800p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=128400p to=129800p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=128400p to=129800p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=128400p to=129800p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=128400p to=129800p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=128400p to=129800p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=128400p to=129800p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=128400p to=129800p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=128400p to=129800p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=128400p to=129800p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=128400p to=129800p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=128400p to=129800p
.meas tran tq_ar0_99 when v(xdut.ar0)=0.9 cross=1 from=129700p to=131100p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=129700p to=131100p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=129700p to=131100p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=129700p to=131100p
.meas tran tq_br1_99 when v(xdut.br1)=0.9 cross=1 from=129700p to=131100p
.meas tran tq_br2_99 when v(xdut.br2)=0.9 cross=1 from=129700p to=131100p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=129700p to=131100p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=129700p to=131100p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=129700p to=131100p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=129700p to=131100p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=129700p to=131100p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=129700p to=131100p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=129700p to=131100p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=129700p to=131100p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=129700p to=131100p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=129700p to=131100p
.end
