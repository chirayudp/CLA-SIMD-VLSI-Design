* reference for LVS: pg0  from 02_spice/lib, flattened, real units
.subckt pg0 a b tb p pb vdd gnd
Mxt_MP1 xt/m a vdd vdd CMOSP w=2.7u l=0.18u
Mxt_MP2 tb b xt/m vdd CMOSP w=1.8u l=0.18u
Mxt_MN1 tb a gnd gnd CMOSN w=0.45u l=0.18u
Mxt_MN2 tb b gnd gnd CMOSN w=0.45u l=0.18u
Mxp_MP1 xp/m tb vdd vdd CMOSP w=1.8u l=0.18u
Mxp_MP2 p a xp/m vdd CMOSP w=1.8u l=0.18u
Mxp_MP3 p b xp/m vdd CMOSP w=1.8u l=0.18u
Mxp_MN1 p b xp/n1 gnd CMOSN w=0.9u l=0.18u
Mxp_MN2 xp/n1 a gnd gnd CMOSN w=0.9u l=0.18u
Mxp_MN3 p tb gnd gnd CMOSN w=0.45u l=0.18u
Mxi_MP pb p vdd vdd CMOSP w=0.9u l=0.18u
Mxi_MN pb p gnd gnd CMOSN w=0.45u l=0.18u
.ends
