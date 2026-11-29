* simd_power_sch_simd8_m1.sp : Part II simd8 (sch), vector every 2000 ps, written by run_simd.py
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.include 02_spice/lib/simd.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8 8975p 1.8 9025p 0 12975p 0 13025p 1.8 18975p 1.8 19025p 0 20975p 0 21025p 1.8)
Va1 a1 0 PWL(0 0 4975p 0 5025p 1.8 20975p 1.8 21025p 0)
Va2 a2 0 PWL(0 1.8 2975p 1.8 3025p 0 8975p 0 9025p 1.8 14975p 1.8 15025p 0 16975p 0 17025p 1.8)
Va3 a3 0 PWL(0 0 2975p 0 3025p 1.8 6975p 1.8 7025p 0 10975p 0 11025p 1.8 16975p 1.8 17025p 0 20975p 0 21025p 1.8)
Va4 a4 0 PWL(0 0 2975p 0 3025p 1.8 10975p 1.8 11025p 0 12975p 0 13025p 1.8 14975p 1.8 15025p 0 16975p 0 17025p 1.8)
Va5 a5 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8 6975p 1.8 7025p 0 10975p 0 11025p 1.8 14975p 1.8 15025p 0)
Va6 a6 0 PWL(0 0 8975p 0 9025p 1.8 10975p 1.8 11025p 0 14975p 0 15025p 1.8 16975p 1.8 17025p 0 18975p 0 19025p 1.8 20975p 1.8 21025p 0)
Va7 a7 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8 6975p 1.8 7025p 0 8975p 0 9025p 1.8 10975p 1.8 11025p 0 14975p 0 15025p 1.8 16975p 1.8 17025p 0 18975p 0 19025p 1.8)
Vb0 b0 0 PWL(0 1.8 6975p 1.8 7025p 0 8975p 0 9025p 1.8 12975p 1.8 13025p 0 14975p 0 15025p 1.8 16975p 1.8 17025p 0 18975p 0 19025p 1.8 20975p 1.8 21025p 0)
Vb1 b1 0 PWL(0 0 8975p 0 9025p 1.8 10975p 1.8 11025p 0 12975p 0 13025p 1.8 14975p 1.8 15025p 0)
Vb2 b2 0 PWL(0 1.8 8975p 1.8 9025p 0 16975p 0 17025p 1.8 18975p 1.8 19025p 0 20975p 0 21025p 1.8)
Vb3 b3 0 PWL(0 1.8 2975p 1.8 3025p 0 4975p 0 5025p 1.8 8975p 1.8 9025p 0 10975p 0 11025p 1.8 12975p 1.8 13025p 0 14975p 0 15025p 1.8 16975p 1.8 17025p 0 18975p 0 19025p 1.8)
Vb4 b4 0 PWL(0 0 4975p 0 5025p 1.8 6975p 1.8 7025p 0 10975p 0 11025p 1.8 16975p 1.8 17025p 0 20975p 0 21025p 1.8)
Vb5 b5 0 PWL(0 0 2975p 0 3025p 1.8 4975p 1.8 5025p 0 6975p 0 7025p 1.8 10975p 1.8 11025p 0 12975p 0 13025p 1.8 14975p 1.8 15025p 0)
Vb6 b6 0 PWL(0 1.8 2975p 1.8 3025p 0 10975p 0 11025p 1.8 14975p 1.8 15025p 0 16975p 0 17025p 1.8)
Vb7 b7 0 PWL(0 0 10975p 0 11025p 1.8 12975p 1.8 13025p 0)
Vcin cin 0 PWL(0 1.8 2975p 1.8 3025p 0 6975p 0 7025p 1.8 8975p 1.8 9025p 0 16975p 0 17025p 1.8 18975p 1.8 19025p 0)
Vmode mode 0 PWL(0 1.8)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd simd8
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xls4 s4 ls4 vdd inv wn=10 wp=20
Xls5 s5 ls5 vdd inv wn=10 wp=20
Xls6 s6 ls6 vdd inv wn=10 wp=20
Xls7 s7 ls7 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
Xlc8 c8 lc8 vdd inv wn=10 wp=20
.tran 1p 23333p 0 2p
.meas tran v_s0_0 find v(s0) at=2900p
.meas tran v_s1_0 find v(s1) at=2900p
.meas tran v_s2_0 find v(s2) at=2900p
.meas tran v_s3_0 find v(s3) at=2900p
.meas tran v_s4_0 find v(s4) at=2900p
.meas tran v_s5_0 find v(s5) at=2900p
.meas tran v_s6_0 find v(s6) at=2900p
.meas tran v_s7_0 find v(s7) at=2900p
.meas tran v_c4_0 find v(c4) at=2900p
.meas tran v_c8_0 find v(c8) at=2900p
.meas tran v_s0_1 find v(s0) at=4900p
.meas tran v_s1_1 find v(s1) at=4900p
.meas tran v_s2_1 find v(s2) at=4900p
.meas tran v_s3_1 find v(s3) at=4900p
.meas tran v_s4_1 find v(s4) at=4900p
.meas tran v_s5_1 find v(s5) at=4900p
.meas tran v_s6_1 find v(s6) at=4900p
.meas tran v_s7_1 find v(s7) at=4900p
.meas tran v_c4_1 find v(c4) at=4900p
.meas tran v_c8_1 find v(c8) at=4900p
.meas tran tl_s0_1 when v(s0)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s1_1 when v(s1)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s2_1 when v(s2)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s3_1 when v(s3)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s4_1 when v(s4)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s5_1 when v(s5)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s6_1 when v(s6)=0.9 cross=last from=3000p to=5000p
.meas tran tl_s7_1 when v(s7)=0.9 cross=last from=3000p to=5000p
.meas tran tl_c4_1 when v(c4)=0.9 cross=last from=3000p to=5000p
.meas tran tl_c8_1 when v(c8)=0.9 cross=last from=3000p to=5000p
.meas tran v_s0_2 find v(s0) at=6900p
.meas tran v_s1_2 find v(s1) at=6900p
.meas tran v_s2_2 find v(s2) at=6900p
.meas tran v_s3_2 find v(s3) at=6900p
.meas tran v_s4_2 find v(s4) at=6900p
.meas tran v_s5_2 find v(s5) at=6900p
.meas tran v_s6_2 find v(s6) at=6900p
.meas tran v_s7_2 find v(s7) at=6900p
.meas tran v_c4_2 find v(c4) at=6900p
.meas tran v_c8_2 find v(c8) at=6900p
.meas tran tl_s0_2 when v(s0)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s1_2 when v(s1)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s2_2 when v(s2)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s3_2 when v(s3)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s4_2 when v(s4)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s5_2 when v(s5)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s6_2 when v(s6)=0.9 cross=last from=5000p to=7000p
.meas tran tl_s7_2 when v(s7)=0.9 cross=last from=5000p to=7000p
.meas tran tl_c4_2 when v(c4)=0.9 cross=last from=5000p to=7000p
.meas tran tl_c8_2 when v(c8)=0.9 cross=last from=5000p to=7000p
.meas tran v_s0_3 find v(s0) at=8900p
.meas tran v_s1_3 find v(s1) at=8900p
.meas tran v_s2_3 find v(s2) at=8900p
.meas tran v_s3_3 find v(s3) at=8900p
.meas tran v_s4_3 find v(s4) at=8900p
.meas tran v_s5_3 find v(s5) at=8900p
.meas tran v_s6_3 find v(s6) at=8900p
.meas tran v_s7_3 find v(s7) at=8900p
.meas tran v_c4_3 find v(c4) at=8900p
.meas tran v_c8_3 find v(c8) at=8900p
.meas tran tl_s0_3 when v(s0)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s1_3 when v(s1)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s2_3 when v(s2)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s3_3 when v(s3)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s4_3 when v(s4)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s5_3 when v(s5)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s6_3 when v(s6)=0.9 cross=last from=7000p to=9000p
.meas tran tl_s7_3 when v(s7)=0.9 cross=last from=7000p to=9000p
.meas tran tl_c4_3 when v(c4)=0.9 cross=last from=7000p to=9000p
.meas tran tl_c8_3 when v(c8)=0.9 cross=last from=7000p to=9000p
.meas tran v_s0_4 find v(s0) at=10900p
.meas tran v_s1_4 find v(s1) at=10900p
.meas tran v_s2_4 find v(s2) at=10900p
.meas tran v_s3_4 find v(s3) at=10900p
.meas tran v_s4_4 find v(s4) at=10900p
.meas tran v_s5_4 find v(s5) at=10900p
.meas tran v_s6_4 find v(s6) at=10900p
.meas tran v_s7_4 find v(s7) at=10900p
.meas tran v_c4_4 find v(c4) at=10900p
.meas tran v_c8_4 find v(c8) at=10900p
.meas tran tl_s0_4 when v(s0)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s1_4 when v(s1)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s2_4 when v(s2)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s3_4 when v(s3)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s4_4 when v(s4)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s5_4 when v(s5)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s6_4 when v(s6)=0.9 cross=last from=9000p to=11000p
.meas tran tl_s7_4 when v(s7)=0.9 cross=last from=9000p to=11000p
.meas tran tl_c4_4 when v(c4)=0.9 cross=last from=9000p to=11000p
.meas tran tl_c8_4 when v(c8)=0.9 cross=last from=9000p to=11000p
.meas tran v_s0_5 find v(s0) at=12900p
.meas tran v_s1_5 find v(s1) at=12900p
.meas tran v_s2_5 find v(s2) at=12900p
.meas tran v_s3_5 find v(s3) at=12900p
.meas tran v_s4_5 find v(s4) at=12900p
.meas tran v_s5_5 find v(s5) at=12900p
.meas tran v_s6_5 find v(s6) at=12900p
.meas tran v_s7_5 find v(s7) at=12900p
.meas tran v_c4_5 find v(c4) at=12900p
.meas tran v_c8_5 find v(c8) at=12900p
.meas tran tl_s0_5 when v(s0)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s1_5 when v(s1)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s2_5 when v(s2)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s3_5 when v(s3)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s4_5 when v(s4)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s5_5 when v(s5)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s6_5 when v(s6)=0.9 cross=last from=11000p to=13000p
.meas tran tl_s7_5 when v(s7)=0.9 cross=last from=11000p to=13000p
.meas tran tl_c4_5 when v(c4)=0.9 cross=last from=11000p to=13000p
.meas tran tl_c8_5 when v(c8)=0.9 cross=last from=11000p to=13000p
.meas tran v_s0_6 find v(s0) at=14900p
.meas tran v_s1_6 find v(s1) at=14900p
.meas tran v_s2_6 find v(s2) at=14900p
.meas tran v_s3_6 find v(s3) at=14900p
.meas tran v_s4_6 find v(s4) at=14900p
.meas tran v_s5_6 find v(s5) at=14900p
.meas tran v_s6_6 find v(s6) at=14900p
.meas tran v_s7_6 find v(s7) at=14900p
.meas tran v_c4_6 find v(c4) at=14900p
.meas tran v_c8_6 find v(c8) at=14900p
.meas tran tl_s0_6 when v(s0)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s1_6 when v(s1)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s2_6 when v(s2)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s3_6 when v(s3)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s4_6 when v(s4)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s5_6 when v(s5)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s6_6 when v(s6)=0.9 cross=last from=13000p to=15000p
.meas tran tl_s7_6 when v(s7)=0.9 cross=last from=13000p to=15000p
.meas tran tl_c4_6 when v(c4)=0.9 cross=last from=13000p to=15000p
.meas tran tl_c8_6 when v(c8)=0.9 cross=last from=13000p to=15000p
.meas tran v_s0_7 find v(s0) at=16900p
.meas tran v_s1_7 find v(s1) at=16900p
.meas tran v_s2_7 find v(s2) at=16900p
.meas tran v_s3_7 find v(s3) at=16900p
.meas tran v_s4_7 find v(s4) at=16900p
.meas tran v_s5_7 find v(s5) at=16900p
.meas tran v_s6_7 find v(s6) at=16900p
.meas tran v_s7_7 find v(s7) at=16900p
.meas tran v_c4_7 find v(c4) at=16900p
.meas tran v_c8_7 find v(c8) at=16900p
.meas tran tl_s0_7 when v(s0)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s1_7 when v(s1)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s2_7 when v(s2)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s3_7 when v(s3)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s4_7 when v(s4)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s5_7 when v(s5)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s6_7 when v(s6)=0.9 cross=last from=15000p to=17000p
.meas tran tl_s7_7 when v(s7)=0.9 cross=last from=15000p to=17000p
.meas tran tl_c4_7 when v(c4)=0.9 cross=last from=15000p to=17000p
.meas tran tl_c8_7 when v(c8)=0.9 cross=last from=15000p to=17000p
.meas tran v_s0_8 find v(s0) at=18900p
.meas tran v_s1_8 find v(s1) at=18900p
.meas tran v_s2_8 find v(s2) at=18900p
.meas tran v_s3_8 find v(s3) at=18900p
.meas tran v_s4_8 find v(s4) at=18900p
.meas tran v_s5_8 find v(s5) at=18900p
.meas tran v_s6_8 find v(s6) at=18900p
.meas tran v_s7_8 find v(s7) at=18900p
.meas tran v_c4_8 find v(c4) at=18900p
.meas tran v_c8_8 find v(c8) at=18900p
.meas tran tl_s0_8 when v(s0)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s1_8 when v(s1)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s2_8 when v(s2)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s3_8 when v(s3)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s4_8 when v(s4)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s5_8 when v(s5)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s6_8 when v(s6)=0.9 cross=last from=17000p to=19000p
.meas tran tl_s7_8 when v(s7)=0.9 cross=last from=17000p to=19000p
.meas tran tl_c4_8 when v(c4)=0.9 cross=last from=17000p to=19000p
.meas tran tl_c8_8 when v(c8)=0.9 cross=last from=17000p to=19000p
.meas tran v_s0_9 find v(s0) at=20900p
.meas tran v_s1_9 find v(s1) at=20900p
.meas tran v_s2_9 find v(s2) at=20900p
.meas tran v_s3_9 find v(s3) at=20900p
.meas tran v_s4_9 find v(s4) at=20900p
.meas tran v_s5_9 find v(s5) at=20900p
.meas tran v_s6_9 find v(s6) at=20900p
.meas tran v_s7_9 find v(s7) at=20900p
.meas tran v_c4_9 find v(c4) at=20900p
.meas tran v_c8_9 find v(c8) at=20900p
.meas tran tl_s0_9 when v(s0)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s1_9 when v(s1)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s2_9 when v(s2)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s3_9 when v(s3)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s4_9 when v(s4)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s5_9 when v(s5)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s6_9 when v(s6)=0.9 cross=last from=19000p to=21000p
.meas tran tl_s7_9 when v(s7)=0.9 cross=last from=19000p to=21000p
.meas tran tl_c4_9 when v(c4)=0.9 cross=last from=19000p to=21000p
.meas tran tl_c8_9 when v(c8)=0.9 cross=last from=19000p to=21000p
.meas tran v_s0_10 find v(s0) at=22900p
.meas tran v_s1_10 find v(s1) at=22900p
.meas tran v_s2_10 find v(s2) at=22900p
.meas tran v_s3_10 find v(s3) at=22900p
.meas tran v_s4_10 find v(s4) at=22900p
.meas tran v_s5_10 find v(s5) at=22900p
.meas tran v_s6_10 find v(s6) at=22900p
.meas tran v_s7_10 find v(s7) at=22900p
.meas tran v_c4_10 find v(c4) at=22900p
.meas tran v_c8_10 find v(c8) at=22900p
.meas tran tl_s0_10 when v(s0)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s1_10 when v(s1)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s2_10 when v(s2)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s3_10 when v(s3)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s4_10 when v(s4)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s5_10 when v(s5)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s6_10 when v(s6)=0.9 cross=last from=21000p to=23000p
.meas tran tl_s7_10 when v(s7)=0.9 cross=last from=21000p to=23000p
.meas tran tl_c4_10 when v(c4)=0.9 cross=last from=21000p to=23000p
.meas tran tl_c8_10 when v(c8)=0.9 cross=last from=21000p to=23000p
.meas tran ivdd avg i(Vdd) from=3000p to=23000p
.end
