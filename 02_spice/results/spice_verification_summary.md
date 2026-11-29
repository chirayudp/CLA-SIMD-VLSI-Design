# SPICE/NGSPICE Independent Verification Summary

**Course:** EC2.201 VLSI Design — IIIT Hyderabad, Monsoon 2026  
**Project:** Reconfigurable 8-Bit SIMD CLA Adder in 180nm CMOS (VDD = 1.8 V)  
**Student:** Chirayu D P (2025102013)  

---

## 1. Technology Parameters Verified (`01_tech/TSMC_180nm.txt`)

- **Model:** BSIM3v3.2 (`LEVEL = 8`, `VERSION = 3.2`, `TNOM = 27°C`, `TOX = 4.1 nm`)
- **NMOS (`CMOSN`):** `VTH0 = 0.3823463 V`, `U0 = 280.633249 cm²/(V·s)`, `LINT = 15.71 nm`, `WINT = 0.79 nm`
- **PMOS (`CMOSP`):** `VTH0 = -0.3938813 V`, `U0 = 115.6852975 cm²/(V·s)`, `LINT = 30.29 nm`, `WINT = 0 nm`
- **Design Grid (`02_spice/lib/common.sp`):** `LAMBDA = 0.09 um`, `L = 2*LAMBDA = 0.18 um`, `SUPPLY = 1.8 V`, `temp = 27`, `scale = 1`
- **Diffusion Parasitics Convention:** `AS = AD = 5 * W * LAMBDA`, `PS = PD = 10 * LAMBDA + 2 * W`

---

## 2. Subcircuit Topology, Sizing, Stack-of-2 & Transistor Count Verification

| Subcircuit | File(s) | Logic Function | Max Series Stack | Base (v1) Count | Final (D-17) Count | Sizing / Notes | Status |
|---|---|---|---|---:|---:|---|---|
| `inv` | `gates/inv.sp`, `lib/dff.sp` | `y = ~a` | 1 | 2T | 2T | Default `Wn=10L, Wp=20L`; `5/10` inside gates/CLA and `10/20` for loads/DFF | Verified |
| `tg` | `flipflop/tg.sp`, `lib/dff.sp` | Pass gate (`cn=1, cp=0`) | 1 | 2T | 2T | Default `Wn=10L, Wp=20L` (`5/10` in feedback) | Verified |
| `nand2` | `gates/nand2.sp`, `lib/cla.sp` | `y = ~(a & b)` | 2 (NMOS) | 4T | 4T | `Wp=10L` (parallel), `Wn=10L` (series, `b` at output) | Verified |
| `nor2` | `gates/nor2.sp`, `lib/cla.sp` | `y = ~(a \| b)` | 2 (PMOS) | 4T | 4T | `Wp=20L` (series, `b` at output), `Wn=5L` (parallel) | Verified |
| `aoi21` | `gates/aoi21.sp`, `lib/cla.sp` | `y = ~(a*b + c)` | 2 (P & N) | 6T | 6T | PMOS `20L`; NMOS `10L` (series `a,b`), `5L` (`c`) | Verified |
| `oai21` | `gates/oai21.sp`, `lib/cla.sp` | `y = ~((a + b)*c)` | 2 (P & N) | 6T | 6T | PMOS `20L` (series `a,b`), `10L` (`c`); NMOS `10L` | Verified |
| `aoi22` | `gates/aoi22.sp`, `lib/cla.sp` | `y = ~(a*b + c*d)` | 2 (P & N) | 8T | 8T | PMOS `20L`; NMOS `10L` (`b,d` at output) | Verified |
| `maj` | `gates/maj.sp`, `lib/cla.sp` | `y = ~(a*b + c*(a+b))` | 2 (P & N) | 10T | 10T | Self-dual mirror carry; PMOS `20L`, NMOS `10L` | Verified |
| `cgate` | `gates/cgate.sp`, `lib/simd.sp` | `cin1 = c4 & ~mode` | 2 | 8T | 8T | `inv(5/10)` + `nand2` + `inv(10/20)` | Verified |
| `xor2` | `gates/xor2.sp` | `p = a ^ b` | 2 | 10T | 10T | `nor2` (4T) + `aoi21` (6T) | Verified |
| `xor2_tg` | `alternatives/xor2_tg.sp` | `p = a ^ b` | 1 | 8T | 8T | 2 `inv(5/10)` + 2 `tg(10/20)` | Verified |
| `dff` | `flipflop/dff.sp`, `lib/dff.sp` | Positive-edge MS TG DFF | 1 | 20T | 30T | D-17 parallel copies: `Xck1`×3, `Xi1`×2, `Xt3`×2, `Xi3`×2 | Verified |
| `pg` | `cla/pg.sp`, `lib/cla.sp` | `gb, tb, p, pb` (bits 1..3) | 2 | 16T | 24T | D-17: `Xg`×2, `Xt`×2, `Xp`, `Xi` | Verified |
| `pg0` | `cla/pg0.sp`, `lib/cla.sp` | `tb, p, pb` (bit 0) | 2 | 12T | 12T | `nor2` + `aoi21` + `inv(5/10)` | Verified |
| `carry4` | `cla/carry4.sp`, `lib/cla.sp` | 2-level 4-bit lookahead | 2 | 58T | 96T | D-17: `Xm`×3, `Xi1`×2, `Xo2`×2, `Xa3`×2, `Xi3`×3 | Verified |
| `sum` | `cla/sum.sp`, `lib/cla.sp` | `s = p ^ c` | 2 | 8T | 8T | Single `aoi22(pb, cb, p, c)` | Verified |
| `cla4` | `cla/cla4.sp`, `lib/cla.sp` | 4-bit CLA core | 2 | 150T | 212T | `pg0` (12T) + 3×`pg` (72T) + `carry4` (96T) + 4×`sum` (32T) | Verified |
| `cla4_reg` | `integration/cla4_reg.sp`, `lib/cla.sp` | Fig. 1(i) Registered CLA4 | 2 | 430T | 632T | 9 input DFFs + `cla4` + 5 output DFFs (14×30T + 212T) | Verified |
| `cla8` | `integration/cla8.sp`, `lib/simd.sp` | Baseline direct 8-bit CLA | 2 | 300T | 424T | 2×`cla4` with `c4` wired directly to high half `c0` | Verified |
| `simd8` | `integration/simd8.sp`, `lib/simd.sp` | Reconfigurable 8-bit SIMD | 2 | 308T | 432T | 2×`cla4` + `cgate` (`cin1 = c4 & ~mode`) | Verified |

---

## 3. Bugs Found & Fixed

1. **`02_spice/flipflop/run_dff.py`:** Fixed `D = "02_spice/dff"` -> `"02_spice/flipflop"` and added `tcq`, `setup`, `hold` CLI subcommands.
2. **`04_postlayout/run_dff_post.py`:** Fixed `02_spice/dff` -> `02_spice/flipflop`.
3. **`02_spice/testbenches/tb_xor_comp.sp`:** Fixed `.meas` `trig` windows (`td=5.8n` for `tplh`, `td=8.8n` for `tphl`) and directed `hardcopy` output to `logs/spice/` instead of `07_figures/`.
4. **`02_spice/testbenches/tb_complex_gates.sp`:** Directed `hardcopy` output to `logs/spice/`.

---

## 4. Verified NGSPICE Simulation Results (Executed Locally on `ngspice-42`)

### A. Standalone Gate Characterization (Schematic)

| Testbench | Log File | Observed Measurements |
|---|---|---|
| `tb_inv.sp` | `logs/spice/tb_inv.log` | `tphl = 33.08 ps`, `tplh = 37.01 ps`, `tpd = 35.04 ps`, `tr = 59.07 ps`, `tf = 41.01 ps`, `Pavg = 15.32 uW` |
| `tb_nand2.sp` | `logs/spice/tb_nand2.log` | `tphl = 43.39 ps`, `tplh = 61.43 ps`, `tpd = 52.41 ps`, `tr = 104.92 ps`, `tf = 74.94 ps`, `Pavg = 15.59 uW` |
| `tb_nor2.sp` | `logs/spice/tb_nor2.log` | Pin B faster than Pin A (`tpd_avg = 64.46 ps`, `Pavg = 17.26 uW`) |
| `tb_complex_gates.sp` | `logs/spice/tb_complex_gates.log` | `tpd_aoi21 = 83.74 ps`, `tpd_oai21 = 88.58 ps`, `tpd_aoi22 = 108.35 ps`, `tpd_maj = 96.77 ps`, `Pavg_total = 64.59 uW` |
| `tb_xor_comp.sp` | `logs/spice/tb_xor_comp.log` | Static 10T: `tplh=173.46 ps, tphl=192.99 ps, tpd=183.23 ps, Pavg=43.64 uW`; TG 8T: `tplh=119.22 ps, tphl=89.69 ps, tpd=104.45 ps, Pavg=29.17 uW` |

### B. D Flip-Flop Characterization (Schematic vs Post-Layout)

| Metric | Schematic (`logs/m1/run_dff_*.log`) | Post-Layout (`logs/m4/run_dff_post.log`) |
|---|---|---|
| Functional + Glitch Check | `0/16` errors, `16/16` neg-test errors, `glitch_free=True` (**PASS**) | Verified inside `cla4_reg_pex` |
| `tcq` (Q rising / Q falling) | `144.69 ps` / `124.66 ps` | `191.4 ps` / `158.0 ps` |
| `tsetup` (D rising / D falling) | `14.88 ps` / `58.29 ps` | `22.49 ps` / `79.14 ps` |
| `thold` (1 captured / 0 captured) | `-7.03 ps` / `24.46 ps` | `-8.64 ps` / `32.30 ps` |

### C. Part I: Registered 4-Bit CLA (`cla4_reg`, 632T, Driving 20λ/10λ Loads)

| Metric | Schematic (`logs/m2/`) | Post-Layout Fresh PEX (`logs/m4/`) |
|---|---|---|
| Functional Check (`T=1000 ps`) | `0/100` errors, neg-test `100/100` (**PASS**) | `0/100` errors, neg-test `100/100` (**PASS**) |
| Smallest Passing Period (`Tmin`) | `751 ps` (`fmax,sim = 1331.6 MHz`, `0/100` & `0/390` errors) | `983 ps` (`fmax,sim = 1017.3 MHz`; `982 ps` fails `1/390`) |
| Worst-Case `tpd,max` (`7,A,0 -> B,3,1`, `s3`) | `555.2 ps` (`clk-to-out = 696.4 ps`, `tcq = 141.2 ps`) | `734.3 ps` (`clk-to-out = 921.4 ps`, `tcq = 187.1 ps`) |
| Handout Vector (`F,0,0 -> F,0,1`, `c4`) | `366.5 ps` (`clk-to-out = 533.9 ps`) | `483.6 ps` (`clk-to-out = 709.5 ps`) |
| Handout Formula `1/(tpd,max + tsu + th)` | `1567.5 MHz` (`638.0 ps`) | `1182.4 MHz` (`845.7 ps`) |
| Average Dynamic Power @ `Tmin` | `5.802 mW` (`T=751 ps`, `100/100` pass) | `6.130 mW` (`T=983 ps`, `100/100` pass) |
| PDP = `Pavg × tpd,max` @ `Tmin` | `3221.0 fJ` (`3.221 pJ`) | `4501.6 fJ` (`4.502 pJ`) |
| Average Power @ `T=1000 ps` (`1 GHz`) | `4.341 mW` (`PDP = 2410.3 fJ`) | `6.024 mW` (`PDP = 4423.6 fJ`) |

### D. Part II: 8-Bit SIMD Adder vs Baseline CLA8 (Schematic vs Post-Layout)

| Metric | Schematic (`logs/m4/run_simd_*_sch.log`) | Post-Layout Fresh PEX (`logs/m4/run_simd_*_post*.log`) |
|---|---|---|
| Functional Check (890 vecs × 10 pins) | `890/890` vectors pass in `cla8`, `simd8 m0`, `simd8 m1` | `890/890` vectors pass in `cla8`, `simd8 m0`, `simd8 m1` |
| `A=FF, B=00, Cin0 0->1` (`Cin0 -> S7`) | `cla8`: `786.4 ps` vs `simd8 m0`: `808.7 ps` (**+22.3 ps / +2.8%**) | `cla8`: `1002.6 ps` vs `simd8 m0`: `1029.0 ps` (**+26.3 ps / +2.6%**) |
| Worst-Case `tpd` (all vectors) | `cla8`: `866.0 ps`, `simd8 m0`: `935.0 ps`, `simd8 m1`: `486.5 ps` | `cla8`: `1116.2 ps`, `simd8 m0`: `1198.5 ps`, `simd8 m1`: `602.5 ps` |
| `Pavg` @ `T=2000 ps` (`500 MHz`, 10 cyc) | `cla8`: `0.756 mW`, `simd8 m0`: `0.766 mW` (`+1.3%`), `m1`: `0.667 mW` (`-11.8%`) | `cla8`: `0.948 mW`, `simd8 m0`: `0.960 mW` (`+1.3%`), `m1`: `0.831 mW` (`-12.3%`) |
| `Pavg` @ `T=1400 ps` (`714 MHz`, `110/110` pass) | — | `cla8`: `1.352 mW`, `simd8 m0`: `1.369 mW` (`+1.3%`), `m1`: `1.186 mW` (`-12.3%`) |
| `EDP = Pavg × tpd^2` (`Cin0->S7` @ `T=1400 ps` post) | — | `cla8`: `1.359×10^-21 J·s`, `simd8 m0`: `1.450×10^-21 J·s` (`+6.66%`) |
| `EDP = Pavg × tpd^2` (`worst tpd` @ `T=1400 ps` post) | — | `cla8`: `1.685×10^-21 J·s`, `simd8 m0`: `1.966×10^-21 J·s` (`+16.7%`), `m1`: `0.431×10^-21 J·s` (`-74.4%`) |
