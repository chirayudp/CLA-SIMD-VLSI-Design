* Verified: Independently verified — functional testbench for positive-edge DFF (8 clock edges + glitches).
* dff_func.sp : functional test of the D flip-flop. Rising clock edges at 1, 3, ..., 15 ns.
* D changes while clk is high, while clk is low, and has one glitch in each clock phase.
* Expected Q after the edges: 0 1 0 0 1 1 0 1
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 0 1.5n 0 1.55n 1.8 4.5n 1.8 4.55n 0 5.3n 0 5.35n 1.8 5.7n 1.8 5.75n 0
+ 7.5n 0 7.55n 1.8 8.3n 1.8 8.35n 0 8.7n 0 8.75n 1.8 12.5n 1.8 12.55n 0 13.2n 0 13.25n 1.8)
Xdut d clk q vdd dff
Xload q ql vdd inv wn=10 wp=20
.tran 2p 17n 0 4p
.meas tran qa1 find v(q) at=1.5n
.meas tran qb1 find v(q) at=2.9n
.meas tran qa2 find v(q) at=3.5n
.meas tran qb2 find v(q) at=4.9n
.meas tran qa3 find v(q) at=5.5n
.meas tran qb3 find v(q) at=6.9n
.meas tran qa4 find v(q) at=7.5n
.meas tran qb4 find v(q) at=8.9n
.meas tran qa5 find v(q) at=9.5n
.meas tran qb5 find v(q) at=10.9n
.meas tran qa6 find v(q) at=11.5n
.meas tran qb6 find v(q) at=12.9n
.meas tran qa7 find v(q) at=13.5n
.meas tran qb7 find v(q) at=14.9n
.meas tran qa8 find v(q) at=15.5n
.meas tran qb8 find v(q) at=16.9n
.meas tran qglitch_max max v(q) from=5.5n to=6.9n
.meas tran qglitch_min min v(q) from=9.5n to=12.9n
.end
