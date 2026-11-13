# To-Do List

## 🔴 Immediate (Mid-eval: 14–16 Nov 2026)

- [ ] Vivado Tcl synthesis script for cla4_top and simd8_top
- [ ] SPICE: INV gate sizing and functional simulation
- [ ] SPICE: NAND2, NOR2, AOI21, OAI21, AOI22, MAJ gate simulations
- [ ] SPICE: CLA4 full functional simulation + tpd measurement
- [ ] MAGIC: INV cell (DRC=0, extraction, LVS match)
- [ ] MAGIC: NAND2 cell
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
- [x] Verilog: gates.v, pg.v, carry4.v, sum.v, cla4.v, simd8.v
- [x] Verilog: dff.v, cla4_top.v, simd8_top.v
- [x] tb_cla4: 512/512 PASS
- [x] tb_simd8: 262144/262144 PASS (mode 0 + mode 1)
- [x] tb_cla4_top, tb_simd8_top: all PASS
