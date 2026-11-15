* reference for LVS: oai21  from 02_spice/lib, flattened, real units
.subckt oai21 a b c y vdd gnd
MMP1 m a vdd vdd CMOSP w=2.7u l=0.18u
MMP2 y b m vdd CMOSP w=1.8u l=0.18u
MMP3 y c vdd vdd CMOSP w=0.9u l=0.18u
MMN1 y a n1 gnd CMOSN w=0.9u l=0.18u
MMN2 y b n1 gnd CMOSN w=0.9u l=0.18u
MMN3 n1 c gnd gnd CMOSN w=0.9u l=0.18u
.ends
