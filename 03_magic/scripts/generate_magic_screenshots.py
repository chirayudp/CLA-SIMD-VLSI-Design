#!/usr/bin/env python3
"""
Generate genuine Magic XR GUI layout and floorplan screenshots for Chirayu D P (2025102013)
without modifying any .mag geometry, wiring, contacts, or internal cell identifiers.

Uses Xvfb + Magic (-d XR) inside iiith_vlsid_env container + xwd, then decodes the
24-bit BGR XWD framebuffer cleanly into PNG and PDF under 07_figures/06_magic_layouts/.
"""

import os
import struct
import subprocess
import sys
from PIL import Image

REPO_ROOT = "/home/chirayudp/designs/cla_simd_project"
CONTAINER_ROOT = "/foss/designs/cla_simd_project"
OUT_DIR = os.path.join(REPO_ROOT, "07_figures", "06_magic_layouts")
CONTAINER_OUT_DIR = f"{CONTAINER_ROOT}/07_figures/06_magic_layouts"

TARGETS = [
    # (out_stem, cell, mode, grid_lambda, title_id)
    ("B6_inv_5_10", "inv_5_10", "layout", 1, "I.5-layout"),
    ("B6_aoi22", "aoi22", "layout", 1, "I.5-layout"),
    ("B6_dff", "dff", "layout", 5, "I.5-layout"),
    ("B6_cgate", "cgate", "layout", 5, "II.2-layout"),
    ("B6_carry4", "carry4", "layout", 10, "I.5-layout"),
    ("B6_cla4", "cla4", "layout", 20, "I.5-layout"),
    ("B6_cla4_reg", "cla4_reg", "layout", 20, "I.5-layout"),
    ("B6_simd8", "simd8", "layout", 20, "II.1-layout"),
    ("B6_cla4_reg_floorplan", "cla4_reg", "floorplan", 20, "I.7-floorplan"),
    ("B6_simd8_floorplan", "simd8", "floorplan", 20, "II.1-floorplan"),
]


def build_tcl(cell: str, mode: str, grid_l: int, title_id: str) -> str:
    title = f"Chirayu D P-2025102013-{title_id}-{cell}"
    if mode == "floorplan":
        prep = """
expand toggle
unexpand
"""
        dims_tpl = '${w} x ${h} lambda (${wum} x ${hum} um, lambda = 0.09 um), blocks unexpanded, grid __G__ lambda | Ref. layout'
    else:
        prep = f"""
flatten {cell}_flat
load {cell}_flat
"""
        dims_tpl = 'cell ${w} x ${h} lambda (${wum} x ${hum} um), grid __G__ lambda | Ref. layout'

    dims_tpl = dims_tpl.replace("__G__", str(grid_l))

    return f'''set Opts(geometry) 1600x1100+0+0
path search +{CONTAINER_ROOT}/03_magic/cells
load {cell}
select top cell
set bb [box values]
set xmin [lindex $bb 0]
set ymin [lindex $bb 1]
set xmax [lindex $bb 2]
set ymax [lindex $bb 3]
set w [expr {{$xmax - $xmin}}]
set h [expr {{$ymax - $ymin}}]
set wum [format "%.2f" [expr {{$w * 0.09}}]]
set hum [format "%.2f" [expr {{$h * 0.09}}]]
set cx [expr {{($xmin + $xmax) / 2}}]
set tx_off [expr {{$h > 200 ? int($h * 0.045) : ($h > 120 ? 12 : 6)}}]
set pad_x [expr {{$w > 500 ? int($w * 0.03) : 8}}]
set pad_y [expr {{$h > 200 ? int($h * 0.085) : ($h > 120 ? 28 : 14)}}]
{prep}
grid on
grid {grid_l}l {grid_l}l
element add text dummy black -9999 -9999 x
element add text title black $cx [expr {{$ymax + $tx_off}}] "{title}"
element add text dims black $cx [expr {{$ymin - $tx_off}}] "{dims_tpl}"
catch {{wm geometry .layout1 1600x1100+0+0}}
update
proc do_view {{x0 y0 x1 y1}} {{
  catch {{wm geometry .layout1 1600x1100+0+0}}
  box $x0 $y0 $x1 $y1
  view
  select clear
  box 0 0 0 0
  redraw
  update idletasks
  update
}}
after 1200 [list do_view [expr {{$xmin - $pad_x}}] [expr {{$ymin - $pad_y}}] [expr {{$xmax + $pad_x}}] [expr {{$ymax + $pad_y}}]]
after 2800 {{
  redraw
  update idletasks
  update
  puts "READY_FOR_SHOT $w $h"
}}
'''


def decode_xwd_to_png_and_pdf(xwd_path: str, png_path: str, pdf_path: str) -> tuple[int, int]:
    with open(xwd_path, "rb") as f:
        data = f.read()
    hdr = struct.unpack(">25I", data[:100])
    header_size = hdr[0]
    w, h = hdr[4], hdr[5]
    bpp, bpl = hdr[11], hdr[12]
    ncolors = hdr[19]
    offset = header_size + ncolors * 12
    pix = data[offset:]
    if bpp == 24:
        img = Image.frombytes("RGB", (w, h), pix, "raw", "BGR", bpl, 1)
    elif bpp == 32:
        img = Image.frombytes("RGBX", (w, h), pix, "raw", "BGRX", bpl, 1).convert("RGB")
    else:
        raise RuntimeError(f"Unsupported XWD bpp={bpp}")
    bbox = img.getbbox()
    if bbox:
        img = img.crop(bbox)
    img.save(png_path, "PNG")
    img.save(pdf_path, "PDF", resolution=150.0)
    return img.size


def main() -> int:
    os.makedirs(OUT_DIR, exist_ok=True)
    c_tmp = "/tmp/magic_shots_chirayu"

    setup_sh = f"""
set -e
rm -rf {c_tmp}
mkdir -p {c_tmp}/mhome
Xvfb :85 -screen 0 1600x1100x24 +extension RENDER +extension GLX >/dev/null 2>&1 &
XPID=$!
sleep 1.5
echo $XPID > {c_tmp}/xvfb.pid
"""
    subprocess.run(["docker", "exec", "iiith_vlsid_env", "bash", "-c", setup_sh], check=True)

    try:
        for out_stem, cell, mode, grid_l, title_id in TARGETS:
            tcl_content = build_tcl(cell, mode, grid_l, title_id)
            tcl_cpath = f"{c_tmp}/{out_stem}.tcl"
            log_cpath = f"{c_tmp}/{out_stem}.log"
            xwd_cpath = f"{c_tmp}/{out_stem}.xwd"
            png_cpath = f"{CONTAINER_OUT_DIR}/{out_stem}.png"
            pdf_cpath = f"{CONTAINER_OUT_DIR}/{out_stem}.pdf"

            subprocess.run(
                ["docker", "exec", "-i", "iiith_vlsid_env", "bash", "-c", f"cat > {tcl_cpath}"],
                input=tcl_content.encode("utf-8"),
                check=True,
            )

            cap_sh = f"""
cd {c_tmp}
rm -f {out_stem}_flat.mag
HOME={c_tmp}/mhome DISPLAY=:85 /foss/tools/magic/bin/magic -d OGL -T {CONTAINER_ROOT}/01_tech/SCN6M_DEEP.09.tech27 -noconsole {tcl_cpath} >{log_cpath} 2>&1 &
MP=$!
for i in $(seq 1 40); do
  if grep -q "READY_FOR_SHOT" {log_cpath} 2>/dev/null; then break; fi
  sleep 0.5
done
sleep 2.0
painted=0
for attempt in $(seq 1 10); do
  DISPLAY=:85 xwd -root -out {xwd_cpath}
  if python3 -c '
import struct
from PIL import Image
with open("{xwd_cpath}", "rb") as f: data = f.read()
hdr = struct.unpack(">25I", data[:100])
w, h, bpp, bpl, ncolors = hdr[4], hdr[5], hdr[11], hdr[12], hdr[19]
pix = data[hdr[0] + ncolors * 12:]
img = Image.frombytes("RGB", (w, h), pix, "raw", "BGR", bpl, 1) if bpp == 24 else Image.frombytes("RGBX", (w, h), pix, "raw", "BGRX", bpl, 1).convert("RGB")
top_nonblack = sum(1 for y in range(70, 190, 10) for x in range(80, 1200, 25) if sum(img.getpixel((x, y))) > 30)
mid_nonblack = sum(1 for y in range(420, 560, 10) for x in range(80, 1200, 25) if sum(img.getpixel((x, y))) > 30)
bot_nonblack = sum(1 for y in range(780, 920, 10) for x in range(80, 1200, 25) if sum(img.getpixel((x, y))) > 30)
print(f"check {out_stem}: top={{top_nonblack}} mid={{mid_nonblack}} bot={{bot_nonblack}}")
raise SystemExit(0 if (top_nonblack >= 480 and mid_nonblack >= 480 and bot_nonblack >= 480) else 1)
'; then
    painted=1
    break
  fi
  sleep 1.5
done
kill $MP 2>/dev/null || true
wait $MP 2>/dev/null || true
if [ "$painted" -ne 1 ]; then
  echo "ERROR: {out_stem} canvas did not finish painting" >&2
  exit 1
fi
"""
            chk = subprocess.run(["docker", "exec", "iiith_vlsid_env", "bash", "-c", cap_sh], capture_output=True, text=True, check=True)
            for ln in chk.stdout.splitlines():
                if ln.startswith("check "):
                    print(" ", ln)

            # Copy XWD bytes out cleanly? Wait - container writes directly OR we decode inside container!
            py_decode = f"""
import struct
from PIL import Image
with open("{xwd_cpath}", "rb") as f: data = f.read()
hdr = struct.unpack(">25I", data[:100])
w, h, bpp, bpl, ncolors = hdr[4], hdr[5], hdr[11], hdr[12], hdr[19]
pix = data[hdr[0] + ncolors * 12:]
img = Image.frombytes("RGB", (w, h), pix, "raw", "BGR", bpl, 1) if bpp == 24 else Image.frombytes("RGBX", (w, h), pix, "raw", "BGRX", bpl, 1).convert("RGB")
bbox = img.getbbox()
if bbox: img = img.crop(bbox)
img.save("{png_cpath}", "PNG")
img.save("{pdf_cpath}", "PDF", resolution=150.0)
print(f"{out_stem}: {{img.size}}")
"""
            res = subprocess.run(
                ["docker", "exec", "iiith_vlsid_env", "python3", "-c", py_decode],
                capture_output=True,
                text=True,
                check=True,
            )
            print(res.stdout.strip())
    finally:
        cleanup_sh = f"""
if [ -f {c_tmp}/xvfb.pid ]; then kill $(cat {c_tmp}/xvfb.pid) 2>/dev/null || true; fi
rm -rf {c_tmp}
"""
        subprocess.run(["docker", "exec", "iiith_vlsid_env", "bash", "-c", cleanup_sh], check=False)

    return 0


if __name__ == "__main__":
    sys.exit(main())
