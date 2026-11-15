#!/usr/bin/env python3
"""DRC + extraction + post-processing + checks for one MAGIC cell.

    python3 tools/magic_flow.py <cell_dir> <cell_name> [--vdd vdd] [--gnd gnd] [--lvs-only]

Writes, in <cell_dir>:
  <cell>.ext / <cell>.spice          raw MAGIC output (pex: parasitic caps, REAL units, no .option scale)
  <cell>_pex.sp                       simulation netlist: models renamed nfet->CMOSN, pfet->CMOSP
NOTE: never use `.option scale` netlists: that option is global in ngspice and would shrink every
schematic device (drivers, loads, other blocks) in the same simulation.
  <cell>_lvs.spice                    LVS netlist (no parasitics, real units)
  <cell>_flow_report.txt              DRC count/why, scale check, bulk check, device list
Exit code 0 only if: DRC == 0, no .option scale and every W/L an integer multiple of lambda (0.09u), every pfet bulk is the vdd net,
every nfet bulk is the gnd net.
"""
import argparse, os, re, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TECH = os.path.join(ROOT, "01_tech", "SCN6M_DEEP.09.tech27")
GND_ALIASES = {"gnd", "0", "gnd!"}


def run_magic(cell_dir, cell):
    tcl = f"""tech load {TECH}
addpath ../cells
load {cell}
select top cell
expand
drc check
drc catchup
select top cell
puts "FLOW_DRCCOUNT [drc listall count total]"
puts "FLOW_DRCWHY [drc listall why]"
extract all
ext2spice hierarchy on
ext2spice scale off
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice format ngspice
ext2spice -o {cell}.spice
ext2spice lvs
ext2spice scale off
ext2spice -o {cell}_lvs.spice
quit -noprompt
"""
    p = os.path.join(cell_dir, f"_{cell}_flow.tcl")
    open(p, "w").write(tcl)
    r = subprocess.run(["magic", "-dnull", "-noconsole", os.path.basename(p)], cwd=cell_dir,
                       capture_output=True, text=True, timeout=600)
    return r.stdout + r.stderr


def parse_devices(spice_text):
    """Return list of (name, d, g, s, b, model, params) for M lines (flattened continuation)."""
    lines = []
    for raw in spice_text.splitlines():
        if raw.startswith("+") and lines:
            lines[-1] += " " + raw[1:]
        else:
            lines.append(raw)
    devs = []
    for ln in lines:
        t = ln.split()
        if t and t[0][0] in "Mm" and len(t) >= 6:
            devs.append((t[0], t[1], t[2], t[3], t[4], t[5], " ".join(t[6:])))
    return devs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cell_dir")
    ap.add_argument("cell")
    ap.add_argument("--vdd", default="vdd")
    ap.add_argument("--gnd", default="gnd")
    a = ap.parse_args()
    cell_dir = os.path.abspath(a.cell_dir)
    out = run_magic(cell_dir, a.cell)
    rep = []
    ok = True
    m = re.search(r"FLOW_DRCCOUNT\s+(\S+)", out)
    drc = m.group(1) if m else "?"
    why = re.search(r"FLOW_DRCWHY\s*(.*)", out)
    rep.append(f"DRC count: {drc}")
    if drc != "0":
        ok = False
        rep.append(f"DRC why: {why.group(1) if why else '?'}")
    sp_path = os.path.join(cell_dir, f"{a.cell}.spice")
    if not os.path.exists(sp_path):
        rep.append("ERROR: no extracted netlist\n" + out[-2000:])
        print("\n".join(rep)); sys.exit(2)
    sp = open(sp_path).read()
    if re.search(r"(?im)^\s*\.option.*scale", sp):
        ok = False
        rep.append("SCALE CHECK FAILED: netlist contains .option scale (must be real units)")
    bad = []
    for (name, d, g, s_, b, model, params) in parse_devices(sp):
        for key in ("w", "l"):
            mm = re.search(rf"\b{key}=([\d.]+)u\b", params)
            if not mm:
                bad.append(f"{name} {key} not in um: {params[:40]}"); continue
            lam = float(mm.group(1)) / 0.09
            if abs(lam - round(lam)) > 1e-6:
                bad.append(f"{name} {key}={mm.group(1)}u is not a whole number of lambda")
            if key == "l" and round(lam) != 2:
                bad.append(f"{name} L={mm.group(1)}u is not 2 lambda")
    if bad:
        ok = False; rep += ["SIZE CHECK FAILED: " + x for x in bad]
    else:
        rep.append("Units/size check: real units, all W multiples of lambda, all L = 2 lambda OK")
    pex = re.sub(r"\bpfet\b", "CMOSP", re.sub(r"\bnfet\b", "CMOSN", sp))
    # .global in an included netlist would merge every block's vdd into one node (breaks supply
    # splitting for power): remove it. Rename the top subckt to <cell>_pex so it never clashes
    # with the schematic subckt of the same name.
    pex = re.sub(r"(?im)^\s*\.global.*\n", "", pex)
    pex = re.sub(rf"(?im)^(\.subckt\s+){re.escape(a.cell)}\b", rf"\g<1>{a.cell}_pex", pex)
    pex = re.sub(rf"(?im)^(\.ends)\s+{re.escape(a.cell)}\b", r"\g<1>", pex)
    open(os.path.join(cell_dir, f"{a.cell}_pex.sp"), "w").write(pex)
    rep.append(f"Simulation netlist: {a.cell}_pex.sp (top subckt {a.cell}_pex, no .global)")
    lvs_path = os.path.join(cell_dir, f"{a.cell}_lvs.spice")
    if os.path.exists(lvs_path):
        lv = open(lvs_path).read()
        lv = re.sub(r"\bpfet\b", "CMOSP", re.sub(r"\bnfet\b", "CMOSN", lv))
        lv = re.sub(r"(?im)^\s*\.global.*\n", "", lv)
        open(lvs_path, "w").write(lv)
    devs = parse_devices(sp)
    n_n = n_p = 0
    for (name, d, g, s, b, model, params) in devs:
        if model == "nfet":
            n_n += 1
            if b.lower() not in GND_ALIASES | {a.gnd.lower()}:
                ok = False; rep.append(f"BULK FAIL: {name} nfet bulk = {b}")
        elif model == "pfet":
            n_p += 1
            if b.lower() != a.vdd.lower():
                ok = False; rep.append(f"BULK FAIL: {name} pfet bulk = {b} (expected {a.vdd})")
    rep.append(f"Devices: {n_n} nfet, {n_p} pfet (all bulks checked)")
    caps = len(re.findall(r"^C\S*\s", sp, re.M))
    rep.append(f"Parasitic capacitors in netlist: {caps}")
    rep.append("RESULT: " + ("PASS" if ok else "FAIL"))
    txt = "\n".join(rep)
    open(os.path.join(cell_dir, f"{a.cell}_flow_report.txt"), "w").write(txt + "\n")
    print(txt)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
