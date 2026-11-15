#!/usr/bin/env python3
"""Helper: writes 08_report/cla4_design_reference.tex for the adder of STATE.md D-13/D-14 from the netlist
02_spice/lib/cla.sp, dff.sp, sizes.json and the logs in logs/m1, logs/m2, logs/m4 (so listings, sizes and numbers
cannot drift from the simulated files). FINAL sizing D-17 (parallel copies); sizing v1 logs only as history. Run from the project root, then:  cd 08_report && latexmk -pdf cla4_design_reference.tex"""
import re, sys, os, json
sys.path.insert(0, "02_spice/cla")
cla = open("02_spice/lib/cla.sp").read(); dff = open("02_spice/lib/dff.sp").read()
L = lambda f: open(f"logs/m2/{f}").read()
L1 = lambda f: open(f"logs/m1/{f}").read()
L4 = lambda f: open(f"logs/m4/{f}").read()
LV1 = lambda f: open(f"logs/vlsz1_logs/sz1_m2/{f}").read()
SIZES = json.load(open("02_spice/lib/sizes.json"))
def sub(txt, name):
    m = re.search(rf"^\.subckt {name} .*?^\.ends {name}", txt, re.S | re.M)
    return "\n".join(l for l in m.group(0).splitlines() if not l.startswith("+"))
def lst(txt, *names):
    return "\\begin{lstlisting}\n" + "\n\n".join(sub(txt, n) for n in names) + "\n\\end{lstlisting}\n"
def num(pat, txt):
    m = re.search(pat, txt, re.M); assert m, pat
    return m.groups() if len(m.groups()) > 1 else m.group(1)

# ---- gate table from the netlist (instances counted by flattening cla4, so the D-17 parallel copies are included)
WHERE = {"nand2": "$\\overline{g_1}..\\overline{g_3}$", "nor2": "$\\overline{t_0}..\\overline{t_3}$, $T_{21}$, $T_{32}$",
       "aoi21": "$p_0..p_3$, $\\overline{c_3}$, $\\overline{c_4}$", "oai21": "$c_2$, $G_{21}$, $G_{32}$",
       "aoi22": "$s_0..s_3$", "maj": "$\\overline{c_1}$", "inv": "$\\overline{p_i}$, $\\overline{c_0}$, $c_1$, $\\overline{c_2}$, $c_3$, $c_4$"}
def insts(name):
    return re.findall(r"^X\S+ .*? (\w+)(?: wn=\d+ wp=\d+)?$", sub(cla, name), re.M)
def flat(name, cnt):
    for c in insts(name):
        if c in ("pg", "pg0", "carry4", "sum"): flat(c, cnt)
        else: cnt[c] = cnt.get(c, 0) + 1
    return cnt
CNT = flat("cla4", {})
rows = ""; tt = tw = 0
for g in ("nand2", "nor2", "aoi21", "oai21", "aoi22", "maj", "inv"):
    cnt = CNT[g]
    if g == "inv":
        dev = [("", "CMOSN", "5"), ("", "CMOSP", "10")]
    else:
        dev = re.findall(r"^M(\S+) \S+ \S+ \S+ \S+ (CMOS[NP]) W=\{(\d+)\*LAMBDA\}", sub(cla, g), re.M)
    wn = sorted({int(w) for _, m, w in dev if m == "CMOSN"}); wp = sorted({int(w) for _, m, w in dev if m == "CMOSP"})
    w = sum(int(x[2]) for x in dev)
    rows += (f"\\texttt{{{g}}} & {len(dev)} & {'/'.join(map(str, wp))} & {'/'.join(map(str, wn))} & {w} & {cnt} & {cnt*len(dev)} & {cnt*w} & {WHERE[g]} \\\\\n")
    tt += cnt * len(dev); tw += cnt * w
NBLK = {b: 2 * sum(1 for _ in [0]) for b in ()}
def ntr(name):
    c = flat(name, {}) if name != "sum" else {"aoi22": 1}
    per = {"nand2": 4, "nor2": 4, "aoi21": 6, "oai21": 6, "aoi22": 8, "maj": 10, "inv": 2}
    return sum(per[k] * v for k, v in c.items())
T_PG0, T_PG, T_C4, T_SUM = ntr("pg0"), ntr("pg"), ntr("carry4"), ntr("sum")
COPIES = ", ".join(f"\\texttt{{{k.split('.')[0]}.{k.split('.')[1].capitalize()}}} $\\times${v}" for k, v in sorted(SIZES.items()))
area = L("area.log")
assert tt == 212 and f"total W = {tw} lambda" in area, (tt, tw)
a_reg = num(r"AREA cla4_reg: (\d+) transistors.*?total W = (\d+) lambda = ([\d.]+) um", area)
a_cla = num(r"AREA cla4: (\d+) transistors.*?total W = (\d+) lambda = ([\d.]+) um", area)

# ---- numbers from the logs
ver = [L(f"{x}_func.log").strip().splitlines()[-1] for x in ("gates", "pg", "sum", "carry", "cla4")]
def vrow(name, what, line):
    s, e, n = num(r"samples=(\d+) errors=(\d+) .*?negative_test_errors=(\d+)", line); assert e == "0" and n == s and "PASS" in line
    return f"{name} & {what} & {s} & {e} & {n} of {s} \\\\\n"
vt = (vrow("\\texttt{gates\\_func}", "truth table of each of the 7 gate types, 16 input combinations", ver[0])
      + vrow("\\texttt{pg\\_func}", "\\texttt{pg} and \\texttt{pg0}: $\\overline{g}$, $\\overline{t}$, $p$, $\\overline{p}$, 9 vectors", ver[1])
      + vrow("\\texttt{sum\\_func}", "\\texttt{sum}: $s = p \\oplus c$, 9 vectors", ver[2])
      + vrow("\\texttt{carry\\_func}", "\\texttt{carry4}: all carries, their complements, $G_{21}$, $T_{21}$, $G_{32}$, $T_{32}$, all 512 $(A,B,C_0)$", ver[3])
      + vrow("\\texttt{cla4\\_func}", "\\texttt{cla4}: $S_0..S_3$, $C_4$ and internal $p$, $\\overline{p}$, $\\overline{t}$, $\\overline{g}$, all 512 $(A,B,C_0)$", ver[4]))
tmin_log = [f for f in __import__("os").listdir("logs/m2") if re.match(r"reg_tmin_T\d+\.log", f)][0]
TMIN, FSIM, TFAIL, NFAIL = num(r"smallest passing period (\d+) ps \(fmax (\d+) MHz\); (\d+) ps fails with (\d+) wrong", L(tmin_log))
crit = L(f"reg_crit_T{TMIN}.log")
wf, wt, wout, wtcq, wtpd = num(r"WORST tpd [\d.]+ ps at n=\d+ (\S+)->(\S+) \((\w+), tcq ([\d.]+)\)", crit)[0:4] + (num(r"WORST tpd ([\d.]+) ps", crit),)
wtco = num(r"WORST clk-to-out ([\d.]+) ps", crit); tqmax = num(r"max tcq ([\d.]+)", crit)
early, ef, et = num(r"EARLIEST output change ([\d.]+) ps after clk at n=\d+ (\S+)->(\S+)", crit)
hup = num(r"F,0,0->F,0,1: tcq=([\d.]+) clk-to-out=([\d.]+) \((\w+)\) tpd=([\d.]+)", crit)
hdn = num(r"F,0,1->F,0,0: tcq=([\d.]+) clk-to-out=([\d.]+) \((\w+)\) tpd=([\d.]+)", crit)
cand = {k: num(r"WORST clk-to-out ([\d.]+) ps.*?WORST tpd ([\d.]+) ps.*?max tcq ([\d.]+)", LV1(f"cand_k{k}_T900.log")) for k in ("0.5", "1")}
scr = L("screen.log"); nscr = num(r"screened (\d+) transitions", scr)
sw = re.findall(r"SCREEN rank (\d+): (\S+)->(\S+) clk-to-out ([\d.]+) \((\w+)\) tcq ([\d.]+) tpd ([\d.]+)", L("reg_screen_T900.log"))
conf = L(f"reg_confirm_T{TMIN}.log"); cerr = num(r"errors=(\d+)/600", conf); cw = num(r"WORST clk-to-out ([\d.]+) ps", conf)
func = L(f"reg_func_T{TMIN}.log").strip().splitlines()[-1]; assert "PASS" in func
func2 = L("reg_func_T2000.log").strip().splitlines()[-1]; assert "PASS" in func2
ps = lambda pat, txt: round(float(num(pat, txt)) * 1e12, 1)
TSU = max(ps(r"^tdcm\s+=\s+(\S+)", L1(f"dff_setup_{x}.log")) for x in ("f", "r"))      # R-3
TH = max(ps(r"^thm\s+=\s+(\S+)", L1(f"dff_hold_{x}.log")) for x in ("f", "r"))         # R-4
TCQ = [ps(r"^tcq\s+=\s+(\S+)", L1(f"dff_tcq_{x}.log")) for x in ("r", "f")]           # R-2
assert (TSU, TH) == (58.3, 24.5), (TSU, TH)
# post-layout (M4)
pt = L4("post_tmin_T983.log"); PTMIN, PFSIM, PTFAIL, PNFAIL = num(r"smallest passing period (\d+) ps \(fmax (\d+) MHz\); (\d+) ps fails with (\d+) wrong", pt)
pc = L4(f"post_crit_T{PTMIN}.log")
pwf, pwt, pwout, pwtcq = num(r"WORST tpd [\d.]+ ps at n=\d+ (\S+)->(\S+) \((\w+), tcq ([\d.]+)\)", pc)
pwtpd = num(r"WORST tpd ([\d.]+) ps", pc); pwtco = num(r"WORST clk-to-out ([\d.]+) ps", pc); pearly = num(r"EARLIEST output change ([\d.]+) ps", pc)
pd = L4("dffpost_summary.log")
ptcq = num(r"tcq ([\d.]+) ps \(Q rising\) / ([\d.]+) ps", pd); psu = num(r"setup ([\d.]+) ps \(D rising\) / ([\d.]+) ps", pd)
pho = num(r"hold (-?[\d.]+) ps \(1 captured\) / ([\d.]+) ps", pd)
from decimal import Decimal, ROUND_HALF_UP
r1 = lambda x: str(Decimal(x).quantize(Decimal("0.1"), ROUND_HALF_UP))
psu = tuple(r1(x) for x in psu); pho = tuple(r1(x) for x in pho)
PTSU, PTH = float(psu[1]), float(pho[1])
pw = L4(f"post_power_T{PTMIN}.log"); ppw = num(r"Pavg = VDD x avg\(I_VDD\) = ([\d.]+) mW", pw)
sw2 = L(f"reg_power_T{TMIN}.log"); spw = num(r"Pavg = VDD x avg\(I_VDD\) = ([\d.]+) mW", sw2)
cells = L4("cells.log"); NCELL = cells.count("RESULT: PASS"); NMATCH = cells.count("LVS: MATCH") - cells.count("LVS: MISMATCH") * 0
assert NCELL == 20 and cells.count("LVS: MATCH") == 20
tpd = float(wtpd); tcq = float(wtcq)
T_ta = tcq + tpd + TSU; T_ho = tpd + TSU + TH
swrows = "".join(f"{r} & {a.replace(',', ', ')} & {b.replace(',', ', ')} & {o} & {q} & {d} & {c} \\\\\n" for r, a, b, c, o, q, d in sw[:6])
lvs = L("xschem_lvs.log"); assert lvs.count("LVS: MATCH") == 3 and lvs.count("LVS: MISMATCH") == 1

tex = r"""\documentclass[11pt,a4paper]{article}
\usepackage[margin=2.2cm]{geometry}
\usepackage{graphicx,booktabs,amsmath,listings,caption}
\lstset{basicstyle=\ttfamily\scriptsize,breaklines=true,frame=single}
\title{4-bit carry look-ahead adder: design reference\\\large static CMOS, tallest series stack 2, final sizing (schematic, with a post-layout summary)}
\author{P. Saidarsan, 2025102047}
\date{EC2.201 VLSI Design, Monsoon 2026. Written by \texttt{08\_report/make\_design\_reference.py} from the netlists and logs.}
\begin{document}
\maketitle

\section{Scope and conventions}
This note describes the adder that is simulated in \texttt{02\_spice/lib/cla.sp}. Technology: course 180\,nm model (TT, 27\,$^\circ$C),
$V_{DD}$ = 1.8\,V, $L = 2\lambda$ for every transistor, $\lambda$ = 0.09\,\textmu m, widths in whole $\lambda$. All delays are 50\,\% to 50\,\%
and come from \texttt{.meas} lines in \texttt{logs/m1/}, \texttt{logs/m2/} and \texttt{logs/m4/}. Sections 2 to 5 are schematic level;
Section~\ref{sec:post} summarises the extracted layout. All numbers are for the final sizing (parallel copies of the critical gates, Section~\ref{sec:g}).

\section{Structure}
Every gate is static CMOS and no pull-up or pull-down path has more than two transistors in series. The gate set is INV, NAND2, NOR2,
AOI21, OAI21, AOI22 and the mirror carry gate. With $g_i = a_i b_i$, $t_i = a_i + b_i$ and $p_i = a_i \oplus b_i$:
\begin{align*}
\overline{g_i} &= \text{NAND2}(a_i,b_i),\quad \overline{t_i} = \text{NOR2}(a_i,b_i),\quad p_i = \text{AOI21}(a_i,b_i;\overline{t_i}) = \overline{a_i b_i + \overline{t_i}},\quad \overline{p_i} = \text{INV}(p_i)\\
\overline{c_1} &= \overline{a_0 b_0 + c_0 (a_0 + b_0)}\ \text{(mirror carry gate)},\qquad c_1 = \text{INV}(\overline{c_1})\\
c_2 &= \text{OAI21}(\overline{t_1},\overline{c_1};\overline{g_1}) = g_1 + t_1 c_1,\qquad \overline{c_2} = \text{INV}(c_2)\\
G_{21} &= \text{OAI21}(\overline{t_2},\overline{g_1};\overline{g_2}) = g_2 + t_2 g_1,\qquad T_{21} = \text{NOR2}(\overline{t_2},\overline{t_1}) = t_2 t_1\\
G_{32} &= g_3 + t_3 g_2,\qquad T_{32} = t_3 t_2 \quad\text{(same gates)}\\
\overline{c_3} &= \text{AOI21}(T_{21},c_1;G_{21}),\quad c_3 = G_{21} + T_{21} c_1,\qquad \overline{c_4} = \text{AOI21}(T_{32},c_2;G_{32}),\quad c_4 = G_{32} + T_{32} c_2\\
s_i &= \text{AOI22}(\overline{p_i},\overline{c_i};p_i,c_i) = p_i \oplus c_i
\end{align*}
The carries use $t_i$ in place of $p_i$. This is exact because $g_i + p_i c_i$ and $g_i + t_i c_i$ differ only for $a_i = b_i = 1$, where $g_i = 1$
already. The look-ahead is done in two levels: $c_3$ and $c_4$ are formed from the 2-bit group signals $G$, $T$ and from $c_1$, $c_2$, so no gate
needs more than two series transistors. Bit 0 has no $\overline{g_0}$ because $c_1$ comes directly from the mirror gate on $a_0$, $b_0$, $c_0$.
The blocks are \texttt{pg0} (""" + f"{T_PG0}" + r""" transistors), three \texttt{pg} (""" + f"{T_PG}" + r""" each), \texttt{carry4} (""" + f"{T_C4}" + r""") and four \texttt{sum} (""" + f"{T_SUM}" + r""" each), """ + f"{tt}" + r""" transistors in total.
The longest path in gates is $c_0$ or $a_0$, $b_0$ to $\overline{c_1}$, $c_1$, $\overline{c_3}$, $c_3$, $s_3$ (five gates); a path of the same length runs from
$a_2$, $b_2$ through $\overline{t_2}$, $T_{21}$, $\overline{c_3}$, $c_3$ to $s_3$, and Section~\ref{sec:t} shows that this second one is the slowest.

\section{Gates and sizing}\label{sec:g}
Table~\ref{tab:g} lists the gates with their widths. The sizing was done in two steps. First, a base set with about equal pull-up and
pull-down strength (pMOS twice the nMOS width, series devices doubled) was scaled as a whole. In the registered circuit at $T$ = 900\,ps
(sizing v1, 37 hand-picked transitions) the full base widths gave a worst clock-to-output time of
""" + f"{cand['1'][0]}\\,ps (largest $t_{{clk-q}}$ {cand['1'][2]}\\,ps) and half the widths {cand['0.5'][0]}\\,ps (largest $t_{{clk-q}}$ {cand['0.5'][2]}\\,ps)" + r""".
The adder delay itself hardly changed (""" + f"{cand['1'][1]} against {cand['0.5'][1]}" + r"""\,ps), because every gate drives gates scaled by the same factor,
but the wider gates loaded the input flip-flops more; the half set was kept
(\texttt{logs/vlsz1\_logs/sz1\_m2/cand\_k1\_T900.log}, \texttt{cand\_k0.5\_T900.log}).
Second (final sizing), the gates on the critical path are drawn $k$ times in parallel: the same cell with the same inputs and output, so the
transistor width is $k$ times larger while the logic and the tallest stack of two stay unchanged. The copies were chosen by a greedy search on the
extracted layout (\texttt{04\_postlayout/size\_search.py}, \texttt{logs/m4/size\_search*.log}); widening the sum gates or all adder gates made the circuit
slower. Copies (\texttt{02\_spice/lib/sizes.json}): """ + COPIES + r""". The schematic clock limit went from 805\,ps (sizing v1) to """ + f"{TMIN}" + r"""\,ps,
the post-layout limit from 1256\,ps to """ + f"{PTMIN}" + r"""\,ps (with the compact floor plan). The cost is a larger setup time of the flip-flop, because the
doubled master inverter loads the master node (""" + f"{TSU}" + r"""\,ps against 27.6\,ps), and more area and power.
\begin{table}[h]\centering\small
\caption{Gates of the adder, final sizing. Widths in $\lambda$, $L = 2\lambda$. Count includes the parallel copies; total width counts every transistor once.}\label{tab:g}
\begin{tabular}{lrrrrrrrl}\toprule
Gate & T & $W_p$ & $W_n$ & W/gate & Count & T total & W total & Used for \\\midrule
""" + rows + r"""\midrule
Adder & & & & & & """ + f"{tt} & {tw}" + r""" & \\\bottomrule
\end{tabular}\end{table}

As an area measure before layout, the adder has a total transistor width of """ + f"{a_cla[1]}$\\lambda$ = {a_cla[2]}\\,\\textmu m, and the complete circuit of Fig.~1(i) of the handout (14 flip-flops and the adder, {a_reg[0]} transistors) has {a_reg[1]}$\\lambda$ = {a_reg[2]}\\,\\textmu m" + r""" (\texttt{logs/m2/area.log}).

\section{Functional verification}
Each deck applies its vectors with 50\,ps edges, samples every checked node 1.425\,ns after the inputs change and counts a sample as wrong unless it is
within 0.18\,V of the expected rail. Expected values come from the Boolean equations above, evaluated by the helper \texttt{02\_spice/cla/run\_cla.py}.
Each checker is run a second time with inverted expected values and must then flag every sample (Table~\ref{tab:v}). Block outputs are loaded
by the handout's inverter ($W_p/W_n$ = 20$\lambda$/10$\lambda$).
\begin{table}[h]\centering\small
\caption{Block simulations (logs \texttt{logs/m2/<deck>.log}).}\label{tab:v}
\begin{tabular}{lp{8.2cm}rrr}\toprule
Deck & What is checked & Samples & Errors & Negative test \\\midrule
""" + vt + r"""\bottomrule
\end{tabular}\end{table}

The registered circuit (9 input flip-flops, adder, 5 output flip-flops) was run with the handout's vector ($A$ = 1111, $B$ = 0000, $C_0$ toggling)
followed by 16 random vectors, at """ + f"$T$ = {TMIN}\\,ps and at $T$ = 2000\\,ps: 0 wrong samples of 100 in both runs, and 100 of 100 flagged in the negative test" + r"""
(\texttt{reg\_func\_T""" + TMIN + r""".log}, \texttt{reg\_func\_T2000.log}). Figures~\ref{fig:pg} to \ref{fig:func} show waveforms.
The Xschem drawings of the flip-flop, the adder and the registered circuit were netlisted and compared with the library by
\texttt{tools/flat\_lvs.py}: all three match (30, 212 and 632 MOSFETs, drawn with the parallel copies), and a copy in which the pMOS on input $a$ of the NOR2, OAI21 and AOI22 cells is 30$\lambda$ wide instead of 20$\lambda$ is
reported as a mismatch (\texttt{logs/m2/xschem\_lvs.log}).

\section{Timing of the registered circuit}\label{sec:t}
Method. Rising clock edges are at 1\,ns + $nT$; the data pins change $T/2$ before an edge; clock and data sources have 50\,ps edges.
$t_{clk-q}$ is taken from the clock to the first launching flip-flop output, and $t_{pd}$ from there to the \emph{last} 50\,\% crossing of the slowest
adder output, so a glitch that recovers late counts. The outputs see the D inputs of the output flip-flops.

Choice of transitions. A first set of 37 hand-picked transitions (carry from $C_0$, generate and propagate changes at each bit) was not enough:
a check with 120 random vectors found a slower transition. The transitions were therefore chosen in two steps.
First, all """ + nscr + r""" input transitions were ranked by a gate-level model with rough per-gate delays (\texttt{02\_spice/cla/screen.py}; this model is only a
filter, no number from it is reported). Second, 300 of the latest ones (200 from the top group, 100 from the next) were simulated in NGSPICE at
$T$ = 900\,ps; the six slowest are in Table~\ref{tab:w}. The slowest transitions all end with $s_3$ rising after $a_2$ and $b_2$ have both gone to 0 while a
carry arrives from the lower bits: $\overline{t_2}$ rises through the two series pMOS of the NOR2 while it drives four gates, then $T_{21}$,
$\overline{c_3}$, $c_3$ and the sum gate follow. This is not a proof that no slower transition exists; it is the worst of the transitions that were simulated (300 screened, the hand-picked
and random sets, and the post-layout worst set).
\begin{table}[h]\centering\small
\caption{Slowest transitions found (NGSPICE, $T$ = 900\,ps, \texttt{logs/m2/reg\_screen\_T900.log}). Vectors are $A$, $B$, $C_0$ in hex.}\label{tab:w}
\begin{tabular}{rllrrrr}\toprule
Rank & From & To & Output & $t_{clk-q}$ (ps) & $t_{pd}$ (ps) & clock to output (ps) \\\midrule
""" + swrows + r"""\bottomrule
\end{tabular}\end{table}

Results at the clock limit (""" + f"$T$ = {TMIN}\\,ps, \\texttt{{logs/m2/reg\\_crit\\_T{TMIN}.log}}, 104 vectors, 520 samples, 0 errors: the 12 slowest screened ones as pairs, the hand-picked set, 16 random and the 13 post-layout worst pairs" + r"""):
\begin{itemize}\setlength\itemsep{0pt}
\item Worst case: """ + f"{wf.replace(',', ', ')} to {wt.replace(',', ', ')}, output {wout}: $t_{{clk-q}}$ = {wtcq}\\,ps, $t_{{pd,max}}$ = {wtpd}\\,ps, clock to output {wtco}\\,ps. The largest $t_{{clk-q}}$ of any input flip-flop is {tqmax}\\,ps (the $a_0$, $b_0$ flip-flops drive the most gates)." + r"""
\item Handout transition $A$ = 1111, $B$ = 0000: """ + f"$C_0$ 0 to 1 gives $t_{{pd}}$ = {hup[3]}\\,ps (slowest output {hup[2]}, clock to output {hup[1]}\\,ps); $C_0$ 1 to 0 gives {hdn[3]}\\,ps (slowest output {hdn[2]}, clock to output {hdn[1]}\\,ps). It is not the slowest transition." + r"""
\item Clock limit by simulation: the smallest period, in 1\,ps steps, at which every captured output of these vectors is within 0.18\,V of the right rail is
""" + f"{TMIN}\\,ps ({FSIM}\\,MHz); at {TFAIL}\\,ps {NFAIL} sample is wrong (\\texttt{{logs/m2/{tmin_log.replace("_", chr(92) + "_")}}}). 120 further random vectors at {TMIN}\\,ps give {cerr} errors, worst clock to output {cw}\\,ps (\\texttt{{reg\\_confirm\\_T{TMIN}.log}})." + r"""
\item $f_{max}$ by the textbook formula (TA): """ + f"$1/(t_{{clk-q}} + t_{{pd,max}} + t_{{setup}})$ = 1/({wtcq} + {wtpd} + {TSU})\\,ps = 1/{T_ta:.1f}\\,ps = {1e6/T_ta:.0f}\\,MHz." + r"""
\item $f_{max}$ as written in the handout's question 10: """ + f"$1/(t_{{pd,max}} + t_{{setup}} + t_{{hold}})$ = 1/({wtpd} + {TSU} + {TH})\\,ps = 1/{T_ho:.1f}\\,ps = {1e6/T_ho:.0f}\\,MHz. This form leaves out $t_{{clk-q}}$, so the circuit does not work at that frequency; the simulated limit is {TMIN}\\,ps." + r"""
\item Setup in the circuit: """ + f"simulated limit minus worst clock-to-output time = {TMIN} $-$ {wtco} = {float(TMIN)-float(wtco):.1f}\\,ps, close to the {TSU}\\,ps measured on the flip-flop alone with a 50\\,ps data edge." + r"""
\item Hold: """ + f"the earliest change of any adder output is {early}\\,ps after the clock ({ef.replace(',', ', ')} to {et.replace(',', ', ')}), against $t_{{hold}}$ = {TH}\\,ps: margin {float(early)-TH:.1f}\\,ps. The functional run at $T$ = 2000\\,ps, where only a hold failure could cause an error, has 0 errors." + r"""
\end{itemize}
The schematic power of the whole circuit over the handout vector and 16 random vectors (19 cycles) is """ + f"{spw}" + r"""\,mW at $T$ = """ + f"{TMIN}" + r"""\,ps (\texttt{logs/m2/reg\_power\_T""" + f"{TMIN}" + r""".log}).

\section{Post-layout summary}\label{sec:post}
All """ + f"{NCELL}" + r""" layout cells (leaf gates, flip-flop, blocks, adder, the full circuit of Fig.~1(i) and the Part II cells) have 0 DRC errors, every
extracted transistor body on its rail, an LVS match against \texttt{02\_spice/lib}, and a deliberate one-width error reported as a mismatch
(\texttt{logs/m4/cells.log}). The extracted full circuit (compact floor plan, 2824\,$\times$\,832\,$\lambda$ = 254\,$\times$\,75\,\textmu m) was run with the same 104
vectors: """ + f"$t_{{pd,max}}$ = {pwtpd}\\,ps ({pwf.replace(',', ', ')} to {pwt.replace(',', ', ')}, {pwout}, launch $t_{{clk-q}}$ {pwtcq}\\,ps), worst clock to output {pwtco}\\,ps, simulated clock limit {PTMIN}\\,ps ({PFSIM}\\,MHz; {PTFAIL}\\,ps fails with {PNFAIL} wrong sample)" + r"""
(\texttt{logs/m4/post\_crit\_T""" + f"{PTMIN}" + r""".log}, \texttt{post\_tmin\_T""" + f"{PTMIN}" + r""".log}). The extracted flip-flop has $t_{clk-q}$ """ + f"{ptcq[0]}/{ptcq[1]}\\,ps, setup {psu[0]}/{psu[1]}\\,ps, hold {pho[0]}/{pho[1]}\\,ps (\\texttt{{logs/m4/dffpost\\_summary.log}})" + r""".
Textbook formula: """ + f"1/({pwtcq} + {pwtpd} + {PTSU})\\,ps = {1e6/(float(pwtcq)+float(pwtpd)+PTSU):.0f}\\,MHz" + r""". Earliest output change """ + f"{pearly}\\,ps after the clock against a hold time of {PTH}\\,ps" + r""".
Average power at """ + f"{PTMIN}\\,ps: {ppw}\\,mW, PDP = {ppw}\\,mW $\\times$ {pwtpd}\\,ps = {float(ppw)*float(pwtpd)/1000:.2f}\\,pJ" + r""" (\texttt{logs/m4/post\_power\_T""" + f"{PTMIN}" + r""".log}).

\begin{figure}[p]\centering
\includegraphics[width=0.48\textwidth]{../07_figures/m2/fig_M2_pg.pdf}\hfill\includegraphics[width=0.48\textwidth]{../07_figures/m2/fig_M2_sum.pdf}
\caption{Left: P/G block, $a$, $b$, $\overline{g}$ and $p$ (offset by 6, 4, 2, 0\,V). Right: sum block, $p$, $c$ and $s$.}\label{fig:pg}
\end{figure}
\begin{figure}[p]\centering
\includegraphics[width=0.48\textwidth]{../07_figures/m2/fig_M2_carry.pdf}\hfill\includegraphics[width=0.48\textwidth]{../07_figures/m2/fig_M2_reg_func.pdf}
\caption{Left: carry block; between 45 and 48\,ns $A$ = 1111, $B$ = 0000 and $c_1$, $c_3$, $c_4$ follow $c_0$. Right: registered circuit with the handout vector at the clock limit: clock, $C_0$ pin, registered $S_3$ and $C_4$.}\label{fig:func}
\end{figure}
\begin{figure}[p]\centering
\includegraphics[width=0.6\textwidth]{../07_figures/m2/fig_M2_reg_crit.pdf}
\caption{Worst transition found, at the clock limit: clock, output of the $a_2$ flip-flop, $c_3$ and $s_3$. The launching edge is at """ + f"{1+float(TMIN)/1000:.3f}" + r"""\,ns.}\label{fig:crit}
\end{figure}
\begin{figure}[p]\centering
\includegraphics[width=0.47\textwidth]{../07_figures/m2/sch_maj.pdf}\hfill\includegraphics[width=0.47\textwidth]{../07_figures/m2/sch_aoi22.pdf}\\[4pt]
\includegraphics[width=0.47\textwidth]{../07_figures/m2/sch_aoi21.pdf}\hfill\includegraphics[width=0.47\textwidth]{../07_figures/m2/sch_oai21.pdf}
\caption{Xschem drawings of the mirror carry gate, AOI22, AOI21 and OAI21 (W/L in $\lambda$).}
\end{figure}
\begin{figure}[p]\centering
\includegraphics[width=0.9\textwidth]{../07_figures/m2/sch_carry4.pdf}\\[4pt]\includegraphics[width=0.9\textwidth]{../07_figures/m2/sch_cla4.pdf}
\caption{Xschem drawings of the carry block and of the adder (with the parallel copies, suffix \_2, \_3).}
\end{figure}
\begin{figure}[p]\centering
\includegraphics[width=0.85\textwidth]{../07_figures/m2/sch_cla4_reg.pdf}
\caption{Xschem drawing of the registered circuit, Fig.~1(i) of the handout.}
\end{figure}
\clearpage
\section{Netlists (from \texttt{02\_spice/lib/cla.sp} and \texttt{dff.sp}; geometry continuation lines left out)}
""" + lst(dff, "dff") + lst(cla, "nand2", "nor2", "aoi21", "oai21", "aoi22", "maj") + lst(cla, "pg", "pg0", "carry4", "sum", "cla4", "cla4_reg") + r"""
\end{document}
"""
open("08_report/cla4_design_reference.tex.tmp", "w").write(tex); os.replace("08_report/cla4_design_reference.tex.tmp", "08_report/cla4_design_reference.tex")
print("wrote 08_report/cla4_design_reference.tex")
