* reference for LVS: maj  from 02_spice/lib, flattened, real units
.subckt maj a b c y vdd gnd
MMP1 m1 a vdd vdd CMOSP w=2.7u l=0.18u
MMP2 m1 b vdd vdd CMOSP w=1.8u l=0.18u
MMP3 y c m1 vdd CMOSP w=1.8u l=0.18u
MMP4 m2 b vdd vdd CMOSP w=1.8u l=0.18u
MMP5 y a m2 vdd CMOSP w=1.8u l=0.18u
MMN1 n1 a gnd gnd CMOSN w=0.9u l=0.18u
MMN2 n1 b gnd gnd CMOSN w=0.9u l=0.18u
MMN3 y c n1 gnd CMOSN w=0.9u l=0.18u
MMN4 n2 b gnd gnd CMOSN w=0.9u l=0.18u
MMN5 y a n2 gnd CMOSN w=0.9u l=0.18u
.ends
