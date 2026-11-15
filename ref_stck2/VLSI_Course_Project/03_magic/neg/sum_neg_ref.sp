* reference for LVS: sum  from 02_spice/lib, flattened, real units
.subckt sum pb cb p c s vdd gnd
Mxx_MP1 xx/m pb vdd vdd CMOSP w=2.7u l=0.18u
Mxx_MP2 xx/m cb vdd vdd CMOSP w=1.8u l=0.18u
Mxx_MP3 s p xx/m vdd CMOSP w=1.8u l=0.18u
Mxx_MP4 s c xx/m vdd CMOSP w=1.8u l=0.18u
Mxx_MN1 s cb xx/n1 gnd CMOSN w=0.9u l=0.18u
Mxx_MN2 xx/n1 pb gnd gnd CMOSN w=0.9u l=0.18u
Mxx_MN3 s c xx/n2 gnd CMOSN w=0.9u l=0.18u
Mxx_MN4 xx/n2 p gnd gnd CMOSN w=0.9u l=0.18u
.ends
