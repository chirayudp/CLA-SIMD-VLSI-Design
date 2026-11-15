* post_crit_T983.sp : POST-LAYOUT (extracted) 12 slowest screened transitions (pairs), critical-path transitions, 16 random vectors. Clock period 983 ps, 104 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): 7A0 B31 6A0 3B1 7C0 B31 6D0 B31 2E0 B31 E31 3A1 A70 B31 2F0 3B1 6E1 391 D30 3B0 5B0 3B1 E71 3B0 F00 F01 F00 F10 F00 E01 F01 E01 F11 E11 F11 F20 F00 D01 F01 D01 B01 F01 B01 701 F01 701 000 F01 000 FF1 000 5A0 A51 5A0 0F0 0F1 0F0 1F0 0F0 F00 F01 F00 861 6A1 A00 EE1 3E1 5F0 670 111 E90 001 7A1 1A1 6A1 4B0 DF1 1B0 300 CF1 C60 750 021 291 010 D61 300 EF0 101 B90 021 DE0 110 9B0 EC0 EE0 550 831 D61 3B0 F80 DC1 810 5F0
.include 02_spice/lib/common.sp
.include 04_postlayout/load_inv.sp
.include 04_postlayout/cla4_reg_pex.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 441.5p 983p)
Va0 a0 0 PWL(0 1.8 2449.5p 1.8 2499.5p 0 3432.5p 0 3482.5p 1.8 6381.5p 1.8 6431.5p 0 7364.5p 0 7414.5p 1.8 8347.5p 1.8 8397.5p 0 9330.5p 0 9380.5p 1.8 10313.5p 1.8 10363.5p 0 11296.5p 0 11346.5p 1.8 12279.5p 1.8 12329.5p 0 13262.5p 0 13312.5p 1.8 14245.5p 1.8 14295.5p 0 15228.5p 0 15278.5p 1.8 16211.5p 1.8 16261.5p 0 17194.5p 0 17244.5p 1.8 22109.5p 1.8 22159.5p 0 23092.5p 0 23142.5p 1.8 28990.5p 1.8 29040.5p 0 29973.5p 0 30023.5p 1.8 30956.5p 1.8 31006.5p 0 31939.5p 0 31989.5p 1.8 32922.5p 1.8 32972.5p 0 33905.5p 0 33955.5p 1.8 45701.5p 1.8 45751.5p 0 46684.5p 0 46734.5p 1.8 47667.5p 1.8 47717.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 50616.5p 0 50666.5p 1.8 51599.5p 1.8 51649.5p 0 52582.5p 0 52632.5p 1.8 53565.5p 1.8 53615.5p 0 56514.5p 0 56564.5p 1.8 57497.5p 1.8 57547.5p 0 58480.5p 0 58530.5p 1.8 61429.5p 1.8 61479.5p 0 65361.5p 0 65411.5p 1.8 67327.5p 1.8 67377.5p 0 68310.5p 0 68360.5p 1.8 69293.5p 1.8 69343.5p 0 71259.5p 0 71309.5p 1.8 73225.5p 1.8 73275.5p 0 75191.5p 0 75241.5p 1.8 78140.5p 1.8 78190.5p 0 80106.5p 0 80156.5p 1.8 81089.5p 1.8 81139.5p 0 84038.5p 0 84088.5p 1.8 86004.5p 1.8 86054.5p 0 86987.5p 0 87037.5p 1.8 88953.5p 1.8 89003.5p 0 89936.5p 0 89986.5p 1.8 92885.5p 1.8 92935.5p 0 94851.5p 0 94901.5p 1.8 95834.5p 1.8 95884.5p 0 96817.5p 0 96867.5p 1.8 100750p 1.8 100800p 0 101732p 0 101782p 1.8)
Va1 a1 0 PWL(0 1.8 18177.5p 1.8 18227.5p 0 19160.5p 0 19210.5p 1.8 20143.5p 1.8 20193.5p 0 21126.5p 0 21176.5p 1.8 36854.5p 1.8 36904.5p 0 37837.5p 0 37887.5p 1.8 38820.5p 1.8 38870.5p 0 39803.5p 0 39853.5p 1.8 45701.5p 1.8 45751.5p 0 46684.5p 0 46734.5p 1.8 47667.5p 1.8 47717.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 51599.5p 0 51649.5p 1.8 52582.5p 1.8 52632.5p 0 58480.5p 0 58530.5p 1.8 61429.5p 1.8 61479.5p 0 62412.5p 0 62462.5p 1.8 66344.5p 1.8 66394.5p 0 67327.5p 0 67377.5p 1.8 68310.5p 1.8 68360.5p 0 69293.5p 0 69343.5p 1.8 70276.5p 1.8 70326.5p 0 71259.5p 0 71309.5p 1.8 72242.5p 1.8 72292.5p 0 73225.5p 0 73275.5p 1.8 74208.5p 1.8 74258.5p 0 77157.5p 0 77207.5p 1.8 78140.5p 1.8 78190.5p 0 80106.5p 0 80156.5p 1.8 81089.5p 1.8 81139.5p 0 82072.5p 0 82122.5p 1.8 83055.5p 1.8 83105.5p 0 85021.5p 0 85071.5p 1.8 86987.5p 1.8 87037.5p 0 87970.5p 0 88020.5p 1.8 88953.5p 1.8 89003.5p 0 92885.5p 0 92935.5p 1.8 94851.5p 1.8 94901.5p 0 97800.5p 0 97850.5p 1.8 99766.5p 1.8 99816.5p 0)
Va2 a2 0 PWL(0 1.8 1466.5p 1.8 1516.5p 0 2449.5p 0 2499.5p 1.8 3432.5p 1.8 3482.5p 0 4415.5p 0 4465.5p 1.8 5398.5p 1.8 5448.5p 0 6381.5p 0 6431.5p 1.8 7364.5p 1.8 7414.5p 0 10313.5p 0 10363.5p 1.8 11296.5p 1.8 11346.5p 0 16211.5p 0 16261.5p 1.8 17194.5p 1.8 17244.5p 0 18177.5p 0 18227.5p 1.8 19160.5p 1.8 19210.5p 0 20143.5p 0 20193.5p 1.8 21126.5p 1.8 21176.5p 0 22109.5p 0 22159.5p 1.8 23092.5p 1.8 23142.5p 0 24075.5p 0 24125.5p 1.8 39803.5p 1.8 39853.5p 0 40786.5p 0 40836.5p 1.8 41769.5p 1.8 41819.5p 0 42752.5p 0 42802.5p 1.8 45701.5p 1.8 45751.5p 0 46684.5p 0 46734.5p 1.8 47667.5p 1.8 47717.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 50616.5p 0 50666.5p 1.8 51599.5p 1.8 51649.5p 0 52582.5p 0 52632.5p 1.8 53565.5p 1.8 53615.5p 0 58480.5p 0 58530.5p 1.8 61429.5p 1.8 61479.5p 0 62412.5p 0 62462.5p 1.8 63395.5p 1.8 63445.5p 0 64378.5p 0 64428.5p 1.8 65361.5p 1.8 65411.5p 0 66344.5p 0 66394.5p 1.8 68310.5p 1.8 68360.5p 0 69293.5p 0 69343.5p 1.8 70276.5p 1.8 70326.5p 0 71259.5p 0 71309.5p 1.8 72242.5p 1.8 72292.5p 0 73225.5p 0 73275.5p 1.8 76174.5p 1.8 76224.5p 0 78140.5p 0 78190.5p 1.8 81089.5p 1.8 81139.5p 0 84038.5p 0 84088.5p 1.8 85021.5p 1.8 85071.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 89936.5p 0 89986.5p 1.8 90919.5p 1.8 90969.5p 0 92885.5p 0 92935.5p 1.8 95834.5p 1.8 95884.5p 0 96817.5p 0 96867.5p 1.8 97800.5p 1.8 97850.5p 0 98783.5p 0 98833.5p 1.8 100750p 1.8 100800p 0 101732p 0 101782p 1.8)
Va3 a3 0 PWL(0 0 1466.5p 0 1516.5p 1.8 2449.5p 1.8 2499.5p 0 5398.5p 0 5448.5p 1.8 6381.5p 1.8 6431.5p 0 7364.5p 0 7414.5p 1.8 8347.5p 1.8 8397.5p 0 9330.5p 0 9380.5p 1.8 11296.5p 1.8 11346.5p 0 12279.5p 0 12329.5p 1.8 14245.5p 1.8 14295.5p 0 18177.5p 0 18227.5p 1.8 19160.5p 1.8 19210.5p 0 22109.5p 0 22159.5p 1.8 23092.5p 1.8 23142.5p 0 24075.5p 0 24125.5p 1.8 42752.5p 1.8 42802.5p 0 43735.5p 0 43785.5p 1.8 44718.5p 1.8 44768.5p 0 46684.5p 0 46734.5p 1.8 47667.5p 1.8 47717.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 51599.5p 0 51649.5p 1.8 52582.5p 1.8 52632.5p 0 58480.5p 0 58530.5p 1.8 62412.5p 1.8 62462.5p 0 63395.5p 0 63445.5p 1.8 65361.5p 1.8 65411.5p 0 69293.5p 0 69343.5p 1.8 70276.5p 1.8 70326.5p 0 75191.5p 0 75241.5p 1.8 76174.5p 1.8 76224.5p 0 78140.5p 0 78190.5p 1.8 80106.5p 1.8 80156.5p 0 84038.5p 0 84088.5p 1.8 85021.5p 1.8 85071.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 87970.5p 0 88020.5p 1.8 88953.5p 1.8 89003.5p 0 89936.5p 0 89986.5p 1.8 90919.5p 1.8 90969.5p 0 91902.5p 0 91952.5p 1.8 94851.5p 1.8 94901.5p 0 95834.5p 0 95884.5p 1.8 97800.5p 1.8 97850.5p 0 98783.5p 0 98833.5p 1.8 101732p 1.8 101782p 0)
Vb0 b0 0 PWL(0 0 1466.5p 0 1516.5p 1.8 2449.5p 1.8 2499.5p 0 3432.5p 0 3482.5p 1.8 4415.5p 1.8 4465.5p 0 5398.5p 0 5448.5p 1.8 8347.5p 1.8 8397.5p 0 9330.5p 0 9380.5p 1.8 11296.5p 1.8 11346.5p 0 12279.5p 0 12329.5p 1.8 16211.5p 1.8 16261.5p 0 17194.5p 0 17244.5p 1.8 24075.5p 1.8 24125.5p 0 27024.5p 0 27074.5p 1.8 28007.5p 1.8 28057.5p 0 31939.5p 0 31989.5p 1.8 34888.5p 1.8 34938.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 51599.5p 0 51649.5p 1.8 52582.5p 1.8 52632.5p 0 53565.5p 0 53615.5p 1.8 58480.5p 1.8 58530.5p 0 66344.5p 0 66394.5p 1.8 70276.5p 1.8 70326.5p 0 74208.5p 0 74258.5p 1.8 77157.5p 1.8 77207.5p 0 78140.5p 0 78190.5p 1.8 79123.5p 1.8 79173.5p 0 80106.5p 0 80156.5p 1.8 81089.5p 1.8 81139.5p 0 82072.5p 0 82122.5p 1.8 84038.5p 1.8 84088.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 87970.5p 0 88020.5p 1.8 88953.5p 1.8 89003.5p 0 90919.5p 0 90969.5p 1.8 92885.5p 1.8 92935.5p 0 94851.5p 0 94901.5p 1.8 96817.5p 1.8 96867.5p 0 97800.5p 0 97850.5p 1.8 98783.5p 1.8 98833.5p 0 100750p 0 100800p 1.8)
Vb1 b1 0 PWL(0 1.8 4415.5p 1.8 4465.5p 0 5398.5p 0 5448.5p 1.8 6381.5p 1.8 6431.5p 0 7364.5p 0 7414.5p 1.8 17194.5p 1.8 17244.5p 0 18177.5p 0 18227.5p 1.8 24075.5p 1.8 24125.5p 0 34888.5p 0 34938.5p 1.8 35871.5p 1.8 35921.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 50616.5p 0 50666.5p 1.8 51599.5p 1.8 51649.5p 0 52582.5p 0 52632.5p 1.8 58480.5p 1.8 58530.5p 0 61429.5p 0 61479.5p 1.8 63395.5p 1.8 63445.5p 0 64378.5p 0 64428.5p 1.8 68310.5p 1.8 68360.5p 0 71259.5p 0 71309.5p 1.8 77157.5p 1.8 77207.5p 0 78140.5p 0 78190.5p 1.8 80106.5p 1.8 80156.5p 0 81089.5p 0 81139.5p 1.8 82072.5p 1.8 82122.5p 0 84038.5p 0 84088.5p 1.8 85021.5p 1.8 85071.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 88953.5p 0 89003.5p 1.8 90919.5p 1.8 90969.5p 0 91902.5p 0 91952.5p 1.8 92885.5p 1.8 92935.5p 0 93868.5p 0 93918.5p 1.8 94851.5p 1.8 94901.5p 0 95834.5p 0 95884.5p 1.8 98783.5p 1.8 98833.5p 0 101732p 0 101782p 1.8)
Vb2 b2 0 PWL(0 0 4415.5p 0 4465.5p 1.8 5398.5p 1.8 5448.5p 0 6381.5p 0 6431.5p 1.8 7364.5p 1.8 7414.5p 0 8347.5p 0 8397.5p 1.8 9330.5p 1.8 9380.5p 0 12279.5p 0 12329.5p 1.8 13262.5p 1.8 13312.5p 0 14245.5p 0 14295.5p 1.8 15228.5p 1.8 15278.5p 0 16211.5p 0 16261.5p 1.8 17194.5p 1.8 17244.5p 0 22109.5p 0 22159.5p 1.8 23092.5p 1.8 23142.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 51599.5p 0 51649.5p 1.8 52582.5p 1.8 52632.5p 0 53565.5p 0 53615.5p 1.8 58480.5p 1.8 58530.5p 0 61429.5p 0 61479.5p 1.8 62412.5p 1.8 62462.5p 0 64378.5p 0 64428.5p 1.8 68310.5p 1.8 68360.5p 0 75191.5p 0 75241.5p 1.8 76174.5p 1.8 76224.5p 0 78140.5p 0 78190.5p 1.8 81089.5p 1.8 81139.5p 0 84038.5p 0 84088.5p 1.8 85021.5p 1.8 85071.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 89936.5p 0 89986.5p 1.8 90919.5p 1.8 90969.5p 0 92885.5p 0 92935.5p 1.8 95834.5p 1.8 95884.5p 0 96817.5p 0 96867.5p 1.8 97800.5p 1.8 97850.5p 0 99766.5p 0 99816.5p 1.8 100750p 1.8 100800p 0 101732p 0 101782p 1.8)
Vb3 b3 0 PWL(0 1.8 1466.5p 1.8 1516.5p 0 2449.5p 0 2499.5p 1.8 5398.5p 1.8 5448.5p 0 6381.5p 0 6431.5p 1.8 7364.5p 1.8 7414.5p 0 8347.5p 0 8397.5p 1.8 9330.5p 1.8 9380.5p 0 11296.5p 0 11346.5p 1.8 12279.5p 1.8 12329.5p 0 14245.5p 0 14295.5p 1.8 18177.5p 1.8 18227.5p 0 19160.5p 0 19210.5p 1.8 22109.5p 1.8 22159.5p 0 23092.5p 0 23142.5p 1.8 24075.5p 1.8 24125.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 50616.5p 0 50666.5p 1.8 51599.5p 1.8 51649.5p 0 52582.5p 0 52632.5p 1.8 58480.5p 1.8 58530.5p 0 62412.5p 0 62462.5p 1.8 63395.5p 1.8 63445.5p 0 64378.5p 0 64428.5p 1.8 67327.5p 1.8 67377.5p 0 69293.5p 0 69343.5p 1.8 70276.5p 1.8 70326.5p 0 71259.5p 0 71309.5p 1.8 77157.5p 1.8 77207.5p 0 78140.5p 0 78190.5p 1.8 79123.5p 1.8 79173.5p 0 82072.5p 0 82122.5p 1.8 83055.5p 1.8 83105.5p 0 86004.5p 0 86054.5p 1.8 86987.5p 1.8 87037.5p 0 87970.5p 0 88020.5p 1.8 88953.5p 1.8 89003.5p 0 89936.5p 0 89986.5p 1.8 90919.5p 1.8 90969.5p 0 91902.5p 0 91952.5p 1.8 94851.5p 1.8 94901.5p 0 97800.5p 0 97850.5p 1.8 100750p 1.8 100800p 0 101732p 0 101782p 1.8)
Vc0 c0 0 PWL(0 0 1466.5p 0 1516.5p 1.8 2449.5p 1.8 2499.5p 0 3432.5p 0 3482.5p 1.8 4415.5p 1.8 4465.5p 0 5398.5p 0 5448.5p 1.8 6381.5p 1.8 6431.5p 0 7364.5p 0 7414.5p 1.8 8347.5p 1.8 8397.5p 0 9330.5p 0 9380.5p 1.8 12279.5p 1.8 12329.5p 0 13262.5p 0 13312.5p 1.8 14245.5p 1.8 14295.5p 0 15228.5p 0 15278.5p 1.8 18177.5p 1.8 18227.5p 0 21126.5p 0 21176.5p 1.8 23092.5p 1.8 23142.5p 0 25058.5p 0 25108.5p 1.8 26041.5p 1.8 26091.5p 0 28990.5p 0 29040.5p 1.8 34888.5p 1.8 34938.5p 0 36854.5p 0 36904.5p 1.8 45701.5p 1.8 45751.5p 0 46684.5p 0 46734.5p 1.8 47667.5p 1.8 47717.5p 0 48650.5p 0 48700.5p 1.8 49633.5p 1.8 49683.5p 0 51599.5p 0 51649.5p 1.8 52582.5p 1.8 52632.5p 0 54548.5p 0 54598.5p 1.8 55531.5p 1.8 55581.5p 0 59463.5p 0 59513.5p 1.8 60446.5p 1.8 60496.5p 0 61429.5p 0 61479.5p 1.8 63395.5p 1.8 63445.5p 0 64378.5p 0 64428.5p 1.8 66344.5p 1.8 66394.5p 0 68310.5p 0 68360.5p 1.8 69293.5p 1.8 69343.5p 0 70276.5p 0 70326.5p 1.8 74208.5p 1.8 74258.5p 0 75191.5p 0 75241.5p 1.8 76174.5p 1.8 76224.5p 0 78140.5p 0 78190.5p 1.8 79123.5p 1.8 79173.5p 0 81089.5p 0 81139.5p 1.8 83055.5p 1.8 83105.5p 0 84038.5p 0 84088.5p 1.8 85021.5p 1.8 85071.5p 0 86987.5p 0 87037.5p 1.8 87970.5p 1.8 88020.5p 0 88953.5p 0 89003.5p 1.8 89936.5p 1.8 89986.5p 0 95834.5p 0 95884.5p 1.8 97800.5p 1.8 97850.5p 0 99766.5p 0 99816.5p 1.8 100750p 1.8 100800p 0)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd 0 cla4_reg_pex
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 104215p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2867.7p
.meas tran v_qs1_0 find v(qs1) at=2867.7p
.meas tran v_qs2_0 find v(qs2) at=2867.7p
.meas tran v_qs3_0 find v(qs3) at=2867.7p
.meas tran v_qc4_0 find v(qc4) at=2867.7p
.meas tran v_qs0_1 find v(qs0) at=3850.7p
.meas tran v_qs1_1 find v(qs1) at=3850.7p
.meas tran v_qs2_1 find v(qs2) at=3850.7p
.meas tran v_qs3_1 find v(qs3) at=3850.7p
.meas tran v_qc4_1 find v(qc4) at=3850.7p
.meas tran v_qs0_2 find v(qs0) at=4833.7p
.meas tran v_qs1_2 find v(qs1) at=4833.7p
.meas tran v_qs2_2 find v(qs2) at=4833.7p
.meas tran v_qs3_2 find v(qs3) at=4833.7p
.meas tran v_qc4_2 find v(qc4) at=4833.7p
.meas tran v_qs0_3 find v(qs0) at=5816.7p
.meas tran v_qs1_3 find v(qs1) at=5816.7p
.meas tran v_qs2_3 find v(qs2) at=5816.7p
.meas tran v_qs3_3 find v(qs3) at=5816.7p
.meas tran v_qc4_3 find v(qc4) at=5816.7p
.meas tran v_qs0_4 find v(qs0) at=6799.7p
.meas tran v_qs1_4 find v(qs1) at=6799.7p
.meas tran v_qs2_4 find v(qs2) at=6799.7p
.meas tran v_qs3_4 find v(qs3) at=6799.7p
.meas tran v_qc4_4 find v(qc4) at=6799.7p
.meas tran v_qs0_5 find v(qs0) at=7782.7p
.meas tran v_qs1_5 find v(qs1) at=7782.7p
.meas tran v_qs2_5 find v(qs2) at=7782.7p
.meas tran v_qs3_5 find v(qs3) at=7782.7p
.meas tran v_qc4_5 find v(qc4) at=7782.7p
.meas tran v_qs0_6 find v(qs0) at=8765.7p
.meas tran v_qs1_6 find v(qs1) at=8765.7p
.meas tran v_qs2_6 find v(qs2) at=8765.7p
.meas tran v_qs3_6 find v(qs3) at=8765.7p
.meas tran v_qc4_6 find v(qc4) at=8765.7p
.meas tran v_qs0_7 find v(qs0) at=9748.7p
.meas tran v_qs1_7 find v(qs1) at=9748.7p
.meas tran v_qs2_7 find v(qs2) at=9748.7p
.meas tran v_qs3_7 find v(qs3) at=9748.7p
.meas tran v_qc4_7 find v(qc4) at=9748.7p
.meas tran v_qs0_8 find v(qs0) at=10731.7p
.meas tran v_qs1_8 find v(qs1) at=10731.7p
.meas tran v_qs2_8 find v(qs2) at=10731.7p
.meas tran v_qs3_8 find v(qs3) at=10731.7p
.meas tran v_qc4_8 find v(qc4) at=10731.7p
.meas tran v_qs0_9 find v(qs0) at=11714.7p
.meas tran v_qs1_9 find v(qs1) at=11714.7p
.meas tran v_qs2_9 find v(qs2) at=11714.7p
.meas tran v_qs3_9 find v(qs3) at=11714.7p
.meas tran v_qc4_9 find v(qc4) at=11714.7p
.meas tran v_qs0_10 find v(qs0) at=12697.7p
.meas tran v_qs1_10 find v(qs1) at=12697.7p
.meas tran v_qs2_10 find v(qs2) at=12697.7p
.meas tran v_qs3_10 find v(qs3) at=12697.7p
.meas tran v_qc4_10 find v(qc4) at=12697.7p
.meas tran v_qs0_11 find v(qs0) at=13680.7p
.meas tran v_qs1_11 find v(qs1) at=13680.7p
.meas tran v_qs2_11 find v(qs2) at=13680.7p
.meas tran v_qs3_11 find v(qs3) at=13680.7p
.meas tran v_qc4_11 find v(qc4) at=13680.7p
.meas tran v_qs0_12 find v(qs0) at=14663.7p
.meas tran v_qs1_12 find v(qs1) at=14663.7p
.meas tran v_qs2_12 find v(qs2) at=14663.7p
.meas tran v_qs3_12 find v(qs3) at=14663.7p
.meas tran v_qc4_12 find v(qc4) at=14663.7p
.meas tran v_qs0_13 find v(qs0) at=15646.7p
.meas tran v_qs1_13 find v(qs1) at=15646.7p
.meas tran v_qs2_13 find v(qs2) at=15646.7p
.meas tran v_qs3_13 find v(qs3) at=15646.7p
.meas tran v_qc4_13 find v(qc4) at=15646.7p
.meas tran v_qs0_14 find v(qs0) at=16629.7p
.meas tran v_qs1_14 find v(qs1) at=16629.7p
.meas tran v_qs2_14 find v(qs2) at=16629.7p
.meas tran v_qs3_14 find v(qs3) at=16629.7p
.meas tran v_qc4_14 find v(qc4) at=16629.7p
.meas tran v_qs0_15 find v(qs0) at=17612.7p
.meas tran v_qs1_15 find v(qs1) at=17612.7p
.meas tran v_qs2_15 find v(qs2) at=17612.7p
.meas tran v_qs3_15 find v(qs3) at=17612.7p
.meas tran v_qc4_15 find v(qc4) at=17612.7p
.meas tran v_qs0_16 find v(qs0) at=18595.7p
.meas tran v_qs1_16 find v(qs1) at=18595.7p
.meas tran v_qs2_16 find v(qs2) at=18595.7p
.meas tran v_qs3_16 find v(qs3) at=18595.7p
.meas tran v_qc4_16 find v(qc4) at=18595.7p
.meas tran v_qs0_17 find v(qs0) at=19578.7p
.meas tran v_qs1_17 find v(qs1) at=19578.7p
.meas tran v_qs2_17 find v(qs2) at=19578.7p
.meas tran v_qs3_17 find v(qs3) at=19578.7p
.meas tran v_qc4_17 find v(qc4) at=19578.7p
.meas tran v_qs0_18 find v(qs0) at=20561.7p
.meas tran v_qs1_18 find v(qs1) at=20561.7p
.meas tran v_qs2_18 find v(qs2) at=20561.7p
.meas tran v_qs3_18 find v(qs3) at=20561.7p
.meas tran v_qc4_18 find v(qc4) at=20561.7p
.meas tran v_qs0_19 find v(qs0) at=21544.7p
.meas tran v_qs1_19 find v(qs1) at=21544.7p
.meas tran v_qs2_19 find v(qs2) at=21544.7p
.meas tran v_qs3_19 find v(qs3) at=21544.7p
.meas tran v_qc4_19 find v(qc4) at=21544.7p
.meas tran v_qs0_20 find v(qs0) at=22527.7p
.meas tran v_qs1_20 find v(qs1) at=22527.7p
.meas tran v_qs2_20 find v(qs2) at=22527.7p
.meas tran v_qs3_20 find v(qs3) at=22527.7p
.meas tran v_qc4_20 find v(qc4) at=22527.7p
.meas tran v_qs0_21 find v(qs0) at=23510.7p
.meas tran v_qs1_21 find v(qs1) at=23510.7p
.meas tran v_qs2_21 find v(qs2) at=23510.7p
.meas tran v_qs3_21 find v(qs3) at=23510.7p
.meas tran v_qc4_21 find v(qc4) at=23510.7p
.meas tran v_qs0_22 find v(qs0) at=24493.7p
.meas tran v_qs1_22 find v(qs1) at=24493.7p
.meas tran v_qs2_22 find v(qs2) at=24493.7p
.meas tran v_qs3_22 find v(qs3) at=24493.7p
.meas tran v_qc4_22 find v(qc4) at=24493.7p
.meas tran v_qs0_23 find v(qs0) at=25476.7p
.meas tran v_qs1_23 find v(qs1) at=25476.7p
.meas tran v_qs2_23 find v(qs2) at=25476.7p
.meas tran v_qs3_23 find v(qs3) at=25476.7p
.meas tran v_qc4_23 find v(qc4) at=25476.7p
.meas tran v_qs0_24 find v(qs0) at=26459.7p
.meas tran v_qs1_24 find v(qs1) at=26459.7p
.meas tran v_qs2_24 find v(qs2) at=26459.7p
.meas tran v_qs3_24 find v(qs3) at=26459.7p
.meas tran v_qc4_24 find v(qc4) at=26459.7p
.meas tran v_qs0_25 find v(qs0) at=27442.7p
.meas tran v_qs1_25 find v(qs1) at=27442.7p
.meas tran v_qs2_25 find v(qs2) at=27442.7p
.meas tran v_qs3_25 find v(qs3) at=27442.7p
.meas tran v_qc4_25 find v(qc4) at=27442.7p
.meas tran v_qs0_26 find v(qs0) at=28425.7p
.meas tran v_qs1_26 find v(qs1) at=28425.7p
.meas tran v_qs2_26 find v(qs2) at=28425.7p
.meas tran v_qs3_26 find v(qs3) at=28425.7p
.meas tran v_qc4_26 find v(qc4) at=28425.7p
.meas tran v_qs0_27 find v(qs0) at=29408.7p
.meas tran v_qs1_27 find v(qs1) at=29408.7p
.meas tran v_qs2_27 find v(qs2) at=29408.7p
.meas tran v_qs3_27 find v(qs3) at=29408.7p
.meas tran v_qc4_27 find v(qc4) at=29408.7p
.meas tran v_qs0_28 find v(qs0) at=30391.7p
.meas tran v_qs1_28 find v(qs1) at=30391.7p
.meas tran v_qs2_28 find v(qs2) at=30391.7p
.meas tran v_qs3_28 find v(qs3) at=30391.7p
.meas tran v_qc4_28 find v(qc4) at=30391.7p
.meas tran v_qs0_29 find v(qs0) at=31374.7p
.meas tran v_qs1_29 find v(qs1) at=31374.7p
.meas tran v_qs2_29 find v(qs2) at=31374.7p
.meas tran v_qs3_29 find v(qs3) at=31374.7p
.meas tran v_qc4_29 find v(qc4) at=31374.7p
.meas tran v_qs0_30 find v(qs0) at=32357.7p
.meas tran v_qs1_30 find v(qs1) at=32357.7p
.meas tran v_qs2_30 find v(qs2) at=32357.7p
.meas tran v_qs3_30 find v(qs3) at=32357.7p
.meas tran v_qc4_30 find v(qc4) at=32357.7p
.meas tran v_qs0_31 find v(qs0) at=33340.7p
.meas tran v_qs1_31 find v(qs1) at=33340.7p
.meas tran v_qs2_31 find v(qs2) at=33340.7p
.meas tran v_qs3_31 find v(qs3) at=33340.7p
.meas tran v_qc4_31 find v(qc4) at=33340.7p
.meas tran v_qs0_32 find v(qs0) at=34323.7p
.meas tran v_qs1_32 find v(qs1) at=34323.7p
.meas tran v_qs2_32 find v(qs2) at=34323.7p
.meas tran v_qs3_32 find v(qs3) at=34323.7p
.meas tran v_qc4_32 find v(qc4) at=34323.7p
.meas tran v_qs0_33 find v(qs0) at=35306.7p
.meas tran v_qs1_33 find v(qs1) at=35306.7p
.meas tran v_qs2_33 find v(qs2) at=35306.7p
.meas tran v_qs3_33 find v(qs3) at=35306.7p
.meas tran v_qc4_33 find v(qc4) at=35306.7p
.meas tran v_qs0_34 find v(qs0) at=36289.7p
.meas tran v_qs1_34 find v(qs1) at=36289.7p
.meas tran v_qs2_34 find v(qs2) at=36289.7p
.meas tran v_qs3_34 find v(qs3) at=36289.7p
.meas tran v_qc4_34 find v(qc4) at=36289.7p
.meas tran v_qs0_35 find v(qs0) at=37272.7p
.meas tran v_qs1_35 find v(qs1) at=37272.7p
.meas tran v_qs2_35 find v(qs2) at=37272.7p
.meas tran v_qs3_35 find v(qs3) at=37272.7p
.meas tran v_qc4_35 find v(qc4) at=37272.7p
.meas tran v_qs0_36 find v(qs0) at=38255.7p
.meas tran v_qs1_36 find v(qs1) at=38255.7p
.meas tran v_qs2_36 find v(qs2) at=38255.7p
.meas tran v_qs3_36 find v(qs3) at=38255.7p
.meas tran v_qc4_36 find v(qc4) at=38255.7p
.meas tran v_qs0_37 find v(qs0) at=39238.7p
.meas tran v_qs1_37 find v(qs1) at=39238.7p
.meas tran v_qs2_37 find v(qs2) at=39238.7p
.meas tran v_qs3_37 find v(qs3) at=39238.7p
.meas tran v_qc4_37 find v(qc4) at=39238.7p
.meas tran v_qs0_38 find v(qs0) at=40221.7p
.meas tran v_qs1_38 find v(qs1) at=40221.7p
.meas tran v_qs2_38 find v(qs2) at=40221.7p
.meas tran v_qs3_38 find v(qs3) at=40221.7p
.meas tran v_qc4_38 find v(qc4) at=40221.7p
.meas tran v_qs0_39 find v(qs0) at=41204.7p
.meas tran v_qs1_39 find v(qs1) at=41204.7p
.meas tran v_qs2_39 find v(qs2) at=41204.7p
.meas tran v_qs3_39 find v(qs3) at=41204.7p
.meas tran v_qc4_39 find v(qc4) at=41204.7p
.meas tran v_qs0_40 find v(qs0) at=42187.7p
.meas tran v_qs1_40 find v(qs1) at=42187.7p
.meas tran v_qs2_40 find v(qs2) at=42187.7p
.meas tran v_qs3_40 find v(qs3) at=42187.7p
.meas tran v_qc4_40 find v(qc4) at=42187.7p
.meas tran v_qs0_41 find v(qs0) at=43170.7p
.meas tran v_qs1_41 find v(qs1) at=43170.7p
.meas tran v_qs2_41 find v(qs2) at=43170.7p
.meas tran v_qs3_41 find v(qs3) at=43170.7p
.meas tran v_qc4_41 find v(qc4) at=43170.7p
.meas tran v_qs0_42 find v(qs0) at=44153.7p
.meas tran v_qs1_42 find v(qs1) at=44153.7p
.meas tran v_qs2_42 find v(qs2) at=44153.7p
.meas tran v_qs3_42 find v(qs3) at=44153.7p
.meas tran v_qc4_42 find v(qc4) at=44153.7p
.meas tran v_qs0_43 find v(qs0) at=45136.7p
.meas tran v_qs1_43 find v(qs1) at=45136.7p
.meas tran v_qs2_43 find v(qs2) at=45136.7p
.meas tran v_qs3_43 find v(qs3) at=45136.7p
.meas tran v_qc4_43 find v(qc4) at=45136.7p
.meas tran v_qs0_44 find v(qs0) at=46119.7p
.meas tran v_qs1_44 find v(qs1) at=46119.7p
.meas tran v_qs2_44 find v(qs2) at=46119.7p
.meas tran v_qs3_44 find v(qs3) at=46119.7p
.meas tran v_qc4_44 find v(qc4) at=46119.7p
.meas tran v_qs0_45 find v(qs0) at=47102.7p
.meas tran v_qs1_45 find v(qs1) at=47102.7p
.meas tran v_qs2_45 find v(qs2) at=47102.7p
.meas tran v_qs3_45 find v(qs3) at=47102.7p
.meas tran v_qc4_45 find v(qc4) at=47102.7p
.meas tran v_qs0_46 find v(qs0) at=48085.7p
.meas tran v_qs1_46 find v(qs1) at=48085.7p
.meas tran v_qs2_46 find v(qs2) at=48085.7p
.meas tran v_qs3_46 find v(qs3) at=48085.7p
.meas tran v_qc4_46 find v(qc4) at=48085.7p
.meas tran v_qs0_47 find v(qs0) at=49068.7p
.meas tran v_qs1_47 find v(qs1) at=49068.7p
.meas tran v_qs2_47 find v(qs2) at=49068.7p
.meas tran v_qs3_47 find v(qs3) at=49068.7p
.meas tran v_qc4_47 find v(qc4) at=49068.7p
.meas tran v_qs0_48 find v(qs0) at=50051.7p
.meas tran v_qs1_48 find v(qs1) at=50051.7p
.meas tran v_qs2_48 find v(qs2) at=50051.7p
.meas tran v_qs3_48 find v(qs3) at=50051.7p
.meas tran v_qc4_48 find v(qc4) at=50051.7p
.meas tran v_qs0_49 find v(qs0) at=51034.7p
.meas tran v_qs1_49 find v(qs1) at=51034.7p
.meas tran v_qs2_49 find v(qs2) at=51034.7p
.meas tran v_qs3_49 find v(qs3) at=51034.7p
.meas tran v_qc4_49 find v(qc4) at=51034.7p
.meas tran v_qs0_50 find v(qs0) at=52017.7p
.meas tran v_qs1_50 find v(qs1) at=52017.7p
.meas tran v_qs2_50 find v(qs2) at=52017.7p
.meas tran v_qs3_50 find v(qs3) at=52017.7p
.meas tran v_qc4_50 find v(qc4) at=52017.7p
.meas tran v_qs0_51 find v(qs0) at=53000.7p
.meas tran v_qs1_51 find v(qs1) at=53000.7p
.meas tran v_qs2_51 find v(qs2) at=53000.7p
.meas tran v_qs3_51 find v(qs3) at=53000.7p
.meas tran v_qc4_51 find v(qc4) at=53000.7p
.meas tran v_qs0_52 find v(qs0) at=53983.7p
.meas tran v_qs1_52 find v(qs1) at=53983.7p
.meas tran v_qs2_52 find v(qs2) at=53983.7p
.meas tran v_qs3_52 find v(qs3) at=53983.7p
.meas tran v_qc4_52 find v(qc4) at=53983.7p
.meas tran v_qs0_53 find v(qs0) at=54966.7p
.meas tran v_qs1_53 find v(qs1) at=54966.7p
.meas tran v_qs2_53 find v(qs2) at=54966.7p
.meas tran v_qs3_53 find v(qs3) at=54966.7p
.meas tran v_qc4_53 find v(qc4) at=54966.7p
.meas tran v_qs0_54 find v(qs0) at=55949.7p
.meas tran v_qs1_54 find v(qs1) at=55949.7p
.meas tran v_qs2_54 find v(qs2) at=55949.7p
.meas tran v_qs3_54 find v(qs3) at=55949.7p
.meas tran v_qc4_54 find v(qc4) at=55949.7p
.meas tran v_qs0_55 find v(qs0) at=56932.7p
.meas tran v_qs1_55 find v(qs1) at=56932.7p
.meas tran v_qs2_55 find v(qs2) at=56932.7p
.meas tran v_qs3_55 find v(qs3) at=56932.7p
.meas tran v_qc4_55 find v(qc4) at=56932.7p
.meas tran v_qs0_56 find v(qs0) at=57915.7p
.meas tran v_qs1_56 find v(qs1) at=57915.7p
.meas tran v_qs2_56 find v(qs2) at=57915.7p
.meas tran v_qs3_56 find v(qs3) at=57915.7p
.meas tran v_qc4_56 find v(qc4) at=57915.7p
.meas tran v_qs0_57 find v(qs0) at=58898.7p
.meas tran v_qs1_57 find v(qs1) at=58898.7p
.meas tran v_qs2_57 find v(qs2) at=58898.7p
.meas tran v_qs3_57 find v(qs3) at=58898.7p
.meas tran v_qc4_57 find v(qc4) at=58898.7p
.meas tran v_qs0_58 find v(qs0) at=59881.7p
.meas tran v_qs1_58 find v(qs1) at=59881.7p
.meas tran v_qs2_58 find v(qs2) at=59881.7p
.meas tran v_qs3_58 find v(qs3) at=59881.7p
.meas tran v_qc4_58 find v(qc4) at=59881.7p
.meas tran v_qs0_59 find v(qs0) at=60864.7p
.meas tran v_qs1_59 find v(qs1) at=60864.7p
.meas tran v_qs2_59 find v(qs2) at=60864.7p
.meas tran v_qs3_59 find v(qs3) at=60864.7p
.meas tran v_qc4_59 find v(qc4) at=60864.7p
.meas tran v_qs0_60 find v(qs0) at=61847.7p
.meas tran v_qs1_60 find v(qs1) at=61847.7p
.meas tran v_qs2_60 find v(qs2) at=61847.7p
.meas tran v_qs3_60 find v(qs3) at=61847.7p
.meas tran v_qc4_60 find v(qc4) at=61847.7p
.meas tran v_qs0_61 find v(qs0) at=62830.7p
.meas tran v_qs1_61 find v(qs1) at=62830.7p
.meas tran v_qs2_61 find v(qs2) at=62830.7p
.meas tran v_qs3_61 find v(qs3) at=62830.7p
.meas tran v_qc4_61 find v(qc4) at=62830.7p
.meas tran v_qs0_62 find v(qs0) at=63813.7p
.meas tran v_qs1_62 find v(qs1) at=63813.7p
.meas tran v_qs2_62 find v(qs2) at=63813.7p
.meas tran v_qs3_62 find v(qs3) at=63813.7p
.meas tran v_qc4_62 find v(qc4) at=63813.7p
.meas tran v_qs0_63 find v(qs0) at=64796.7p
.meas tran v_qs1_63 find v(qs1) at=64796.7p
.meas tran v_qs2_63 find v(qs2) at=64796.7p
.meas tran v_qs3_63 find v(qs3) at=64796.7p
.meas tran v_qc4_63 find v(qc4) at=64796.7p
.meas tran v_qs0_64 find v(qs0) at=65779.7p
.meas tran v_qs1_64 find v(qs1) at=65779.7p
.meas tran v_qs2_64 find v(qs2) at=65779.7p
.meas tran v_qs3_64 find v(qs3) at=65779.7p
.meas tran v_qc4_64 find v(qc4) at=65779.7p
.meas tran v_qs0_65 find v(qs0) at=66762.7p
.meas tran v_qs1_65 find v(qs1) at=66762.7p
.meas tran v_qs2_65 find v(qs2) at=66762.7p
.meas tran v_qs3_65 find v(qs3) at=66762.7p
.meas tran v_qc4_65 find v(qc4) at=66762.7p
.meas tran v_qs0_66 find v(qs0) at=67745.7p
.meas tran v_qs1_66 find v(qs1) at=67745.7p
.meas tran v_qs2_66 find v(qs2) at=67745.7p
.meas tran v_qs3_66 find v(qs3) at=67745.7p
.meas tran v_qc4_66 find v(qc4) at=67745.7p
.meas tran v_qs0_67 find v(qs0) at=68728.7p
.meas tran v_qs1_67 find v(qs1) at=68728.7p
.meas tran v_qs2_67 find v(qs2) at=68728.7p
.meas tran v_qs3_67 find v(qs3) at=68728.7p
.meas tran v_qc4_67 find v(qc4) at=68728.7p
.meas tran v_qs0_68 find v(qs0) at=69711.7p
.meas tran v_qs1_68 find v(qs1) at=69711.7p
.meas tran v_qs2_68 find v(qs2) at=69711.7p
.meas tran v_qs3_68 find v(qs3) at=69711.7p
.meas tran v_qc4_68 find v(qc4) at=69711.7p
.meas tran v_qs0_69 find v(qs0) at=70694.7p
.meas tran v_qs1_69 find v(qs1) at=70694.7p
.meas tran v_qs2_69 find v(qs2) at=70694.7p
.meas tran v_qs3_69 find v(qs3) at=70694.7p
.meas tran v_qc4_69 find v(qc4) at=70694.7p
.meas tran v_qs0_70 find v(qs0) at=71677.7p
.meas tran v_qs1_70 find v(qs1) at=71677.7p
.meas tran v_qs2_70 find v(qs2) at=71677.7p
.meas tran v_qs3_70 find v(qs3) at=71677.7p
.meas tran v_qc4_70 find v(qc4) at=71677.7p
.meas tran v_qs0_71 find v(qs0) at=72660.7p
.meas tran v_qs1_71 find v(qs1) at=72660.7p
.meas tran v_qs2_71 find v(qs2) at=72660.7p
.meas tran v_qs3_71 find v(qs3) at=72660.7p
.meas tran v_qc4_71 find v(qc4) at=72660.7p
.meas tran v_qs0_72 find v(qs0) at=73643.7p
.meas tran v_qs1_72 find v(qs1) at=73643.7p
.meas tran v_qs2_72 find v(qs2) at=73643.7p
.meas tran v_qs3_72 find v(qs3) at=73643.7p
.meas tran v_qc4_72 find v(qc4) at=73643.7p
.meas tran v_qs0_73 find v(qs0) at=74626.7p
.meas tran v_qs1_73 find v(qs1) at=74626.7p
.meas tran v_qs2_73 find v(qs2) at=74626.7p
.meas tran v_qs3_73 find v(qs3) at=74626.7p
.meas tran v_qc4_73 find v(qc4) at=74626.7p
.meas tran v_qs0_74 find v(qs0) at=75609.7p
.meas tran v_qs1_74 find v(qs1) at=75609.7p
.meas tran v_qs2_74 find v(qs2) at=75609.7p
.meas tran v_qs3_74 find v(qs3) at=75609.7p
.meas tran v_qc4_74 find v(qc4) at=75609.7p
.meas tran v_qs0_75 find v(qs0) at=76592.7p
.meas tran v_qs1_75 find v(qs1) at=76592.7p
.meas tran v_qs2_75 find v(qs2) at=76592.7p
.meas tran v_qs3_75 find v(qs3) at=76592.7p
.meas tran v_qc4_75 find v(qc4) at=76592.7p
.meas tran v_qs0_76 find v(qs0) at=77575.7p
.meas tran v_qs1_76 find v(qs1) at=77575.7p
.meas tran v_qs2_76 find v(qs2) at=77575.7p
.meas tran v_qs3_76 find v(qs3) at=77575.7p
.meas tran v_qc4_76 find v(qc4) at=77575.7p
.meas tran v_qs0_77 find v(qs0) at=78558.7p
.meas tran v_qs1_77 find v(qs1) at=78558.7p
.meas tran v_qs2_77 find v(qs2) at=78558.7p
.meas tran v_qs3_77 find v(qs3) at=78558.7p
.meas tran v_qc4_77 find v(qc4) at=78558.7p
.meas tran v_qs0_78 find v(qs0) at=79541.7p
.meas tran v_qs1_78 find v(qs1) at=79541.7p
.meas tran v_qs2_78 find v(qs2) at=79541.7p
.meas tran v_qs3_78 find v(qs3) at=79541.7p
.meas tran v_qc4_78 find v(qc4) at=79541.7p
.meas tran v_qs0_79 find v(qs0) at=80524.7p
.meas tran v_qs1_79 find v(qs1) at=80524.7p
.meas tran v_qs2_79 find v(qs2) at=80524.7p
.meas tran v_qs3_79 find v(qs3) at=80524.7p
.meas tran v_qc4_79 find v(qc4) at=80524.7p
.meas tran v_qs0_80 find v(qs0) at=81507.7p
.meas tran v_qs1_80 find v(qs1) at=81507.7p
.meas tran v_qs2_80 find v(qs2) at=81507.7p
.meas tran v_qs3_80 find v(qs3) at=81507.7p
.meas tran v_qc4_80 find v(qc4) at=81507.7p
.meas tran v_qs0_81 find v(qs0) at=82490.7p
.meas tran v_qs1_81 find v(qs1) at=82490.7p
.meas tran v_qs2_81 find v(qs2) at=82490.7p
.meas tran v_qs3_81 find v(qs3) at=82490.7p
.meas tran v_qc4_81 find v(qc4) at=82490.7p
.meas tran v_qs0_82 find v(qs0) at=83473.7p
.meas tran v_qs1_82 find v(qs1) at=83473.7p
.meas tran v_qs2_82 find v(qs2) at=83473.7p
.meas tran v_qs3_82 find v(qs3) at=83473.7p
.meas tran v_qc4_82 find v(qc4) at=83473.7p
.meas tran v_qs0_83 find v(qs0) at=84456.7p
.meas tran v_qs1_83 find v(qs1) at=84456.7p
.meas tran v_qs2_83 find v(qs2) at=84456.7p
.meas tran v_qs3_83 find v(qs3) at=84456.7p
.meas tran v_qc4_83 find v(qc4) at=84456.7p
.meas tran v_qs0_84 find v(qs0) at=85439.7p
.meas tran v_qs1_84 find v(qs1) at=85439.7p
.meas tran v_qs2_84 find v(qs2) at=85439.7p
.meas tran v_qs3_84 find v(qs3) at=85439.7p
.meas tran v_qc4_84 find v(qc4) at=85439.7p
.meas tran v_qs0_85 find v(qs0) at=86422.7p
.meas tran v_qs1_85 find v(qs1) at=86422.7p
.meas tran v_qs2_85 find v(qs2) at=86422.7p
.meas tran v_qs3_85 find v(qs3) at=86422.7p
.meas tran v_qc4_85 find v(qc4) at=86422.7p
.meas tran v_qs0_86 find v(qs0) at=87405.7p
.meas tran v_qs1_86 find v(qs1) at=87405.7p
.meas tran v_qs2_86 find v(qs2) at=87405.7p
.meas tran v_qs3_86 find v(qs3) at=87405.7p
.meas tran v_qc4_86 find v(qc4) at=87405.7p
.meas tran v_qs0_87 find v(qs0) at=88388.7p
.meas tran v_qs1_87 find v(qs1) at=88388.7p
.meas tran v_qs2_87 find v(qs2) at=88388.7p
.meas tran v_qs3_87 find v(qs3) at=88388.7p
.meas tran v_qc4_87 find v(qc4) at=88388.7p
.meas tran v_qs0_88 find v(qs0) at=89371.7p
.meas tran v_qs1_88 find v(qs1) at=89371.7p
.meas tran v_qs2_88 find v(qs2) at=89371.7p
.meas tran v_qs3_88 find v(qs3) at=89371.7p
.meas tran v_qc4_88 find v(qc4) at=89371.7p
.meas tran v_qs0_89 find v(qs0) at=90354.7p
.meas tran v_qs1_89 find v(qs1) at=90354.7p
.meas tran v_qs2_89 find v(qs2) at=90354.7p
.meas tran v_qs3_89 find v(qs3) at=90354.7p
.meas tran v_qc4_89 find v(qc4) at=90354.7p
.meas tran v_qs0_90 find v(qs0) at=91337.7p
.meas tran v_qs1_90 find v(qs1) at=91337.7p
.meas tran v_qs2_90 find v(qs2) at=91337.7p
.meas tran v_qs3_90 find v(qs3) at=91337.7p
.meas tran v_qc4_90 find v(qc4) at=91337.7p
.meas tran v_qs0_91 find v(qs0) at=92320.7p
.meas tran v_qs1_91 find v(qs1) at=92320.7p
.meas tran v_qs2_91 find v(qs2) at=92320.7p
.meas tran v_qs3_91 find v(qs3) at=92320.7p
.meas tran v_qc4_91 find v(qc4) at=92320.7p
.meas tran v_qs0_92 find v(qs0) at=93303.7p
.meas tran v_qs1_92 find v(qs1) at=93303.7p
.meas tran v_qs2_92 find v(qs2) at=93303.7p
.meas tran v_qs3_92 find v(qs3) at=93303.7p
.meas tran v_qc4_92 find v(qc4) at=93303.7p
.meas tran v_qs0_93 find v(qs0) at=94286.7p
.meas tran v_qs1_93 find v(qs1) at=94286.7p
.meas tran v_qs2_93 find v(qs2) at=94286.7p
.meas tran v_qs3_93 find v(qs3) at=94286.7p
.meas tran v_qc4_93 find v(qc4) at=94286.7p
.meas tran v_qs0_94 find v(qs0) at=95269.7p
.meas tran v_qs1_94 find v(qs1) at=95269.7p
.meas tran v_qs2_94 find v(qs2) at=95269.7p
.meas tran v_qs3_94 find v(qs3) at=95269.7p
.meas tran v_qc4_94 find v(qc4) at=95269.7p
.meas tran v_qs0_95 find v(qs0) at=96252.7p
.meas tran v_qs1_95 find v(qs1) at=96252.7p
.meas tran v_qs2_95 find v(qs2) at=96252.7p
.meas tran v_qs3_95 find v(qs3) at=96252.7p
.meas tran v_qc4_95 find v(qc4) at=96252.7p
.meas tran v_qs0_96 find v(qs0) at=97235.7p
.meas tran v_qs1_96 find v(qs1) at=97235.7p
.meas tran v_qs2_96 find v(qs2) at=97235.7p
.meas tran v_qs3_96 find v(qs3) at=97235.7p
.meas tran v_qc4_96 find v(qc4) at=97235.7p
.meas tran v_qs0_97 find v(qs0) at=98218.7p
.meas tran v_qs1_97 find v(qs1) at=98218.7p
.meas tran v_qs2_97 find v(qs2) at=98218.7p
.meas tran v_qs3_97 find v(qs3) at=98218.7p
.meas tran v_qc4_97 find v(qc4) at=98218.7p
.meas tran v_qs0_98 find v(qs0) at=99201.7p
.meas tran v_qs1_98 find v(qs1) at=99201.7p
.meas tran v_qs2_98 find v(qs2) at=99201.7p
.meas tran v_qs3_98 find v(qs3) at=99201.7p
.meas tran v_qc4_98 find v(qc4) at=99201.7p
.meas tran v_qs0_99 find v(qs0) at=100185p
.meas tran v_qs1_99 find v(qs1) at=100185p
.meas tran v_qs2_99 find v(qs2) at=100185p
.meas tran v_qs3_99 find v(qs3) at=100185p
.meas tran v_qc4_99 find v(qc4) at=100185p
.meas tran v_qs0_100 find v(qs0) at=101168p
.meas tran v_qs1_100 find v(qs1) at=101168p
.meas tran v_qs2_100 find v(qs2) at=101168p
.meas tran v_qs3_100 find v(qs3) at=101168p
.meas tran v_qc4_100 find v(qc4) at=101168p
.meas tran v_qs0_101 find v(qs0) at=102151p
.meas tran v_qs1_101 find v(qs1) at=102151p
.meas tran v_qs2_101 find v(qs2) at=102151p
.meas tran v_qs3_101 find v(qs3) at=102151p
.meas tran v_qc4_101 find v(qc4) at=102151p
.meas tran v_qs0_102 find v(qs0) at=103134p
.meas tran v_qs1_102 find v(qs1) at=103134p
.meas tran v_qs2_102 find v(qs2) at=103134p
.meas tran v_qs3_102 find v(qs3) at=103134p
.meas tran v_qc4_102 find v(qc4) at=103134p
.meas tran v_qs0_103 find v(qs0) at=104117p
.meas tran v_qs1_103 find v(qs1) at=104117p
.meas tran v_qs2_103 find v(qs2) at=104117p
.meas tran v_qs3_103 find v(qs3) at=104117p
.meas tran v_qc4_103 find v(qc4) at=104117p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=1983p to=3066p
.meas tran tq_ar3_1 when v(xdut.ar3)=0.9 cross=1 from=1983p to=3066p
.meas tran tq_br0_1 when v(xdut.br0)=0.9 cross=1 from=1983p to=3066p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=1983p to=3066p
.meas tran tq_cr_1 when v(xdut.cr)=0.9 cross=1 from=1983p to=3066p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1983p to=3066p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1983p to=3066p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1983p to=3066p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1983p to=3066p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1983p to=3066p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1983p to=3066p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1983p to=3066p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1983p to=3066p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1983p to=3066p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1983p to=3066p
.meas tran tq_ar0_2 when v(xdut.ar0)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_ar2_2 when v(xdut.ar2)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_ar3_2 when v(xdut.ar3)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_br0_2 when v(xdut.br0)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_br3_2 when v(xdut.br3)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2966p to=4049p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2966p to=4049p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2966p to=4049p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2966p to=4049p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2966p to=4049p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2966p to=4049p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2966p to=4049p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2966p to=4049p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2966p to=4049p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2966p to=4049p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2966p to=4049p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=3949p to=5032p
.meas tran tq_ar2_3 when v(xdut.ar2)=0.9 cross=1 from=3949p to=5032p
.meas tran tq_br0_3 when v(xdut.br0)=0.9 cross=1 from=3949p to=5032p
.meas tran tq_cr_3 when v(xdut.cr)=0.9 cross=1 from=3949p to=5032p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3949p to=5032p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3949p to=5032p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3949p to=5032p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3949p to=5032p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3949p to=5032p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3949p to=5032p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3949p to=5032p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3949p to=5032p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3949p to=5032p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3949p to=5032p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=4932p to=6015p
.meas tran tq_br0_4 when v(xdut.br0)=0.9 cross=1 from=4932p to=6015p
.meas tran tq_br1_4 when v(xdut.br1)=0.9 cross=1 from=4932p to=6015p
.meas tran tq_br2_4 when v(xdut.br2)=0.9 cross=1 from=4932p to=6015p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=4932p to=6015p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4932p to=6015p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4932p to=6015p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4932p to=6015p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4932p to=6015p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4932p to=6015p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4932p to=6015p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4932p to=6015p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4932p to=6015p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4932p to=6015p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4932p to=6015p
.meas tran tq_ar2_5 when v(xdut.ar2)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_ar3_5 when v(xdut.ar3)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_br0_5 when v(xdut.br0)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_br2_5 when v(xdut.br2)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_br3_5 when v(xdut.br3)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_cr_5 when v(xdut.cr)=0.9 cross=1 from=5915p to=6998p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=5915p to=6998p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=5915p to=6998p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=5915p to=6998p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=5915p to=6998p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=5915p to=6998p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=5915p to=6998p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=5915p to=6998p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=5915p to=6998p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=5915p to=6998p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=5915p to=6998p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_ar3_6 when v(xdut.ar3)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_br1_6 when v(xdut.br1)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_cr_6 when v(xdut.cr)=0.9 cross=1 from=6898p to=7981p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=6898p to=7981p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=6898p to=7981p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=6898p to=7981p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=6898p to=7981p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=6898p to=7981p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=6898p to=7981p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=6898p to=7981p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=6898p to=7981p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=6898p to=7981p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=6898p to=7981p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_ar2_7 when v(xdut.ar2)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_br1_7 when v(xdut.br1)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_br2_7 when v(xdut.br2)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_br3_7 when v(xdut.br3)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=7881p to=8964p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=7881p to=8964p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=7881p to=8964p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=7881p to=8964p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=7881p to=8964p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=7881p to=8964p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=7881p to=8964p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=7881p to=8964p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=7881p to=8964p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=7881p to=8964p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=7881p to=8964p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_ar3_8 when v(xdut.ar3)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_br0_8 when v(xdut.br0)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_cr_8 when v(xdut.cr)=0.9 cross=1 from=8864p to=9947p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=8864p to=9947p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=8864p to=9947p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=8864p to=9947p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=8864p to=9947p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=8864p to=9947p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=8864p to=9947p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=8864p to=9947p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=8864p to=9947p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=8864p to=9947p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=8864p to=9947p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_br0_9 when v(xdut.br0)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=9847p to=10930p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=9847p to=10930p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=9847p to=10930p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=9847p to=10930p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=9847p to=10930p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=9847p to=10930p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=9847p to=10930p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=9847p to=10930p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=9847p to=10930p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=9847p to=10930p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=9847p to=10930p
.meas tran tq_ar0_10 when v(xdut.ar0)=0.9 cross=1 from=10830p to=11913p
.meas tran tq_ar2_10 when v(xdut.ar2)=0.9 cross=1 from=10830p to=11913p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=10830p to=11913p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=10830p to=11913p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=10830p to=11913p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=10830p to=11913p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=10830p to=11913p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=10830p to=11913p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=10830p to=11913p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=10830p to=11913p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=10830p to=11913p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=10830p to=11913p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=11813p to=12896p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=11813p to=12896p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=11813p to=12896p
.meas tran tq_br0_11 when v(xdut.br0)=0.9 cross=1 from=11813p to=12896p
.meas tran tq_br3_11 when v(xdut.br3)=0.9 cross=1 from=11813p to=12896p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=11813p to=12896p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=11813p to=12896p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=11813p to=12896p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=11813p to=12896p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=11813p to=12896p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=11813p to=12896p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=11813p to=12896p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=11813p to=12896p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=11813p to=12896p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=11813p to=12896p
.meas tran tq_ar0_12 when v(xdut.ar0)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_br2_12 when v(xdut.br2)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_cr_12 when v(xdut.cr)=0.9 cross=1 from=12796p to=13879p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=12796p to=13879p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=12796p to=13879p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=12796p to=13879p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=12796p to=13879p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=12796p to=13879p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=12796p to=13879p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=12796p to=13879p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=12796p to=13879p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=12796p to=13879p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=12796p to=13879p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=13779p to=14862p
.meas tran tq_br2_13 when v(xdut.br2)=0.9 cross=1 from=13779p to=14862p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=13779p to=14862p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=13779p to=14862p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=13779p to=14862p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=13779p to=14862p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=13779p to=14862p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=13779p to=14862p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=13779p to=14862p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=13779p to=14862p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=13779p to=14862p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=13779p to=14862p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=13779p to=14862p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=14762p to=15845p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=14762p to=15845p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=14762p to=15845p
.meas tran tq_br3_14 when v(xdut.br3)=0.9 cross=1 from=14762p to=15845p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=14762p to=15845p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=14762p to=15845p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=14762p to=15845p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=14762p to=15845p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=14762p to=15845p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=14762p to=15845p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=14762p to=15845p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=14762p to=15845p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=14762p to=15845p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=14762p to=15845p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=14762p to=15845p
.meas tran tq_ar0_15 when v(xdut.ar0)=0.9 cross=1 from=15745p to=16828p
.meas tran tq_br2_15 when v(xdut.br2)=0.9 cross=1 from=15745p to=16828p
.meas tran tq_cr_15 when v(xdut.cr)=0.9 cross=1 from=15745p to=16828p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=15745p to=16828p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=15745p to=16828p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=15745p to=16828p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=15745p to=16828p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=15745p to=16828p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=15745p to=16828p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=15745p to=16828p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=15745p to=16828p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=15745p to=16828p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=15745p to=16828p
.meas tran tq_ar0_16 when v(xdut.ar0)=0.9 cross=1 from=16728p to=17811p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=16728p to=17811p
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=16728p to=17811p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=16728p to=17811p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=16728p to=17811p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=16728p to=17811p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=16728p to=17811p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=16728p to=17811p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=16728p to=17811p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=16728p to=17811p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=16728p to=17811p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=16728p to=17811p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=16728p to=17811p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=16728p to=17811p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=17711p to=18794p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=17711p to=18794p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=17711p to=18794p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=17711p to=18794p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=17711p to=18794p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=17711p to=18794p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=17711p to=18794p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=17711p to=18794p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=17711p to=18794p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=17711p to=18794p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=17711p to=18794p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=17711p to=18794p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=17711p to=18794p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=17711p to=18794p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=17711p to=18794p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=18694p to=19777p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=18694p to=19777p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=18694p to=19777p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=18694p to=19777p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=18694p to=19777p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=18694p to=19777p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=18694p to=19777p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=18694p to=19777p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=18694p to=19777p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=18694p to=19777p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=18694p to=19777p
.meas tran tq_ar1_19 when v(xdut.ar1)=0.9 cross=1 from=19677p to=20760p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=19677p to=20760p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=19677p to=20760p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=19677p to=20760p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=19677p to=20760p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=19677p to=20760p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=19677p to=20760p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=19677p to=20760p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=19677p to=20760p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=19677p to=20760p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=19677p to=20760p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=19677p to=20760p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=19677p to=20760p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=19677p to=20760p
.meas tran tq_ar1_20 when v(xdut.ar1)=0.9 cross=1 from=20660p to=21743p
.meas tran tq_ar2_20 when v(xdut.ar2)=0.9 cross=1 from=20660p to=21743p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=20660p to=21743p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=20660p to=21743p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=20660p to=21743p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=20660p to=21743p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=20660p to=21743p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=20660p to=21743p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=20660p to=21743p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=20660p to=21743p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=20660p to=21743p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=20660p to=21743p
.meas tran tq_ar1_21 when v(xdut.ar1)=0.9 cross=1 from=21643p to=22726p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=21643p to=22726p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=21643p to=22726p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=21643p to=22726p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=21643p to=22726p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=21643p to=22726p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=21643p to=22726p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=21643p to=22726p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=21643p to=22726p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=21643p to=22726p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=21643p to=22726p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=21643p to=22726p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=21643p to=22726p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=22626p to=23709p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=22626p to=23709p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=22626p to=23709p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=22626p to=23709p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=22626p to=23709p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=22626p to=23709p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=22626p to=23709p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=22626p to=23709p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=22626p to=23709p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=22626p to=23709p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=22626p to=23709p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=22626p to=23709p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=22626p to=23709p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=22626p to=23709p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=22626p to=23709p
.meas tran tq_ar0_23 when v(xdut.ar0)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_br3_23 when v(xdut.br3)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_cr_23 when v(xdut.cr)=0.9 cross=1 from=23609p to=24692p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=23609p to=24692p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=23609p to=24692p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=23609p to=24692p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=23609p to=24692p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=23609p to=24692p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=23609p to=24692p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=23609p to=24692p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=23609p to=24692p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=23609p to=24692p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=23609p to=24692p
.meas tran tq_ar2_24 when v(xdut.ar2)=0.9 cross=1 from=24592p to=25675p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=24592p to=25675p
.meas tran tq_br0_24 when v(xdut.br0)=0.9 cross=1 from=24592p to=25675p
.meas tran tq_br1_24 when v(xdut.br1)=0.9 cross=1 from=24592p to=25675p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=24592p to=25675p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=24592p to=25675p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=24592p to=25675p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=24592p to=25675p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=24592p to=25675p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=24592p to=25675p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=24592p to=25675p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=24592p to=25675p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=24592p to=25675p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=24592p to=25675p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=24592p to=25675p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=25575p to=26658p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=25575p to=26658p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=25575p to=26658p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=25575p to=26658p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=25575p to=26658p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=25575p to=26658p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=25575p to=26658p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=25575p to=26658p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=25575p to=26658p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=25575p to=26658p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=25575p to=26658p
.meas tran tq_cr_26 when v(xdut.cr)=0.9 cross=1 from=26558p to=27641p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=26558p to=27641p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=26558p to=27641p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=26558p to=27641p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=26558p to=27641p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=26558p to=27641p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=26558p to=27641p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=26558p to=27641p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=26558p to=27641p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=26558p to=27641p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=26558p to=27641p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=27541p to=28624p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=27541p to=28624p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=27541p to=28624p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=27541p to=28624p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=27541p to=28624p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=27541p to=28624p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=27541p to=28624p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=27541p to=28624p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=27541p to=28624p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=27541p to=28624p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=27541p to=28624p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=28524p to=29607p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=28524p to=29607p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=28524p to=29607p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=28524p to=29607p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=28524p to=29607p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=28524p to=29607p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=28524p to=29607p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=28524p to=29607p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=28524p to=29607p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=28524p to=29607p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=28524p to=29607p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=29507p to=30590p
.meas tran tq_cr_29 when v(xdut.cr)=0.9 cross=1 from=29507p to=30590p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=29507p to=30590p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=29507p to=30590p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=29507p to=30590p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=29507p to=30590p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=29507p to=30590p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=29507p to=30590p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=29507p to=30590p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=29507p to=30590p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=29507p to=30590p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=29507p to=30590p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=30490p to=31573p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=30490p to=31573p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=30490p to=31573p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=30490p to=31573p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=30490p to=31573p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=30490p to=31573p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=30490p to=31573p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=30490p to=31573p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=30490p to=31573p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=30490p to=31573p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=30490p to=31573p
.meas tran tq_ar0_31 when v(xdut.ar0)=0.9 cross=1 from=31473p to=32556p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=31473p to=32556p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=31473p to=32556p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=31473p to=32556p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=31473p to=32556p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=31473p to=32556p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=31473p to=32556p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=31473p to=32556p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=31473p to=32556p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=31473p to=32556p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=31473p to=32556p
.meas tran tq_ar0_32 when v(xdut.ar0)=0.9 cross=1 from=32456p to=33539p
.meas tran tq_br0_32 when v(xdut.br0)=0.9 cross=1 from=32456p to=33539p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=32456p to=33539p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=32456p to=33539p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=32456p to=33539p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=32456p to=33539p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=32456p to=33539p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=32456p to=33539p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=32456p to=33539p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=32456p to=33539p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=32456p to=33539p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=32456p to=33539p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=33439p to=34522p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=33439p to=34522p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=33439p to=34522p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=33439p to=34522p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=33439p to=34522p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=33439p to=34522p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=33439p to=34522p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=33439p to=34522p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=33439p to=34522p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=33439p to=34522p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=33439p to=34522p
.meas tran tq_ar0_34 when v(xdut.ar0)=0.9 cross=1 from=34422p to=35505p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=34422p to=35505p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=34422p to=35505p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=34422p to=35505p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=34422p to=35505p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=34422p to=35505p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=34422p to=35505p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=34422p to=35505p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=34422p to=35505p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=34422p to=35505p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=34422p to=35505p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=35405p to=36488p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=35405p to=36488p
.meas tran tq_cr_35 when v(xdut.cr)=0.9 cross=1 from=35405p to=36488p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=35405p to=36488p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=35405p to=36488p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=35405p to=36488p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=35405p to=36488p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=35405p to=36488p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=35405p to=36488p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=35405p to=36488p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=35405p to=36488p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=35405p to=36488p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=35405p to=36488p
.meas tran tq_br1_36 when v(xdut.br1)=0.9 cross=1 from=36388p to=37471p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=36388p to=37471p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=36388p to=37471p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=36388p to=37471p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=36388p to=37471p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=36388p to=37471p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=36388p to=37471p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=36388p to=37471p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=36388p to=37471p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=36388p to=37471p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=36388p to=37471p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=37371p to=38454p
.meas tran tq_cr_37 when v(xdut.cr)=0.9 cross=1 from=37371p to=38454p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=37371p to=38454p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=37371p to=38454p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=37371p to=38454p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=37371p to=38454p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=37371p to=38454p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=37371p to=38454p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=37371p to=38454p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=37371p to=38454p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=37371p to=38454p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=37371p to=38454p
.meas tran tq_ar1_38 when v(xdut.ar1)=0.9 cross=1 from=38354p to=39437p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=38354p to=39437p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=38354p to=39437p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=38354p to=39437p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=38354p to=39437p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=38354p to=39437p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=38354p to=39437p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=38354p to=39437p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=38354p to=39437p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=38354p to=39437p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=38354p to=39437p
.meas tran tq_ar1_39 when v(xdut.ar1)=0.9 cross=1 from=39337p to=40420p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=39337p to=40420p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=39337p to=40420p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=39337p to=40420p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=39337p to=40420p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=39337p to=40420p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=39337p to=40420p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=39337p to=40420p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=39337p to=40420p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=39337p to=40420p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=39337p to=40420p
.meas tran tq_ar1_40 when v(xdut.ar1)=0.9 cross=1 from=40320p to=41403p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=40320p to=41403p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=40320p to=41403p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=40320p to=41403p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=40320p to=41403p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=40320p to=41403p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=40320p to=41403p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=40320p to=41403p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=40320p to=41403p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=40320p to=41403p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=40320p to=41403p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=40320p to=41403p
.meas tran tq_ar2_41 when v(xdut.ar2)=0.9 cross=1 from=41303p to=42386p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=41303p to=42386p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=41303p to=42386p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=41303p to=42386p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=41303p to=42386p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=41303p to=42386p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=41303p to=42386p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=41303p to=42386p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=41303p to=42386p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=41303p to=42386p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=41303p to=42386p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=42286p to=43369p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=42286p to=43369p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=42286p to=43369p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=42286p to=43369p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=42286p to=43369p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=42286p to=43369p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=42286p to=43369p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=42286p to=43369p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=42286p to=43369p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=42286p to=43369p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=42286p to=43369p
.meas tran tq_ar2_43 when v(xdut.ar2)=0.9 cross=1 from=43269p to=44352p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=43269p to=44352p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=43269p to=44352p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=43269p to=44352p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=43269p to=44352p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=43269p to=44352p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=43269p to=44352p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=43269p to=44352p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=43269p to=44352p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=43269p to=44352p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=43269p to=44352p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=43269p to=44352p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=44252p to=45335p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=44252p to=45335p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=44252p to=45335p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=44252p to=45335p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=44252p to=45335p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=44252p to=45335p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=44252p to=45335p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=44252p to=45335p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=44252p to=45335p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=44252p to=45335p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=44252p to=45335p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=45235p to=46318p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=45235p to=46318p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=45235p to=46318p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=45235p to=46318p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=45235p to=46318p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=45235p to=46318p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=45235p to=46318p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=45235p to=46318p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=45235p to=46318p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=45235p to=46318p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=45235p to=46318p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=46218p to=47301p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=46218p to=47301p
.meas tran tq_ar2_46 when v(xdut.ar2)=0.9 cross=1 from=46218p to=47301p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=46218p to=47301p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=46218p to=47301p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=46218p to=47301p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=46218p to=47301p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=46218p to=47301p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=46218p to=47301p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=46218p to=47301p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=46218p to=47301p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=46218p to=47301p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=46218p to=47301p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=46218p to=47301p
.meas tran tq_ar0_47 when v(xdut.ar0)=0.9 cross=1 from=47201p to=48284p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=47201p to=48284p
.meas tran tq_ar2_47 when v(xdut.ar2)=0.9 cross=1 from=47201p to=48284p
.meas tran tq_ar3_47 when v(xdut.ar3)=0.9 cross=1 from=47201p to=48284p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=47201p to=48284p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=47201p to=48284p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=47201p to=48284p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=47201p to=48284p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=47201p to=48284p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=47201p to=48284p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=47201p to=48284p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=47201p to=48284p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=47201p to=48284p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=47201p to=48284p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=47201p to=48284p
.meas tran tq_ar0_48 when v(xdut.ar0)=0.9 cross=1 from=48184p to=49267p
.meas tran tq_ar1_48 when v(xdut.ar1)=0.9 cross=1 from=48184p to=49267p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=48184p to=49267p
.meas tran tq_ar3_48 when v(xdut.ar3)=0.9 cross=1 from=48184p to=49267p
.meas tran tq_cr_48 when v(xdut.cr)=0.9 cross=1 from=48184p to=49267p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=48184p to=49267p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=48184p to=49267p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=48184p to=49267p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=48184p to=49267p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=48184p to=49267p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=48184p to=49267p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=48184p to=49267p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=48184p to=49267p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=48184p to=49267p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=48184p to=49267p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_ar1_49 when v(xdut.ar1)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_ar3_49 when v(xdut.ar3)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_br0_49 when v(xdut.br0)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_br2_49 when v(xdut.br2)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_cr_49 when v(xdut.cr)=0.9 cross=1 from=49167p to=50250p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=49167p to=50250p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=49167p to=50250p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=49167p to=50250p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=49167p to=50250p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=49167p to=50250p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=49167p to=50250p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=49167p to=50250p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=49167p to=50250p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=49167p to=50250p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=49167p to=50250p
.meas tran tq_ar0_50 when v(xdut.ar0)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_ar1_50 when v(xdut.ar1)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_ar2_50 when v(xdut.ar2)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_ar3_50 when v(xdut.ar3)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_br0_50 when v(xdut.br0)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=50150p to=51233p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=50150p to=51233p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=50150p to=51233p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=50150p to=51233p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=50150p to=51233p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=50150p to=51233p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=50150p to=51233p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=50150p to=51233p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=50150p to=51233p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=50150p to=51233p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=50150p to=51233p
.meas tran tq_ar0_51 when v(xdut.ar0)=0.9 cross=1 from=51133p to=52216p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=51133p to=52216p
.meas tran tq_br1_51 when v(xdut.br1)=0.9 cross=1 from=51133p to=52216p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=51133p to=52216p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=51133p to=52216p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=51133p to=52216p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=51133p to=52216p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=51133p to=52216p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=51133p to=52216p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=51133p to=52216p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=51133p to=52216p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=51133p to=52216p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=51133p to=52216p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=51133p to=52216p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_ar1_52 when v(xdut.ar1)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_ar2_52 when v(xdut.ar2)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_ar3_52 when v(xdut.ar3)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_br0_52 when v(xdut.br0)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_cr_52 when v(xdut.cr)=0.9 cross=1 from=52116p to=53199p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=52116p to=53199p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=52116p to=53199p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=52116p to=53199p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=52116p to=53199p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=52116p to=53199p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=52116p to=53199p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=52116p to=53199p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=52116p to=53199p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=52116p to=53199p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=52116p to=53199p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_ar1_53 when v(xdut.ar1)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_br0_53 when v(xdut.br0)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_br2_53 when v(xdut.br2)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=53099p to=54182p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=53099p to=54182p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=53099p to=54182p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=53099p to=54182p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=53099p to=54182p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=53099p to=54182p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=53099p to=54182p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=53099p to=54182p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=53099p to=54182p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=53099p to=54182p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=53099p to=54182p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=54082p to=55165p
.meas tran tq_ar2_54 when v(xdut.ar2)=0.9 cross=1 from=54082p to=55165p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=54082p to=55165p
.meas tran tq_br2_54 when v(xdut.br2)=0.9 cross=1 from=54082p to=55165p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=54082p to=55165p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=54082p to=55165p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=54082p to=55165p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=54082p to=55165p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=54082p to=55165p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=54082p to=55165p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=54082p to=55165p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=54082p to=55165p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=54082p to=55165p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=54082p to=55165p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=55065p to=56148p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=55065p to=56148p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=55065p to=56148p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=55065p to=56148p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=55065p to=56148p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=55065p to=56148p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=55065p to=56148p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=55065p to=56148p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=55065p to=56148p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=55065p to=56148p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=55065p to=56148p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=56048p to=57131p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=56048p to=57131p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=56048p to=57131p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=56048p to=57131p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=56048p to=57131p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=56048p to=57131p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=56048p to=57131p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=56048p to=57131p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=56048p to=57131p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=56048p to=57131p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=56048p to=57131p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=57031p to=58114p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=57031p to=58114p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=57031p to=58114p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=57031p to=58114p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=57031p to=58114p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=57031p to=58114p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=57031p to=58114p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=57031p to=58114p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=57031p to=58114p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=57031p to=58114p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=57031p to=58114p
.meas tran tq_ar0_58 when v(xdut.ar0)=0.9 cross=1 from=58014p to=59097p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=58014p to=59097p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=58014p to=59097p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=58014p to=59097p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=58014p to=59097p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=58014p to=59097p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=58014p to=59097p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=58014p to=59097p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=58014p to=59097p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=58014p to=59097p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=58014p to=59097p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_ar2_59 when v(xdut.ar2)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_ar3_59 when v(xdut.ar3)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_br0_59 when v(xdut.br0)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_br3_59 when v(xdut.br3)=0.9 cross=1 from=58997p to=60080p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=58997p to=60080p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=58997p to=60080p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=58997p to=60080p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=58997p to=60080p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=58997p to=60080p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=58997p to=60080p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=58997p to=60080p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=58997p to=60080p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=58997p to=60080p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=58997p to=60080p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=59980p to=61063p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=59980p to=61063p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=59980p to=61063p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=59980p to=61063p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=59980p to=61063p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=59980p to=61063p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=59980p to=61063p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=59980p to=61063p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=59980p to=61063p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=59980p to=61063p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=59980p to=61063p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=60963p to=62046p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=60963p to=62046p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=60963p to=62046p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=60963p to=62046p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=60963p to=62046p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=60963p to=62046p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=60963p to=62046p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=60963p to=62046p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=60963p to=62046p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=60963p to=62046p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=60963p to=62046p
.meas tran tq_ar0_62 when v(xdut.ar0)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_ar1_62 when v(xdut.ar1)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_ar2_62 when v(xdut.ar2)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_br1_62 when v(xdut.br1)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_br2_62 when v(xdut.br2)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=61946p to=63029p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=61946p to=63029p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=61946p to=63029p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=61946p to=63029p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=61946p to=63029p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=61946p to=63029p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=61946p to=63029p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=61946p to=63029p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=61946p to=63029p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=61946p to=63029p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=61946p to=63029p
.meas tran tq_ar1_63 when v(xdut.ar1)=0.9 cross=1 from=62929p to=64012p
.meas tran tq_ar2_63 when v(xdut.ar2)=0.9 cross=1 from=62929p to=64012p
.meas tran tq_ar3_63 when v(xdut.ar3)=0.9 cross=1 from=62929p to=64012p
.meas tran tq_br2_63 when v(xdut.br2)=0.9 cross=1 from=62929p to=64012p
.meas tran tq_br3_63 when v(xdut.br3)=0.9 cross=1 from=62929p to=64012p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=62929p to=64012p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=62929p to=64012p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=62929p to=64012p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=62929p to=64012p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=62929p to=64012p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=62929p to=64012p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=62929p to=64012p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=62929p to=64012p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=62929p to=64012p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=62929p to=64012p
.meas tran tq_ar2_64 when v(xdut.ar2)=0.9 cross=1 from=63912p to=64995p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=63912p to=64995p
.meas tran tq_br1_64 when v(xdut.br1)=0.9 cross=1 from=63912p to=64995p
.meas tran tq_br3_64 when v(xdut.br3)=0.9 cross=1 from=63912p to=64995p
.meas tran tq_cr_64 when v(xdut.cr)=0.9 cross=1 from=63912p to=64995p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=63912p to=64995p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=63912p to=64995p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=63912p to=64995p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=63912p to=64995p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=63912p to=64995p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=63912p to=64995p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=63912p to=64995p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=63912p to=64995p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=63912p to=64995p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=63912p to=64995p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=64895p to=65978p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=64895p to=65978p
.meas tran tq_br2_65 when v(xdut.br2)=0.9 cross=1 from=64895p to=65978p
.meas tran tq_br3_65 when v(xdut.br3)=0.9 cross=1 from=64895p to=65978p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=64895p to=65978p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=64895p to=65978p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=64895p to=65978p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=64895p to=65978p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=64895p to=65978p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=64895p to=65978p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=64895p to=65978p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=64895p to=65978p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=64895p to=65978p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=64895p to=65978p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=64895p to=65978p
.meas tran tq_ar0_66 when v(xdut.ar0)=0.9 cross=1 from=65878p to=66961p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=65878p to=66961p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=65878p to=66961p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=65878p to=66961p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=65878p to=66961p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=65878p to=66961p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=65878p to=66961p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=65878p to=66961p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=65878p to=66961p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=65878p to=66961p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=65878p to=66961p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=65878p to=66961p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=65878p to=66961p
.meas tran tq_ar1_67 when v(xdut.ar1)=0.9 cross=1 from=66861p to=67944p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=66861p to=67944p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=66861p to=67944p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=66861p to=67944p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=66861p to=67944p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=66861p to=67944p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=66861p to=67944p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=66861p to=67944p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=66861p to=67944p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=66861p to=67944p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=66861p to=67944p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=66861p to=67944p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=66861p to=67944p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=66861p to=67944p
.meas tran tq_ar0_68 when v(xdut.ar0)=0.9 cross=1 from=67844p to=68927p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=67844p to=68927p
.meas tran tq_br3_68 when v(xdut.br3)=0.9 cross=1 from=67844p to=68927p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=67844p to=68927p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=67844p to=68927p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=67844p to=68927p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=67844p to=68927p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=67844p to=68927p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=67844p to=68927p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=67844p to=68927p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=67844p to=68927p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=67844p to=68927p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=67844p to=68927p
.meas tran tq_ar0_69 when v(xdut.ar0)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_ar2_69 when v(xdut.ar2)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_br1_69 when v(xdut.br1)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_br2_69 when v(xdut.br2)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=68827p to=69910p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=68827p to=69910p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=68827p to=69910p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=68827p to=69910p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=68827p to=69910p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=68827p to=69910p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=68827p to=69910p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=68827p to=69910p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=68827p to=69910p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=68827p to=69910p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=68827p to=69910p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_ar3_70 when v(xdut.ar3)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_br3_70 when v(xdut.br3)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_cr_70 when v(xdut.cr)=0.9 cross=1 from=69810p to=70893p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=69810p to=70893p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=69810p to=70893p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=69810p to=70893p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=69810p to=70893p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=69810p to=70893p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=69810p to=70893p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=69810p to=70893p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=69810p to=70893p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=69810p to=70893p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=69810p to=70893p
.meas tran tq_ar1_71 when v(xdut.ar1)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_ar3_71 when v(xdut.ar3)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_br0_71 when v(xdut.br0)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_br3_71 when v(xdut.br3)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_cr_71 when v(xdut.cr)=0.9 cross=1 from=70793p to=71876p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=70793p to=71876p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=70793p to=71876p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=70793p to=71876p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=70793p to=71876p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=70793p to=71876p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=70793p to=71876p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=70793p to=71876p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=70793p to=71876p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=70793p to=71876p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=70793p to=71876p
.meas tran tq_ar0_72 when v(xdut.ar0)=0.9 cross=1 from=71776p to=72859p
.meas tran tq_ar1_72 when v(xdut.ar1)=0.9 cross=1 from=71776p to=72859p
.meas tran tq_ar2_72 when v(xdut.ar2)=0.9 cross=1 from=71776p to=72859p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=71776p to=72859p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=71776p to=72859p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=71776p to=72859p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=71776p to=72859p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=71776p to=72859p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=71776p to=72859p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=71776p to=72859p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=71776p to=72859p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=71776p to=72859p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=71776p to=72859p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=71776p to=72859p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=71776p to=72859p
.meas tran tq_ar1_73 when v(xdut.ar1)=0.9 cross=1 from=72759p to=73842p
.meas tran tq_ar2_73 when v(xdut.ar2)=0.9 cross=1 from=72759p to=73842p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=72759p to=73842p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=72759p to=73842p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=72759p to=73842p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=72759p to=73842p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=72759p to=73842p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=72759p to=73842p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=72759p to=73842p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=72759p to=73842p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=72759p to=73842p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=72759p to=73842p
.meas tran tq_ar0_74 when v(xdut.ar0)=0.9 cross=1 from=73742p to=74825p
.meas tran tq_ar1_74 when v(xdut.ar1)=0.9 cross=1 from=73742p to=74825p
.meas tran tq_ar2_74 when v(xdut.ar2)=0.9 cross=1 from=73742p to=74825p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=73742p to=74825p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=73742p to=74825p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=73742p to=74825p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=73742p to=74825p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=73742p to=74825p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=73742p to=74825p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=73742p to=74825p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=73742p to=74825p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=73742p to=74825p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=73742p to=74825p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=74725p to=75808p
.meas tran tq_br0_75 when v(xdut.br0)=0.9 cross=1 from=74725p to=75808p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=74725p to=75808p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=74725p to=75808p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=74725p to=75808p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=74725p to=75808p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=74725p to=75808p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=74725p to=75808p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=74725p to=75808p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=74725p to=75808p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=74725p to=75808p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=74725p to=75808p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=74725p to=75808p
.meas tran tq_ar0_76 when v(xdut.ar0)=0.9 cross=1 from=75708p to=76791p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=75708p to=76791p
.meas tran tq_br2_76 when v(xdut.br2)=0.9 cross=1 from=75708p to=76791p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=75708p to=76791p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=75708p to=76791p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=75708p to=76791p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=75708p to=76791p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=75708p to=76791p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=75708p to=76791p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=75708p to=76791p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=75708p to=76791p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=75708p to=76791p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=75708p to=76791p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=75708p to=76791p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=76691p to=77774p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=76691p to=77774p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=76691p to=77774p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=76691p to=77774p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=76691p to=77774p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=76691p to=77774p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=76691p to=77774p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=76691p to=77774p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=76691p to=77774p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=76691p to=77774p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=76691p to=77774p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=76691p to=77774p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=76691p to=77774p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=76691p to=77774p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=77674p to=78757p
.meas tran tq_br0_78 when v(xdut.br0)=0.9 cross=1 from=77674p to=78757p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=77674p to=78757p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=77674p to=78757p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=77674p to=78757p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=77674p to=78757p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=77674p to=78757p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=77674p to=78757p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=77674p to=78757p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=77674p to=78757p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=77674p to=78757p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=77674p to=78757p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=77674p to=78757p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=77674p to=78757p
.meas tran tq_ar0_79 when v(xdut.ar0)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_ar1_79 when v(xdut.ar1)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_br0_79 when v(xdut.br0)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_br2_79 when v(xdut.br2)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_br3_79 when v(xdut.br3)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=78657p to=79740p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=78657p to=79740p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=78657p to=79740p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=78657p to=79740p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=78657p to=79740p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=78657p to=79740p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=78657p to=79740p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=78657p to=79740p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=78657p to=79740p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=78657p to=79740p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=78657p to=79740p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=79640p to=80723p
.meas tran tq_br3_80 when v(xdut.br3)=0.9 cross=1 from=79640p to=80723p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=79640p to=80723p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=79640p to=80723p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=79640p to=80723p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=79640p to=80723p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=79640p to=80723p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=79640p to=80723p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=79640p to=80723p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=79640p to=80723p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=79640p to=80723p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=79640p to=80723p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=79640p to=80723p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=80623p to=81706p
.meas tran tq_ar1_81 when v(xdut.ar1)=0.9 cross=1 from=80623p to=81706p
.meas tran tq_ar3_81 when v(xdut.ar3)=0.9 cross=1 from=80623p to=81706p
.meas tran tq_br0_81 when v(xdut.br0)=0.9 cross=1 from=80623p to=81706p
.meas tran tq_br1_81 when v(xdut.br1)=0.9 cross=1 from=80623p to=81706p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=80623p to=81706p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=80623p to=81706p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=80623p to=81706p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=80623p to=81706p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=80623p to=81706p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=80623p to=81706p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=80623p to=81706p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=80623p to=81706p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=80623p to=81706p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=80623p to=81706p
.meas tran tq_ar0_82 when v(xdut.ar0)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_ar1_82 when v(xdut.ar1)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_br2_82 when v(xdut.br2)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_cr_82 when v(xdut.cr)=0.9 cross=1 from=81606p to=82689p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=81606p to=82689p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=81606p to=82689p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=81606p to=82689p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=81606p to=82689p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=81606p to=82689p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=81606p to=82689p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=81606p to=82689p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=81606p to=82689p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=81606p to=82689p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=81606p to=82689p
.meas tran tq_ar1_83 when v(xdut.ar1)=0.9 cross=1 from=82589p to=83672p
.meas tran tq_br0_83 when v(xdut.br0)=0.9 cross=1 from=82589p to=83672p
.meas tran tq_br1_83 when v(xdut.br1)=0.9 cross=1 from=82589p to=83672p
.meas tran tq_br3_83 when v(xdut.br3)=0.9 cross=1 from=82589p to=83672p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=82589p to=83672p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=82589p to=83672p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=82589p to=83672p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=82589p to=83672p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=82589p to=83672p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=82589p to=83672p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=82589p to=83672p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=82589p to=83672p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=82589p to=83672p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=82589p to=83672p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=83572p to=84655p
.meas tran tq_br3_84 when v(xdut.br3)=0.9 cross=1 from=83572p to=84655p
.meas tran tq_cr_84 when v(xdut.cr)=0.9 cross=1 from=83572p to=84655p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=83572p to=84655p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=83572p to=84655p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=83572p to=84655p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=83572p to=84655p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=83572p to=84655p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=83572p to=84655p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=83572p to=84655p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=83572p to=84655p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=83572p to=84655p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=83572p to=84655p
.meas tran tq_ar0_85 when v(xdut.ar0)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_ar3_85 when v(xdut.ar3)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_br0_85 when v(xdut.br0)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_cr_85 when v(xdut.cr)=0.9 cross=1 from=84555p to=85638p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=84555p to=85638p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=84555p to=85638p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=84555p to=85638p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=84555p to=85638p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=84555p to=85638p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=84555p to=85638p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=84555p to=85638p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=84555p to=85638p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=84555p to=85638p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=84555p to=85638p
.meas tran tq_ar1_86 when v(xdut.ar1)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_ar2_86 when v(xdut.ar2)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_br1_86 when v(xdut.br1)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_cr_86 when v(xdut.cr)=0.9 cross=1 from=85538p to=86621p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=85538p to=86621p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=85538p to=86621p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=85538p to=86621p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=85538p to=86621p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=85538p to=86621p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=85538p to=86621p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=85538p to=86621p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=85538p to=86621p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=85538p to=86621p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=85538p to=86621p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_ar3_87 when v(xdut.ar3)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_br0_87 when v(xdut.br0)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_br1_87 when v(xdut.br1)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_br2_87 when v(xdut.br2)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_br3_87 when v(xdut.br3)=0.9 cross=1 from=86521p to=87604p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=86521p to=87604p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=86521p to=87604p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=86521p to=87604p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=86521p to=87604p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=86521p to=87604p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=86521p to=87604p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=86521p to=87604p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=86521p to=87604p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=86521p to=87604p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=86521p to=87604p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_ar1_88 when v(xdut.ar1)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_br0_88 when v(xdut.br0)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_br2_88 when v(xdut.br2)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_cr_88 when v(xdut.cr)=0.9 cross=1 from=87504p to=88587p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=87504p to=88587p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=87504p to=88587p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=87504p to=88587p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=87504p to=88587p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=87504p to=88587p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=87504p to=88587p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=87504p to=88587p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=87504p to=88587p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=87504p to=88587p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=87504p to=88587p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=88487p to=89570p
.meas tran tq_ar3_89 when v(xdut.ar3)=0.9 cross=1 from=88487p to=89570p
.meas tran tq_br0_89 when v(xdut.br0)=0.9 cross=1 from=88487p to=89570p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=88487p to=89570p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=88487p to=89570p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=88487p to=89570p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=88487p to=89570p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=88487p to=89570p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=88487p to=89570p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=88487p to=89570p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=88487p to=89570p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=88487p to=89570p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=88487p to=89570p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=88487p to=89570p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=88487p to=89570p
.meas tran tq_ar0_90 when v(xdut.ar0)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_ar1_90 when v(xdut.ar1)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_ar3_90 when v(xdut.ar3)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_br1_90 when v(xdut.br1)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_br3_90 when v(xdut.br3)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=89470p to=90553p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=89470p to=90553p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=89470p to=90553p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=89470p to=90553p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=89470p to=90553p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=89470p to=90553p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=89470p to=90553p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=89470p to=90553p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=89470p to=90553p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=89470p to=90553p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=89470p to=90553p
.meas tran tq_ar0_91 when v(xdut.ar0)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_ar2_91 when v(xdut.ar2)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_ar3_91 when v(xdut.ar3)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_br2_91 when v(xdut.br2)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_br3_91 when v(xdut.br3)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_cr_91 when v(xdut.cr)=0.9 cross=1 from=90453p to=91536p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=90453p to=91536p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=90453p to=91536p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=90453p to=91536p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=90453p to=91536p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=90453p to=91536p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=90453p to=91536p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=90453p to=91536p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=90453p to=91536p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=90453p to=91536p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=90453p to=91536p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_br1_92 when v(xdut.br1)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_br2_92 when v(xdut.br2)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_br3_92 when v(xdut.br3)=0.9 cross=1 from=91436p to=92519p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=91436p to=92519p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=91436p to=92519p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=91436p to=92519p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=91436p to=92519p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=91436p to=92519p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=91436p to=92519p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=91436p to=92519p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=91436p to=92519p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=91436p to=92519p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=91436p to=92519p
.meas tran tq_ar3_93 when v(xdut.ar3)=0.9 cross=1 from=92419p to=93502p
.meas tran tq_br1_93 when v(xdut.br1)=0.9 cross=1 from=92419p to=93502p
.meas tran tq_br3_93 when v(xdut.br3)=0.9 cross=1 from=92419p to=93502p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=92419p to=93502p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=92419p to=93502p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=92419p to=93502p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=92419p to=93502p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=92419p to=93502p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=92419p to=93502p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=92419p to=93502p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=92419p to=93502p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=92419p to=93502p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=92419p to=93502p
.meas tran tq_ar0_94 when v(xdut.ar0)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_ar2_94 when v(xdut.ar2)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=93402p to=94485p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=93402p to=94485p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=93402p to=94485p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=93402p to=94485p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=93402p to=94485p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=93402p to=94485p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=93402p to=94485p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=93402p to=94485p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=93402p to=94485p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=93402p to=94485p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=93402p to=94485p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=94385p to=95468p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=94385p to=95468p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=94385p to=95468p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=94385p to=95468p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=94385p to=95468p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=94385p to=95468p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=94385p to=95468p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=94385p to=95468p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=94385p to=95468p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=94385p to=95468p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=94385p to=95468p
.meas tran tq_ar0_96 when v(xdut.ar0)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_ar1_96 when v(xdut.ar1)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_ar3_96 when v(xdut.ar3)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_br0_96 when v(xdut.br0)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_br1_96 when v(xdut.br1)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_br3_96 when v(xdut.br3)=0.9 cross=1 from=95368p to=96451p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=95368p to=96451p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=95368p to=96451p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=95368p to=96451p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=95368p to=96451p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=95368p to=96451p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=95368p to=96451p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=95368p to=96451p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=95368p to=96451p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=95368p to=96451p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=95368p to=96451p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_ar2_97 when v(xdut.ar2)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_ar3_97 when v(xdut.ar3)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_br1_97 when v(xdut.br1)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_br2_97 when v(xdut.br2)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_cr_97 when v(xdut.cr)=0.9 cross=1 from=96351p to=97434p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=96351p to=97434p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=96351p to=97434p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=96351p to=97434p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=96351p to=97434p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=96351p to=97434p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=96351p to=97434p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=96351p to=97434p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=96351p to=97434p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=96351p to=97434p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=96351p to=97434p
.meas tran tq_ar0_98 when v(xdut.ar0)=0.9 cross=1 from=97334p to=98417p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=97334p to=98417p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=97334p to=98417p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=97334p to=98417p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=97334p to=98417p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=97334p to=98417p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=97334p to=98417p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=97334p to=98417p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=97334p to=98417p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=97334p to=98417p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=97334p to=98417p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=97334p to=98417p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=97334p to=98417p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=97334p to=98417p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_br2_99 when v(xdut.br2)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_cr_99 when v(xdut.cr)=0.9 cross=1 from=98317p to=99400p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=98317p to=99400p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=98317p to=99400p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=98317p to=99400p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=98317p to=99400p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=98317p to=99400p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=98317p to=99400p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=98317p to=99400p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=98317p to=99400p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=98317p to=99400p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=98317p to=99400p
.meas tran tq_ar2_100 when v(xdut.ar2)=0.9 cross=1 from=99300p to=100383p
.meas tran tq_ar3_100 when v(xdut.ar3)=0.9 cross=1 from=99300p to=100383p
.meas tran tq_br0_100 when v(xdut.br0)=0.9 cross=1 from=99300p to=100383p
.meas tran tq_br1_100 when v(xdut.br1)=0.9 cross=1 from=99300p to=100383p
.meas tran tl_s0_100 when v(xdut.s0)=0.9 cross=last from=99300p to=100383p
.meas tran tf_s0_100 when v(xdut.s0)=0.9 cross=1 from=99300p to=100383p
.meas tran tl_s1_100 when v(xdut.s1)=0.9 cross=last from=99300p to=100383p
.meas tran tf_s1_100 when v(xdut.s1)=0.9 cross=1 from=99300p to=100383p
.meas tran tl_s2_100 when v(xdut.s2)=0.9 cross=last from=99300p to=100383p
.meas tran tf_s2_100 when v(xdut.s2)=0.9 cross=1 from=99300p to=100383p
.meas tran tl_s3_100 when v(xdut.s3)=0.9 cross=last from=99300p to=100383p
.meas tran tf_s3_100 when v(xdut.s3)=0.9 cross=1 from=99300p to=100383p
.meas tran tl_c4_100 when v(xdut.c4)=0.9 cross=last from=99300p to=100383p
.meas tran tf_c4_100 when v(xdut.c4)=0.9 cross=1 from=99300p to=100383p
.meas tran tq_ar1_101 when v(xdut.ar1)=0.9 cross=1 from=100283p to=101366p
.meas tran tq_br2_101 when v(xdut.br2)=0.9 cross=1 from=100283p to=101366p
.meas tran tq_cr_101 when v(xdut.cr)=0.9 cross=1 from=100283p to=101366p
.meas tran tl_s0_101 when v(xdut.s0)=0.9 cross=last from=100283p to=101366p
.meas tran tf_s0_101 when v(xdut.s0)=0.9 cross=1 from=100283p to=101366p
.meas tran tl_s1_101 when v(xdut.s1)=0.9 cross=last from=100283p to=101366p
.meas tran tf_s1_101 when v(xdut.s1)=0.9 cross=1 from=100283p to=101366p
.meas tran tl_s2_101 when v(xdut.s2)=0.9 cross=last from=100283p to=101366p
.meas tran tf_s2_101 when v(xdut.s2)=0.9 cross=1 from=100283p to=101366p
.meas tran tl_s3_101 when v(xdut.s3)=0.9 cross=last from=100283p to=101366p
.meas tran tf_s3_101 when v(xdut.s3)=0.9 cross=1 from=100283p to=101366p
.meas tran tl_c4_101 when v(xdut.c4)=0.9 cross=last from=100283p to=101366p
.meas tran tf_c4_101 when v(xdut.c4)=0.9 cross=1 from=100283p to=101366p
.meas tran tq_ar0_102 when v(xdut.ar0)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_ar2_102 when v(xdut.ar2)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_br0_102 when v(xdut.br0)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_br2_102 when v(xdut.br2)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_br3_102 when v(xdut.br3)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_cr_102 when v(xdut.cr)=0.9 cross=1 from=101266p to=102349p
.meas tran tl_s0_102 when v(xdut.s0)=0.9 cross=last from=101266p to=102349p
.meas tran tf_s0_102 when v(xdut.s0)=0.9 cross=1 from=101266p to=102349p
.meas tran tl_s1_102 when v(xdut.s1)=0.9 cross=last from=101266p to=102349p
.meas tran tf_s1_102 when v(xdut.s1)=0.9 cross=1 from=101266p to=102349p
.meas tran tl_s2_102 when v(xdut.s2)=0.9 cross=last from=101266p to=102349p
.meas tran tf_s2_102 when v(xdut.s2)=0.9 cross=1 from=101266p to=102349p
.meas tran tl_s3_102 when v(xdut.s3)=0.9 cross=last from=101266p to=102349p
.meas tran tf_s3_102 when v(xdut.s3)=0.9 cross=1 from=101266p to=102349p
.meas tran tl_c4_102 when v(xdut.c4)=0.9 cross=last from=101266p to=102349p
.meas tran tf_c4_102 when v(xdut.c4)=0.9 cross=1 from=101266p to=102349p
.meas tran tq_ar0_103 when v(xdut.ar0)=0.9 cross=1 from=102249p to=103332p
.meas tran tq_ar2_103 when v(xdut.ar2)=0.9 cross=1 from=102249p to=103332p
.meas tran tq_ar3_103 when v(xdut.ar3)=0.9 cross=1 from=102249p to=103332p
.meas tran tq_br1_103 when v(xdut.br1)=0.9 cross=1 from=102249p to=103332p
.meas tran tq_br2_103 when v(xdut.br2)=0.9 cross=1 from=102249p to=103332p
.meas tran tq_br3_103 when v(xdut.br3)=0.9 cross=1 from=102249p to=103332p
.meas tran tl_s0_103 when v(xdut.s0)=0.9 cross=last from=102249p to=103332p
.meas tran tf_s0_103 when v(xdut.s0)=0.9 cross=1 from=102249p to=103332p
.meas tran tl_s1_103 when v(xdut.s1)=0.9 cross=last from=102249p to=103332p
.meas tran tf_s1_103 when v(xdut.s1)=0.9 cross=1 from=102249p to=103332p
.meas tran tl_s2_103 when v(xdut.s2)=0.9 cross=last from=102249p to=103332p
.meas tran tf_s2_103 when v(xdut.s2)=0.9 cross=1 from=102249p to=103332p
.meas tran tl_s3_103 when v(xdut.s3)=0.9 cross=last from=102249p to=103332p
.meas tran tf_s3_103 when v(xdut.s3)=0.9 cross=1 from=102249p to=103332p
.meas tran tl_c4_103 when v(xdut.c4)=0.9 cross=last from=102249p to=103332p
.meas tran tf_c4_103 when v(xdut.c4)=0.9 cross=1 from=102249p to=103332p
.end
