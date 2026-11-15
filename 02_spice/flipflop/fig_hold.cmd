source 02_spice/dff/fig_hold_sweep.sp
setplot new
set sp = $curplot
compose th start=16p stop=120p step=2p
let tcq_ps = 0*th
let i = 0
let n = length(th)
while i lt n
  setplot $sp
  let x = th[i]
  alterparam th = $&x
  reset
  run
  meas tran tcq trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 cross=1 td=2.5n
  set yv = "$&tcq"
  setplot $sp
  let tcq_ps[i] = $yv
  let i = i + 1
end
setplot $sp
let tcq_ps = tcq_ps*1e12
let off_ps = th*1e12
setscale off_ps
print off_ps tcq_ps
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="Chirayu.D.P-2025102013-Q4-DFF-hold"
hardcopy 07_figures/m1/fig_M1_dff_hold.eps tcq_ps xlabel th ylabel tcq
quit
