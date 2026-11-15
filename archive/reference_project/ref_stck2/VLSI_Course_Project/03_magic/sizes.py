#!/usr/bin/env python3
"""Final sizing (STATE.md D-17, first called D-M4-5): a gate made k times wider is k identical copies of its cell in
parallel (same pins). The table is 02_spice/lib/sizes.json, the same one 02_spice/cla/gen_cla_lib.py uses for
02_spice/lib/cla.sp (dff.sp carries the same copies by hand), so the layout and the schematic library match one to one.

    python3 03_magic/sizes.py      checks that every entry of sizes.json appears in 02_spice/lib/{dff,cla}.sp
"""
import json, os, re
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SIZES = json.load(open(os.path.join(ROOT, "02_spice", "lib", "sizes.json")))


def k_of(block, inst):
    return int(SIZES.get(f"{block}.{inst}", 1))


def expand(block, row):
    """layout row [(inst, cell, conn)] -> parallel copies next to their original"""
    out = []
    for inst, cell, conn in row:
        out += [(inst if j == 0 else f"{inst}_{j + 1}", cell, conn) for j in range(k_of(block, inst))]
    return out


if __name__ == "__main__":
    lib = open(os.path.join(ROOT, "02_spice", "lib", "dff.sp")).read() + open(os.path.join(ROOT, "02_spice", "lib", "cla.sp")).read()
    bad = []
    for key, k in SIZES.items():
        blk, inst = key.split(".")
        body = re.search(rf"(?ms)^\.subckt {blk} .*?^\.ends", lib).group(0)
        n = len(re.findall(rf"(?m)^X{inst[1:]}(_\d+)? ", body, re.I))
        if n != k: bad.append(f"{key}: {n} copies in the library, {k} in sizes.json")
    print("sizes.json and 02_spice/lib agree" if not bad else "MISMATCH\n" + "\n".join(bad))
