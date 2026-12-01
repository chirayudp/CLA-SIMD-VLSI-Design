#!/usr/bin/env python3
"""Physical Design & Layout Audit Script for Reconfigurable 8-Bit SIMD CLA Adder.

Parses:
  - 01_tech/SCN6M_DEEP.09.tech27 (technology layers, DRC rules, parasitic extract params)
  - 03_magic/cells/*.mag        (all 20 Magic layout files: bboxes, layers, transistors, ports, routing)
  - 03_magic/extracted/*.spice  (all 20 freshly extracted Magic SPICE netlists)
  - 04_postlayout/*_pex.sp      (regenerated PEX netlists for cla4, cla4_reg, cla8, simd8)

Outputs:
  - work/w4_magic/audit_summary.json
  - work/w4_magic/audit_tables.txt
  - Concise stdout summary

Author: Worker-4-Magic (EC2.201 VLSI Design Audit, Chirayu D P 2025102013)
Note: Read-only audit of canonical files; writes ONLY inside work/w4_magic/.
"""

from __future__ import annotations

import json
import math
import os
import re
from collections import defaultdict
from pathlib import Path
from typing import Any

LAMBDA_UM = 0.09  # SCN6M_DEEP.09 (lambda = 0.09 um, drawn Lmin = 2*lambda = 0.18 um)

ALL_20_CELLS = [
    # 10 Leaf cells
    ("inv_5_10", "Leaf"),
    ("inv_10_20", "Leaf"),
    ("nand2", "Leaf"),
    ("nor2", "Leaf"),
    ("aoi21", "Leaf"),
    ("oai21", "Leaf"),
    ("aoi22", "Leaf"),
    ("maj", "Leaf"),
    ("tg_5_10", "Leaf"),
    ("tg_10_20", "Leaf"),
    # 10 Hierarchical cells
    ("cgate", "Hier"),
    ("pg0", "Hier"),
    ("pg", "Hier"),
    ("sum", "Hier"),
    ("carry4", "Hier"),
    ("dff", "Hier"),
    ("cla4", "Hier"),
    ("cla4_reg", "Hier"),
    ("cla8", "Hier"),
    ("simd8", "Hier"),
]

# Magic canonical layer names that map to SCN6M_DEEP types
POWER_NETS = {"vdd", "Vdd", "VDD"}
GROUND_NETS = {"0", "gnd", "Gnd", "GND"}


def find_repo_root() -> Path:
    here = Path(__file__).resolve()
    for parent in [here.parent, *here.parents]:
        if (parent / "03_magic" / "cells").is_dir() and (parent / "01_tech").is_dir():
            return parent
    return Path.cwd()


# ---------------------------------------------------------------------------
# 1. Technology File Parser (01_tech/SCN6M_DEEP.09.tech27)
# ---------------------------------------------------------------------------

def parse_tech_file(tech_path: Path) -> dict[str, Any]:
    lines = tech_path.read_text(encoding="utf-8", errors="replace").splitlines()
    section = None
    valid_types: set[str] = set()
    planes: list[str] = []
    contacts: dict[str, list[str]] = {}
    extract_info: dict[str, Any] = {
        "style": None,
        "lambda_cm": None,
        "resist_mohm_sq": {},
        "contact_mohm": {},
        "areacap_af_per_l2": {},
        "sidewall_af_per_l": {},
        "overlap_af_per_l2": {},
    }
    drc_rules_count = 0
    key_drc_rules: list[str] = []

    # Join backslash-continued lines for drc/extract
    joined: list[str] = []
    buf = ""
    for raw in lines:
        s = raw.strip()
        if not s or s.startswith("#"):
            if buf:
                joined.append(buf)
                buf = ""
            continue
        if s.endswith("\\"):
            buf += s[:-1].strip() + " "
        else:
            buf += s
            joined.append(buf)
            buf = ""
    if buf:
        joined.append(buf)

    for line in joined:
        toks = line.split()
        if not toks:
            continue
        head = toks[0]
        if head in {"planes", "types", "contact", "drc", "extract"} and len(toks) == 1:
            section = head
            continue
        if head == "end" and len(toks) == 1:
            section = None
            continue

        if section == "planes":
            for alias in toks[0].split(","):
                planes.append(alias)
        elif section == "types" and len(toks) >= 2:
            for alias in ",".join(toks[1:]).split(","):
                if alias:
                    valid_types.add(alias)
        elif section == "contact" and len(toks) >= 3:
            contacts[toks[0]] = toks[1:]
            valid_types.add(toks[0])
        elif section == "drc":
            if head in {"width", "spacing", "edge4way", "area", "exact_overlap"}:
                drc_rules_count += 1
                if any(k in line for k in (
                    "Mosis #1.1", "Mosis #2.1", "Mosis #2.2", "Mosis #2.3)", "Mosis #2.4)",
                    "Mosis #3.1", "Mosis #3.2)", "Mosis #3.3", "Mosis #3.4",
                    "Mosis #5.1", "Mosis #6.1", "Mosis #7.1", "Mosis #7.2",
                    "Mosis #8.1", "Mosis #9.1", "Mosis #9.2", "Mosis #14.1",
                    "Mosis #15.1", "Mosis #15.2", "Mosis #21.3", "Mosis #22.1", "Mosis #22.2",
                )):
                    if len(key_drc_rules) < 30:
                        key_drc_rules.append(line)
        elif section == "extract":
            if head == "style":
                extract_info["style"] = " ".join(toks[1:])
            elif head == "lambda" and len(toks) >= 2:
                try:
                    extract_info["lambda_cm"] = float(toks[1])
                except ValueError:
                    pass
            elif head == "resist" and len(toks) >= 3:
                try:
                    extract_info["resist_mohm_sq"][toks[1]] = float(toks[2])
                except ValueError:
                    pass
            elif head == "contact" and len(toks) >= 4:
                try:
                    extract_info["contact_mohm"][toks[1]] = {"size": int(toks[2]), "mohm": float(toks[3])}
                except ValueError:
                    pass
            elif head == "areacap" and len(toks) >= 3:
                m = re.match(r"([-+]?\d*\.?\d+)", toks[2])
                if m:
                    extract_info["areacap_af_per_l2"][toks[1]] = float(m.group(1))
            elif head == "sidewall" and len(toks) >= 6:
                m = re.match(r"([-+]?\d*\.?\d+)", toks[5])
                if m:
                    extract_info["sidewall_af_per_l"][toks[1]] = float(m.group(1))
            elif head == "overlap" and len(toks) >= 4:
                m = re.match(r"([-+]?\d*\.?\d+)", toks[3])
                if m:
                    extract_info["overlap_af_per_l2"][f"{toks[1]} -> {toks[2]}"] = float(m.group(1))

    return {
        "planes": planes,
        "valid_types_count": len(valid_types),
        "valid_types": valid_types,
        "contacts": contacts,
        "drc_rules_count": drc_rules_count,
        "key_drc_rules": key_drc_rules,
        "extract": extract_info,
    }


# ---------------------------------------------------------------------------
# 2. Magic .mag Parser
# ---------------------------------------------------------------------------

def parse_mag_file(mag_path: Path) -> dict[str, Any]:
    lines = mag_path.read_text(encoding="utf-8", errors="replace").splitlines()
    tech = None
    timestamp = None
    section = None
    rects_by_layer: dict[str, list[tuple[int, int, int, int]]] = defaultdict(list)
    uses: list[dict[str, Any]] = []
    labels: list[dict[str, Any]] = []
    cur_use: dict[str, Any] | None = None
    last_label: dict[str, Any] | None = None

    for raw in lines:
        s = raw.strip()
        if not s:
            continue
        if s.startswith("tech "):
            tech = s.split(maxsplit=1)[1]
            continue
        if s.startswith("timestamp ") and cur_use is None:
            timestamp = int(s.split()[1])
            continue
        if s.startswith("<< ") and s.endswith(" >>"):
            cur_use = None
            section = s[3:-3].strip()
            continue
        if s.startswith("use "):
            parts = s.split()
            cur_use = {
                "cell": parts[1],
                "inst": parts[2] if len(parts) > 2 else "",
                "transform": (1, 0, 0, 0, 1, 0),
                "box": None,
            }
            uses.append(cur_use)
            section = None
            continue
        if cur_use is not None:
            if s.startswith("transform "):
                cur_use["transform"] = tuple(int(v) for v in s.split()[1:7])
            elif s.startswith("box "):
                cur_use["box"] = tuple(int(v) for v in s.split()[1:5])
            continue

        if section == "labels":
            if s.startswith("rlabel "):
                parts = s.split()
                # rlabel layer x1 y1 x2 y2 orient text...
                lbl = {
                    "layer": parts[1],
                    "coords": (int(parts[2]), int(parts[3]), int(parts[4]), int(parts[5])),
                    "orient": int(parts[6]),
                    "name": " ".join(parts[7:]),
                    "is_port": False,
                    "port_num": None,
                    "port_dirs": None,
                }
                labels.append(lbl)
                last_label = lbl
            elif s.startswith("port ") and last_label is not None:
                parts = s.split()
                last_label["is_port"] = True
                last_label["port_num"] = int(parts[1]) if len(parts) > 1 else None
                last_label["port_dirs"] = parts[2] if len(parts) > 2 else None
            continue

        if section is not None and s.startswith("rect "):
            coords = tuple(int(v) for v in s.split()[1:5])
            rects_by_layer[section].append(coords)

    return {
        "name": mag_path.stem,
        "tech": tech,
        "timestamp": timestamp,
        "rects_by_layer": dict(rects_by_layer),
        "uses": uses,
        "labels": labels,
    }


def apply_transform(t: tuple[int, int, int, int, int, int], box: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
    a, b, c, d, e, f = t
    x1, y1, x2, y2 = box
    pts = [
        (a * x1 + b * y1 + c, d * x1 + e * y1 + f),
        (a * x2 + b * y1 + c, d * x2 + e * y1 + f),
        (a * x1 + b * y2 + c, d * x1 + e * y2 + f),
        (a * x2 + b * y2 + c, d * x2 + e * y2 + f),
    ]
    xs = [p[0] for p in pts]
    ys = [p[1] for p in pts]
    return (min(xs), min(ys), max(xs), max(ys))


def union_bbox(boxes: list[tuple[int, int, int, int]]) -> tuple[int, int, int, int] | None:
    if not boxes:
        return None
    return (
        min(b[0] for b in boxes),
        min(b[1] for b in boxes),
        max(b[2] for b in boxes),
        max(b[3] for b in boxes),
    )


def compute_full_bbox(cell_name: str, mag_db: dict[str, dict[str, Any]], memo: dict[str, tuple[int, int, int, int]]) -> tuple[int, int, int, int]:
    if cell_name in memo:
        return memo[cell_name]
    cell = mag_db[cell_name]
    boxes: list[tuple[int, int, int, int]] = []
    for layer, rects in cell["rects_by_layer"].items():
        if layer == "checkpaint":
            continue
        boxes.extend(rects)
    for u in cell["uses"]:
        sub_box = compute_full_bbox(u["cell"], mag_db, memo)
        boxes.append(apply_transform(u["transform"], sub_box))
    res = union_bbox(boxes) or (0, 0, 0, 0)
    memo[cell_name] = res
    return res


def compute_core_bbox(cell_name: str, mag_db: dict[str, dict[str, Any]]) -> tuple[int, int, int, int]:
    """Core silicon/active-row bbox (excluding overhanging M1 power-strap ears/top M3/M4 routing)."""
    cell = mag_db[cell_name]
    if not cell["uses"]:
        # Leaf cell: nwell + metal1 VDD/GND rails give exact standard-cell frame (0..W, 0..79)
        boxes = []
        for layer, rects in cell["rects_by_layer"].items():
            if layer != "checkpaint":
                boxes.extend(rects)
        return union_bbox(boxes) or (0, 0, 0, 0)
    boxes = [apply_transform(u["transform"], u["box"]) for u in cell["uses"] if u["box"] is not None]
    return union_bbox(boxes) or compute_full_bbox(cell_name, mag_db, {})


def collect_recursive_layers(cell_name: str, mag_db: dict[str, dict[str, Any]]) -> set[str]:
    cell = mag_db[cell_name]
    layers = {k for k in cell["rects_by_layer"].keys() if k != "checkpaint"}
    for u in cell["uses"]:
        layers |= collect_recursive_layers(u["cell"], mag_db)
    return layers


def rect_touch_or_overlap(r1: tuple[int, int, int, int], r2: tuple[int, int, int, int]) -> bool:
    x1, y1, x2, y2 = r1
    a1, b1, a2, b2 = r2
    ox = min(x2, a2) - max(x1, a1)
    oy = min(y2, b2) - max(y1, b1)
    return (ox > 0 and oy >= 0) or (ox >= 0 and oy > 0)


def point_in_rect(px: int, py: int, r: tuple[int, int, int, int]) -> bool:
    return r[0] <= px <= r[2] and r[1] <= py <= r[3]


def trace_top_routing(cell_name: str, mag_db: dict[str, dict[str, Any]]) -> dict[str, Any]:
    """Trace top-level M2/M3/M4 interconnect wirelength, vias, and M1-rail overlap per labeled signal."""
    cell = mag_db[cell_name]
    rbl = cell["rects_by_layer"]
    nodes: list[tuple[str, tuple[int, int, int, int]]] = []
    idx_by_layer: dict[str, list[int]] = defaultdict(list)

    for layer in ("metal1", "metal2", "metal3", "metal4", "m2contact", "m3contact", "m4contact"):
        for r in rbl.get(layer, []):
            idx = len(nodes)
            nodes.append((layer, r))
            idx_by_layer[layer].append(idx)

    parent = list(range(len(nodes)))

    def find(x: int) -> int:
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def union(a: int, b: int) -> None:
        ra, rb = find(a), find(b)
        if ra != rb:
            parent[ra] = rb

    def connect_layers(l1: str, l2: str) -> None:
        i1s = idx_by_layer.get(l1, [])
        i2s = idx_by_layer.get(l2, [])
        same = l1 == l2
        for pos, i in enumerate(i1s):
            r1 = nodes[i][1]
            start = pos + 1 if same else 0
            for j in i2s[start:]:
                if rect_touch_or_overlap(r1, nodes[j][1]):
                    union(i, j)

    for lyr in ("metal2", "metal3", "metal4", "m2contact", "m3contact", "m4contact"):
        connect_layers(lyr, lyr)
    # Do NOT connect metal1-to-metal1 globally (VDD/GND rails stay separate), only via m2contact if used
    connect_layers("m2contact", "metal1")
    connect_layers("m2contact", "metal2")
    connect_layers("m3contact", "metal2")
    connect_layers("m3contact", "metal3")
    connect_layers("m4contact", "metal3")
    connect_layers("m4contact", "metal4")

    # Map labels to connected components (only M2/M3/M4 routing labels)
    comp_names: dict[int, list[str]] = defaultdict(list)
    for lbl in cell["labels"]:
        if lbl["name"] in POWER_NETS or lbl["name"] in GROUND_NETS:
            continue
        if lbl["layer"] not in {"metal2", "metal3", "metal4", "m2contact", "m3contact", "m4contact"}:
            continue
        lx1, ly1, lx2, ly2 = lbl["coords"]
        cx, cy = (lx1 + lx2) // 2, (ly1 + ly2) // 2
        for idx in idx_by_layer.get(lbl["layer"], []):
            if point_in_rect(cx, cy, nodes[idx][1]):
                comp_names[find(idx)].append(lbl["name"])
                break

    m1_rails = rbl.get("metal1", [])
    net_stats: dict[str, dict[str, Any]] = {}
    for root, names in comp_names.items():
        # Pick primary canonical name (prefer port names if any)
        net = names[0]
        m2_len = m3_len = m4_len = 0
        m3_vias = m4_vias = 0
        m1_overlap_area_l2 = 0
        for idx, (lyr, r) in enumerate(nodes):
            if find(idx) != root:
                continue
            dx, dy = r[2] - r[0], r[3] - r[1]
            seg_len = max(dx, dy)
            if lyr == "metal2":
                m2_len += seg_len
            elif lyr == "metal3":
                m3_len += seg_len
            elif lyr == "metal4":
                m4_len += seg_len
            elif lyr == "m3contact":
                m3_vias += 1
            elif lyr == "m4contact":
                m4_vias += 1

            if lyr in {"metal2", "metal3", "metal4"}:
                for mr in m1_rails:
                    ox = max(0, min(r[2], mr[2]) - max(r[0], mr[0]))
                    oy = max(0, min(r[3], mr[3]) - max(r[1], mr[1]))
                    m1_overlap_area_l2 += ox * oy

        tot_len_l = m2_len + m3_len + m4_len
        net_stats[net] = {
            "aliases": sorted(set(names)),
            "m2_lambda": m2_len,
            "m3_lambda": m3_len,
            "m4_lambda": m4_len,
            "total_lambda": tot_len_l,
            "total_um": round(tot_len_l * LAMBDA_UM, 3),
            "m3_vias": m3_vias,
            "m4_vias": m4_vias,
            "m1_rail_overlap_um2": round(m1_overlap_area_l2 * (LAMBDA_UM ** 2), 3),
        }

    return net_stats


def audit_leaf_cell(cell: dict[str, Any]) -> dict[str, Any]:
    rbl = cell["rects_by_layer"]
    fets = []
    for ftype, layer in (("NMOS", "ntransistor"), ("PMOS", "ptransistor")):
        for r in rbl.get(layer, []):
            dx, dy = r[2] - r[0], r[3] - r[1]
            l_lam = min(dx, dy)
            w_lam = max(dx, dy)
            fets.append({
                "type": ftype,
                "w_lambda": w_lam,
                "l_lambda": l_lam,
                "w_um": round(w_lam * LAMBDA_UM, 3),
                "l_um": round(l_lam * LAMBDA_UM, 3),
            })

    nwells = rbl.get("nwell", [])
    n_ties = rbl.get("nsubstratencontact", [])
    p_ties = rbl.get("psubstratepcontact", [])

    def inside_any(r: tuple[int, int, int, int], containers: list[tuple[int, int, int, int]]) -> bool:
        return any(c[0] <= r[0] and c[1] <= r[1] and r[2] <= c[2] and r[3] <= c[3] for c in containers)

    vdd_in_nwell = bool(n_ties) and all(inside_any(t, nwells) for t in n_ties)
    gnd_outside_nwell = bool(p_ties) and all(
        not any(
            min(t[2], nw[2]) > max(t[0], nw[0]) and min(t[3], nw[3]) > max(t[1], nw[1])
            for nw in nwells
        )
        for t in p_ties
    )
    lbl_map = {l["name"]: l for l in cell["labels"]}
    has_vdd_tie_lbl = "vdd" in lbl_map and lbl_map["vdd"]["layer"] == "nsubstratencontact"
    has_gnd_tie_lbl = "gnd" in lbl_map and lbl_map["gnd"]["layer"] == "psubstratepcontact"

    return {
        "nmos_count": sum(1 for f in fets if f["type"] == "NMOS"),
        "pmos_count": sum(1 for f in fets if f["type"] == "PMOS"),
        "total_fets": len(fets),
        "nmos_widths_lambda": sorted({f["w_lambda"] for f in fets if f["type"] == "NMOS"}),
        "pmos_widths_lambda": sorted({f["w_lambda"] for f in fets if f["type"] == "PMOS"}),
        "lengths_lambda": sorted({f["l_lambda"] for f in fets}),
        "nwell_count": len(nwells),
        "nwell_ties": len(n_ties),
        "psub_ties": len(p_ties),
        "body_ties_ok": bool(vdd_in_nwell and gnd_outside_nwell and has_vdd_tie_lbl and has_gnd_tie_lbl),
    }


# ---------------------------------------------------------------------------
# 3. SPICE Extracted & PEX Netlist Parser
# ---------------------------------------------------------------------------

SCALE_TO_FF = {
    "af": 1e-3,
    "a": 1e-3,
    "ff": 1.0,
    "f": 1.0,
    "pf": 1e3,
    "p": 1e3,
    "nf": 1e6,
    "n": 1e6,
    "uf": 1e9,
    "u": 1e9,
    "mf": 1e12,
    "m": 1e12,
}


def parse_cap_ff(tok: str) -> float:
    m = re.match(r"^([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)([a-zA-Z]*)$", tok.strip())
    if not m:
        raise ValueError(f"Unrecognized capacitance token: {tok}")
    val = float(m.group(1))
    unit = m.group(2).lower()
    if not unit:
        return val * 1e15  # Farads -> fF
    if unit in SCALE_TO_FF:
        return val * SCALE_TO_FF[unit]
    raise ValueError(f"Unrecognized capacitance unit in {tok}")


def parse_length_um(tok: str) -> float:
    m = re.match(r"^([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)([a-zA-Z]*)$", tok.strip())
    if not m:
        return 0.0
    val = float(m.group(1))
    unit = m.group(2).lower()
    if unit == "u":
        return val
    if unit == "n":
        return val * 1e-3
    if unit == "m":
        return val * 1e3
    if not unit:
        return val * 1e6
    return val


def parse_spice_subckts(spice_path: Path) -> tuple[dict[str, dict[str, Any]], str | None]:
    raw_lines = spice_path.read_text(encoding="utf-8", errors="replace").splitlines()
    lines: list[str] = []
    for raw in raw_lines:
        s = raw.strip()
        if not s or s.startswith("*"):
            continue
        if s.startswith("+") and lines:
            lines[-1] += " " + s[1:].strip()
        else:
            lines.append(s)

    subckts: dict[str, dict[str, Any]] = {}
    last_subckt: str | None = None
    cur: dict[str, Any] | None = None

    for line in lines:
        low = line.lower()
        if low.startswith(".subckt "):
            toks = line.split()
            name = toks[1]
            ports = toks[2:]
            cur = {"name": name, "ports": ports, "mosfets": [], "insts": [], "caps": []}
            subckts[name] = cur
            last_subckt = name
        elif low.startswith(".ends"):
            cur = None
        elif cur is not None:
            ch = line[0].upper()
            toks = line.split()
            if ch == "M" and len(toks) >= 6:
                d, g, s_node, b, model = toks[1], toks[2], toks[3], toks[4], toks[5]
                params = {}
                for kv in toks[6:]:
                    if "=" in kv:
                        k, v = kv.split("=", 1)
                        params[k.lower()] = v
                w_um = parse_length_um(params.get("w", "0"))
                l_um = parse_length_um(params.get("l", "0"))
                cur["mosfets"].append({
                    "name": toks[0],
                    "d": d,
                    "g": g,
                    "s": s_node,
                    "b": b,
                    "model": model,
                    "w_um": w_um,
                    "l_um": l_um,
                })
            elif ch == "X" and len(toks) >= 3:
                args = [t for t in toks[1:] if "=" not in t]
                child_type = args[-1]
                conns = args[:-1]
                cur["insts"].append({"name": toks[0], "child": child_type, "conns": conns})
            elif ch == "C" and len(toks) >= 4:
                cur["caps"].append((toks[1], toks[2], parse_cap_ff(toks[3])))

    return subckts, last_subckt


def count_spice_devices_recursive(subckt_name: str, subckts: dict[str, dict[str, Any]]) -> dict[str, Any]:
    sc = subckts[subckt_name]
    nmos = pmos = 0
    wn_um = wp_um = 0.0
    for m in sc["mosfets"]:
        mod = m["model"].lower()
        if mod in {"nfet", "cmosn", "nmos"}:
            nmos += 1
            wn_um += m["w_um"]
        else:
            pmos += 1
            wp_um += m["w_um"]
    for inst in sc["insts"]:
        sub = count_spice_devices_recursive(inst["child"], subckts)
        nmos += sub["nmos"]
        pmos += sub["pmos"]
        wn_um += sub["wn_um"]
        wp_um += sub["wp_um"]
    return {
        "nmos": nmos,
        "pmos": pmos,
        "total": nmos + pmos,
        "wn_um": wn_um,
        "wp_um": wp_um,
    }


def analyze_pex_capacitances(subckt_name: str, subckts: dict[str, dict[str, Any]]) -> dict[str, Any]:
    """Compute top-level routing C, hierarchical total C, coupling partners, and gate/diff fanout per net."""
    top = subckts[subckt_name]

    def new_bucket() -> dict[str, Any]:
        return {
            "c_total_ff": 0.0,
            "c_gnd_ff": 0.0,
            "c_vdd_ff": 0.0,
            "c_cpl_ff": 0.0,
            "cpl_partners": defaultdict(float),
        }

    top_caps: dict[str, dict[str, Any]] = defaultdict(new_bucket)
    hier_caps: dict[str, dict[str, Any]] = defaultdict(new_bucket)
    fanout: dict[str, dict[str, Any]] = defaultdict(lambda: {"gates": 0, "gate_w_um": 0.0, "diffs": 0})

    def is_pg(n: str) -> bool:
        return n in POWER_NETS or n in GROUND_NETS

    def record_cap(store: dict[str, dict[str, Any]], n1: str, n2: str, c_ff: float) -> None:
        if is_pg(n1) and is_pg(n2):
            return
        for src, dst in ((n1, n2), (n2, n1)):
            if is_pg(src):
                continue
            b = store[src]
            b["c_total_ff"] += c_ff
            if dst in GROUND_NETS:
                b["c_gnd_ff"] += c_ff
            elif dst in POWER_NETS:
                b["c_vdd_ff"] += c_ff
            else:
                b["c_cpl_ff"] += c_ff
                b["cpl_partners"][dst] += c_ff

    # Top-level caps only
    for n1, n2, c_ff in top["caps"]:
        record_cap(top_caps, n1, n2, c_ff)

    # Full hierarchical traversal
    def walk(sc_name: str, port_map: dict[str, str], prefix: str) -> None:
        sc = subckts[sc_name]

        def resolve(node: str) -> str:
            if node in port_map:
                return port_map[node]
            if node in GROUND_NETS:
                return "Gnd"
            if node in POWER_NETS:
                return "vdd"
            return f"{prefix}/{node}" if prefix else node

        for n1, n2, c_ff in sc["caps"]:
            record_cap(hier_caps, resolve(n1), resolve(n2), c_ff)

        for m in sc["mosfets"]:
            gn = resolve(m["g"])
            if not is_pg(gn):
                fanout[gn]["gates"] += 1
                fanout[gn]["gate_w_um"] += m["w_um"]
            for dn in (resolve(m["d"]), resolve(m["s"])):
                if not is_pg(dn):
                    fanout[dn]["diffs"] += 1

        for inst in sc["insts"]:
            child_sc = subckts[inst["child"]]
            child_map = {
                cp: resolve(arg)
                for cp, arg in zip(child_sc["ports"], inst["conns"])
            }
            inst_tag = inst["name"][1:] if inst["name"].startswith("X") else inst["name"]
            new_prefix = f"{prefix}/{inst_tag}" if prefix else inst_tag
            walk(inst["child"], child_map, new_prefix)

    identity_map = {p: p for p in top["ports"]}
    walk(subckt_name, identity_map, "")

    # Summarize nets cleanly (prioritize top-level nets, plus top internal hierarchical nets)
    all_nets = set(hier_caps.keys()) | set(top_caps.keys()) | set(fanout.keys())
    rows = []
    for net in sorted(all_nets):
        hc = hier_caps[net]
        tc = top_caps[net]
        fo = fanout[net]
        top_partners = sorted(hc["cpl_partners"].items(), key=lambda kv: -abs(kv[1]))[:4]
        rows.append({
            "net": net,
            "is_top_signal": "/" not in net and net not in top["ports"] or net in top["ports"],
            "is_port": net in top["ports"],
            "hier_total_ff": round(hc["c_total_ff"], 3),
            "hier_gnd_ff": round(hc["c_gnd_ff"], 3),
            "hier_vdd_ff": round(hc["c_vdd_ff"], 3),
            "hier_cpl_ff": round(hc["c_cpl_ff"], 3),
            "top_total_ff": round(tc["c_total_ff"], 3),
            "top_gnd_ff": round(tc["c_gnd_ff"], 3),
            "top_vdd_ff": round(tc["c_vdd_ff"], 3),
            "top_cpl_ff": round(tc["c_cpl_ff"], 3),
            "gate_fanout": fo["gates"],
            "gate_w_um": round(fo["gate_w_um"], 3),
            "diff_fanout": fo["diffs"],
            "top_cpl_partners": [[p, round(v, 3)] for p, v in top_partners],
        })

    rows.sort(key=lambda r: -r["hier_total_ff"])

    # Compute total signal cap and power-rail Gnd cap
    total_vdd_gnd_ff = 0.0
    for sc_caps_src in [top]:
        pass
    # Also compute total vdd-to-Gnd cap across whole hierarchy
    def sum_pg_cap(sc_name: str) -> float:
        sc = subckts[sc_name]
        s = sum(c for n1, n2, c in sc["caps"] if is_pg(n1) and is_pg(n2))
        for inst in sc["insts"]:
            s += sum_pg_cap(inst["child"])
        return s

    total_vdd_gnd_ff = round(sum_pg_cap(subckt_name), 3)

    return {
        "subckt": subckt_name,
        "ports": [p for p in top["ports"] if not is_pg(p)],
        "total_pg_cap_ff": total_vdd_gnd_ff,
        "net_count": len(rows),
        "nets": rows,
    }


# ---------------------------------------------------------------------------
# 4. Main Audit & Report Generation
# ---------------------------------------------------------------------------

def main() -> None:
    root = find_repo_root()
    out_dir = root / "work" / "w4_magic"
    out_dir.mkdir(parents=True, exist_ok=True)

    tech_path = root / "01_tech" / "SCN6M_DEEP.09.tech27"
    tech_info = parse_tech_file(tech_path)

    # Load all 20 .mag cells
    mag_db: dict[str, dict[str, Any]] = {}
    for cell_name, _ in ALL_20_CELLS:
        mag_db[cell_name] = parse_mag_file(root / "03_magic" / "cells" / f"{cell_name}.mag")

    bbox_memo: dict[str, tuple[int, int, int, int]] = {}
    cell_rows: list[dict[str, Any]] = []

    for cell_name, cat in ALL_20_CELLS:
        mag = mag_db[cell_name]
        full_bb = compute_full_bbox(cell_name, mag_db, bbox_memo)
        core_bb = compute_core_bbox(cell_name, mag_db)

        fw_l, fh_l = full_bb[2] - full_bb[0], full_bb[3] - full_bb[1]
        cw_l, ch_l = core_bb[2] - core_bb[0], core_bb[3] - core_bb[1]
        fw_um, fh_um = round(fw_l * LAMBDA_UM, 3), round(fh_l * LAMBDA_UM, 3)
        cw_um, ch_um = round(cw_l * LAMBDA_UM, 3), round(ch_l * LAMBDA_UM, 3)

        layers_used = sorted(collect_recursive_layers(cell_name, mag_db))
        unknown_layers = [l for l in layers_used if l not in tech_info["valid_types"]]

        # Parse extracted SPICE
        ext_path = root / "03_magic" / "extracted" / f"{cell_name}.spice"
        ext_subckts, ext_top = parse_spice_subckts(ext_path)
        dev_info = count_spice_devices_recursive(ext_top, ext_subckts) if ext_top else {}

        ports_mag = [l["name"] for l in sorted(
            (lb for lb in mag["labels"] if lb["is_port"]),
            key=lambda x: x["port_num"] or 0,
        )]
        internal_labels = sorted({l["name"] for l in mag["labels"] if not l["is_port"]})

        leaf_info = audit_leaf_cell(mag) if cat == "Leaf" else None
        routing_info = trace_top_routing(cell_name, mag_db) if cat == "Hier" else {}

        cell_rows.append({
            "cell": cell_name,
            "category": cat,
            "tech": mag["tech"],
            "full_bbox_lambda": list(full_bb),
            "full_w_lambda": fw_l,
            "full_h_lambda": fh_l,
            "full_w_um": fw_um,
            "full_h_um": fh_um,
            "full_area_um2": round(fw_um * fh_um, 3),
            "core_bbox_lambda": list(core_bb),
            "core_w_lambda": cw_l,
            "core_h_lambda": ch_l,
            "core_w_um": cw_um,
            "core_h_um": ch_um,
            "core_area_um2": round(cw_um * ch_um, 3),
            "layers_used": layers_used,
            "unknown_layers": unknown_layers,
            "ports": ports_mag,
            "port_count": len(ports_mag),
            "internal_label_count": len(internal_labels),
            "subcell_instances": len(mag["uses"]),
            "spice_nmos": dev_info.get("nmos", 0),
            "spice_pmos": dev_info.get("pmos", 0),
            "spice_total_fets": dev_info.get("total", 0),
            "total_wn_um": round(dev_info.get("wn_um", 0.0), 3),
            "total_wp_um": round(dev_info.get("wp_um", 0.0), 3),
            "leaf_audit": leaf_info,
            "top_routing": routing_info,
        })

    # Parse 4 postlayout PEX netlists
    pex_targets = ["cla4", "cla4_reg", "cla8", "simd8"]
    pex_analysis: dict[str, Any] = {}
    for target in pex_targets:
        pex_path = root / "04_postlayout" / f"{target}_pex.sp"
        subckts, top_name = parse_spice_subckts(pex_path)
        assert top_name is not None, f"Missing top subckt in {pex_path}"
        pex_analysis[target] = analyze_pex_capacitances(top_name, subckts)
        pex_analysis[target]["devices"] = count_spice_devices_recursive(top_name, subckts)

    # Save JSON
    summary_json = {
        "lambda_um": LAMBDA_UM,
        "tech": {
            "valid_types_count": tech_info["valid_types_count"],
            "drc_rules_count": tech_info["drc_rules_count"],
            "extract": tech_info["extract"],
        },
        "cells": cell_rows,
        "pex": pex_analysis,
    }
    (out_dir / "audit_summary.json").write_text(json.dumps(summary_json, indent=2), encoding="utf-8")

    # Format human-readable tables
    lines: list[str] = []
    lines.append("=" * 100)
    lines.append("MAGIC & PHYSICAL DESIGN AUDIT REPORT (GENERATED BY audit_magic.py)")
    lines.append("=" * 100)
    lines.append(f"Tech file: 01_tech/SCN6M_DEEP.09.tech27 | extract style: {tech_info['extract']['style']}")
    lines.append(f"Lambda: {LAMBDA_UM} um (tech extract lambda={tech_info['extract']['lambda_cm']} centimicrons) | DRC rules: {tech_info['drc_rules_count']}")
    lines.append("")
    lines.append("1. ALL 20 CELLS: DIMENSIONS, AREA, TRANSISTORS, PORTS & BODY-TIE VERIFICATION")
    lines.append("-" * 100)
    hdr = f"{'Cell':<12} {'Cat':<4} {'Core (WxH lam)':<16} {'Full (WxH lam)':<16} {'Core (um x um)':<16} {'Area(um2)':>9} {'Fets(N+P)':>11} {'Ports':>5} {'BodyTie':>7}"
    lines.append(hdr)
    lines.append("-" * len(hdr))
    for c in cell_rows:
        core_l = f"{c['core_w_lambda']}x{c['core_h_lambda']}"
        full_l = f"{c['full_w_lambda']}x{c['full_h_lambda']}"
        core_u = f"{c['core_w_um']:.2f}x{c['core_h_um']:.2f}"
        fets = f"{c['spice_total_fets']}({c['spice_nmos']}+{c['spice_pmos']})"
        bt = "OK" if (c["leaf_audit"] and c["leaf_audit"]["body_ties_ok"]) else ("Hier" if c["category"] == "Hier" else "FAIL")
        lines.append(
            f"{c['cell']:<12} {c['category']:<4} {core_l:<16} {full_l:<16} {core_u:<16} "
            f"{c['core_area_um2']:>9.2f} {fets:>11} {c['port_count']:>5} {bt:>7}"
        )

    lines.append("")
    lines.append("2. LEAF CELL TRANSISTOR SIZES & TECHNOLOGY LAYER CHECK")
    lines.append("-" * 100)
    for c in cell_rows:
        if c["leaf_audit"]:
            la = c["leaf_audit"]
            lines.append(
                f"  {c['cell']:<10}: NMOS W={la['nmos_widths_lambda']}L, PMOS W={la['pmos_widths_lambda']}L, "
                f"L={la['lengths_lambda']}L | unknown_layers={c['unknown_layers']} | ports={c['ports']}"
            )

    lines.append("")
    lines.append("3. TOP-LEVEL ROUTING WIRELENGTH & M1-RAIL OVERLAP (FROM .mag)")
    lines.append("-" * 100)
    for macro in ("carry4", "dff", "cla4", "cla4_reg", "cla8", "simd8"):
        row = next(c for c in cell_rows if c["cell"] == macro)
        rt = row["top_routing"]
        top_nets = sorted(rt.items(), key=lambda kv: -kv[1]["total_lambda"])[:12]
        lines.append(f"[{macro}] Top-level routed nets (top 12 by wirelength):")
        for net, st in top_nets:
            lines.append(
                f"  {net:<10}: total={st['total_lambda']:>4}L ({st['total_um']:>6.2f} um) | "
                f"M2={st['m2_lambda']:>4}L, M3={st['m3_lambda']:>4}L, M4={st['m4_lambda']:>4}L | "
                f"vias(M3c={st['m3_vias']}, M4c={st['m4_vias']}) | M1-rail ovlp={st['m1_rail_overlap_um2']:.2f} um2"
            )

    lines.append("")
    lines.append("4. POST-LAYOUT PEX CAPACITIVE LOADING HOTSPOTS (04_postlayout/*_pex.sp)")
    lines.append("-" * 100)
    for target in pex_targets:
        pa = pex_analysis[target]
        lines.append(f"[{target}_pex] Total vdd-Gnd cap = {pa['total_pg_cap_ff']} fF | Top 18 signal nets by hierarchical C_total:")
        lines.append(
            f"  {'Net':<18} {'HierTot':>8} {'HierGnd':>8} {'HierVdd':>8} {'HierCpl':>8} {'TopTot':>8} "
            f"{'Gates(W_um)':>13} {'Top Coupling Partners'}"
        )
        for n in pa["nets"][:18]:
            gw = f"{n['gate_fanout']}({n['gate_w_um']:.2f})"
            partners = ", ".join(f"{p}:{v:.2f}fF" for p, v in n["top_cpl_partners"][:3])
            lines.append(
                f"  {n['net']:<18} {n['hier_total_ff']:>8.2f} {n['hier_gnd_ff']:>8.2f} {n['hier_vdd_ff']:>8.2f} "
                f"{n['hier_cpl_ff']:>8.2f} {n['top_total_ff']:>8.2f} {gw:>13} {partners}"
            )
        lines.append("")

    report_txt = "\n".join(lines)
    (out_dir / "audit_tables.txt").write_text(report_txt, encoding="utf-8")
    print(report_txt)


if __name__ == "__main__":
    main()
