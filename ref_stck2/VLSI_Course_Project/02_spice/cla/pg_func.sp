* pg_func.sp : P/G blocks pg (bits 1 to 3) and pg0 (bit 0). 9 vectors, one every 1500 ps. Written by run_cla.py.
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
.options interp
Vdd vdd 0 {SUPPLY}
Va a 0 PWL(0 0 1475p 0 1525p 1.8 4475p 1.8 4525p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 11975p 0 12025p 1.8)
Vb b 0 PWL(0 0 2975p 0 3025p 1.8 5975p 1.8 6025p 0 7475p 0 7525p 1.8 8975p 1.8 9025p 0 10475p 0 10525p 1.8 11975p 1.8 12025p 0)
Xpg a b gb tb p pb vdd pg
Xpg0 a b tb0 p0 pb0 vdd pg0
Xload0 gb ld0 vdd inv wn=10 wp=20
Xload1 tb ld1 vdd inv wn=10 wp=20
Xload2 p ld2 vdd inv wn=10 wp=20
Xload3 pb ld3 vdd inv wn=10 wp=20
Xload4 tb0 ld4 vdd inv wn=10 wp=20
Xload5 p0 ld5 vdd inv wn=10 wp=20
Xload6 pb0 ld6 vdd inv wn=10 wp=20
.tran 10p 13500p
.meas tran v_gb_0 find v(gb) at=1425p
.meas tran v_tb_0 find v(tb) at=1425p
.meas tran v_p_0 find v(p) at=1425p
.meas tran v_pb_0 find v(pb) at=1425p
.meas tran v_tb0_0 find v(tb0) at=1425p
.meas tran v_p0_0 find v(p0) at=1425p
.meas tran v_pb0_0 find v(pb0) at=1425p
.meas tran v_gb_1 find v(gb) at=2925p
.meas tran v_tb_1 find v(tb) at=2925p
.meas tran v_p_1 find v(p) at=2925p
.meas tran v_pb_1 find v(pb) at=2925p
.meas tran v_tb0_1 find v(tb0) at=2925p
.meas tran v_p0_1 find v(p0) at=2925p
.meas tran v_pb0_1 find v(pb0) at=2925p
.meas tran v_gb_2 find v(gb) at=4425p
.meas tran v_tb_2 find v(tb) at=4425p
.meas tran v_p_2 find v(p) at=4425p
.meas tran v_pb_2 find v(pb) at=4425p
.meas tran v_tb0_2 find v(tb0) at=4425p
.meas tran v_p0_2 find v(p0) at=4425p
.meas tran v_pb0_2 find v(pb0) at=4425p
.meas tran v_gb_3 find v(gb) at=5925p
.meas tran v_tb_3 find v(tb) at=5925p
.meas tran v_p_3 find v(p) at=5925p
.meas tran v_pb_3 find v(pb) at=5925p
.meas tran v_tb0_3 find v(tb0) at=5925p
.meas tran v_p0_3 find v(p0) at=5925p
.meas tran v_pb0_3 find v(pb0) at=5925p
.meas tran v_gb_4 find v(gb) at=7425p
.meas tran v_tb_4 find v(tb) at=7425p
.meas tran v_p_4 find v(p) at=7425p
.meas tran v_pb_4 find v(pb) at=7425p
.meas tran v_tb0_4 find v(tb0) at=7425p
.meas tran v_p0_4 find v(p0) at=7425p
.meas tran v_pb0_4 find v(pb0) at=7425p
.meas tran v_gb_5 find v(gb) at=8925p
.meas tran v_tb_5 find v(tb) at=8925p
.meas tran v_p_5 find v(p) at=8925p
.meas tran v_pb_5 find v(pb) at=8925p
.meas tran v_tb0_5 find v(tb0) at=8925p
.meas tran v_p0_5 find v(p0) at=8925p
.meas tran v_pb0_5 find v(pb0) at=8925p
.meas tran v_gb_6 find v(gb) at=10425p
.meas tran v_tb_6 find v(tb) at=10425p
.meas tran v_p_6 find v(p) at=10425p
.meas tran v_pb_6 find v(pb) at=10425p
.meas tran v_tb0_6 find v(tb0) at=10425p
.meas tran v_p0_6 find v(p0) at=10425p
.meas tran v_pb0_6 find v(pb0) at=10425p
.meas tran v_gb_7 find v(gb) at=11925p
.meas tran v_tb_7 find v(tb) at=11925p
.meas tran v_p_7 find v(p) at=11925p
.meas tran v_pb_7 find v(pb) at=11925p
.meas tran v_tb0_7 find v(tb0) at=11925p
.meas tran v_p0_7 find v(p0) at=11925p
.meas tran v_pb0_7 find v(pb0) at=11925p
.meas tran v_gb_8 find v(gb) at=13425p
.meas tran v_tb_8 find v(tb) at=13425p
.meas tran v_p_8 find v(p) at=13425p
.meas tran v_pb_8 find v(pb) at=13425p
.meas tran v_tb0_8 find v(tb0) at=13425p
.meas tran v_p0_8 find v(p0) at=13425p
.meas tran v_pb0_8 find v(pb0) at=13425p
.end
