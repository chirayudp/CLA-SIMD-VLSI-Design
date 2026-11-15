* reference for LVS: inv {'wn': 5, 'wp': 10} from 02_spice/lib, flattened, real units
.subckt inv_5_10 a y vdd gnd
MMP y a vdd vdd CMOSP w=1.35u l=0.18u
MMN y a gnd gnd CMOSN w=0.45u l=0.18u
.ends
