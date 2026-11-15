* sum_func.sp : sum block, s = p xor c (pb and cb from inverters). 9 vectors, one every 1500 ps. Written by run_cla.py.
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Vp p 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 11975p 0 12025p 1.8)
Vc c 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Xip p pb vdd inv wn=5 wp=10
Xic c cb vdd inv wn=5 wp=10
Xs pb cb p c s vdd sum
Xload0 s ld0 vdd inv wn=10 wp=20
.tran 10p 13500p
.meas tran v_s_0 find v(s) at=1425p
.meas tran v_s_1 find v(s) at=2925p
.meas tran v_s_2 find v(s) at=4425p
.meas tran v_s_3 find v(s) at=5925p
.meas tran v_s_4 find v(s) at=7425p
.meas tran v_s_5 find v(s) at=8925p
.meas tran v_s_6 find v(s) at=10425p
.meas tran v_s_7 find v(s) at=11925p
.meas tran v_s_8 find v(s) at=13425p
.end
