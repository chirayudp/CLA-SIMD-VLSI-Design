* reference for LVS: tg {'wn': 10, 'wp': 20} from 02_spice/lib, flattened, real units
.subckt tg_10_20 a b cn cp vdd gnd
MMP a cp b vdd CMOSP w=1.8u l=0.18u
MMN a cn b gnd CMOSN w=0.9u l=0.18u
.ends
