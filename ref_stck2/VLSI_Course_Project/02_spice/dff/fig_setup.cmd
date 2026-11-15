source 02_spice/dff/fig_setup_sweep.sp
setplot new
set sp = $curplot
compose tdc start=10p stop=120p step=2p
let tcq_ps = 0*tdc
let i = 0
let n = length(tdc)
while i lt n
  setplot $sp
  let x = tdc[i]
  alterparam tdc = $&x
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
let off_ps = tdc*1e12
setscale off_ps
print off_ps tcq_ps
set hcopypscolor=1
set color0=white
set color1=black
set xbrushwidth=3
set curplottitle="P.Saidarsan-2025102047-Q4-DFF-setup"
hardcopy 07_figures/m1/fig_M1_dff_setup.eps tcq_ps xlabel tdc ylabel tcq
quit
