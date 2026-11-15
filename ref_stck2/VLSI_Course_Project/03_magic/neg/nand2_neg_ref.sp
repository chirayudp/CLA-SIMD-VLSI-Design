* reference for LVS: nand2  from 02_spice/lib, flattened, real units
.subckt nand2 a b y vdd gnd
MMP1 y a vdd vdd CMOSP w=1.35u l=0.18u
MMP2 y b vdd vdd CMOSP w=0.9u l=0.18u
MMN1 y b n1 gnd CMOSN w=0.9u l=0.18u
MMN2 n1 a gnd gnd CMOSN w=0.9u l=0.18u
.ends
