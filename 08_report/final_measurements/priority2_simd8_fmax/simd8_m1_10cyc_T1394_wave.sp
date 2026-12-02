* simd8_m1_10cyc_T1394.sp : Part II simd8 (post), vector every 1394 ps, written by run_simd.py
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 04_postlayout/simd8_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 1.8 2369p 1.8 2419p 0 3763p 0 3813p 1.8 6551p 1.8 6601p 0 9339p 0 9389p 1.8 13521p 1.8 13571p 0 14915p 0 14965p 1.8)
Va1 a1 0 PWL(0 0 3763p 0 3813p 1.8 14915p 1.8 14965p 0)
Va2 a2 0 PWL(0 1.8 2369p 1.8 2419p 0 6551p 0 6601p 1.8 10733p 1.8 10783p 0 12127p 0 12177p 1.8)
Va3 a3 0 PWL(0 0 2369p 0 2419p 1.8 5157p 1.8 5207p 0 7945p 0 7995p 1.8 12127p 1.8 12177p 0 14915p 0 14965p 1.8)
Va4 a4 0 PWL(0 0 2369p 0 2419p 1.8 7945p 1.8 7995p 0 9339p 0 9389p 1.8 10733p 1.8 10783p 0 12127p 0 12177p 1.8)
Va5 a5 0 PWL(0 1.8 2369p 1.8 2419p 0 3763p 0 3813p 1.8 5157p 1.8 5207p 0 7945p 0 7995p 1.8 10733p 1.8 10783p 0)
Va6 a6 0 PWL(0 0 6551p 0 6601p 1.8 7945p 1.8 7995p 0 10733p 0 10783p 1.8 12127p 1.8 12177p 0 13521p 0 13571p 1.8 14915p 1.8 14965p 0)
Va7 a7 0 PWL(0 1.8 2369p 1.8 2419p 0 3763p 0 3813p 1.8 5157p 1.8 5207p 0 6551p 0 6601p 1.8 7945p 1.8 7995p 0 10733p 0 10783p 1.8 12127p 1.8 12177p 0 13521p 0 13571p 1.8)
Vb0 b0 0 PWL(0 1.8 5157p 1.8 5207p 0 6551p 0 6601p 1.8 9339p 1.8 9389p 0 10733p 0 10783p 1.8 12127p 1.8 12177p 0 13521p 0 13571p 1.8 14915p 1.8 14965p 0)
Vb1 b1 0 PWL(0 0 6551p 0 6601p 1.8 7945p 1.8 7995p 0 9339p 0 9389p 1.8 10733p 1.8 10783p 0)
Vb2 b2 0 PWL(0 1.8 6551p 1.8 6601p 0 12127p 0 12177p 1.8 13521p 1.8 13571p 0 14915p 0 14965p 1.8)
Vb3 b3 0 PWL(0 1.8 2369p 1.8 2419p 0 3763p 0 3813p 1.8 6551p 1.8 6601p 0 7945p 0 7995p 1.8 9339p 1.8 9389p 0 10733p 0 10783p 1.8 12127p 1.8 12177p 0 13521p 0 13571p 1.8)
Vb4 b4 0 PWL(0 0 3763p 0 3813p 1.8 5157p 1.8 5207p 0 7945p 0 7995p 1.8 12127p 1.8 12177p 0 14915p 0 14965p 1.8)
Vb5 b5 0 PWL(0 0 2369p 0 2419p 1.8 3763p 1.8 3813p 0 5157p 0 5207p 1.8 7945p 1.8 7995p 0 9339p 0 9389p 1.8 10733p 1.8 10783p 0)
Vb6 b6 0 PWL(0 1.8 2369p 1.8 2419p 0 7945p 0 7995p 1.8 10733p 1.8 10783p 0 12127p 0 12177p 1.8)
Vb7 b7 0 PWL(0 0 7945p 0 7995p 1.8 9339p 1.8 9389p 0)
Vcin cin 0 PWL(0 1.8 2369p 1.8 2419p 0 5157p 0 5207p 1.8 6551p 1.8 6601p 0 12127p 0 12177p 1.8 13521p 1.8 13571p 0)
Vmode mode 0 PWL(0 1.8)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd 0 simd8_pex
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
.tran 1p 16667p 0 2p
.meas tran v_s0_0 find v(s0) at=2324.3p
.meas tran v_s1_0 find v(s1) at=2324.3p
.meas tran v_s2_0 find v(s2) at=2324.3p
.meas tran v_s3_0 find v(s3) at=2324.3p
.meas tran v_s4_0 find v(s4) at=2324.3p
.meas tran v_s5_0 find v(s5) at=2324.3p
.meas tran v_s6_0 find v(s6) at=2324.3p
.meas tran v_s7_0 find v(s7) at=2324.3p
.meas tran v_c4_0 find v(c4) at=2324.3p
.meas tran v_c8_0 find v(c8) at=2324.3p
.meas tran v_s0_1 find v(s0) at=3718.3p
.meas tran v_s1_1 find v(s1) at=3718.3p
.meas tran v_s2_1 find v(s2) at=3718.3p
.meas tran v_s3_1 find v(s3) at=3718.3p
.meas tran v_s4_1 find v(s4) at=3718.3p
.meas tran v_s5_1 find v(s5) at=3718.3p
.meas tran v_s6_1 find v(s6) at=3718.3p
.meas tran v_s7_1 find v(s7) at=3718.3p
.meas tran v_c4_1 find v(c4) at=3718.3p
.meas tran v_c8_1 find v(c8) at=3718.3p
.meas tran tl_s0_1 when v(s0)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s1_1 when v(s1)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s2_1 when v(s2)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s3_1 when v(s3)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s4_1 when v(s4)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s5_1 when v(s5)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s6_1 when v(s6)=0.9 cross=last from=2394p to=3788p
.meas tran tl_s7_1 when v(s7)=0.9 cross=last from=2394p to=3788p
.meas tran tl_c4_1 when v(c4)=0.9 cross=last from=2394p to=3788p
.meas tran tl_c8_1 when v(c8)=0.9 cross=last from=2394p to=3788p
.meas tran v_s0_2 find v(s0) at=5112.3p
.meas tran v_s1_2 find v(s1) at=5112.3p
.meas tran v_s2_2 find v(s2) at=5112.3p
.meas tran v_s3_2 find v(s3) at=5112.3p
.meas tran v_s4_2 find v(s4) at=5112.3p
.meas tran v_s5_2 find v(s5) at=5112.3p
.meas tran v_s6_2 find v(s6) at=5112.3p
.meas tran v_s7_2 find v(s7) at=5112.3p
.meas tran v_c4_2 find v(c4) at=5112.3p
.meas tran v_c8_2 find v(c8) at=5112.3p
.meas tran tl_s0_2 when v(s0)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s1_2 when v(s1)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s2_2 when v(s2)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s3_2 when v(s3)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s4_2 when v(s4)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s5_2 when v(s5)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s6_2 when v(s6)=0.9 cross=last from=3788p to=5182p
.meas tran tl_s7_2 when v(s7)=0.9 cross=last from=3788p to=5182p
.meas tran tl_c4_2 when v(c4)=0.9 cross=last from=3788p to=5182p
.meas tran tl_c8_2 when v(c8)=0.9 cross=last from=3788p to=5182p
.meas tran v_s0_3 find v(s0) at=6506.3p
.meas tran v_s1_3 find v(s1) at=6506.3p
.meas tran v_s2_3 find v(s2) at=6506.3p
.meas tran v_s3_3 find v(s3) at=6506.3p
.meas tran v_s4_3 find v(s4) at=6506.3p
.meas tran v_s5_3 find v(s5) at=6506.3p
.meas tran v_s6_3 find v(s6) at=6506.3p
.meas tran v_s7_3 find v(s7) at=6506.3p
.meas tran v_c4_3 find v(c4) at=6506.3p
.meas tran v_c8_3 find v(c8) at=6506.3p
.meas tran tl_s0_3 when v(s0)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s1_3 when v(s1)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s2_3 when v(s2)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s3_3 when v(s3)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s4_3 when v(s4)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s5_3 when v(s5)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s6_3 when v(s6)=0.9 cross=last from=5182p to=6576p
.meas tran tl_s7_3 when v(s7)=0.9 cross=last from=5182p to=6576p
.meas tran tl_c4_3 when v(c4)=0.9 cross=last from=5182p to=6576p
.meas tran tl_c8_3 when v(c8)=0.9 cross=last from=5182p to=6576p
.meas tran v_s0_4 find v(s0) at=7900.3p
.meas tran v_s1_4 find v(s1) at=7900.3p
.meas tran v_s2_4 find v(s2) at=7900.3p
.meas tran v_s3_4 find v(s3) at=7900.3p
.meas tran v_s4_4 find v(s4) at=7900.3p
.meas tran v_s5_4 find v(s5) at=7900.3p
.meas tran v_s6_4 find v(s6) at=7900.3p
.meas tran v_s7_4 find v(s7) at=7900.3p
.meas tran v_c4_4 find v(c4) at=7900.3p
.meas tran v_c8_4 find v(c8) at=7900.3p
.meas tran tl_s0_4 when v(s0)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s1_4 when v(s1)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s2_4 when v(s2)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s3_4 when v(s3)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s4_4 when v(s4)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s5_4 when v(s5)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s6_4 when v(s6)=0.9 cross=last from=6576p to=7970p
.meas tran tl_s7_4 when v(s7)=0.9 cross=last from=6576p to=7970p
.meas tran tl_c4_4 when v(c4)=0.9 cross=last from=6576p to=7970p
.meas tran tl_c8_4 when v(c8)=0.9 cross=last from=6576p to=7970p
.meas tran v_s0_5 find v(s0) at=9294.3p
.meas tran v_s1_5 find v(s1) at=9294.3p
.meas tran v_s2_5 find v(s2) at=9294.3p
.meas tran v_s3_5 find v(s3) at=9294.3p
.meas tran v_s4_5 find v(s4) at=9294.3p
.meas tran v_s5_5 find v(s5) at=9294.3p
.meas tran v_s6_5 find v(s6) at=9294.3p
.meas tran v_s7_5 find v(s7) at=9294.3p
.meas tran v_c4_5 find v(c4) at=9294.3p
.meas tran v_c8_5 find v(c8) at=9294.3p
.meas tran tl_s0_5 when v(s0)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s1_5 when v(s1)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s2_5 when v(s2)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s3_5 when v(s3)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s4_5 when v(s4)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s5_5 when v(s5)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s6_5 when v(s6)=0.9 cross=last from=7970p to=9364p
.meas tran tl_s7_5 when v(s7)=0.9 cross=last from=7970p to=9364p
.meas tran tl_c4_5 when v(c4)=0.9 cross=last from=7970p to=9364p
.meas tran tl_c8_5 when v(c8)=0.9 cross=last from=7970p to=9364p
.meas tran v_s0_6 find v(s0) at=10688.3p
.meas tran v_s1_6 find v(s1) at=10688.3p
.meas tran v_s2_6 find v(s2) at=10688.3p
.meas tran v_s3_6 find v(s3) at=10688.3p
.meas tran v_s4_6 find v(s4) at=10688.3p
.meas tran v_s5_6 find v(s5) at=10688.3p
.meas tran v_s6_6 find v(s6) at=10688.3p
.meas tran v_s7_6 find v(s7) at=10688.3p
.meas tran v_c4_6 find v(c4) at=10688.3p
.meas tran v_c8_6 find v(c8) at=10688.3p
.meas tran tl_s0_6 when v(s0)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s1_6 when v(s1)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s2_6 when v(s2)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s3_6 when v(s3)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s4_6 when v(s4)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s5_6 when v(s5)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s6_6 when v(s6)=0.9 cross=last from=9364p to=10758p
.meas tran tl_s7_6 when v(s7)=0.9 cross=last from=9364p to=10758p
.meas tran tl_c4_6 when v(c4)=0.9 cross=last from=9364p to=10758p
.meas tran tl_c8_6 when v(c8)=0.9 cross=last from=9364p to=10758p
.meas tran v_s0_7 find v(s0) at=12082.3p
.meas tran v_s1_7 find v(s1) at=12082.3p
.meas tran v_s2_7 find v(s2) at=12082.3p
.meas tran v_s3_7 find v(s3) at=12082.3p
.meas tran v_s4_7 find v(s4) at=12082.3p
.meas tran v_s5_7 find v(s5) at=12082.3p
.meas tran v_s6_7 find v(s6) at=12082.3p
.meas tran v_s7_7 find v(s7) at=12082.3p
.meas tran v_c4_7 find v(c4) at=12082.3p
.meas tran v_c8_7 find v(c8) at=12082.3p
.meas tran tl_s0_7 when v(s0)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s1_7 when v(s1)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s2_7 when v(s2)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s3_7 when v(s3)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s4_7 when v(s4)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s5_7 when v(s5)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s6_7 when v(s6)=0.9 cross=last from=10758p to=12152p
.meas tran tl_s7_7 when v(s7)=0.9 cross=last from=10758p to=12152p
.meas tran tl_c4_7 when v(c4)=0.9 cross=last from=10758p to=12152p
.meas tran tl_c8_7 when v(c8)=0.9 cross=last from=10758p to=12152p
.meas tran v_s0_8 find v(s0) at=13476.3p
.meas tran v_s1_8 find v(s1) at=13476.3p
.meas tran v_s2_8 find v(s2) at=13476.3p
.meas tran v_s3_8 find v(s3) at=13476.3p
.meas tran v_s4_8 find v(s4) at=13476.3p
.meas tran v_s5_8 find v(s5) at=13476.3p
.meas tran v_s6_8 find v(s6) at=13476.3p
.meas tran v_s7_8 find v(s7) at=13476.3p
.meas tran v_c4_8 find v(c4) at=13476.3p
.meas tran v_c8_8 find v(c8) at=13476.3p
.meas tran tl_s0_8 when v(s0)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s1_8 when v(s1)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s2_8 when v(s2)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s3_8 when v(s3)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s4_8 when v(s4)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s5_8 when v(s5)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s6_8 when v(s6)=0.9 cross=last from=12152p to=13546p
.meas tran tl_s7_8 when v(s7)=0.9 cross=last from=12152p to=13546p
.meas tran tl_c4_8 when v(c4)=0.9 cross=last from=12152p to=13546p
.meas tran tl_c8_8 when v(c8)=0.9 cross=last from=12152p to=13546p
.meas tran v_s0_9 find v(s0) at=14870.3p
.meas tran v_s1_9 find v(s1) at=14870.3p
.meas tran v_s2_9 find v(s2) at=14870.3p
.meas tran v_s3_9 find v(s3) at=14870.3p
.meas tran v_s4_9 find v(s4) at=14870.3p
.meas tran v_s5_9 find v(s5) at=14870.3p
.meas tran v_s6_9 find v(s6) at=14870.3p
.meas tran v_s7_9 find v(s7) at=14870.3p
.meas tran v_c4_9 find v(c4) at=14870.3p
.meas tran v_c8_9 find v(c8) at=14870.3p
.meas tran tl_s0_9 when v(s0)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s1_9 when v(s1)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s2_9 when v(s2)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s3_9 when v(s3)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s4_9 when v(s4)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s5_9 when v(s5)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s6_9 when v(s6)=0.9 cross=last from=13546p to=14940p
.meas tran tl_s7_9 when v(s7)=0.9 cross=last from=13546p to=14940p
.meas tran tl_c4_9 when v(c4)=0.9 cross=last from=13546p to=14940p
.meas tran tl_c8_9 when v(c8)=0.9 cross=last from=13546p to=14940p
.meas tran v_s0_10 find v(s0) at=16264.3p
.meas tran v_s1_10 find v(s1) at=16264.3p
.meas tran v_s2_10 find v(s2) at=16264.3p
.meas tran v_s3_10 find v(s3) at=16264.3p
.meas tran v_s4_10 find v(s4) at=16264.3p
.meas tran v_s5_10 find v(s5) at=16264.3p
.meas tran v_s6_10 find v(s6) at=16264.3p
.meas tran v_s7_10 find v(s7) at=16264.3p
.meas tran v_c4_10 find v(c4) at=16264.3p
.meas tran v_c8_10 find v(c8) at=16264.3p
.meas tran tl_s0_10 when v(s0)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s1_10 when v(s1)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s2_10 when v(s2)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s3_10 when v(s3)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s4_10 when v(s4)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s5_10 when v(s5)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s6_10 when v(s6)=0.9 cross=last from=14940p to=16334p
.meas tran tl_s7_10 when v(s7)=0.9 cross=last from=14940p to=16334p
.meas tran tl_c4_10 when v(c4)=0.9 cross=last from=14940p to=16334p
.meas tran tl_c8_10 when v(c8)=0.9 cross=last from=14940p to=16334p
.meas tran ivdd avg i(Vdd) from=2394p to=16334p

.control
set wr_vecnames
set wr_singlescale
run
wrdata /home/chirayudp/designs/cla_simd_project/08_report/final_measurements/priority2_simd8_fmax/simd8_m1_10cyc_T1394.dat i(Vdd) v(cin) v(s3) v(c4) v(s7) v(c8)
.endc
.end

