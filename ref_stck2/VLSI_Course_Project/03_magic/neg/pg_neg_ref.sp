* reference for LVS: pg  from 02_spice/lib, flattened, real units
.subckt pg a b gb tb p pb vdd gnd
Mxg_MP1 gb a vdd vdd CMOSP w=1.35u l=0.18u
Mxg_MP2 gb b vdd vdd CMOSP w=0.9u l=0.18u
Mxg_MN1 gb b xg/n1 gnd CMOSN w=0.9u l=0.18u
Mxg_MN2 xg/n1 a gnd gnd CMOSN w=0.9u l=0.18u
Mxg_2_MP1 gb a vdd vdd CMOSP w=0.9u l=0.18u
Mxg_2_MP2 gb b vdd vdd CMOSP w=0.9u l=0.18u
Mxg_2_MN1 gb b xg_2/n1 gnd CMOSN w=0.9u l=0.18u
Mxg_2_MN2 xg_2/n1 a gnd gnd CMOSN w=0.9u l=0.18u
Mxt_MP1 xt/m a vdd vdd CMOSP w=1.8u l=0.18u
Mxt_MP2 tb b xt/m vdd CMOSP w=1.8u l=0.18u
Mxt_MN1 tb a gnd gnd CMOSN w=0.45u l=0.18u
Mxt_MN2 tb b gnd gnd CMOSN w=0.45u l=0.18u
Mxt_2_MP1 xt_2/m a vdd vdd CMOSP w=1.8u l=0.18u
Mxt_2_MP2 tb b xt_2/m vdd CMOSP w=1.8u l=0.18u
Mxt_2_MN1 tb a gnd gnd CMOSN w=0.45u l=0.18u
Mxt_2_MN2 tb b gnd gnd CMOSN w=0.45u l=0.18u
Mxp_MP1 xp/m tb vdd vdd CMOSP w=1.8u l=0.18u
Mxp_MP2 p a xp/m vdd CMOSP w=1.8u l=0.18u
Mxp_MP3 p b xp/m vdd CMOSP w=1.8u l=0.18u
Mxp_MN1 p b xp/n1 gnd CMOSN w=0.9u l=0.18u
Mxp_MN2 xp/n1 a gnd gnd CMOSN w=0.9u l=0.18u
Mxp_MN3 p tb gnd gnd CMOSN w=0.45u l=0.18u
Mxi_MP pb p vdd vdd CMOSP w=0.9u l=0.18u
Mxi_MN pb p gnd gnd CMOSN w=0.45u l=0.18u
.ends
