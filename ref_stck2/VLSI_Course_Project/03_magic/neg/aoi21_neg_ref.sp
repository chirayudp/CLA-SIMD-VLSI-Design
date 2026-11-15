* reference for LVS: aoi21  from 02_spice/lib, flattened, real units
.subckt aoi21 a b c y vdd gnd
MMP1 m c vdd vdd CMOSP w=2.7u l=0.18u
MMP2 y a m vdd CMOSP w=1.8u l=0.18u
MMP3 y b m vdd CMOSP w=1.8u l=0.18u
MMN1 y b n1 gnd CMOSN w=0.9u l=0.18u
MMN2 n1 a gnd gnd CMOSN w=0.9u l=0.18u
MMN3 y c gnd gnd CMOSN w=0.45u l=0.18u
.ends
