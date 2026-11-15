* reference for LVS: inv {'wn': 10, 'wp': 20} from 02_spice/lib, flattened, real units
.subckt inv_10_20 a y vdd gnd
MMP y a vdd vdd CMOSP w=1.8u l=0.18u
MMN y a gnd gnd CMOSN w=0.9u l=0.18u
.ends
