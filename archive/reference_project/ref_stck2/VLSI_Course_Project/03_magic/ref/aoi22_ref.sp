* reference for LVS: aoi22  from 02_spice/lib, flattened, real units
.subckt aoi22 a b c d y vdd gnd
MMP1 m a vdd vdd CMOSP w=1.8u l=0.18u
MMP2 m b vdd vdd CMOSP w=1.8u l=0.18u
MMP3 y c m vdd CMOSP w=1.8u l=0.18u
MMP4 y d m vdd CMOSP w=1.8u l=0.18u
MMN1 y b n1 gnd CMOSN w=0.9u l=0.18u
MMN2 n1 a gnd gnd CMOSN w=0.9u l=0.18u
MMN3 y d n2 gnd CMOSN w=0.9u l=0.18u
MMN4 n2 c gnd gnd CMOSN w=0.9u l=0.18u
.ends
