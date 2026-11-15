#!/usr/bin/env python3
"""Helper (not a figure tool): writes and runs the decks of the 4-bit CLA of STATE.md D-13/D-14, parses the
.meas lines and checks them against Boolean equations. Run from the project root:
    python3 02_spice/cla/run_cla.py gates | pg | sum | carry | cla4 | cand | func [T_ps] | crit <T_ps> | fmax | confirm <T_ps>
Every number printed comes from .meas lines in logs/m2/.
Combinational decks: one input vector every TV ps (50 ps edges), outputs sampled at 0.95 TV after the change,
pass = within 0.18 V of the expected rail. Each checker is also run with inverted expected values (negative test).
Registered decks (Fig. 1(i)): rising clock edges (50 %) at t_n = 1 ns + n*T. Vector n is put on the D pins T/2
before edge n (vector 0 from t = 0), launched by edge n, its sum is captured by edge n+1 and read on the output
flip-flops at t_(n+1) + 0.9 T. Clock and data sources have 50 ps edges."""
import os, random, re, subprocess, sys
D = "02_spice/cla"; LOG = "logs/m2"; os.makedirs(LOG, exist_ok=True)
ENV = dict(os.environ, OMP_NUM_THREADS="1")
LIB = "02_spice/lib/cla.sp"
INC = lambda lib=LIB: f".include 02_spice/lib/common.sp\n.include 02_spice/lib/dff.sp\n.include {lib}\n"
INS = [f"a{i}" for i in range(4)] + [f"b{i}" for i in range(4)] + ["c0"]
REG = [f"ar{i}" for i in range(4)] + [f"br{i}" for i in range(4)] + ["cr"]
OUT = ["s0", "s1", "s2", "s3", "c4"]; QO = ["qs0", "qs1", "qs2", "qs3", "qc4"]

def write(path, s):
    open(path + ".tmp", "w").write(s); os.replace(path + ".tmp", path)

def run(path, tag=None):
    out = subprocess.run(["ngspice", "-b", path], capture_output=True, text=True, env=ENV).stdout
    if tag:
        keep = [l for l in out.splitlines() if l.strip() and not l.startswith(("Reference value", "Warning: v(", "Note: Starting dynamic", " Reference value"))]
        write(f"{LOG}/{tag}.log", "\n".join(keep) + "\n")
    m = {}
    for line in out.splitlines():
        g = re.match(r"^(\w+)\s*=\s*([-+0-9.eE]+)", line)
        if g: m[g.group(1)] = float(g.group(2))
    return m

def ok(x, b):
    return x is not None and (x > 1.62 if b else x < 0.18)

# ------------------------------------------------------------------ combinational block tests
def comb(name, title, ins, body, vecs, probes, model, TV=1500, loads=()):
    """ins: source names; vecs: list of bit tuples; probes: {label: node}; model(bits dict) -> {label: 0/1}"""
    N = len(vecs)
    s = f"* {name}.sp : {title}. {N} vectors, one every {TV} ps. Written by run_cla.py.\n" + INC()
    s += ".options interp\nVdd vdd 0 {SUPPLY}\n"
    for j, nm in enumerate(ins):
        pts = [f"0 {1.8*vecs[0][j]:g}"]
        for n in range(1, N):
            if vecs[n][j] != vecs[n-1][j]:
                pts.append(f"{n*TV-25}p {1.8*vecs[n-1][j]:g} {n*TV+25}p {1.8*vecs[n][j]:g}")
        s += f"V{nm} {nm} 0 PWL({' '.join(pts)})\n"
    s += body
    s += "".join(f"Xload{i} {o} ld{i} vdd inv wn=10 wp=20\n" for i, o in enumerate(loads))
    s += f".tran 10p {N*TV}p\n"
    for n in range(N):
        for lab, node in probes.items():
            s += f".meas tran v_{lab}_{n} find v({node}) at={n*TV+0.95*TV:g}p\n"
    s += ".end\n"
    path = f"{D}/{name}.sp"; write(path, s)
    m = run(path, name)
    res = []
    for neg in (0, 1):
        e = 0
        for n, v in enumerate(vecs):
            exp = model(dict(zip(ins, v)))
            for lab in probes:
                e += 0 if ok(m.get(f"v_{lab}_{n}"), exp[lab] ^ neg) else 1
        res.append(e)
    tot = N * len(probes)
    verdict = "PASS" if res[0] == 0 and res[1] == tot else "FAIL"
    line = f"{name.upper()} samples={tot} errors={res[0]} (must be 0) negative_test_errors={res[1]} (must be {tot}) {verdict}"
    print(line); open(f"{LOG}/{name}.log", "a").write(line + "\n")

def allbits(n): return [tuple((i >> j) & 1 for j in range(n)) for i in range(2 ** n)]

def t_gates():
    body = ("Xinv a y_inv vdd inv wn=5 wp=10\nXnand a b y_nand2 vdd nand2\nXnor a b y_nor2 vdd nor2\nXaoi21 a b c y_aoi21 vdd aoi21\n"
            "Xoai21 a b c y_oai21 vdd oai21\nXaoi22 a b c d y_aoi22 vdd aoi22\nXmaj a b c y_maj vdd maj\n")
    f = lambda v: dict(inv=1 - v["a"], nand2=1 - (v["a"] & v["b"]), nor2=1 - (v["a"] | v["b"]), aoi21=1 - ((v["a"] & v["b"]) | v["c"]),
                       oai21=1 - ((v["a"] | v["b"]) & v["c"]), aoi22=1 - ((v["a"] & v["b"]) | (v["c"] & v["d"])),
                       maj=1 - (1 if v["a"] + v["b"] + v["c"] >= 2 else 0))
    g = ["inv", "nand2", "nor2", "aoi21", "oai21", "aoi22", "maj"]
    comb("gates_func", "truth tables of every gate type of the adder, all 16 combinations of a, b, c, d", ["a", "b", "c", "d"], body,
         allbits(4), {x: f"y_{x}" for x in g}, f, loads=[f"y_{x}" for x in g])

def t_pg():
    body = "Xpg a b gb tb p pb vdd pg\nXpg0 a b tb0 p0 pb0 vdd pg0\n"
    def f(v):
        a, b = v["a"], v["b"]
        return dict(gb=1 - (a & b), tb=1 - (a | b), p=a ^ b, pb=1 - (a ^ b), tb0=1 - (a | b), p0=a ^ b, pb0=1 - (a ^ b))
    P = ["gb", "tb", "p", "pb", "tb0", "p0", "pb0"]
    vecs = [(0, 0), (1, 0), (1, 1), (0, 1), (0, 0), (1, 1), (0, 0), (0, 1), (1, 0)]
    comb("pg_func", "P/G blocks pg (bits 1 to 3) and pg0 (bit 0)", ["a", "b"], body, vecs, {x: x for x in P}, f, loads=P)

def t_sum():
    body = "Xip p pb vdd inv wn=5 wp=10\nXic c cb vdd inv wn=5 wp=10\nXs pb cb p c s vdd sum\n"
    vecs = [(0, 0), (1, 0), (1, 1), (0, 1), (0, 0), (1, 1), (0, 0), (0, 1), (1, 0)]
    comb("sum_func", "sum block, s = p xor c (pb and cb from inverters)", ["p", "c"], body, vecs, {"s": "s"}, lambda v: dict(s=v["p"] ^ v["c"]), loads=["s"])

def carries(a, b, c0):
    c = [c0]
    for i in range(4):
        ai, bi = (a >> i) & 1, (b >> i) & 1
        c.append((ai & bi) | ((ai | bi) & c[i]))
    return c

def t_carry():
    # the block is driven by a0, b0, c0 and by ideal gb/tb of bits 1..3 computed from all 512 (A, B, C0)
    ins = ["a0", "b0", "c0", "gb1", "gb2", "gb3", "tb1", "tb2", "tb3"]
    vecs, ref = [], []
    for n in range(512):
        c0, a, b = n & 1, (n >> 1) & 15, n >> 5          # C0 is the fastest bit: vectors 30, 31 are A=1111, B=0000, C0 = 0, 1
        ab = lambda i: ((a >> i) & 1, (b >> i) & 1)
        vecs.append((a & 1, b & 1, c0) + tuple(1 - (ab(i)[0] & ab(i)[1]) for i in (1, 2, 3)) + tuple(1 - (ab(i)[0] | ab(i)[1]) for i in (1, 2, 3)))
        ref.append(carries(a, b, c0))
    look = {v: r for v, r in zip(vecs, ref)}
    def f(v):
        key = tuple(v[x] for x in ins); c = look[key]
        g = lambda i: 1 - v[f"gb{i}"]; t = lambda i: 1 - v[f"tb{i}"]
        return dict(c0b=1 - c[0], c1b=1 - c[1], c1=c[1], c2b=1 - c[2], c2=c[2], c3b=1 - c[3], c3=c[3], c4=c[4],
                    g21=g(2) | (t(2) & g(1)), t21=t(2) & t(1), g32=g(3) | (t(3) & g(2)), t32=t(3) & t(2), c4b=1 - c[4])
    ports = ["c0b", "c1b", "c1", "c2b", "c2", "c3b", "c3", "c4"]
    probes = {x: x for x in ports}; probes.update({x: f"xc.{x}" for x in ("g21", "t21", "g32", "t32", "c4b")})
    body = f"Xc {' '.join(ins)} {' '.join(ports)} vdd carry4\n"
    comb("carry_func", "carry block, all 512 combinations of A, B, C0 (gb, tb of bits 1 to 3 from ideal sources)", ins, body, vecs, probes, f,
         loads=["c1", "c2", "c3", "c4"])

def t_cla4():
    vecs = [tuple((n >> j) & 1 for j in range(9)) for n in range(512)]      # a0..a3, b0..b3, c0
    def f(v):
        a = sum(v[f"a{i}"] << i for i in range(4)); b = sum(v[f"b{i}"] << i for i in range(4)); c = carries(a, b, v["c0"])
        tot = a + b + v["c0"]; r = {f"s{i}": (tot >> i) & 1 for i in range(4)}; r["c4"] = tot >> 4
        for i in range(4):
            ai, bi = v[f"a{i}"], v[f"b{i}"]
            r[f"p{i}"] = ai ^ bi; r[f"pb{i}"] = 1 - (ai ^ bi); r[f"tb{i}"] = 1 - (ai | bi)
            if i: r[f"gb{i}"] = 1 - (ai & bi)
        return r
    probes = {x: x for x in OUT}
    for i in range(4):
        for x in ("p", "pb", "tb") + (("gb",) if i else ()): probes[f"{x}{i}"] = f"xa.{x}{i}"
    comb("cla4_func", "4-bit CLA alone, all 512 combinations of A, B, C0, each output loaded by a 20/10 inverter; internal p, pb, tb, gb checked too",
         INS, f"Xa {' '.join(INS)} {' '.join(OUT)} vdd cla4\n", vecs, probes, f, loads=OUT)

# ------------------------------------------------------------------ registered circuit, Fig. 1(i)
def bits(v):
    a, b, c = v
    return [(a >> i) & 1 for i in range(4)] + [(b >> i) & 1 for i in range(4)] + [c]
def expect(v):
    n = v[0] + v[1] + v[2]
    return [(n >> i) & 1 for i in range(5)]

# transitions that exercise the long paths (STATE.md D-12): consecutive vectors (A, B, C0)
CRIT = [(15, 0, 0), (15, 0, 1), (15, 0, 0),            # C0 through maj, c1, c3 to S3; through c2 to C4; both directions
        (15, 1, 0), (15, 0, 0),                        # generate at bit 0 (b0) through the mirror gate
        (14, 0, 1), (15, 0, 1), (14, 0, 1),            # a0 switches the mirror gate with C0 = 1
        (15, 1, 1), (14, 1, 1), (15, 1, 1),            # a0 and p0 swap, carries stay 1 (hazard check)
        (15, 2, 0), (15, 0, 0),                        # generate at bit 1: gb1, G21, c3b, c3, S3
        (13, 0, 1), (15, 0, 1), (13, 0, 1),            # t1 switches T21 and the c2 gate
        (11, 0, 1), (15, 0, 1), (11, 0, 1),            # t2 switches T21, T32
        (7, 0, 1), (15, 0, 1), (7, 0, 1),              # bit 3: tb3, p3, pb3, S3 and T32, c4
        (0, 0, 0), (15, 0, 1), (0, 0, 0), (15, 15, 1), (0, 0, 0),   # many inputs together
        (5, 10, 0), (10, 5, 1), (5, 10, 0),
        (0, 15, 0), (0, 15, 1), (0, 15, 0), (1, 15, 0), (0, 15, 0), # same with B propagating, a0 generating
        (15, 0, 0), (15, 0, 1), (15, 0, 0)]
random.seed(2025102013)
RAND = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(16)]
# the 12 slowest transitions found by SPICE among the 300 screened ones (run_cla.py screen), as from/to pairs
import json
SW = [tuple(v) for pair in json.load(open(f"{D}/screen_worst.json")) for v in pair] if os.path.exists(f"{D}/screen_worst.json") else []
# D-17/D-M4-6: the slowest transitions of the post-layout screen (04_postlayout/post_worst.json) join the set, so the
# schematic and the layout limits are found on the same vectors
PW = [tuple(v) for pair in json.load(open("04_postlayout/post_worst.json")) for v in pair[:2]] if os.path.exists("04_postlayout/post_worst.json") else []
HAND = [(15, 0, 0), (15, 0, 1), (15, 0, 0), (15, 0, 1)]      # handout example: A=1111, B=0000, C0 0->1

def deck(vecs, T, path, lib=LIB, title="registered 4-bit CLA", timing=True):
    """T in ps"""
    t = lambda n: 1000.0 + n * T
    N = len(vecs)
    s = f"* {os.path.basename(path)} : {title}. Clock period {T:g} ps, {N} vectors. Written by run_cla.py.\n"
    s += "* Vector n = (A, B, C0): " + " ".join(f"{a:X}{b:X}{c}" for a, b, c in vecs) + "\n" + INC(lib)
    s += f"Vdd vdd 0 {{SUPPLY}}\nVclk clk 0 PULSE(0 {{SUPPLY}} 975p 50p 50p {T/2-50:g}p {T:g}p)\n"
    bl = [bits(v) for v in vecs]
    for j, name in enumerate(INS):
        pts = [f"0 {1.8*bl[0][j]:g}"]
        for n in range(1, N):
            if bl[n][j] != bl[n-1][j]:
                tc = t(n) - T / 2
                pts.append(f"{tc-25:g}p {1.8*bl[n-1][j]:g} {tc+25:g}p {1.8*bl[n][j]:g}")
        s += f"V{name} {name} 0 PWL({' '.join(pts)})\n"
    s += f"Xdut {' '.join(INS)} clk {' '.join(QO)} vdd cla4_reg\n"
    s += "".join(f"Xl{i} {q} l{i} vdd inv wn=10 wp=20\n" for i, q in enumerate(QO))
    s += f".tran 1p {t(N)+T:g}p 0 2p\n"
    for n in range(N):
        for q in QO:
            s += f".meas tran v_{q}_{n} find v({q}) at={t(n+1)+0.9*T:g}p\n"
    if timing:
        for n in range(1, N):
            w = f"from={t(n):g}p to={t(n+1)+100:g}p"
            for r, name in zip(REG, INS):
                if bl[n][INS.index(name)] != bl[n-1][INS.index(name)]:
                    s += f".meas tran tq_{r}_{n} when v(xdut.{r})=0.9 cross=1 {w}\n"
            for o in OUT:
                s += f".meas tran tl_{o}_{n} when v(xdut.{o})=0.9 cross=last {w}\n"
                s += f".meas tran tf_{o}_{n} when v(xdut.{o})=0.9 cross=1 {w}\n"
    s += ".end\n"
    write(path, s)

def check(m, vecs, neg=False):
    """wrong output samples (5 per vector): the output flip-flop must be within 0.18 V of the expected rail"""
    e = 0
    for n, v in enumerate(vecs):
        for q, b in zip(QO, expect(v)):
            e += 0 if ok(m.get(f"v_{q}_{n}"), (1 - b) if neg else b) else 1
    return e

def timing(m, vecs, T):
    """per transition: tcq of the launching flip-flops, clock to last adder-output crossing, tpd = difference"""
    rows = []
    for n in range(1, len(vecs)):
        t0 = (1000.0 + n * T) * 1e-12
        tq = {k: v - t0 for k, v in m.items() if k.startswith("tq_") and k.endswith(f"_{n}")}
        tl = {k: v - t0 for k, v in m.items() if k.startswith("tl_") and k.endswith(f"_{n}")}
        tf = {k: v - t0 for k, v in m.items() if k.startswith("tf_") and k.endswith(f"_{n}")}
        if not tq or not tl: continue
        ko = max(tl, key=tl.get); kq = min(tq, key=tq.get)
        rows.append(dict(n=n, frm=vecs[n-1], to=vecs[n], tq=tq[kq] * 1e12, tqmax=max(tq.values()) * 1e12, tco=tl[ko] * 1e12,
                         out=ko.split("_")[1], tpd=(tl[ko] - tq[kq]) * 1e12, tfirst=min(tf.values()) * 1e12))
    return rows

def show(rows, tag, quiet=False):
    f = lambda v: f"{v[0]:X},{v[1]:X},{v[2]}"
    lines = [f"{tag} n={r['n']:2d} {f(r['frm'])}->{f(r['to'])}: tcq={r['tq']:.1f} clk-to-out={r['tco']:.1f} ({r['out']}) tpd={r['tpd']:.1f} first={r['tfirst']:.1f} ps" for r in rows]
    w = max(rows, key=lambda r: r["tco"]); p = max(rows, key=lambda r: r["tpd"]); c = min(rows, key=lambda r: r["tfirst"])
    lines.append(f"{tag} WORST clk-to-out {w['tco']:.1f} ps at n={w['n']} {f(w['frm'])}->{f(w['to'])} ({w['out']}, tcq {w['tq']:.1f}, tpd {w['tpd']:.1f}); "
                 f"WORST tpd {p['tpd']:.1f} ps at n={p['n']} {f(p['frm'])}->{f(p['to'])} ({p['out']}, tcq {p['tq']:.1f}); "
                 f"max tcq {max(r['tqmax'] for r in rows):.1f}; EARLIEST output change {c['tfirst']:.1f} ps after clk at n={c['n']} {f(c['frm'])}->{f(c['to'])}")
    print("\n".join(lines[-1:] if quiet else lines))
    return lines

def power_run(T, tpd, tag, where):
    """I.11: Pavg = VDD x average supply current over the handout vector + 16 random vectors (19 clock cycles), PDP = Pavg x tpd,max"""
    vecs = HAND + RAND; p = f"{where}/{tag}_power_T{T:g}.sp"
    deck(vecs, T, p, title="I.11 power: handout vector then 16 random vectors", timing=False)
    t1, t2 = 1000.0 + T, 1000.0 + len(vecs) * T
    s = open(p).read().replace(".end\n", f".meas tran ivdd avg i(Vdd) from={t1:g}p to={t2:g}p\n.end\n"); open(p, "w").write(s)
    m = run(p, f"{tag}_power_T{T:g}"); e = check(m, vecs); P = -m["ivdd"] * 1.8
    line = (f"POWER {tag} T={T:g} ps ({1e6/T:.0f} MHz), {len(vecs)-1} clock cycles {t1:g}..{t2:g} ps, outputs correct: {5*len(vecs)-e}/{5*len(vecs)}; "
            f"Pavg = VDD x avg(I_VDD) = {P*1e3:.3f} mW (whole Fig. 1(i) circuit incl. the 14 DFFs and the five 20/10 output loads); "
            f"PDP = Pavg x tpd,max = {P*1e3:.3f} mW x {tpd:g} ps = {P*tpd*1e-12*1e15:.1f} fJ")
    print(line); open(f"{LOG}/{tag}_power_T{T:g}.log", "a").write(line + "\n")
    return P

if __name__ == "__main__":
    what = sys.argv[1]
    if what in ("gates", "pg", "sum", "carry", "cla4"):
        {"gates": t_gates, "pg": t_pg, "sum": t_sum, "carry": t_carry, "cla4": t_cla4}[what]()
    elif what == "cand":        # two sizings (k = 0.5 and k = 1 times the D-14 base widths), same deck
        T = float(sys.argv[2]) if len(sys.argv) > 2 else 900
        os.makedirs(f"{D}/cand", exist_ok=True)
        for k in ("0.5", "1"):
            lib = f"{D}/cand/cla_k{k}.sp"
            subprocess.run([sys.executable, f"{D}/gen_cla_lib.py", k, lib], check=True, stdout=subprocess.DEVNULL)
            p = f"{D}/cand/cand_k{k}_T{T:g}.sp"; deck(CRIT, T, p, lib=lib, title=f"sizing candidate k={k}")
            m = run(p, f"cand_k{k}_T{T:g}"); print(f"k={k}: errors={check(m, CRIT)}/{5*len(CRIT)}")
            ls = show(timing(m, CRIT, T), f"k={k}", quiet=True); open(f"{LOG}/cand_k{k}_T{T:g}.log", "a").write("\n".join(ls) + "\n")
    elif what == "func":        # handout vector + random sequence, with negative test
        T = float(sys.argv[2]) if len(sys.argv) > 2 else 1000
        vecs = HAND + RAND; p = f"{D}/reg_func.sp"; deck(vecs, T, p, title="functional test, handout vector then 16 random vectors", timing=False)
        m = run(p, f"reg_func_T{T:g}"); e = check(m, vecs); neg = check(m, vecs, neg=True)
        line = (f"FUNC T={T:g} ps errors={e}/{5*len(vecs)} (must be 0) negative_test_errors={neg}/{5*len(vecs)} (must be {5*len(vecs)}) "
                + ("PASS" if e == 0 and neg == 5 * len(vecs) else "FAIL"))
        print(line); open(f"{LOG}/reg_func_T{T:g}.log", "a").write(line + "\n")
    elif what == "crit":        # critical-path transitions and random vectors at a given clock period
        T = float(sys.argv[2]); vecs = SW + CRIT + RAND + PW; p = f"{D}/reg_crit_T{T:g}.sp"
        deck(vecs, T, p, title="12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors")
        m = run(p, f"reg_crit_T{T:g}"); e = f"CRIT T={T:g} ps errors={check(m, vecs)}/{5*len(vecs)}"; print(e)
        ls = show(timing(m, vecs, T), "CRIT"); open(f"{LOG}/reg_crit_T{T:g}.log", "a").write("\n".join([e] + ls) + "\n")
    elif what == "fmax":        # smallest clock period with every captured output correct (1 ps resolution)
        vecs = SW + CRIT + RAND + PW
        def good(T, tag=None):
            p = "/tmp/fmax.sp" if not tag else f"{D}/reg_tmin.sp"
            deck(vecs, T, p, title="12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors, period sweep", timing=False)
            return check(run(p, tag), vecs) == 0
        lo, hi = int(sys.argv[2]) if len(sys.argv) > 2 else 400, int(sys.argv[3]) if len(sys.argv) > 3 else 1200
        assert good(hi) and not good(lo)
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if good(mid): hi = mid
            else: lo = mid
        assert good(hi, f"reg_tmin_T{hi}")
        deck(vecs, lo, "/tmp/fmax_fail.sp", timing=False); e = check(run("/tmp/fmax_fail.sp", f"reg_tmin_fail_T{lo}"), vecs)
        line = f"FMAX_SIM smallest passing period {hi} ps (fmax {1e6/hi:.0f} MHz); {lo} ps fails with {e} wrong samples of {5*len(vecs)}"
        print(line); open(f"{LOG}/reg_tmin_T{hi}.log", "a").write(line + "\n")
    elif what == "power":       # I.11
        power_run(float(sys.argv[2]), float(sys.argv[3]), sys.argv[4] if len(sys.argv) > 4 else "reg", D)
    elif what == "screen":      # SPICE on the transitions chosen by the gate-level screen (screen.py, D-15)
        T = float(sys.argv[2]); pk = json.load(open(f"{D}/screen_top.json")); vecs = []
        for r in pk: vecs += [tuple(r["frm"]), tuple(r["to"])]
        rows, err = [], 0          # 6 decks of 50 pairs each (one long deck runs out of memory)
        for c in range(0, len(vecs), 100):
            vc = vecs[c:c + 100]; p = f"{D}/reg_screen_{c//100}.sp"
            deck(vc, T, p, title=f"transitions {c//2} to {c//2+49} chosen by the gate-level screen (odd n), as from/to pairs")
            m = run(p, f"reg_screen_{c//100}_T{T:g}"); err += check(m, vc); rows += [r for r in timing(m, vc, T) if r["n"] % 2]
        e = f"SCREEN T={T:g} ps errors={err}/{5*len(vecs)}"; print(e)
        ls = show(rows, "SCREEN", quiet=True)
        rows.sort(key=lambda r: -r["tco"]); f = lambda v: f"{v[0]:X},{v[1]:X},{v[2]}"
        top = [f"SCREEN rank {i+1}: {f(r['frm'])}->{f(r['to'])} clk-to-out {r['tco']:.1f} ({r['out']}) tcq {r['tq']:.1f} tpd {r['tpd']:.1f}" for i, r in enumerate(rows[:12])]
        print("\n".join(top)); open(f"{LOG}/reg_screen_T{T:g}.log", "a").write("\n".join([e] + ls + top) + "\n")
        json.dump([[r["frm"], r["to"]] for r in rows[:12]], open(f"{D}/screen_worst.json", "w"))
    elif what == "confirm":     # extra check, not used to set fmax: 120 more random vectors at a given period
        T = float(sys.argv[2]); random.seed(47); vecs = [(random.randrange(16), random.randrange(16), random.randrange(2)) for _ in range(120)]
        p = f"{D}/reg_confirm.sp"; deck(vecs, T, p, title="120 extra random vectors")
        m = run(p, f"reg_confirm_T{T:g}"); e = f"CONFIRM T={T:g} ps errors={check(m, vecs)}/{5*len(vecs)} negative_test_errors={check(m, vecs, neg=True)}/{5*len(vecs)}"; print(e)
        ls = show(timing(m, vecs, T), "CONFIRM", quiet=True); open(f"{LOG}/reg_confirm_T{T:g}.log", "a").write("\n".join([e] + ls) + "\n")
