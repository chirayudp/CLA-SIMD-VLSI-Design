#!/usr/bin/env python3
"""Part II simulations (II.3, II.4), schematic and post-layout, STATE.md D-M4-9.

    python3 04_postlayout/run_simd.py func  <sch|post>               functional check, both modes + baseline
    python3 04_postlayout/run_simd.py tpd   <sch|post>               II.3 worst tpd per mode, II.4a A=FF B=00 Cin0 0->1 to S7
    python3 04_postlayout/run_simd.py power <sch|post> <T_ps>        II.4b Pavg over 10 cycles, same vectors, II.4c EDP

DUTs: simd8 (CLA0 + gating cell + CLA1) and the baseline cla8 (Cout0 wired to Cin1), 02_spice/lib/simd.sp (sch) or the
extracted layouts 04_postlayout/{simd8,cla8}_pex.sp (post). Combinational: inputs from ideal sources with 50 ps edges,
every output (s0..s7, c4, c8) drives one 20/10 lambda inverter (handout). A vector is applied every TV ps; the delay of a
transition is from the 50 % point of the input change to the LAST 50 % crossing of the slowest output (D-12 style).
"""
import os, random, re, subprocess, sys

LOG = "logs/m4"; D = "04_postlayout"; os.makedirs(LOG, exist_ok=True)
ENV = dict(os.environ, OMP_NUM_THREADS="1")
A = [f"a{i}" for i in range(8)]; B = [f"b{i}" for i in range(8)]; S = [f"s{i}" for i in range(8)]; OUT = S + ["c4", "c8"]


def expect(a, b, cin, mode):
    if mode == 1:                                    # two independent 4-bit adds, carry into the upper half forced to 0
        lo = (a & 15) + (b & 15) + cin; hi = (a >> 4) + (b >> 4)
        s = (lo & 15) | ((hi & 15) << 4); return [(s >> i) & 1 for i in range(8)] + [lo >> 4, hi >> 4]
    t = a + b + cin; lo = (a & 15) + (b & 15) + cin
    return [(t >> i) & 1 for i in range(8)] + [lo >> 4, t >> 8]


def deck(dut, kind, vecs, TV, path, extra=""):
    """vecs: list of (a, b, cin, mode); kind sch|post"""
    t = lambda n: 1000.0 + n * TV
    s = f"* {os.path.basename(path)} : Part II {dut} ({kind}), vector every {TV:g} ps, written by run_simd.py\n"
    s += ".include 02_spice/lib/common.sp\n.include 02_spice/lib/dff.sp\n"
    s += ".include 02_spice/lib/cla.sp\n.include 02_spice/lib/simd.sp\n" if kind == "sch" else f".include {D}/{dut}_pex.sp\n"
    s += "Vdd vdd 0 {SUPPLY}\n"
    bits = []
    for a, b, c, m in vecs:
        bits.append({**{f"a{i}": (a >> i) & 1 for i in range(8)}, **{f"b{i}": (b >> i) & 1 for i in range(8)}, "cin": c, "mode": m})
    ins = A + B + ["cin"] + (["mode"] if dut == "simd8" else [])
    for name in ins:
        pts = [f"0 {1.8*bits[0][name]:g}"]
        for n in range(1, len(vecs)):
            if bits[n][name] != bits[n-1][name]:
                pts.append(f"{t(n)-25:g}p {1.8*bits[n-1][name]:g} {t(n)+25:g}p {1.8*bits[n][name]:g}")
        s += f"V{name} {name} 0 PWL({' '.join(pts)})\n"
    pins = " ".join(ins + OUT)
    s += f"Xdut {pins} vdd {dut}\n" if kind == "sch" else f"Xdut {pins} vdd 0 {dut}_pex\n"
    s += "".join(f"Xl{o} {o} l{o} vdd inv wn=10 wp=20\n" for o in OUT)
    s += f".tran 1p {t(len(vecs)) + 333:g}p 0 2p\n"     # end 333 ps after the last vector (a round end time aborted ngspice once)
    for n in range(len(vecs)):
        for o in OUT:
            s += f".meas tran v_{o}_{n} find v({o}) at={t(n+1)-0.05*TV:g}p\n"
        if n:
            for o in OUT:
                s += f".meas tran tl_{o}_{n} when v({o})=0.9 cross=last from={t(n):g}p to={t(n+1):g}p\n"
    s += extra + ".end\n"
    open(path, "w").write(s)
    return t


def run(path, tag):
    out = subprocess.run(["ngspice", "-b", path], capture_output=True, text=True, env=ENV).stdout
    open(f"{LOG}/{tag}.log", "w").write("\n".join(l for l in out.splitlines() if l.strip() and "Reference value" not in l) + "\n")
    m = {}
    for line in out.splitlines():
        g = re.match(r"^(\w+)\s*=\s*([-+0-9.eE]+)", line)
        if g: m[g.group(1).lower()] = float(g.group(2))
    return m


def check(m, vecs, neg=False):
    e = 0
    for n, (a, b, c, mo) in enumerate(vecs):
        for o, bit in zip(OUT, expect(a, b, c, mo)):
            v = m.get(f"v_{o}_{n}"); want = (1 - bit) if neg else bit
            e += 0 if (v is not None and (v > 1.62 if want else v < 0.18)) else 1
    return e


def delays(m, vecs, TV, t):
    rows = []
    for n in range(1, len(vecs)):
        tl = {o: m[f"tl_{o}_{n}"] * 1e12 - t(n) for o in OUT if f"tl_{o}_{n}" in m}
        if tl:
            o = max(tl, key=tl.get); rows.append((tl[o], o, vecs[n-1], vecs[n]))
    return rows


f = lambda v: f"{v[0]:02X},{v[1]:02X},{v[2]},m{v[3]}"
random.seed(2025102013)
RND = [(random.randrange(256), random.randrange(256), random.randrange(2)) for _ in range(60)]
random.seed(7); RND += [(random.randrange(256), random.randrange(256), random.randrange(2)) for _ in range(11)]   # + the II.4b power vectors
# hand-picked long-carry transitions: full ripple through both halves, the Part I worst (7,A,0 -> B,3,1) in each half
HARD = [((0xFF, 0x00, 0), (0xFF, 0x00, 1)), ((0xFF, 0x00, 1), (0xFF, 0x00, 0)), ((0x7F, 0x80, 0), (0xFF, 0x01, 0)),
        ((0x07, 0x0A, 0), (0xFB, 0x03, 1)), ((0x70, 0xA0, 0), (0xB0, 0x30, 0)), ((0xF7, 0x0A, 0), (0xFB, 0x03, 1)),
        ((0x77, 0xAA, 0), (0xBB, 0x33, 1)), ((0x00, 0x00, 0), (0xFF, 0x00, 1)), ((0x0F, 0xF0, 0), (0x0F, 0xF0, 1))]


def seq(mode):
    v = []
    for p, q in HARD: v += [p + (mode,), q + (mode,)]
    return v + [r + (mode,) for r in RND]


if __name__ == "__main__":
    what, kind = sys.argv[1], sys.argv[2]
    if what in ("func", "tpd"):
        TV = 1500.0; res = {}
        for dut, mode in (("cla8", 0), ("simd8", 0), ("simd8", 1)):
            vecs = seq(mode); p = f"{D}/simd_{what}_{kind}_{dut}_m{mode}.sp"; t = deck(dut, kind, vecs, TV, p)
            m = run(p, f"simd_{kind}_{dut}_m{mode}"); e = check(m, vecs); neg = check(m, vecs, neg=True)
            rows = sorted(delays(m, vecs, TV, t), reverse=True)
            ff = [r for r in rows if r[2][:3] == (0xFF, 0, 0) and r[3][:3] == (0xFF, 0, 1)][0]
            k7 = f"tl_s7_{vecs.index((0xFF, 0, 1, mode), 1)}"
            s7 = m[k7] * 1e12 - t(vecs.index((0xFF, 0, 1, mode), 1)) if k7 in m else None    # mode 1: S7 does not change
            res[(dut, mode)] = (rows[0], s7)
            line = (f"PARTII {kind} {dut} mode {mode}: outputs {10*len(vecs)-e}/{10*len(vecs)} correct (negative test {neg}/{10*len(vecs)}); "
                    f"worst tpd {rows[0][0]:.1f} ps ({rows[0][1]}, {f(rows[0][2])} -> {f(rows[0][3])}); "
                    f"A=FF B=00 Cin0 0->1: Cin0 to S7 " + (f"{s7:.1f} ps" if s7 else "- (S7 stays, halves independent)") + f" (slowest output {ff[1]} {ff[0]:.1f} ps); next slowest: "
                    + "; ".join(f"{r[0]:.1f} ({r[1]}, {f(r[2])}->{f(r[3])})" for r in rows[1:4]))
            print(line); open(f"{LOG}/simd_{kind}_tpd.log", "a").write(line + "\n")
        b, s0 = res[("cla8", 0)][1], res[("simd8", 0)][1]
        line = f"II.4a {kind}: Cin0 to S7, A=FF B=00 Cin0 0->1: baseline cla8 {b:.1f} ps, SIMD mode 0 {s0:.1f} ps, penalty {s0-b:.1f} ps = {100*(s0-b)/b:.1f} %"
        print(line); open(f"{LOG}/simd_{kind}_tpd.log", "a").write(line + "\n")
    elif what == "power":
        T = float(sys.argv[3]); random.seed(7); base = [(random.randrange(256), random.randrange(256), random.randrange(2)) for _ in range(11)]
        out = {}
        for dut, mode in (("cla8", 0), ("simd8", 0), ("simd8", 1)):
            vecs = [v + (mode,) for v in base]; p = f"{D}/simd_power_{kind}_{dut}_m{mode}.sp"
            t1, t2 = 1000.0 + T, 1000.0 + 11 * T
            t = deck(dut, kind, vecs, T, p, extra=f".meas tran ivdd avg i(Vdd) from={t1:g}p to={t2:g}p\n")
            m = run(p, f"simd_power_{kind}_{dut}_m{mode}_T{T:g}"); e = check(m, vecs); P = -m["ivdd"] * 1.8
            out[(dut, mode)] = P
            line = (f"II.4b {kind} {dut} mode {mode}: T={T:g} ps, 10 cycles ({t1:g}..{t2:g} ps), same 11 vectors (seed 7), "
                    f"outputs correct {10*len(vecs)-e}/{10*len(vecs)}, Pavg = {P*1e3:.3f} mW")
            print(line); open(f"{LOG}/simd_{kind}_power.log", "a").write(line + "\n")
        b = out[("cla8", 0)]
        for k in (("simd8", 0), ("simd8", 1)):
            line = f"II.4b {kind} penalty {k[0]} mode {k[1]} vs baseline: {(out[k]-b)*1e3:+.3f} mW = {100*(out[k]-b)/b:+.1f} %"
            print(line); open(f"{LOG}/simd_{kind}_power.log", "a").write(line + "\n")
