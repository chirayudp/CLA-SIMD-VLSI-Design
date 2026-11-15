"""Tiny helper for generating MAGIC layouts from Python.

A Cell collects rectangles (layer, x1, y1, x2, y2 in lambda), labels and
subcell uses, and writes a MAGIC Tcl script that paints them. All
coordinates are in lambda (the script runs `snap lambda`).

Usage:
    c = Cell("inv")
    c.rect("ndiffusion", 2, 10, 15, 20)
    c.label("out", "metal1", 13, 30)
    c.write_tcl("inv_gen.tcl", tech_path)   # then: magic -dnull -noconsole inv_gen.tcl
"""
from __future__ import annotations
import os


class Cell:
    def __init__(self, name: str):
        self.name = name
        self.rects: list[tuple[str, int, int, int, int]] = []
        self.labels: list[tuple[str, str, int, int]] = []
        self.uses: list[tuple[str, str, int, int, str]] = []  # (cell, inst, x, y, orient)

    def rect(self, layer: str, x1: int, y1: int, x2: int, y2: int):
        if x2 < x1:
            x1, x2 = x2, x1
        if y2 < y1:
            y1, y2 = y2, y1
        assert x2 > x1 and y2 > y1, f"degenerate rect {layer} {x1},{y1},{x2},{y2}"
        for v in (x1, y1, x2, y2):
            assert float(v).is_integer(), "coordinates must be whole lambda"
        self.rects.append((layer, int(x1), int(y1), int(x2), int(y2)))

    def label(self, text: str, layer: str, x: int, y: int):
        self.labels.append((text, layer, int(x), int(y)))

    def use(self, cell: str, inst: str, x: int, y: int, orient: str = ""):
        """Place a subcell. orient: '' (none), 'sideways' (mirror in x), 'upsidedown' (mirror in y)."""
        self.uses.append((cell, inst, int(x), int(y), orient))

    def tcl(self, tech_path: str, search_paths: list[str] | None = None) -> str:
        L = [f"tech load {tech_path}", "snap lambda"]
        for p in search_paths or []:
            L.append(f"path search +{p}")
        L += [f"load {self.name} -force", "edit", "select top cell", "erase *"]
        for (cell, inst, x, y, orient) in self.uses:
            L.append(f"box {x} {y} {x} {y}")
            L.append(f"getcell {cell} child 0 0")
            L.append(f"identify {inst}")
            if orient == "sideways":
                L.append("sideways")
            elif orient == "upsidedown":
                L.append("upsidedown")
            L.append("select clear")
        for (layer, x1, y1, x2, y2) in self.rects:
            L.append(f"box {x1} {y1} {x2} {y2}")
            L.append(f"paint {layer}")
        for (text, layer, x, y) in self.labels:
            L.append(f"box {x} {y} {x} {y}")
            L.append(f"label {text} c {layer}")
            L.append(f"port make")
        L += ["select top cell", f"save {self.name}"]
        return "\n".join(L) + "\n"

    def write_tcl(self, path: str, tech_path: str, search_paths=None, quit_after=True):
        s = self.tcl(tech_path, search_paths)
        if quit_after:
            s += "quit -noprompt\n"
        with open(path, "w") as f:
            f.write(s)
        return path
