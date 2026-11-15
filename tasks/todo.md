# To-Do List

## 🔴 Immediate (Mid-eval: 14–16 Nov 2026)

- [ ] Vivado Tcl synthesis script for cla4_top and simd8_top
- [x] SPICE: INV gate sizing and functional simulation (tpd = 35.04 ps, Pavg = 15.32 uW)
- [x] SPICE & MAGIC: NAND2 cell (DRC=0, extraction, LVS match, tpd=52.41ps sch / 58.41ps pex)
- [x] SPICE & MAGIC: NOR2 cell (DRC=0, extraction, LVS match, tpd=64.46ps sch / 71.58ps pex)
- [ ] SPICE: AOI21, OAI21, AOI22, MAJ gate simulations
- [ ] SPICE: CLA4 full functional simulation + tpd measurement
- [x] MAGIC: INV cell (DRC=0, extraction, LVS match)
- [x] MAGIC & SPICE: NAND2 cell (DRC=0, extraction, LVS match, tpd=52.41ps sch / 58.41ps pex)
- [ ] Architecture doc (docs/architecture.md)
- [ ] Literature review (6–10 papers)

## 🟡 After Mid-eval

- [ ] SPICE: DFF setup/hold/tcq measurements
- [ ] SPICE: Critical path simulation (worst-case tpd)
- [ ] SPICE: fmax calculation
- [ ] MAGIC: Remaining gates (NOR2, AOI21, OAI21, AOI22, MAJ)
- [ ] MAGIC: P/G block, carry4 block, sum block
- [ ] MAGIC: Full CLA4 assembly
- [ ] Post-layout extraction and simulation
- [ ] FPGA lab (oscilloscope waveforms)
- [ ] Final report

## ✅ Done

- [x] Workspace setup (tech files copied, md5 verified)
- [x] Verilog: cla_4bit.v, carry_gate.v, simd_adder_8bit.v
- [x] tb_cla: 512/512 PASS
- [x] tb_simd: 131,072 Mode 0 + 262,144 Mode 1 checks (393,216 total checks, 0 errors)
- [x] tb_cla4_top, tb_simd8_top: all PASS
