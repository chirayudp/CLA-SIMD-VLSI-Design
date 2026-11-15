* gates_func.sp : truth tables of every gate type of the adder, all 16 combinations of a, b, c, d. 16 vectors, one every 1500 ps. Written by run_cla.py.
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1475p 0 1525p 1.8 2975p 1.8 3025p 0 4475p 0 4525p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0 13475p 0 13525p 1.8 14975p 1.8 15025p 0 16475p 0 16525p 1.8 17975p 1.8 18025p 0 19475p 0 19525p 1.8 20975p 1.8 21025p 0 22475p 0 22525p 1.8)
Vb b 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 8975p 0 9025p 1.8 11975p 1.8 12025p 0 14975p 0 15025p 1.8 17975p 1.8 18025p 0 20975p 0 21025p 1.8)
Vc c 0 PWL(0 0 5975p 0 6025p 1.8 11975p 1.8 12025p 0 17975p 0 18025p 1.8)
Vd d 0 PWL(0 0 11975p 0 12025p 1.8)
Xinv a y_inv vdd inv wn=5 wp=10
Xnand a b y_nand2 vdd nand2
Xnor a b y_nor2 vdd nor2
Xaoi21 a b c y_aoi21 vdd aoi21
Xoai21 a b c y_oai21 vdd oai21
Xaoi22 a b c d y_aoi22 vdd aoi22
Xmaj a b c y_maj vdd maj
Xload0 y_inv ld0 vdd inv wn=10 wp=20
Xload1 y_nand2 ld1 vdd inv wn=10 wp=20
Xload2 y_nor2 ld2 vdd inv wn=10 wp=20
Xload3 y_aoi21 ld3 vdd inv wn=10 wp=20
Xload4 y_oai21 ld4 vdd inv wn=10 wp=20
Xload5 y_aoi22 ld5 vdd inv wn=10 wp=20
Xload6 y_maj ld6 vdd inv wn=10 wp=20
.tran 10p 24000p
.meas tran v_inv_0 find v(y_inv) at=1425p
.meas tran v_nand2_0 find v(y_nand2) at=1425p
.meas tran v_nor2_0 find v(y_nor2) at=1425p
.meas tran v_aoi21_0 find v(y_aoi21) at=1425p
.meas tran v_oai21_0 find v(y_oai21) at=1425p
.meas tran v_aoi22_0 find v(y_aoi22) at=1425p
.meas tran v_maj_0 find v(y_maj) at=1425p
.meas tran v_inv_1 find v(y_inv) at=2925p
.meas tran v_nand2_1 find v(y_nand2) at=2925p
.meas tran v_nor2_1 find v(y_nor2) at=2925p
.meas tran v_aoi21_1 find v(y_aoi21) at=2925p
.meas tran v_oai21_1 find v(y_oai21) at=2925p
.meas tran v_aoi22_1 find v(y_aoi22) at=2925p
.meas tran v_maj_1 find v(y_maj) at=2925p
.meas tran v_inv_2 find v(y_inv) at=4425p
.meas tran v_nand2_2 find v(y_nand2) at=4425p
.meas tran v_nor2_2 find v(y_nor2) at=4425p
.meas tran v_aoi21_2 find v(y_aoi21) at=4425p
.meas tran v_oai21_2 find v(y_oai21) at=4425p
.meas tran v_aoi22_2 find v(y_aoi22) at=4425p
.meas tran v_maj_2 find v(y_maj) at=4425p
.meas tran v_inv_3 find v(y_inv) at=5925p
.meas tran v_nand2_3 find v(y_nand2) at=5925p
.meas tran v_nor2_3 find v(y_nor2) at=5925p
.meas tran v_aoi21_3 find v(y_aoi21) at=5925p
.meas tran v_oai21_3 find v(y_oai21) at=5925p
.meas tran v_aoi22_3 find v(y_aoi22) at=5925p
.meas tran v_maj_3 find v(y_maj) at=5925p
.meas tran v_inv_4 find v(y_inv) at=7425p
.meas tran v_nand2_4 find v(y_nand2) at=7425p
.meas tran v_nor2_4 find v(y_nor2) at=7425p
.meas tran v_aoi21_4 find v(y_aoi21) at=7425p
.meas tran v_oai21_4 find v(y_oai21) at=7425p
.meas tran v_aoi22_4 find v(y_aoi22) at=7425p
.meas tran v_maj_4 find v(y_maj) at=7425p
.meas tran v_inv_5 find v(y_inv) at=8925p
.meas tran v_nand2_5 find v(y_nand2) at=8925p
.meas tran v_nor2_5 find v(y_nor2) at=8925p
.meas tran v_aoi21_5 find v(y_aoi21) at=8925p
.meas tran v_oai21_5 find v(y_oai21) at=8925p
.meas tran v_aoi22_5 find v(y_aoi22) at=8925p
.meas tran v_maj_5 find v(y_maj) at=8925p
.meas tran v_inv_6 find v(y_inv) at=10425p
.meas tran v_nand2_6 find v(y_nand2) at=10425p
.meas tran v_nor2_6 find v(y_nor2) at=10425p
.meas tran v_aoi21_6 find v(y_aoi21) at=10425p
.meas tran v_oai21_6 find v(y_oai21) at=10425p
.meas tran v_aoi22_6 find v(y_aoi22) at=10425p
.meas tran v_maj_6 find v(y_maj) at=10425p
.meas tran v_inv_7 find v(y_inv) at=11925p
.meas tran v_nand2_7 find v(y_nand2) at=11925p
.meas tran v_nor2_7 find v(y_nor2) at=11925p
.meas tran v_aoi21_7 find v(y_aoi21) at=11925p
.meas tran v_oai21_7 find v(y_oai21) at=11925p
.meas tran v_aoi22_7 find v(y_aoi22) at=11925p
.meas tran v_maj_7 find v(y_maj) at=11925p
.meas tran v_inv_8 find v(y_inv) at=13425p
.meas tran v_nand2_8 find v(y_nand2) at=13425p
.meas tran v_nor2_8 find v(y_nor2) at=13425p
.meas tran v_aoi21_8 find v(y_aoi21) at=13425p
.meas tran v_oai21_8 find v(y_oai21) at=13425p
.meas tran v_aoi22_8 find v(y_aoi22) at=13425p
.meas tran v_maj_8 find v(y_maj) at=13425p
.meas tran v_inv_9 find v(y_inv) at=14925p
.meas tran v_nand2_9 find v(y_nand2) at=14925p
.meas tran v_nor2_9 find v(y_nor2) at=14925p
.meas tran v_aoi21_9 find v(y_aoi21) at=14925p
.meas tran v_oai21_9 find v(y_oai21) at=14925p
.meas tran v_aoi22_9 find v(y_aoi22) at=14925p
.meas tran v_maj_9 find v(y_maj) at=14925p
.meas tran v_inv_10 find v(y_inv) at=16425p
.meas tran v_nand2_10 find v(y_nand2) at=16425p
.meas tran v_nor2_10 find v(y_nor2) at=16425p
.meas tran v_aoi21_10 find v(y_aoi21) at=16425p
.meas tran v_oai21_10 find v(y_oai21) at=16425p
.meas tran v_aoi22_10 find v(y_aoi22) at=16425p
.meas tran v_maj_10 find v(y_maj) at=16425p
.meas tran v_inv_11 find v(y_inv) at=17925p
.meas tran v_nand2_11 find v(y_nand2) at=17925p
.meas tran v_nor2_11 find v(y_nor2) at=17925p
.meas tran v_aoi21_11 find v(y_aoi21) at=17925p
.meas tran v_oai21_11 find v(y_oai21) at=17925p
.meas tran v_aoi22_11 find v(y_aoi22) at=17925p
.meas tran v_maj_11 find v(y_maj) at=17925p
.meas tran v_inv_12 find v(y_inv) at=19425p
.meas tran v_nand2_12 find v(y_nand2) at=19425p
.meas tran v_nor2_12 find v(y_nor2) at=19425p
.meas tran v_aoi21_12 find v(y_aoi21) at=19425p
.meas tran v_oai21_12 find v(y_oai21) at=19425p
.meas tran v_aoi22_12 find v(y_aoi22) at=19425p
.meas tran v_maj_12 find v(y_maj) at=19425p
.meas tran v_inv_13 find v(y_inv) at=20925p
.meas tran v_nand2_13 find v(y_nand2) at=20925p
.meas tran v_nor2_13 find v(y_nor2) at=20925p
.meas tran v_aoi21_13 find v(y_aoi21) at=20925p
.meas tran v_oai21_13 find v(y_oai21) at=20925p
.meas tran v_aoi22_13 find v(y_aoi22) at=20925p
.meas tran v_maj_13 find v(y_maj) at=20925p
.meas tran v_inv_14 find v(y_inv) at=22425p
.meas tran v_nand2_14 find v(y_nand2) at=22425p
.meas tran v_nor2_14 find v(y_nor2) at=22425p
.meas tran v_aoi21_14 find v(y_aoi21) at=22425p
.meas tran v_oai21_14 find v(y_oai21) at=22425p
.meas tran v_aoi22_14 find v(y_aoi22) at=22425p
.meas tran v_maj_14 find v(y_maj) at=22425p
.meas tran v_inv_15 find v(y_inv) at=23925p
.meas tran v_nand2_15 find v(y_nand2) at=23925p
.meas tran v_nor2_15 find v(y_nor2) at=23925p
.meas tran v_aoi21_15 find v(y_aoi21) at=23925p
.meas tran v_oai21_15 find v(y_oai21) at=23925p
.meas tran v_aoi22_15 find v(y_aoi22) at=23925p
.meas tran v_maj_15 find v(y_maj) at=23925p
.end
