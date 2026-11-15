* reference for LVS: nor2  from 02_spice/lib, flattened, real units
.subckt nor2 a b y vdd gnd
MMP1 m a vdd vdd CMOSP w=1.8u l=0.18u
MMP2 y b m vdd CMOSP w=1.8u l=0.18u
MMN1 y a gnd gnd CMOSN w=0.45u l=0.18u
MMN2 y b gnd gnd CMOSN w=0.45u l=0.18u
.ends
