* reference for LVS: cgate  from 02_spice/lib, flattened, real units
.subckt cgate c4 mode cin1 vdd gnd
Mxim_MP mb mode vdd vdd CMOSP w=1.35u l=0.18u
Mxim_MN mb mode gnd gnd CMOSN w=0.45u l=0.18u
Mxn_MP1 nb c4 vdd vdd CMOSP w=0.9u l=0.18u
Mxn_MP2 nb mb vdd vdd CMOSP w=0.9u l=0.18u
Mxn_MN1 nb mb xn/n1 gnd CMOSN w=0.9u l=0.18u
Mxn_MN2 xn/n1 c4 gnd gnd CMOSN w=0.9u l=0.18u
Mxio_MP cin1 nb vdd vdd CMOSP w=1.8u l=0.18u
Mxio_MN cin1 nb gnd gnd CMOSN w=0.9u l=0.18u
.ends
