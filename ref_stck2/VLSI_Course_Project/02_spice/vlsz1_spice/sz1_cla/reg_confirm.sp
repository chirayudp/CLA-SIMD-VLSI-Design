* reg_confirm.sp : 120 extra random vectors. Clock period 805 ps, 120 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): B21 EA1 CC0 D00 081 0A1 771 E70 BB1 670 4A0 BC1 371 6F0 DB1 781 1F1 C80 361 F80 E00 221 FD1 181 A00 6B1 551 640 4B1 381 031 2B0 810 5F0 FE0 250 A10 1C0 021 190 480 FA0 3D1 B91 420 EE0 D21 F30 BA0 E00 EE1 061 181 C20 FB1 D60 391 AB0 2D1 1B0 C81 690 E91 EA0 4F0 0D1 E81 390 5D1 FD0 8A0 CE0 C10 521 D10 E51 040 C01 FE1 3C0 2D1 351 FE0 CA1 6A1 241 A31 F21 0C0 761 930 951 7C1 0C0 B31 250 750 450 220 CB0 D90 B21 310 4A0 AD1 DE1 DF0 6A0 D31 331 D11 5D1 F30 601 A40 920 910 8B0 6B1 461
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 352.5p 805p)
Va0 a0 0 PWL(0 1.8 1377.5p 1.8 1427.5p 0 2987.5p 0 3037.5p 1.8 3792.5p 1.8 3842.5p 0 5402.5p 0 5452.5p 1.8 6207.5p 1.8 6257.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 9427.5p 0 9477.5p 1.8 11037.5p 1.8 11087.5p 0 11842.5p 0 11892.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 16672.5p 1.8 16722.5p 0 18282.5p 0 18332.5p 1.8 19892.5p 1.8 19942.5p 0 21502.5p 0 21552.5p 1.8 22307.5p 1.8 22357.5p 0 23917.5p 0 23967.5p 1.8 24722.5p 1.8 24772.5p 0 27137.5p 0 27187.5p 1.8 28747.5p 1.8 28797.5p 0 30357.5p 0 30407.5p 1.8 31162.5p 1.8 31212.5p 0 31967.5p 0 32017.5p 1.8 32772.5p 1.8 32822.5p 0 33577.5p 0 33627.5p 1.8 35992.5p 1.8 36042.5p 0 37602.5p 0 37652.5p 1.8 40017.5p 1.8 40067.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 44042.5p 0 44092.5p 1.8 46457.5p 1.8 46507.5p 0 48067.5p 0 48117.5p 1.8 48872.5p 1.8 48922.5p 0 54507.5p 0 54557.5p 1.8 56922.5p 1.8 56972.5p 0 59337.5p 0 59387.5p 1.8 60947.5p 1.8 60997.5p 0 63362.5p 0 63412.5p 1.8 64972.5p 1.8 65022.5p 0 65777.5p 0 65827.5p 1.8 67387.5p 1.8 67437.5p 0 70607.5p 0 70657.5p 1.8 71412.5p 1.8 71462.5p 0 72217.5p 0 72267.5p 1.8 75437.5p 1.8 75487.5p 0 76242.5p 0 76292.5p 1.8 77047.5p 1.8 77097.5p 0 77852.5p 0 77902.5p 1.8 78657.5p 1.8 78707.5p 0 81072.5p 0 81122.5p 1.8 83487.5p 1.8 83537.5p 0 85097.5p 0 85147.5p 1.8 86707.5p 1.8 86757.5p 0 87512.5p 0 87562.5p 1.8 91537.5p 1.8 91587.5p 0 93147.5p 0 93197.5p 1.8 94757.5p 1.8 94807.5p 0)
Va1 a1 0 PWL(0 1.8 2182.5p 1.8 2232.5p 0 5402.5p 0 5452.5p 1.8 8622.5p 1.8 8672.5p 0 9427.5p 0 9477.5p 1.8 11842.5p 1.8 11892.5p 0 12647.5p 0 12697.5p 1.8 13452.5p 1.8 13502.5p 0 15062.5p 0 15112.5p 1.8 19087.5p 1.8 19137.5p 0 19892.5p 0 19942.5p 1.8 21502.5p 1.8 21552.5p 0 22307.5p 0 22357.5p 1.8 23112.5p 1.8 23162.5p 0 23917.5p 0 23967.5p 1.8 24722.5p 1.8 24772.5p 0 25527.5p 0 25577.5p 1.8 26332.5p 1.8 26382.5p 0 27942.5p 0 27992.5p 1.8 30357.5p 1.8 30407.5p 0 33577.5p 0 33627.5p 1.8 35992.5p 1.8 36042.5p 0 36797.5p 0 36847.5p 1.8 37602.5p 1.8 37652.5p 0 38407.5p 0 38457.5p 1.8 41627.5p 1.8 41677.5p 0 44042.5p 0 44092.5p 1.8 44847.5p 1.8 44897.5p 0 45652.5p 0 45702.5p 1.8 48067.5p 1.8 48117.5p 0 49677.5p 0 49727.5p 1.8 52092.5p 1.8 52142.5p 0 53702.5p 0 53752.5p 1.8 55312.5p 1.8 55362.5p 0 56117.5p 0 56167.5p 1.8 56922.5p 1.8 56972.5p 0 60947.5p 0 60997.5p 1.8 61752.5p 1.8 61802.5p 0 63362.5p 0 63412.5p 1.8 67387.5p 1.8 67437.5p 0 68192.5p 0 68242.5p 1.8 71412.5p 1.8 71462.5p 0 72217.5p 0 72267.5p 1.8 73022.5p 1.8 73072.5p 0 74632.5p 0 74682.5p 1.8 75437.5p 1.8 75487.5p 0 76242.5p 0 76292.5p 1.8 78657.5p 1.8 78707.5p 0 79462.5p 0 79512.5p 1.8 80267.5p 1.8 80317.5p 0 81877.5p 0 81927.5p 1.8 83487.5p 1.8 83537.5p 0 84292.5p 0 84342.5p 1.8 85097.5p 1.8 85147.5p 0 86707.5p 0 86757.5p 1.8 87512.5p 1.8 87562.5p 0 88317.5p 0 88367.5p 1.8 89122.5p 1.8 89172.5p 0 90732.5p 0 90782.5p 1.8 93147.5p 1.8 93197.5p 0 95562.5p 0 95612.5p 1.8 96367.5p 1.8 96417.5p 0)
Va2 a2 0 PWL(0 0 1377.5p 0 1427.5p 1.8 3792.5p 1.8 3842.5p 0 5402.5p 0 5452.5p 1.8 7012.5p 1.8 7062.5p 0 7817.5p 0 7867.5p 1.8 9427.5p 1.8 9477.5p 0 11037.5p 0 11087.5p 1.8 13452.5p 1.8 13502.5p 0 14257.5p 0 14307.5p 1.8 15062.5p 1.8 15112.5p 0 15867.5p 0 15917.5p 1.8 17477.5p 1.8 17527.5p 0 18282.5p 0 18332.5p 1.8 19087.5p 1.8 19137.5p 0 20697.5p 0 20747.5p 1.8 23917.5p 1.8 23967.5p 0 27137.5p 0 27187.5p 1.8 28747.5p 1.8 28797.5p 0 32772.5p 0 32822.5p 1.8 34382.5p 1.8 34432.5p 0 35992.5p 0 36042.5p 1.8 39212.5p 1.8 39262.5p 0 40017.5p 0 40067.5p 1.8 41627.5p 1.8 41677.5p 0 43237.5p 0 43287.5p 1.8 45652.5p 1.8 45702.5p 0 48872.5p 0 48922.5p 1.8 52897.5p 1.8 52947.5p 0 53702.5p 0 53752.5p 1.8 54507.5p 1.8 54557.5p 0 55312.5p 0 55362.5p 1.8 56922.5p 1.8 56972.5p 0 57727.5p 0 57777.5p 1.8 61752.5p 1.8 61802.5p 0 62557.5p 0 62607.5p 1.8 64167.5p 1.8 64217.5p 0 66582.5p 0 66632.5p 1.8 68997.5p 1.8 69047.5p 0 70607.5p 0 70657.5p 1.8 71412.5p 1.8 71462.5p 0 72217.5p 0 72267.5p 1.8 73022.5p 1.8 73072.5p 0 74632.5p 0 74682.5p 1.8 75437.5p 1.8 75487.5p 0 77852.5p 0 77902.5p 1.8 79462.5p 1.8 79512.5p 0 80267.5p 0 80317.5p 1.8 81877.5p 1.8 81927.5p 0 83487.5p 0 83537.5p 1.8 84292.5p 1.8 84342.5p 0 85097.5p 0 85147.5p 1.8 88317.5p 1.8 88367.5p 0 89122.5p 0 89172.5p 1.8 92342.5p 1.8 92392.5p 0 95562.5p 0 95612.5p 1.8)
Va3 a3 0 PWL(0 1.8 3792.5p 1.8 3842.5p 0 6207.5p 0 6257.5p 1.8 7817.5p 1.8 7867.5p 0 9427.5p 0 9477.5p 1.8 10232.5p 1.8 10282.5p 0 11842.5p 0 11892.5p 1.8 12647.5p 1.8 12697.5p 0 14257.5p 0 14307.5p 1.8 15062.5p 1.8 15112.5p 0 15867.5p 0 15917.5p 1.8 17477.5p 1.8 17527.5p 0 18282.5p 0 18332.5p 1.8 19087.5p 1.8 19137.5p 0 19892.5p 0 19942.5p 1.8 20697.5p 1.8 20747.5p 0 26332.5p 0 26382.5p 1.8 27137.5p 1.8 27187.5p 0 27942.5p 0 27992.5p 1.8 28747.5p 1.8 28797.5p 0 29552.5p 0 29602.5p 1.8 30357.5p 1.8 30407.5p 0 33577.5p 0 33627.5p 1.8 34382.5p 1.8 34432.5p 0 35187.5p 0 35237.5p 1.8 35992.5p 1.8 36042.5p 0 36797.5p 0 36847.5p 1.8 41627.5p 1.8 41677.5p 0 43237.5p 0 43287.5p 1.8 45652.5p 1.8 45702.5p 0 46457.5p 0 46507.5p 1.8 47262.5p 1.8 47312.5p 0 48872.5p 0 48922.5p 1.8 49677.5p 1.8 49727.5p 0 50482.5p 0 50532.5p 1.8 52092.5p 1.8 52142.5p 0 53702.5p 0 53752.5p 1.8 54507.5p 1.8 54557.5p 0 56117.5p 0 56167.5p 1.8 59337.5p 1.8 59387.5p 0 60142.5p 0 60192.5p 1.8 61752.5p 1.8 61802.5p 0 62557.5p 0 62607.5p 1.8 64167.5p 1.8 64217.5p 0 66582.5p 0 66632.5p 1.8 68192.5p 1.8 68242.5p 0 69802.5p 0 69852.5p 1.8 71412.5p 1.8 71462.5p 0 73022.5p 0 73072.5p 1.8 74632.5p 1.8 74682.5p 0 76242.5p 0 76292.5p 1.8 77047.5p 1.8 77097.5p 0 80267.5p 0 80317.5p 1.8 82682.5p 1.8 82732.5p 0 84292.5p 0 84342.5p 1.8 86707.5p 1.8 86757.5p 0 87512.5p 0 87562.5p 1.8 88317.5p 1.8 88367.5p 0 89122.5p 0 89172.5p 1.8 89927.5p 1.8 89977.5p 0 90732.5p 0 90782.5p 1.8 91537.5p 1.8 91587.5p 0 92342.5p 0 92392.5p 1.8 95562.5p 1.8 95612.5p 0)
Vb0 b0 0 PWL(0 0 5402.5p 0 5452.5p 1.8 8622.5p 1.8 8672.5p 0 10232.5p 0 10282.5p 1.8 12647.5p 1.8 12697.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0 18282.5p 0 18332.5p 1.8 19087.5p 1.8 19137.5p 0 20697.5p 0 20747.5p 1.8 22307.5p 1.8 22357.5p 0 23112.5p 0 23162.5p 1.8 23917.5p 1.8 23967.5p 0 24722.5p 0 24772.5p 1.8 27942.5p 1.8 27992.5p 0 28747.5p 0 28797.5p 1.8 30357.5p 1.8 30407.5p 0 31967.5p 0 32017.5p 1.8 32772.5p 1.8 32822.5p 0 34382.5p 0 34432.5p 1.8 35992.5p 1.8 36042.5p 0 38407.5p 0 38457.5p 1.8 39212.5p 1.8 39262.5p 0 44042.5p 0 44092.5p 1.8 44847.5p 1.8 44897.5p 0 45652.5p 0 45702.5p 1.8 48872.5p 1.8 48922.5p 0 49677.5p 0 49727.5p 1.8 51287.5p 1.8 51337.5p 0 52092.5p 0 52142.5p 1.8 53702.5p 1.8 53752.5p 0 54507.5p 0 54557.5p 1.8 56922.5p 1.8 56972.5p 0 58532.5p 0 58582.5p 1.8 59337.5p 1.8 59387.5p 0 60142.5p 0 60192.5p 1.8 61752.5p 1.8 61802.5p 0 64972.5p 0 65022.5p 1.8 66582.5p 1.8 66632.5p 0 69802.5p 0 69852.5p 1.8 70607.5p 1.8 70657.5p 0 73022.5p 0 73072.5p 1.8 74632.5p 1.8 74682.5p 0 76242.5p 0 76292.5p 1.8 79462.5p 1.8 79512.5p 0 80267.5p 0 80317.5p 1.8 81877.5p 1.8 81927.5p 0 82682.5p 0 82732.5p 1.8 83487.5p 1.8 83537.5p 0 84292.5p 0 84342.5p 1.8 85097.5p 1.8 85147.5p 0 85902.5p 0 85952.5p 1.8 86707.5p 1.8 86757.5p 0 87512.5p 0 87562.5p 1.8 91537.5p 1.8 91587.5p 0 93952.5p 0 94002.5p 1.8 96367.5p 1.8 96417.5p 0)
Vb1 b1 0 PWL(0 1.8 2182.5p 1.8 2232.5p 0 4597.5p 0 4647.5p 1.8 9427.5p 1.8 9477.5p 0 10232.5p 0 10282.5p 1.8 12647.5p 1.8 12697.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0 17477.5p 0 17527.5p 1.8 18282.5p 1.8 18332.5p 0 20697.5p 0 20747.5p 1.8 21502.5p 1.8 21552.5p 0 23112.5p 0 23162.5p 1.8 23917.5p 1.8 23967.5p 0 24722.5p 0 24772.5p 1.8 26332.5p 1.8 26382.5p 0 27137.5p 0 27187.5p 1.8 28747.5p 1.8 28797.5p 0 31162.5p 0 31212.5p 1.8 31967.5p 1.8 32017.5p 0 33577.5p 0 33627.5p 1.8 34382.5p 1.8 34432.5p 0 35992.5p 0 36042.5p 1.8 40017.5p 1.8 40067.5p 0 40822.5p 0 40872.5p 1.8 42432.5p 1.8 42482.5p 0 43237.5p 0 43287.5p 1.8 45652.5p 1.8 45702.5p 0 46457.5p 0 46507.5p 1.8 47262.5p 1.8 47312.5p 0 48067.5p 0 48117.5p 1.8 48872.5p 1.8 48922.5p 0 51287.5p 0 51337.5p 1.8 52897.5p 1.8 52947.5p 0 56922.5p 0 56972.5p 1.8 58532.5p 1.8 58582.5p 0 59337.5p 0 59387.5p 1.8 60142.5p 1.8 60192.5p 0 63362.5p 0 63412.5p 1.8 64167.5p 1.8 64217.5p 0 66582.5p 0 66632.5p 1.8 68997.5p 1.8 69047.5p 0 69802.5p 0 69852.5p 1.8 71412.5p 1.8 71462.5p 0 72217.5p 0 72267.5p 1.8 73827.5p 1.8 73877.5p 0 76242.5p 0 76292.5p 1.8 77047.5p 1.8 77097.5p 0 79462.5p 0 79512.5p 1.8 81072.5p 1.8 81122.5p 0 81877.5p 0 81927.5p 1.8 82682.5p 1.8 82732.5p 0 83487.5p 0 83537.5p 1.8 84292.5p 1.8 84342.5p 0 85097.5p 0 85147.5p 1.8 89122.5p 1.8 89172.5p 0 90732.5p 0 90782.5p 1.8 91537.5p 1.8 91587.5p 0 93147.5p 0 93197.5p 1.8 93952.5p 1.8 94002.5p 0 94757.5p 0 94807.5p 1.8)
Vb2 b2 0 PWL(0 0 2182.5p 0 2232.5p 1.8 2987.5p 1.8 3037.5p 0 5402.5p 0 5452.5p 1.8 7012.5p 1.8 7062.5p 0 7817.5p 0 7867.5p 1.8 8622.5p 1.8 8672.5p 0 9427.5p 0 9477.5p 1.8 11842.5p 1.8 11892.5p 0 13452.5p 0 13502.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0 18282.5p 0 18332.5p 1.8 19087.5p 1.8 19137.5p 0 21502.5p 0 21552.5p 1.8 23112.5p 1.8 23162.5p 0 27137.5p 0 27187.5p 1.8 29552.5p 1.8 29602.5p 0 30357.5p 0 30407.5p 1.8 31162.5p 1.8 31212.5p 0 34382.5p 0 34432.5p 1.8 35187.5p 1.8 35237.5p 0 36797.5p 0 36847.5p 1.8 37602.5p 1.8 37652.5p 0 40822.5p 0 40872.5p 1.8 42432.5p 1.8 42482.5p 0 44847.5p 0 44897.5p 1.8 45652.5p 1.8 45702.5p 0 47262.5p 0 47312.5p 1.8 48067.5p 1.8 48117.5p 0 52092.5p 0 52142.5p 1.8 53702.5p 1.8 53752.5p 0 55312.5p 0 55362.5p 1.8 56922.5p 1.8 56972.5p 0 57727.5p 0 57777.5p 1.8 58532.5p 1.8 58582.5p 0 60947.5p 0 60997.5p 1.8 62557.5p 1.8 62607.5p 0 63362.5p 0 63412.5p 1.8 67387.5p 1.8 67437.5p 0 68997.5p 0 69047.5p 1.8 69802.5p 1.8 69852.5p 0 71412.5p 0 71462.5p 1.8 73022.5p 1.8 73072.5p 0 73827.5p 0 73877.5p 1.8 76242.5p 1.8 76292.5p 0 77047.5p 0 77097.5p 1.8 79462.5p 1.8 79512.5p 0 84292.5p 0 84342.5p 1.8 86707.5p 1.8 86757.5p 0 89927.5p 0 89977.5p 1.8 90732.5p 1.8 90782.5p 0 92342.5p 0 92392.5p 1.8 93147.5p 1.8 93197.5p 0 96367.5p 0 96417.5p 1.8)
Vb3 b3 0 PWL(0 0 1377.5p 0 1427.5p 1.8 2987.5p 1.8 3037.5p 0 3792.5p 0 3842.5p 1.8 5402.5p 1.8 5452.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 8622.5p 0 8672.5p 1.8 10232.5p 1.8 10282.5p 0 11037.5p 0 11087.5p 1.8 15062.5p 1.8 15112.5p 0 15867.5p 0 15917.5p 1.8 16672.5p 1.8 16722.5p 0 18282.5p 0 18332.5p 1.8 19892.5p 1.8 19942.5p 0 20697.5p 0 20747.5p 1.8 21502.5p 1.8 21552.5p 0 23112.5p 0 23162.5p 1.8 24722.5p 1.8 24772.5p 0 25527.5p 0 25577.5p 1.8 26332.5p 1.8 26382.5p 0 27137.5p 0 27187.5p 1.8 28747.5p 1.8 28797.5p 0 30357.5p 0 30407.5p 1.8 31162.5p 1.8 31212.5p 0 31967.5p 0 32017.5p 1.8 35992.5p 1.8 36042.5p 0 36797.5p 0 36847.5p 1.8 37602.5p 1.8 37652.5p 0 39212.5p 0 39262.5p 1.8 40017.5p 1.8 40067.5p 0 40822.5p 0 40872.5p 1.8 41627.5p 1.8 41677.5p 0 42432.5p 0 42482.5p 1.8 43237.5p 1.8 43287.5p 0 44042.5p 0 44092.5p 1.8 44847.5p 1.8 44897.5p 0 45652.5p 0 45702.5p 1.8 58532.5p 1.8 58582.5p 0 63362.5p 0 63412.5p 1.8 65777.5p 1.8 65827.5p 0 66582.5p 0 66632.5p 1.8 68997.5p 1.8 69047.5p 0 71412.5p 0 71462.5p 1.8 72217.5p 1.8 72267.5p 0 74632.5p 0 74682.5p 1.8 76242.5p 1.8 76292.5p 0 80267.5p 0 80317.5p 1.8 81877.5p 1.8 81927.5p 0 83487.5p 0 83537.5p 1.8 87512.5p 1.8 87562.5p 0 89927.5p 0 89977.5p 1.8 90732.5p 1.8 90782.5p 0 94757.5p 0 94807.5p 1.8 96367.5p 1.8 96417.5p 0)
Vc0 c0 0 PWL(0 1.8 2182.5p 1.8 2232.5p 0 3792.5p 0 3842.5p 1.8 6207.5p 1.8 6257.5p 0 7012.5p 0 7062.5p 1.8 7817.5p 1.8 7867.5p 0 9427.5p 0 9477.5p 1.8 11037.5p 1.8 11087.5p 0 11842.5p 0 11892.5p 1.8 14257.5p 1.8 14307.5p 0 15062.5p 0 15112.5p 1.8 15867.5p 1.8 15917.5p 0 17477.5p 0 17527.5p 1.8 19892.5p 1.8 19942.5p 0 20697.5p 0 20747.5p 1.8 22307.5p 1.8 22357.5p 0 23112.5p 0 23162.5p 1.8 25527.5p 1.8 25577.5p 0 31162.5p 0 31212.5p 1.8 31967.5p 1.8 32017.5p 0 34382.5p 0 34432.5p 1.8 35992.5p 1.8 36042.5p 0 37602.5p 0 37652.5p 1.8 38407.5p 1.8 38457.5p 0 40822.5p 0 40872.5p 1.8 43237.5p 1.8 43287.5p 0 44042.5p 0 44092.5p 1.8 44847.5p 1.8 44897.5p 0 45652.5p 0 45702.5p 1.8 46457.5p 1.8 46507.5p 0 47262.5p 0 47312.5p 1.8 48067.5p 1.8 48117.5p 0 48872.5p 0 48922.5p 1.8 49677.5p 1.8 49727.5p 0 50482.5p 0 50532.5p 1.8 51287.5p 1.8 51337.5p 0 52897.5p 0 52947.5p 1.8 54507.5p 1.8 54557.5p 0 55312.5p 0 55362.5p 1.8 56117.5p 1.8 56167.5p 0 59337.5p 0 59387.5p 1.8 60142.5p 1.8 60192.5p 0 60947.5p 0 60997.5p 1.8 61752.5p 1.8 61802.5p 0 62557.5p 0 62607.5p 1.8 64167.5p 1.8 64217.5p 0 64972.5p 0 65022.5p 1.8 66582.5p 1.8 66632.5p 0 67387.5p 0 67437.5p 1.8 71412.5p 1.8 71462.5p 0 72217.5p 0 72267.5p 1.8 73022.5p 1.8 73072.5p 0 73827.5p 0 73877.5p 1.8 75437.5p 1.8 75487.5p 0 76242.5p 0 76292.5p 1.8 77047.5p 1.8 77097.5p 0 81877.5p 0 81927.5p 1.8 82682.5p 1.8 82732.5p 0 84292.5p 0 84342.5p 1.8 85902.5p 1.8 85952.5p 0 87512.5p 0 87562.5p 1.8 90732.5p 1.8 90782.5p 0 91537.5p 0 91587.5p 1.8 92342.5p 1.8 92392.5p 0 95562.5p 0 95612.5p 1.8)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 98405p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2529.5p
.meas tran v_qs1_0 find v(qs1) at=2529.5p
.meas tran v_qs2_0 find v(qs2) at=2529.5p
.meas tran v_qs3_0 find v(qs3) at=2529.5p
.meas tran v_qc4_0 find v(qc4) at=2529.5p
.meas tran v_qs0_1 find v(qs0) at=3334.5p
.meas tran v_qs1_1 find v(qs1) at=3334.5p
.meas tran v_qs2_1 find v(qs2) at=3334.5p
.meas tran v_qs3_1 find v(qs3) at=3334.5p
.meas tran v_qc4_1 find v(qc4) at=3334.5p
.meas tran v_qs0_2 find v(qs0) at=4139.5p
.meas tran v_qs1_2 find v(qs1) at=4139.5p
.meas tran v_qs2_2 find v(qs2) at=4139.5p
.meas tran v_qs3_2 find v(qs3) at=4139.5p
.meas tran v_qc4_2 find v(qc4) at=4139.5p
.meas tran v_qs0_3 find v(qs0) at=4944.5p
.meas tran v_qs1_3 find v(qs1) at=4944.5p
.meas tran v_qs2_3 find v(qs2) at=4944.5p
.meas tran v_qs3_3 find v(qs3) at=4944.5p
.meas tran v_qc4_3 find v(qc4) at=4944.5p
.meas tran v_qs0_4 find v(qs0) at=5749.5p
.meas tran v_qs1_4 find v(qs1) at=5749.5p
.meas tran v_qs2_4 find v(qs2) at=5749.5p
.meas tran v_qs3_4 find v(qs3) at=5749.5p
.meas tran v_qc4_4 find v(qc4) at=5749.5p
.meas tran v_qs0_5 find v(qs0) at=6554.5p
.meas tran v_qs1_5 find v(qs1) at=6554.5p
.meas tran v_qs2_5 find v(qs2) at=6554.5p
.meas tran v_qs3_5 find v(qs3) at=6554.5p
.meas tran v_qc4_5 find v(qc4) at=6554.5p
.meas tran v_qs0_6 find v(qs0) at=7359.5p
.meas tran v_qs1_6 find v(qs1) at=7359.5p
.meas tran v_qs2_6 find v(qs2) at=7359.5p
.meas tran v_qs3_6 find v(qs3) at=7359.5p
.meas tran v_qc4_6 find v(qc4) at=7359.5p
.meas tran v_qs0_7 find v(qs0) at=8164.5p
.meas tran v_qs1_7 find v(qs1) at=8164.5p
.meas tran v_qs2_7 find v(qs2) at=8164.5p
.meas tran v_qs3_7 find v(qs3) at=8164.5p
.meas tran v_qc4_7 find v(qc4) at=8164.5p
.meas tran v_qs0_8 find v(qs0) at=8969.5p
.meas tran v_qs1_8 find v(qs1) at=8969.5p
.meas tran v_qs2_8 find v(qs2) at=8969.5p
.meas tran v_qs3_8 find v(qs3) at=8969.5p
.meas tran v_qc4_8 find v(qc4) at=8969.5p
.meas tran v_qs0_9 find v(qs0) at=9774.5p
.meas tran v_qs1_9 find v(qs1) at=9774.5p
.meas tran v_qs2_9 find v(qs2) at=9774.5p
.meas tran v_qs3_9 find v(qs3) at=9774.5p
.meas tran v_qc4_9 find v(qc4) at=9774.5p
.meas tran v_qs0_10 find v(qs0) at=10579.5p
.meas tran v_qs1_10 find v(qs1) at=10579.5p
.meas tran v_qs2_10 find v(qs2) at=10579.5p
.meas tran v_qs3_10 find v(qs3) at=10579.5p
.meas tran v_qc4_10 find v(qc4) at=10579.5p
.meas tran v_qs0_11 find v(qs0) at=11384.5p
.meas tran v_qs1_11 find v(qs1) at=11384.5p
.meas tran v_qs2_11 find v(qs2) at=11384.5p
.meas tran v_qs3_11 find v(qs3) at=11384.5p
.meas tran v_qc4_11 find v(qc4) at=11384.5p
.meas tran v_qs0_12 find v(qs0) at=12189.5p
.meas tran v_qs1_12 find v(qs1) at=12189.5p
.meas tran v_qs2_12 find v(qs2) at=12189.5p
.meas tran v_qs3_12 find v(qs3) at=12189.5p
.meas tran v_qc4_12 find v(qc4) at=12189.5p
.meas tran v_qs0_13 find v(qs0) at=12994.5p
.meas tran v_qs1_13 find v(qs1) at=12994.5p
.meas tran v_qs2_13 find v(qs2) at=12994.5p
.meas tran v_qs3_13 find v(qs3) at=12994.5p
.meas tran v_qc4_13 find v(qc4) at=12994.5p
.meas tran v_qs0_14 find v(qs0) at=13799.5p
.meas tran v_qs1_14 find v(qs1) at=13799.5p
.meas tran v_qs2_14 find v(qs2) at=13799.5p
.meas tran v_qs3_14 find v(qs3) at=13799.5p
.meas tran v_qc4_14 find v(qc4) at=13799.5p
.meas tran v_qs0_15 find v(qs0) at=14604.5p
.meas tran v_qs1_15 find v(qs1) at=14604.5p
.meas tran v_qs2_15 find v(qs2) at=14604.5p
.meas tran v_qs3_15 find v(qs3) at=14604.5p
.meas tran v_qc4_15 find v(qc4) at=14604.5p
.meas tran v_qs0_16 find v(qs0) at=15409.5p
.meas tran v_qs1_16 find v(qs1) at=15409.5p
.meas tran v_qs2_16 find v(qs2) at=15409.5p
.meas tran v_qs3_16 find v(qs3) at=15409.5p
.meas tran v_qc4_16 find v(qc4) at=15409.5p
.meas tran v_qs0_17 find v(qs0) at=16214.5p
.meas tran v_qs1_17 find v(qs1) at=16214.5p
.meas tran v_qs2_17 find v(qs2) at=16214.5p
.meas tran v_qs3_17 find v(qs3) at=16214.5p
.meas tran v_qc4_17 find v(qc4) at=16214.5p
.meas tran v_qs0_18 find v(qs0) at=17019.5p
.meas tran v_qs1_18 find v(qs1) at=17019.5p
.meas tran v_qs2_18 find v(qs2) at=17019.5p
.meas tran v_qs3_18 find v(qs3) at=17019.5p
.meas tran v_qc4_18 find v(qc4) at=17019.5p
.meas tran v_qs0_19 find v(qs0) at=17824.5p
.meas tran v_qs1_19 find v(qs1) at=17824.5p
.meas tran v_qs2_19 find v(qs2) at=17824.5p
.meas tran v_qs3_19 find v(qs3) at=17824.5p
.meas tran v_qc4_19 find v(qc4) at=17824.5p
.meas tran v_qs0_20 find v(qs0) at=18629.5p
.meas tran v_qs1_20 find v(qs1) at=18629.5p
.meas tran v_qs2_20 find v(qs2) at=18629.5p
.meas tran v_qs3_20 find v(qs3) at=18629.5p
.meas tran v_qc4_20 find v(qc4) at=18629.5p
.meas tran v_qs0_21 find v(qs0) at=19434.5p
.meas tran v_qs1_21 find v(qs1) at=19434.5p
.meas tran v_qs2_21 find v(qs2) at=19434.5p
.meas tran v_qs3_21 find v(qs3) at=19434.5p
.meas tran v_qc4_21 find v(qc4) at=19434.5p
.meas tran v_qs0_22 find v(qs0) at=20239.5p
.meas tran v_qs1_22 find v(qs1) at=20239.5p
.meas tran v_qs2_22 find v(qs2) at=20239.5p
.meas tran v_qs3_22 find v(qs3) at=20239.5p
.meas tran v_qc4_22 find v(qc4) at=20239.5p
.meas tran v_qs0_23 find v(qs0) at=21044.5p
.meas tran v_qs1_23 find v(qs1) at=21044.5p
.meas tran v_qs2_23 find v(qs2) at=21044.5p
.meas tran v_qs3_23 find v(qs3) at=21044.5p
.meas tran v_qc4_23 find v(qc4) at=21044.5p
.meas tran v_qs0_24 find v(qs0) at=21849.5p
.meas tran v_qs1_24 find v(qs1) at=21849.5p
.meas tran v_qs2_24 find v(qs2) at=21849.5p
.meas tran v_qs3_24 find v(qs3) at=21849.5p
.meas tran v_qc4_24 find v(qc4) at=21849.5p
.meas tran v_qs0_25 find v(qs0) at=22654.5p
.meas tran v_qs1_25 find v(qs1) at=22654.5p
.meas tran v_qs2_25 find v(qs2) at=22654.5p
.meas tran v_qs3_25 find v(qs3) at=22654.5p
.meas tran v_qc4_25 find v(qc4) at=22654.5p
.meas tran v_qs0_26 find v(qs0) at=23459.5p
.meas tran v_qs1_26 find v(qs1) at=23459.5p
.meas tran v_qs2_26 find v(qs2) at=23459.5p
.meas tran v_qs3_26 find v(qs3) at=23459.5p
.meas tran v_qc4_26 find v(qc4) at=23459.5p
.meas tran v_qs0_27 find v(qs0) at=24264.5p
.meas tran v_qs1_27 find v(qs1) at=24264.5p
.meas tran v_qs2_27 find v(qs2) at=24264.5p
.meas tran v_qs3_27 find v(qs3) at=24264.5p
.meas tran v_qc4_27 find v(qc4) at=24264.5p
.meas tran v_qs0_28 find v(qs0) at=25069.5p
.meas tran v_qs1_28 find v(qs1) at=25069.5p
.meas tran v_qs2_28 find v(qs2) at=25069.5p
.meas tran v_qs3_28 find v(qs3) at=25069.5p
.meas tran v_qc4_28 find v(qc4) at=25069.5p
.meas tran v_qs0_29 find v(qs0) at=25874.5p
.meas tran v_qs1_29 find v(qs1) at=25874.5p
.meas tran v_qs2_29 find v(qs2) at=25874.5p
.meas tran v_qs3_29 find v(qs3) at=25874.5p
.meas tran v_qc4_29 find v(qc4) at=25874.5p
.meas tran v_qs0_30 find v(qs0) at=26679.5p
.meas tran v_qs1_30 find v(qs1) at=26679.5p
.meas tran v_qs2_30 find v(qs2) at=26679.5p
.meas tran v_qs3_30 find v(qs3) at=26679.5p
.meas tran v_qc4_30 find v(qc4) at=26679.5p
.meas tran v_qs0_31 find v(qs0) at=27484.5p
.meas tran v_qs1_31 find v(qs1) at=27484.5p
.meas tran v_qs2_31 find v(qs2) at=27484.5p
.meas tran v_qs3_31 find v(qs3) at=27484.5p
.meas tran v_qc4_31 find v(qc4) at=27484.5p
.meas tran v_qs0_32 find v(qs0) at=28289.5p
.meas tran v_qs1_32 find v(qs1) at=28289.5p
.meas tran v_qs2_32 find v(qs2) at=28289.5p
.meas tran v_qs3_32 find v(qs3) at=28289.5p
.meas tran v_qc4_32 find v(qc4) at=28289.5p
.meas tran v_qs0_33 find v(qs0) at=29094.5p
.meas tran v_qs1_33 find v(qs1) at=29094.5p
.meas tran v_qs2_33 find v(qs2) at=29094.5p
.meas tran v_qs3_33 find v(qs3) at=29094.5p
.meas tran v_qc4_33 find v(qc4) at=29094.5p
.meas tran v_qs0_34 find v(qs0) at=29899.5p
.meas tran v_qs1_34 find v(qs1) at=29899.5p
.meas tran v_qs2_34 find v(qs2) at=29899.5p
.meas tran v_qs3_34 find v(qs3) at=29899.5p
.meas tran v_qc4_34 find v(qc4) at=29899.5p
.meas tran v_qs0_35 find v(qs0) at=30704.5p
.meas tran v_qs1_35 find v(qs1) at=30704.5p
.meas tran v_qs2_35 find v(qs2) at=30704.5p
.meas tran v_qs3_35 find v(qs3) at=30704.5p
.meas tran v_qc4_35 find v(qc4) at=30704.5p
.meas tran v_qs0_36 find v(qs0) at=31509.5p
.meas tran v_qs1_36 find v(qs1) at=31509.5p
.meas tran v_qs2_36 find v(qs2) at=31509.5p
.meas tran v_qs3_36 find v(qs3) at=31509.5p
.meas tran v_qc4_36 find v(qc4) at=31509.5p
.meas tran v_qs0_37 find v(qs0) at=32314.5p
.meas tran v_qs1_37 find v(qs1) at=32314.5p
.meas tran v_qs2_37 find v(qs2) at=32314.5p
.meas tran v_qs3_37 find v(qs3) at=32314.5p
.meas tran v_qc4_37 find v(qc4) at=32314.5p
.meas tran v_qs0_38 find v(qs0) at=33119.5p
.meas tran v_qs1_38 find v(qs1) at=33119.5p
.meas tran v_qs2_38 find v(qs2) at=33119.5p
.meas tran v_qs3_38 find v(qs3) at=33119.5p
.meas tran v_qc4_38 find v(qc4) at=33119.5p
.meas tran v_qs0_39 find v(qs0) at=33924.5p
.meas tran v_qs1_39 find v(qs1) at=33924.5p
.meas tran v_qs2_39 find v(qs2) at=33924.5p
.meas tran v_qs3_39 find v(qs3) at=33924.5p
.meas tran v_qc4_39 find v(qc4) at=33924.5p
.meas tran v_qs0_40 find v(qs0) at=34729.5p
.meas tran v_qs1_40 find v(qs1) at=34729.5p
.meas tran v_qs2_40 find v(qs2) at=34729.5p
.meas tran v_qs3_40 find v(qs3) at=34729.5p
.meas tran v_qc4_40 find v(qc4) at=34729.5p
.meas tran v_qs0_41 find v(qs0) at=35534.5p
.meas tran v_qs1_41 find v(qs1) at=35534.5p
.meas tran v_qs2_41 find v(qs2) at=35534.5p
.meas tran v_qs3_41 find v(qs3) at=35534.5p
.meas tran v_qc4_41 find v(qc4) at=35534.5p
.meas tran v_qs0_42 find v(qs0) at=36339.5p
.meas tran v_qs1_42 find v(qs1) at=36339.5p
.meas tran v_qs2_42 find v(qs2) at=36339.5p
.meas tran v_qs3_42 find v(qs3) at=36339.5p
.meas tran v_qc4_42 find v(qc4) at=36339.5p
.meas tran v_qs0_43 find v(qs0) at=37144.5p
.meas tran v_qs1_43 find v(qs1) at=37144.5p
.meas tran v_qs2_43 find v(qs2) at=37144.5p
.meas tran v_qs3_43 find v(qs3) at=37144.5p
.meas tran v_qc4_43 find v(qc4) at=37144.5p
.meas tran v_qs0_44 find v(qs0) at=37949.5p
.meas tran v_qs1_44 find v(qs1) at=37949.5p
.meas tran v_qs2_44 find v(qs2) at=37949.5p
.meas tran v_qs3_44 find v(qs3) at=37949.5p
.meas tran v_qc4_44 find v(qc4) at=37949.5p
.meas tran v_qs0_45 find v(qs0) at=38754.5p
.meas tran v_qs1_45 find v(qs1) at=38754.5p
.meas tran v_qs2_45 find v(qs2) at=38754.5p
.meas tran v_qs3_45 find v(qs3) at=38754.5p
.meas tran v_qc4_45 find v(qc4) at=38754.5p
.meas tran v_qs0_46 find v(qs0) at=39559.5p
.meas tran v_qs1_46 find v(qs1) at=39559.5p
.meas tran v_qs2_46 find v(qs2) at=39559.5p
.meas tran v_qs3_46 find v(qs3) at=39559.5p
.meas tran v_qc4_46 find v(qc4) at=39559.5p
.meas tran v_qs0_47 find v(qs0) at=40364.5p
.meas tran v_qs1_47 find v(qs1) at=40364.5p
.meas tran v_qs2_47 find v(qs2) at=40364.5p
.meas tran v_qs3_47 find v(qs3) at=40364.5p
.meas tran v_qc4_47 find v(qc4) at=40364.5p
.meas tran v_qs0_48 find v(qs0) at=41169.5p
.meas tran v_qs1_48 find v(qs1) at=41169.5p
.meas tran v_qs2_48 find v(qs2) at=41169.5p
.meas tran v_qs3_48 find v(qs3) at=41169.5p
.meas tran v_qc4_48 find v(qc4) at=41169.5p
.meas tran v_qs0_49 find v(qs0) at=41974.5p
.meas tran v_qs1_49 find v(qs1) at=41974.5p
.meas tran v_qs2_49 find v(qs2) at=41974.5p
.meas tran v_qs3_49 find v(qs3) at=41974.5p
.meas tran v_qc4_49 find v(qc4) at=41974.5p
.meas tran v_qs0_50 find v(qs0) at=42779.5p
.meas tran v_qs1_50 find v(qs1) at=42779.5p
.meas tran v_qs2_50 find v(qs2) at=42779.5p
.meas tran v_qs3_50 find v(qs3) at=42779.5p
.meas tran v_qc4_50 find v(qc4) at=42779.5p
.meas tran v_qs0_51 find v(qs0) at=43584.5p
.meas tran v_qs1_51 find v(qs1) at=43584.5p
.meas tran v_qs2_51 find v(qs2) at=43584.5p
.meas tran v_qs3_51 find v(qs3) at=43584.5p
.meas tran v_qc4_51 find v(qc4) at=43584.5p
.meas tran v_qs0_52 find v(qs0) at=44389.5p
.meas tran v_qs1_52 find v(qs1) at=44389.5p
.meas tran v_qs2_52 find v(qs2) at=44389.5p
.meas tran v_qs3_52 find v(qs3) at=44389.5p
.meas tran v_qc4_52 find v(qc4) at=44389.5p
.meas tran v_qs0_53 find v(qs0) at=45194.5p
.meas tran v_qs1_53 find v(qs1) at=45194.5p
.meas tran v_qs2_53 find v(qs2) at=45194.5p
.meas tran v_qs3_53 find v(qs3) at=45194.5p
.meas tran v_qc4_53 find v(qc4) at=45194.5p
.meas tran v_qs0_54 find v(qs0) at=45999.5p
.meas tran v_qs1_54 find v(qs1) at=45999.5p
.meas tran v_qs2_54 find v(qs2) at=45999.5p
.meas tran v_qs3_54 find v(qs3) at=45999.5p
.meas tran v_qc4_54 find v(qc4) at=45999.5p
.meas tran v_qs0_55 find v(qs0) at=46804.5p
.meas tran v_qs1_55 find v(qs1) at=46804.5p
.meas tran v_qs2_55 find v(qs2) at=46804.5p
.meas tran v_qs3_55 find v(qs3) at=46804.5p
.meas tran v_qc4_55 find v(qc4) at=46804.5p
.meas tran v_qs0_56 find v(qs0) at=47609.5p
.meas tran v_qs1_56 find v(qs1) at=47609.5p
.meas tran v_qs2_56 find v(qs2) at=47609.5p
.meas tran v_qs3_56 find v(qs3) at=47609.5p
.meas tran v_qc4_56 find v(qc4) at=47609.5p
.meas tran v_qs0_57 find v(qs0) at=48414.5p
.meas tran v_qs1_57 find v(qs1) at=48414.5p
.meas tran v_qs2_57 find v(qs2) at=48414.5p
.meas tran v_qs3_57 find v(qs3) at=48414.5p
.meas tran v_qc4_57 find v(qc4) at=48414.5p
.meas tran v_qs0_58 find v(qs0) at=49219.5p
.meas tran v_qs1_58 find v(qs1) at=49219.5p
.meas tran v_qs2_58 find v(qs2) at=49219.5p
.meas tran v_qs3_58 find v(qs3) at=49219.5p
.meas tran v_qc4_58 find v(qc4) at=49219.5p
.meas tran v_qs0_59 find v(qs0) at=50024.5p
.meas tran v_qs1_59 find v(qs1) at=50024.5p
.meas tran v_qs2_59 find v(qs2) at=50024.5p
.meas tran v_qs3_59 find v(qs3) at=50024.5p
.meas tran v_qc4_59 find v(qc4) at=50024.5p
.meas tran v_qs0_60 find v(qs0) at=50829.5p
.meas tran v_qs1_60 find v(qs1) at=50829.5p
.meas tran v_qs2_60 find v(qs2) at=50829.5p
.meas tran v_qs3_60 find v(qs3) at=50829.5p
.meas tran v_qc4_60 find v(qc4) at=50829.5p
.meas tran v_qs0_61 find v(qs0) at=51634.5p
.meas tran v_qs1_61 find v(qs1) at=51634.5p
.meas tran v_qs2_61 find v(qs2) at=51634.5p
.meas tran v_qs3_61 find v(qs3) at=51634.5p
.meas tran v_qc4_61 find v(qc4) at=51634.5p
.meas tran v_qs0_62 find v(qs0) at=52439.5p
.meas tran v_qs1_62 find v(qs1) at=52439.5p
.meas tran v_qs2_62 find v(qs2) at=52439.5p
.meas tran v_qs3_62 find v(qs3) at=52439.5p
.meas tran v_qc4_62 find v(qc4) at=52439.5p
.meas tran v_qs0_63 find v(qs0) at=53244.5p
.meas tran v_qs1_63 find v(qs1) at=53244.5p
.meas tran v_qs2_63 find v(qs2) at=53244.5p
.meas tran v_qs3_63 find v(qs3) at=53244.5p
.meas tran v_qc4_63 find v(qc4) at=53244.5p
.meas tran v_qs0_64 find v(qs0) at=54049.5p
.meas tran v_qs1_64 find v(qs1) at=54049.5p
.meas tran v_qs2_64 find v(qs2) at=54049.5p
.meas tran v_qs3_64 find v(qs3) at=54049.5p
.meas tran v_qc4_64 find v(qc4) at=54049.5p
.meas tran v_qs0_65 find v(qs0) at=54854.5p
.meas tran v_qs1_65 find v(qs1) at=54854.5p
.meas tran v_qs2_65 find v(qs2) at=54854.5p
.meas tran v_qs3_65 find v(qs3) at=54854.5p
.meas tran v_qc4_65 find v(qc4) at=54854.5p
.meas tran v_qs0_66 find v(qs0) at=55659.5p
.meas tran v_qs1_66 find v(qs1) at=55659.5p
.meas tran v_qs2_66 find v(qs2) at=55659.5p
.meas tran v_qs3_66 find v(qs3) at=55659.5p
.meas tran v_qc4_66 find v(qc4) at=55659.5p
.meas tran v_qs0_67 find v(qs0) at=56464.5p
.meas tran v_qs1_67 find v(qs1) at=56464.5p
.meas tran v_qs2_67 find v(qs2) at=56464.5p
.meas tran v_qs3_67 find v(qs3) at=56464.5p
.meas tran v_qc4_67 find v(qc4) at=56464.5p
.meas tran v_qs0_68 find v(qs0) at=57269.5p
.meas tran v_qs1_68 find v(qs1) at=57269.5p
.meas tran v_qs2_68 find v(qs2) at=57269.5p
.meas tran v_qs3_68 find v(qs3) at=57269.5p
.meas tran v_qc4_68 find v(qc4) at=57269.5p
.meas tran v_qs0_69 find v(qs0) at=58074.5p
.meas tran v_qs1_69 find v(qs1) at=58074.5p
.meas tran v_qs2_69 find v(qs2) at=58074.5p
.meas tran v_qs3_69 find v(qs3) at=58074.5p
.meas tran v_qc4_69 find v(qc4) at=58074.5p
.meas tran v_qs0_70 find v(qs0) at=58879.5p
.meas tran v_qs1_70 find v(qs1) at=58879.5p
.meas tran v_qs2_70 find v(qs2) at=58879.5p
.meas tran v_qs3_70 find v(qs3) at=58879.5p
.meas tran v_qc4_70 find v(qc4) at=58879.5p
.meas tran v_qs0_71 find v(qs0) at=59684.5p
.meas tran v_qs1_71 find v(qs1) at=59684.5p
.meas tran v_qs2_71 find v(qs2) at=59684.5p
.meas tran v_qs3_71 find v(qs3) at=59684.5p
.meas tran v_qc4_71 find v(qc4) at=59684.5p
.meas tran v_qs0_72 find v(qs0) at=60489.5p
.meas tran v_qs1_72 find v(qs1) at=60489.5p
.meas tran v_qs2_72 find v(qs2) at=60489.5p
.meas tran v_qs3_72 find v(qs3) at=60489.5p
.meas tran v_qc4_72 find v(qc4) at=60489.5p
.meas tran v_qs0_73 find v(qs0) at=61294.5p
.meas tran v_qs1_73 find v(qs1) at=61294.5p
.meas tran v_qs2_73 find v(qs2) at=61294.5p
.meas tran v_qs3_73 find v(qs3) at=61294.5p
.meas tran v_qc4_73 find v(qc4) at=61294.5p
.meas tran v_qs0_74 find v(qs0) at=62099.5p
.meas tran v_qs1_74 find v(qs1) at=62099.5p
.meas tran v_qs2_74 find v(qs2) at=62099.5p
.meas tran v_qs3_74 find v(qs3) at=62099.5p
.meas tran v_qc4_74 find v(qc4) at=62099.5p
.meas tran v_qs0_75 find v(qs0) at=62904.5p
.meas tran v_qs1_75 find v(qs1) at=62904.5p
.meas tran v_qs2_75 find v(qs2) at=62904.5p
.meas tran v_qs3_75 find v(qs3) at=62904.5p
.meas tran v_qc4_75 find v(qc4) at=62904.5p
.meas tran v_qs0_76 find v(qs0) at=63709.5p
.meas tran v_qs1_76 find v(qs1) at=63709.5p
.meas tran v_qs2_76 find v(qs2) at=63709.5p
.meas tran v_qs3_76 find v(qs3) at=63709.5p
.meas tran v_qc4_76 find v(qc4) at=63709.5p
.meas tran v_qs0_77 find v(qs0) at=64514.5p
.meas tran v_qs1_77 find v(qs1) at=64514.5p
.meas tran v_qs2_77 find v(qs2) at=64514.5p
.meas tran v_qs3_77 find v(qs3) at=64514.5p
.meas tran v_qc4_77 find v(qc4) at=64514.5p
.meas tran v_qs0_78 find v(qs0) at=65319.5p
.meas tran v_qs1_78 find v(qs1) at=65319.5p
.meas tran v_qs2_78 find v(qs2) at=65319.5p
.meas tran v_qs3_78 find v(qs3) at=65319.5p
.meas tran v_qc4_78 find v(qc4) at=65319.5p
.meas tran v_qs0_79 find v(qs0) at=66124.5p
.meas tran v_qs1_79 find v(qs1) at=66124.5p
.meas tran v_qs2_79 find v(qs2) at=66124.5p
.meas tran v_qs3_79 find v(qs3) at=66124.5p
.meas tran v_qc4_79 find v(qc4) at=66124.5p
.meas tran v_qs0_80 find v(qs0) at=66929.5p
.meas tran v_qs1_80 find v(qs1) at=66929.5p
.meas tran v_qs2_80 find v(qs2) at=66929.5p
.meas tran v_qs3_80 find v(qs3) at=66929.5p
.meas tran v_qc4_80 find v(qc4) at=66929.5p
.meas tran v_qs0_81 find v(qs0) at=67734.5p
.meas tran v_qs1_81 find v(qs1) at=67734.5p
.meas tran v_qs2_81 find v(qs2) at=67734.5p
.meas tran v_qs3_81 find v(qs3) at=67734.5p
.meas tran v_qc4_81 find v(qc4) at=67734.5p
.meas tran v_qs0_82 find v(qs0) at=68539.5p
.meas tran v_qs1_82 find v(qs1) at=68539.5p
.meas tran v_qs2_82 find v(qs2) at=68539.5p
.meas tran v_qs3_82 find v(qs3) at=68539.5p
.meas tran v_qc4_82 find v(qc4) at=68539.5p
.meas tran v_qs0_83 find v(qs0) at=69344.5p
.meas tran v_qs1_83 find v(qs1) at=69344.5p
.meas tran v_qs2_83 find v(qs2) at=69344.5p
.meas tran v_qs3_83 find v(qs3) at=69344.5p
.meas tran v_qc4_83 find v(qc4) at=69344.5p
.meas tran v_qs0_84 find v(qs0) at=70149.5p
.meas tran v_qs1_84 find v(qs1) at=70149.5p
.meas tran v_qs2_84 find v(qs2) at=70149.5p
.meas tran v_qs3_84 find v(qs3) at=70149.5p
.meas tran v_qc4_84 find v(qc4) at=70149.5p
.meas tran v_qs0_85 find v(qs0) at=70954.5p
.meas tran v_qs1_85 find v(qs1) at=70954.5p
.meas tran v_qs2_85 find v(qs2) at=70954.5p
.meas tran v_qs3_85 find v(qs3) at=70954.5p
.meas tran v_qc4_85 find v(qc4) at=70954.5p
.meas tran v_qs0_86 find v(qs0) at=71759.5p
.meas tran v_qs1_86 find v(qs1) at=71759.5p
.meas tran v_qs2_86 find v(qs2) at=71759.5p
.meas tran v_qs3_86 find v(qs3) at=71759.5p
.meas tran v_qc4_86 find v(qc4) at=71759.5p
.meas tran v_qs0_87 find v(qs0) at=72564.5p
.meas tran v_qs1_87 find v(qs1) at=72564.5p
.meas tran v_qs2_87 find v(qs2) at=72564.5p
.meas tran v_qs3_87 find v(qs3) at=72564.5p
.meas tran v_qc4_87 find v(qc4) at=72564.5p
.meas tran v_qs0_88 find v(qs0) at=73369.5p
.meas tran v_qs1_88 find v(qs1) at=73369.5p
.meas tran v_qs2_88 find v(qs2) at=73369.5p
.meas tran v_qs3_88 find v(qs3) at=73369.5p
.meas tran v_qc4_88 find v(qc4) at=73369.5p
.meas tran v_qs0_89 find v(qs0) at=74174.5p
.meas tran v_qs1_89 find v(qs1) at=74174.5p
.meas tran v_qs2_89 find v(qs2) at=74174.5p
.meas tran v_qs3_89 find v(qs3) at=74174.5p
.meas tran v_qc4_89 find v(qc4) at=74174.5p
.meas tran v_qs0_90 find v(qs0) at=74979.5p
.meas tran v_qs1_90 find v(qs1) at=74979.5p
.meas tran v_qs2_90 find v(qs2) at=74979.5p
.meas tran v_qs3_90 find v(qs3) at=74979.5p
.meas tran v_qc4_90 find v(qc4) at=74979.5p
.meas tran v_qs0_91 find v(qs0) at=75784.5p
.meas tran v_qs1_91 find v(qs1) at=75784.5p
.meas tran v_qs2_91 find v(qs2) at=75784.5p
.meas tran v_qs3_91 find v(qs3) at=75784.5p
.meas tran v_qc4_91 find v(qc4) at=75784.5p
.meas tran v_qs0_92 find v(qs0) at=76589.5p
.meas tran v_qs1_92 find v(qs1) at=76589.5p
.meas tran v_qs2_92 find v(qs2) at=76589.5p
.meas tran v_qs3_92 find v(qs3) at=76589.5p
.meas tran v_qc4_92 find v(qc4) at=76589.5p
.meas tran v_qs0_93 find v(qs0) at=77394.5p
.meas tran v_qs1_93 find v(qs1) at=77394.5p
.meas tran v_qs2_93 find v(qs2) at=77394.5p
.meas tran v_qs3_93 find v(qs3) at=77394.5p
.meas tran v_qc4_93 find v(qc4) at=77394.5p
.meas tran v_qs0_94 find v(qs0) at=78199.5p
.meas tran v_qs1_94 find v(qs1) at=78199.5p
.meas tran v_qs2_94 find v(qs2) at=78199.5p
.meas tran v_qs3_94 find v(qs3) at=78199.5p
.meas tran v_qc4_94 find v(qc4) at=78199.5p
.meas tran v_qs0_95 find v(qs0) at=79004.5p
.meas tran v_qs1_95 find v(qs1) at=79004.5p
.meas tran v_qs2_95 find v(qs2) at=79004.5p
.meas tran v_qs3_95 find v(qs3) at=79004.5p
.meas tran v_qc4_95 find v(qc4) at=79004.5p
.meas tran v_qs0_96 find v(qs0) at=79809.5p
.meas tran v_qs1_96 find v(qs1) at=79809.5p
.meas tran v_qs2_96 find v(qs2) at=79809.5p
.meas tran v_qs3_96 find v(qs3) at=79809.5p
.meas tran v_qc4_96 find v(qc4) at=79809.5p
.meas tran v_qs0_97 find v(qs0) at=80614.5p
.meas tran v_qs1_97 find v(qs1) at=80614.5p
.meas tran v_qs2_97 find v(qs2) at=80614.5p
.meas tran v_qs3_97 find v(qs3) at=80614.5p
.meas tran v_qc4_97 find v(qc4) at=80614.5p
.meas tran v_qs0_98 find v(qs0) at=81419.5p
.meas tran v_qs1_98 find v(qs1) at=81419.5p
.meas tran v_qs2_98 find v(qs2) at=81419.5p
.meas tran v_qs3_98 find v(qs3) at=81419.5p
.meas tran v_qc4_98 find v(qc4) at=81419.5p
.meas tran v_qs0_99 find v(qs0) at=82224.5p
.meas tran v_qs1_99 find v(qs1) at=82224.5p
.meas tran v_qs2_99 find v(qs2) at=82224.5p
.meas tran v_qs3_99 find v(qs3) at=82224.5p
.meas tran v_qc4_99 find v(qc4) at=82224.5p
.meas tran v_qs0_100 find v(qs0) at=83029.5p
.meas tran v_qs1_100 find v(qs1) at=83029.5p
.meas tran v_qs2_100 find v(qs2) at=83029.5p
.meas tran v_qs3_100 find v(qs3) at=83029.5p
.meas tran v_qc4_100 find v(qc4) at=83029.5p
.meas tran v_qs0_101 find v(qs0) at=83834.5p
.meas tran v_qs1_101 find v(qs1) at=83834.5p
.meas tran v_qs2_101 find v(qs2) at=83834.5p
.meas tran v_qs3_101 find v(qs3) at=83834.5p
.meas tran v_qc4_101 find v(qc4) at=83834.5p
.meas tran v_qs0_102 find v(qs0) at=84639.5p
.meas tran v_qs1_102 find v(qs1) at=84639.5p
.meas tran v_qs2_102 find v(qs2) at=84639.5p
.meas tran v_qs3_102 find v(qs3) at=84639.5p
.meas tran v_qc4_102 find v(qc4) at=84639.5p
.meas tran v_qs0_103 find v(qs0) at=85444.5p
.meas tran v_qs1_103 find v(qs1) at=85444.5p
.meas tran v_qs2_103 find v(qs2) at=85444.5p
.meas tran v_qs3_103 find v(qs3) at=85444.5p
.meas tran v_qc4_103 find v(qc4) at=85444.5p
.meas tran v_qs0_104 find v(qs0) at=86249.5p
.meas tran v_qs1_104 find v(qs1) at=86249.5p
.meas tran v_qs2_104 find v(qs2) at=86249.5p
.meas tran v_qs3_104 find v(qs3) at=86249.5p
.meas tran v_qc4_104 find v(qc4) at=86249.5p
.meas tran v_qs0_105 find v(qs0) at=87054.5p
.meas tran v_qs1_105 find v(qs1) at=87054.5p
.meas tran v_qs2_105 find v(qs2) at=87054.5p
.meas tran v_qs3_105 find v(qs3) at=87054.5p
.meas tran v_qc4_105 find v(qc4) at=87054.5p
.meas tran v_qs0_106 find v(qs0) at=87859.5p
.meas tran v_qs1_106 find v(qs1) at=87859.5p
.meas tran v_qs2_106 find v(qs2) at=87859.5p
.meas tran v_qs3_106 find v(qs3) at=87859.5p
.meas tran v_qc4_106 find v(qc4) at=87859.5p
.meas tran v_qs0_107 find v(qs0) at=88664.5p
.meas tran v_qs1_107 find v(qs1) at=88664.5p
.meas tran v_qs2_107 find v(qs2) at=88664.5p
.meas tran v_qs3_107 find v(qs3) at=88664.5p
.meas tran v_qc4_107 find v(qc4) at=88664.5p
.meas tran v_qs0_108 find v(qs0) at=89469.5p
.meas tran v_qs1_108 find v(qs1) at=89469.5p
.meas tran v_qs2_108 find v(qs2) at=89469.5p
.meas tran v_qs3_108 find v(qs3) at=89469.5p
.meas tran v_qc4_108 find v(qc4) at=89469.5p
.meas tran v_qs0_109 find v(qs0) at=90274.5p
.meas tran v_qs1_109 find v(qs1) at=90274.5p
.meas tran v_qs2_109 find v(qs2) at=90274.5p
.meas tran v_qs3_109 find v(qs3) at=90274.5p
.meas tran v_qc4_109 find v(qc4) at=90274.5p
.meas tran v_qs0_110 find v(qs0) at=91079.5p
.meas tran v_qs1_110 find v(qs1) at=91079.5p
.meas tran v_qs2_110 find v(qs2) at=91079.5p
.meas tran v_qs3_110 find v(qs3) at=91079.5p
.meas tran v_qc4_110 find v(qc4) at=91079.5p
.meas tran v_qs0_111 find v(qs0) at=91884.5p
.meas tran v_qs1_111 find v(qs1) at=91884.5p
.meas tran v_qs2_111 find v(qs2) at=91884.5p
.meas tran v_qs3_111 find v(qs3) at=91884.5p
.meas tran v_qc4_111 find v(qc4) at=91884.5p
.meas tran v_qs0_112 find v(qs0) at=92689.5p
.meas tran v_qs1_112 find v(qs1) at=92689.5p
.meas tran v_qs2_112 find v(qs2) at=92689.5p
.meas tran v_qs3_112 find v(qs3) at=92689.5p
.meas tran v_qc4_112 find v(qc4) at=92689.5p
.meas tran v_qs0_113 find v(qs0) at=93494.5p
.meas tran v_qs1_113 find v(qs1) at=93494.5p
.meas tran v_qs2_113 find v(qs2) at=93494.5p
.meas tran v_qs3_113 find v(qs3) at=93494.5p
.meas tran v_qc4_113 find v(qc4) at=93494.5p
.meas tran v_qs0_114 find v(qs0) at=94299.5p
.meas tran v_qs1_114 find v(qs1) at=94299.5p
.meas tran v_qs2_114 find v(qs2) at=94299.5p
.meas tran v_qs3_114 find v(qs3) at=94299.5p
.meas tran v_qc4_114 find v(qc4) at=94299.5p
.meas tran v_qs0_115 find v(qs0) at=95104.5p
.meas tran v_qs1_115 find v(qs1) at=95104.5p
.meas tran v_qs2_115 find v(qs2) at=95104.5p
.meas tran v_qs3_115 find v(qs3) at=95104.5p
.meas tran v_qc4_115 find v(qc4) at=95104.5p
.meas tran v_qs0_116 find v(qs0) at=95909.5p
.meas tran v_qs1_116 find v(qs1) at=95909.5p
.meas tran v_qs2_116 find v(qs2) at=95909.5p
.meas tran v_qs3_116 find v(qs3) at=95909.5p
.meas tran v_qc4_116 find v(qc4) at=95909.5p
.meas tran v_qs0_117 find v(qs0) at=96714.5p
.meas tran v_qs1_117 find v(qs1) at=96714.5p
.meas tran v_qs2_117 find v(qs2) at=96714.5p
.meas tran v_qs3_117 find v(qs3) at=96714.5p
.meas tran v_qc4_117 find v(qc4) at=96714.5p
.meas tran v_qs0_118 find v(qs0) at=97519.5p
.meas tran v_qs1_118 find v(qs1) at=97519.5p
.meas tran v_qs2_118 find v(qs2) at=97519.5p
.meas tran v_qs3_118 find v(qs3) at=97519.5p
.meas tran v_qc4_118 find v(qc4) at=97519.5p
.meas tran v_qs0_119 find v(qs0) at=98324.5p
.meas tran v_qs1_119 find v(qs1) at=98324.5p
.meas tran v_qs2_119 find v(qs2) at=98324.5p
.meas tran v_qs3_119 find v(qs3) at=98324.5p
.meas tran v_qc4_119 find v(qc4) at=98324.5p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1805p to=2710p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1805p to=2710p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1805p to=2710p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1805p to=2710p
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_br1_2 when v(xdut.br1)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_br2_2 when v(xdut.br2)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2610p to=3515p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2610p to=3515p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2610p to=3515p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2610p to=3515p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_br2_3 when v(xdut.br2)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3415p to=4320p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3415p to=4320p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3415p to=4320p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3415p to=4320p
.meas tran tq_ar0_4 when v(xdut.ar0)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_br3_4 when v(xdut.br3)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4220p to=5125p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4220p to=5125p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4220p to=5125p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4220p to=5125p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=5025p to=5930p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=5025p to=5930p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=5025p to=5930p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=5025p to=5930p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar1_6 when v(xdut.ar1)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br0_6 when v(xdut.br0)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=5830p to=6735p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=5830p to=6735p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=5830p to=6735p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=5830p to=6735p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=6635p to=7540p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=6635p to=7540p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=6635p to=7540p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=6635p to=7540p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_cr_8 when v(xdut.cr)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=7440p to=8345p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=7440p to=8345p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=7440p to=8345p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=7440p to=8345p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=8245p to=9150p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=8245p to=9150p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=8245p to=9150p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=8245p to=9150p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_br0_10 when v(xdut.br0)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=9050p to=9955p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=9050p to=9955p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=9050p to=9955p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=9050p to=9955p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=9855p to=10760p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=9855p to=10760p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=9855p to=10760p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=9855p to=10760p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=10660p to=11565p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=10660p to=11565p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=10660p to=11565p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=10660p to=11565p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=11465p to=12370p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=11465p to=12370p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=11465p to=12370p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=11465p to=12370p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=12270p to=13175p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=12270p to=13175p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=12270p to=13175p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=12270p to=13175p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_br1_15 when v(xdut.br1)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=13075p to=13980p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=13075p to=13980p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=13075p to=13980p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=13075p to=13980p
.meas tran tq_ar1_16 when v(xdut.ar1)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_br1_16 when v(xdut.br1)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=13880p to=14785p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=13880p to=14785p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=13880p to=14785p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=13880p to=14785p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=14685p to=15590p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=14685p to=15590p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=14685p to=15590p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=14685p to=15590p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=15490p to=16395p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=15490p to=16395p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=15490p to=16395p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=15490p to=16395p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_cr_19 when v(xdut.cr)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=16295p to=17200p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=16295p to=17200p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=16295p to=17200p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=16295p to=17200p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_br3_20 when v(xdut.br3)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=17100p to=18005p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=17100p to=18005p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=17100p to=18005p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=17100p to=18005p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_br1_21 when v(xdut.br1)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=17905p to=18810p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=17905p to=18810p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=17905p to=18810p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=17905p to=18810p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_br0_22 when v(xdut.br0)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=18710p to=19615p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=18710p to=19615p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=18710p to=19615p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=18710p to=19615p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=19515p to=20420p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=19515p to=20420p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=19515p to=20420p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=19515p to=20420p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=20320p to=21225p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=20320p to=21225p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=20320p to=21225p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=20320p to=21225p
.meas tran tq_ar2_25 when v(xdut.ar2)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_br0_25 when v(xdut.br0)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=21125p to=22030p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=21125p to=22030p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=21125p to=22030p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=21125p to=22030p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_ar1_26 when v(xdut.ar1)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_br1_26 when v(xdut.br1)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_br2_26 when v(xdut.br2)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_br3_26 when v(xdut.br3)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=21930p to=22835p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=21930p to=22835p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=21930p to=22835p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=21930p to=22835p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=22735p to=23640p
.meas tran tq_ar1_27 when v(xdut.ar1)=0.9 cross=1 from=22735p to=23640p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=22735p to=23640p
.meas tran tq_cr_27 when v(xdut.cr)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=22735p to=23640p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=22735p to=23640p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=22735p to=23640p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=22735p to=23640p
.meas tran tq_ar1_28 when v(xdut.ar1)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_br1_28 when v(xdut.br1)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_br3_28 when v(xdut.br3)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_cr_28 when v(xdut.cr)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=23540p to=24445p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=23540p to=24445p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=23540p to=24445p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=23540p to=24445p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=24345p to=25250p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=24345p to=25250p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=24345p to=25250p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=24345p to=25250p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_ar1_30 when v(xdut.ar1)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_br0_30 when v(xdut.br0)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_br1_30 when v(xdut.br1)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_br3_30 when v(xdut.br3)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=25150p to=26055p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=25150p to=26055p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=25150p to=26055p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=25150p to=26055p
.meas tran tq_ar1_31 when v(xdut.ar1)=0.9 cross=1 from=25955p to=26860p
.meas tran tq_br3_31 when v(xdut.br3)=0.9 cross=1 from=25955p to=26860p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=25955p to=26860p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=25955p to=26860p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=25955p to=26860p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=25955p to=26860p
.meas tran tq_ar1_32 when v(xdut.ar1)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_br1_32 when v(xdut.br1)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_br3_32 when v(xdut.br3)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=26760p to=27665p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=26760p to=27665p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=26760p to=27665p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=26760p to=27665p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_ar2_33 when v(xdut.ar2)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_ar3_33 when v(xdut.ar3)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_br1_33 when v(xdut.br1)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_br2_33 when v(xdut.br2)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_br3_33 when v(xdut.br3)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=27565p to=28470p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=27565p to=28470p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=27565p to=28470p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=27565p to=28470p
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=28370p to=29275p
.meas tran tq_ar3_34 when v(xdut.ar3)=0.9 cross=1 from=28370p to=29275p
.meas tran tq_br0_34 when v(xdut.br0)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=28370p to=29275p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=28370p to=29275p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=28370p to=29275p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=28370p to=29275p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_ar2_35 when v(xdut.ar2)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_br3_35 when v(xdut.br3)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=29175p to=30080p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=29175p to=30080p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=29175p to=30080p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=29175p to=30080p
.meas tran tq_ar3_36 when v(xdut.ar3)=0.9 cross=1 from=29980p to=30885p
.meas tran tq_br2_36 when v(xdut.br2)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=29980p to=30885p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=29980p to=30885p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=29980p to=30885p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=29980p to=30885p
.meas tran tq_ar0_37 when v(xdut.ar0)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_br0_37 when v(xdut.br0)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_br2_37 when v(xdut.br2)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_br3_37 when v(xdut.br3)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=30785p to=31690p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=30785p to=31690p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=30785p to=31690p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=30785p to=31690p
.meas tran tq_ar0_38 when v(xdut.ar0)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_cr_38 when v(xdut.cr)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=31590p to=32495p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=31590p to=32495p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=31590p to=32495p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=31590p to=32495p
.meas tran tq_ar0_39 when v(xdut.ar0)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_br0_39 when v(xdut.br0)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_br1_39 when v(xdut.br1)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_br3_39 when v(xdut.br3)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_cr_39 when v(xdut.cr)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=32395p to=33300p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=32395p to=33300p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=32395p to=33300p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=32395p to=33300p
.meas tran tq_ar0_40 when v(xdut.ar0)=0.9 cross=1 from=33200p to=34105p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=33200p to=34105p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=33200p to=34105p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=33200p to=34105p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=33200p to=34105p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=33200p to=34105p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=34005p to=34910p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=34005p to=34910p
.meas tran tq_ar3_41 when v(xdut.ar3)=0.9 cross=1 from=34005p to=34910p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=34005p to=34910p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=34005p to=34910p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=34005p to=34910p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=34005p to=34910p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_ar3_42 when v(xdut.ar3)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_br0_42 when v(xdut.br0)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_br1_42 when v(xdut.br1)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_br2_42 when v(xdut.br2)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_cr_42 when v(xdut.cr)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=34810p to=35715p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=34810p to=35715p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=34810p to=35715p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=34810p to=35715p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=35615p to=36520p
.meas tran tq_br2_43 when v(xdut.br2)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=35615p to=36520p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=35615p to=36520p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=35615p to=36520p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=35615p to=36520p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_br3_44 when v(xdut.br3)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=36420p to=37325p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=36420p to=37325p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=36420p to=37325p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=36420p to=37325p
.meas tran tq_ar1_45 when v(xdut.ar1)=0.9 cross=1 from=37225p to=38130p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=37225p to=38130p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=37225p to=38130p
.meas tran tq_br3_45 when v(xdut.br3)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=37225p to=38130p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=37225p to=38130p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=37225p to=38130p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=37225p to=38130p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_br3_46 when v(xdut.br3)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=38030p to=38935p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=38030p to=38935p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=38030p to=38935p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=38030p to=38935p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_br0_47 when v(xdut.br0)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=38835p to=39740p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=38835p to=39740p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=38835p to=39740p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=38835p to=39740p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_br3_48 when v(xdut.br3)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=39640p to=40545p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=39640p to=40545p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=39640p to=40545p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=39640p to=40545p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=40445p to=41350p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=40445p to=41350p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=40445p to=41350p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=40445p to=41350p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=41250p to=42155p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=41250p to=42155p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=41250p to=42155p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=41250p to=42155p
.meas tran tq_ar1_51 when v(xdut.ar1)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_ar3_51 when v(xdut.ar3)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=42055p to=42960p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=42055p to=42960p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=42055p to=42960p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=42055p to=42960p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=42860p to=43765p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=42860p to=43765p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=42860p to=43765p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=42860p to=43765p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=43665p to=44570p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=43665p to=44570p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=43665p to=44570p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=43665p to=44570p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_ar1_54 when v(xdut.ar1)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_br3_54 when v(xdut.br3)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_cr_54 when v(xdut.cr)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=44470p to=45375p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=44470p to=45375p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=44470p to=45375p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=44470p to=45375p
.meas tran tq_ar1_55 when v(xdut.ar1)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_br0_55 when v(xdut.br0)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_br3_55 when v(xdut.br3)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=45275p to=46180p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=45275p to=46180p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=45275p to=46180p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=45275p to=46180p
.meas tran tq_ar1_56 when v(xdut.ar1)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_br0_56 when v(xdut.br0)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_br1_56 when v(xdut.br1)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_br2_56 when v(xdut.br2)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=46080p to=46985p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=46080p to=46985p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=46080p to=46985p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=46080p to=46985p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=46885p to=47790p
.meas tran tq_ar3_57 when v(xdut.ar3)=0.9 cross=1 from=46885p to=47790p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=46885p to=47790p
.meas tran tq_cr_57 when v(xdut.cr)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=46885p to=47790p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=46885p to=47790p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=46885p to=47790p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=46885p to=47790p
.meas tran tq_ar3_58 when v(xdut.ar3)=0.9 cross=1 from=47690p to=48595p
.meas tran tq_br1_58 when v(xdut.br1)=0.9 cross=1 from=47690p to=48595p
.meas tran tq_br2_58 when v(xdut.br2)=0.9 cross=1 from=47690p to=48595p
.meas tran tq_cr_58 when v(xdut.cr)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=47690p to=48595p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=47690p to=48595p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=47690p to=48595p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=47690p to=48595p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_cr_59 when v(xdut.cr)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=48495p to=49400p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=48495p to=49400p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=48495p to=49400p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=48495p to=49400p
.meas tran tq_ar0_60 when v(xdut.ar0)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_ar2_60 when v(xdut.ar2)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_br1_60 when v(xdut.br1)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=49300p to=50205p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=49300p to=50205p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=49300p to=50205p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=49300p to=50205p
.meas tran tq_ar1_61 when v(xdut.ar1)=0.9 cross=1 from=50105p to=51010p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=50105p to=51010p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=50105p to=51010p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=50105p to=51010p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=50105p to=51010p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=50105p to=51010p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=50105p to=51010p
.meas tran tq_ar3_62 when v(xdut.ar3)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=50910p to=51815p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=50910p to=51815p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=50910p to=51815p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=50910p to=51815p
.meas tran tq_br0_63 when v(xdut.br0)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_br1_63 when v(xdut.br1)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_cr_63 when v(xdut.cr)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=51715p to=52620p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=51715p to=52620p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=51715p to=52620p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=51715p to=52620p
.meas tran tq_ar1_64 when v(xdut.ar1)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_br0_64 when v(xdut.br0)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_br2_64 when v(xdut.br2)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=52520p to=53425p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=52520p to=53425p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=52520p to=53425p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=52520p to=53425p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=53325p to=54230p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=53325p to=54230p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=53325p to=54230p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=53325p to=54230p
.meas tran tq_ar1_66 when v(xdut.ar1)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_br2_66 when v(xdut.br2)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=54130p to=55035p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=54130p to=55035p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=54130p to=55035p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=54130p to=55035p
.meas tran tq_ar0_67 when v(xdut.ar0)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=54935p to=55840p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=54935p to=55840p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=54935p to=55840p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=54935p to=55840p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_ar2_68 when v(xdut.ar2)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_cr_68 when v(xdut.cr)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=55740p to=56645p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=55740p to=56645p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=55740p to=56645p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=55740p to=56645p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_ar3_69 when v(xdut.ar3)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=56545p to=57450p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=56545p to=57450p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=56545p to=57450p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=56545p to=57450p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_br2_70 when v(xdut.br2)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=57350p to=58255p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=57350p to=58255p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=57350p to=58255p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=57350p to=58255p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=58155p to=59060p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=58155p to=59060p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=58155p to=59060p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=58155p to=59060p
.meas tran tq_br0_72 when v(xdut.br0)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_br2_72 when v(xdut.br2)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=58960p to=59865p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=58960p to=59865p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=58960p to=59865p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=58960p to=59865p
.meas tran tq_ar0_73 when v(xdut.ar0)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_ar3_73 when v(xdut.ar3)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_br0_73 when v(xdut.br0)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_br1_73 when v(xdut.br1)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=59765p to=60670p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=59765p to=60670p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=59765p to=60670p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=59765p to=60670p
.meas tran tq_ar3_74 when v(xdut.ar3)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_br0_74 when v(xdut.br0)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_br1_74 when v(xdut.br1)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=60570p to=61475p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=60570p to=61475p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=60570p to=61475p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=60570p to=61475p
.meas tran tq_ar0_75 when v(xdut.ar0)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_br2_75 when v(xdut.br2)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=61375p to=62280p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=61375p to=62280p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=61375p to=62280p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=61375p to=62280p
.meas tran tq_ar1_76 when v(xdut.ar1)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_ar2_76 when v(xdut.ar2)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_br0_76 when v(xdut.br0)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=62180p to=63085p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=62180p to=63085p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=62180p to=63085p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=62180p to=63085p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=62985p to=63890p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=62985p to=63890p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=62985p to=63890p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=62985p to=63890p
.meas tran tq_ar0_78 when v(xdut.ar0)=0.9 cross=1 from=63790p to=64695p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=63790p to=64695p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=63790p to=64695p
.meas tran tq_br2_78 when v(xdut.br2)=0.9 cross=1 from=63790p to=64695p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=63790p to=64695p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=63790p to=64695p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=63790p to=64695p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=63790p to=64695p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=63790p to=64695p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=63790p to=64695p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=63790p to=64695p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=63790p to=64695p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=63790p to=64695p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=63790p to=64695p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=63790p to=64695p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=64595p to=65500p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=64595p to=65500p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=64595p to=65500p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=64595p to=65500p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=64595p to=65500p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=64595p to=65500p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=64595p to=65500p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=64595p to=65500p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=64595p to=65500p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=64595p to=65500p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=64595p to=65500p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=64595p to=65500p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=64595p to=65500p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=64595p to=65500p
.meas tran tq_ar0_80 when v(xdut.ar0)=0.9 cross=1 from=65400p to=66305p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=65400p to=66305p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=65400p to=66305p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=65400p to=66305p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=65400p to=66305p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=65400p to=66305p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=65400p to=66305p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=65400p to=66305p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=65400p to=66305p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=65400p to=66305p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=65400p to=66305p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=65400p to=66305p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=65400p to=66305p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=66205p to=67110p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=66205p to=67110p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=66205p to=67110p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=66205p to=67110p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=66205p to=67110p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=66205p to=67110p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=66205p to=67110p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=66205p to=67110p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=66205p to=67110p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=66205p to=67110p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=66205p to=67110p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=66205p to=67110p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_ar3_82 when v(xdut.ar3)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_br3_82 when v(xdut.br3)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_cr_82 when v(xdut.cr)=0.9 cross=1 from=67010p to=67915p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=67010p to=67915p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=67010p to=67915p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=67010p to=67915p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=67010p to=67915p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=67010p to=67915p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=67010p to=67915p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=67010p to=67915p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=67010p to=67915p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=67010p to=67915p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=67010p to=67915p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=67815p to=68720p
.meas tran tq_ar1_83 when v(xdut.ar1)=0.9 cross=1 from=67815p to=68720p
.meas tran tq_br2_83 when v(xdut.br2)=0.9 cross=1 from=67815p to=68720p
.meas tran tq_cr_83 when v(xdut.cr)=0.9 cross=1 from=67815p to=68720p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=67815p to=68720p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=67815p to=68720p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=67815p to=68720p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=67815p to=68720p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=67815p to=68720p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=67815p to=68720p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=67815p to=68720p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=67815p to=68720p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=67815p to=68720p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=67815p to=68720p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=68620p to=69525p
.meas tran tq_ar3_84 when v(xdut.ar3)=0.9 cross=1 from=68620p to=69525p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=68620p to=69525p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=68620p to=69525p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=68620p to=69525p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=68620p to=69525p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=68620p to=69525p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=68620p to=69525p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=68620p to=69525p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=68620p to=69525p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=68620p to=69525p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=68620p to=69525p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=69425p to=70330p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=69425p to=70330p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=69425p to=70330p
.meas tran tq_br3_85 when v(xdut.br3)=0.9 cross=1 from=69425p to=70330p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=69425p to=70330p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=69425p to=70330p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=69425p to=70330p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=69425p to=70330p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=69425p to=70330p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=69425p to=70330p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=69425p to=70330p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=69425p to=70330p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=69425p to=70330p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=69425p to=70330p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=70230p to=71135p
.meas tran tq_br0_86 when v(xdut.br0)=0.9 cross=1 from=70230p to=71135p
.meas tran tq_br1_86 when v(xdut.br1)=0.9 cross=1 from=70230p to=71135p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=70230p to=71135p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=70230p to=71135p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=70230p to=71135p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=70230p to=71135p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=70230p to=71135p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=70230p to=71135p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=70230p to=71135p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=70230p to=71135p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=70230p to=71135p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=70230p to=71135p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=70230p to=71135p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=71035p to=71940p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=71035p to=71940p
.meas tran tq_br0_87 when v(xdut.br0)=0.9 cross=1 from=71035p to=71940p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=71035p to=71940p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=71035p to=71940p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=71035p to=71940p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=71035p to=71940p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=71035p to=71940p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=71035p to=71940p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=71035p to=71940p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=71035p to=71940p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=71035p to=71940p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=71035p to=71940p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_ar1_88 when v(xdut.ar1)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_br2_88 when v(xdut.br2)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_cr_88 when v(xdut.cr)=0.9 cross=1 from=71840p to=72745p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=71840p to=72745p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=71840p to=72745p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=71840p to=72745p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=71840p to=72745p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=71840p to=72745p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=71840p to=72745p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=71840p to=72745p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=71840p to=72745p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=71840p to=72745p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=71840p to=72745p
.meas tran tq_ar0_89 when v(xdut.ar0)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_ar2_89 when v(xdut.ar2)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_br1_89 when v(xdut.br1)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=72645p to=73550p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=72645p to=73550p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=72645p to=73550p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=72645p to=73550p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=72645p to=73550p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=72645p to=73550p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=72645p to=73550p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=72645p to=73550p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=72645p to=73550p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=72645p to=73550p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=72645p to=73550p
.meas tran tq_ar1_90 when v(xdut.ar1)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_ar2_90 when v(xdut.ar2)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_ar3_90 when v(xdut.ar3)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_br2_90 when v(xdut.br2)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=73450p to=74355p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=73450p to=74355p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=73450p to=74355p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=73450p to=74355p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=73450p to=74355p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=73450p to=74355p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=73450p to=74355p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=73450p to=74355p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=73450p to=74355p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=73450p to=74355p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=73450p to=74355p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=74255p to=75160p
.meas tran tq_br2_91 when v(xdut.br2)=0.9 cross=1 from=74255p to=75160p
.meas tran tq_cr_91 when v(xdut.cr)=0.9 cross=1 from=74255p to=75160p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=74255p to=75160p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=74255p to=75160p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=74255p to=75160p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=74255p to=75160p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=74255p to=75160p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=74255p to=75160p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=74255p to=75160p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=74255p to=75160p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=74255p to=75160p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=74255p to=75160p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=75060p to=75965p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=75060p to=75965p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=75060p to=75965p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=75060p to=75965p
.meas tran tq_br3_92 when v(xdut.br3)=0.9 cross=1 from=75060p to=75965p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=75060p to=75965p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=75060p to=75965p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=75060p to=75965p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=75060p to=75965p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=75060p to=75965p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=75060p to=75965p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=75060p to=75965p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=75060p to=75965p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=75060p to=75965p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=75060p to=75965p
.meas tran tq_ar0_93 when v(xdut.ar0)=0.9 cross=1 from=75865p to=76770p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=75865p to=76770p
.meas tran tq_ar2_93 when v(xdut.ar2)=0.9 cross=1 from=75865p to=76770p
.meas tran tq_cr_93 when v(xdut.cr)=0.9 cross=1 from=75865p to=76770p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=75865p to=76770p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=75865p to=76770p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=75865p to=76770p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=75865p to=76770p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=75865p to=76770p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=75865p to=76770p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=75865p to=76770p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=75865p to=76770p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=75865p to=76770p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=75865p to=76770p
.meas tran tq_ar0_94 when v(xdut.ar0)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_br3_94 when v(xdut.br3)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_cr_94 when v(xdut.cr)=0.9 cross=1 from=76670p to=77575p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=76670p to=77575p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=76670p to=77575p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=76670p to=77575p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=76670p to=77575p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=76670p to=77575p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=76670p to=77575p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=76670p to=77575p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=76670p to=77575p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=76670p to=77575p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=76670p to=77575p
.meas tran tq_ar0_95 when v(xdut.ar0)=0.9 cross=1 from=77475p to=78380p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=77475p to=78380p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=77475p to=78380p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=77475p to=78380p
.meas tran tq_cr_95 when v(xdut.cr)=0.9 cross=1 from=77475p to=78380p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=77475p to=78380p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=77475p to=78380p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=77475p to=78380p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=77475p to=78380p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=77475p to=78380p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=77475p to=78380p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=77475p to=78380p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=77475p to=78380p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=77475p to=78380p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=77475p to=78380p
.meas tran tq_ar0_96 when v(xdut.ar0)=0.9 cross=1 from=78280p to=79185p
.meas tran tq_ar2_96 when v(xdut.ar2)=0.9 cross=1 from=78280p to=79185p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=78280p to=79185p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=78280p to=79185p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=78280p to=79185p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=78280p to=79185p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=78280p to=79185p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=78280p to=79185p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=78280p to=79185p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=78280p to=79185p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=78280p to=79185p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=78280p to=79185p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=79085p to=79990p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=79085p to=79990p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=79085p to=79990p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=79085p to=79990p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=79085p to=79990p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=79085p to=79990p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=79085p to=79990p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=79085p to=79990p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=79085p to=79990p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=79085p to=79990p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=79085p to=79990p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=79085p to=79990p
.meas tran tq_ar1_98 when v(xdut.ar1)=0.9 cross=1 from=79890p to=80795p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=79890p to=80795p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=79890p to=80795p
.meas tran tq_br1_98 when v(xdut.br1)=0.9 cross=1 from=79890p to=80795p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=79890p to=80795p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=79890p to=80795p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=79890p to=80795p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=79890p to=80795p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=79890p to=80795p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=79890p to=80795p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=79890p to=80795p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=79890p to=80795p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=79890p to=80795p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=79890p to=80795p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=79890p to=80795p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=80695p to=81600p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=80695p to=81600p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=80695p to=81600p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=80695p to=81600p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=80695p to=81600p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=80695p to=81600p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=80695p to=81600p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=80695p to=81600p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=80695p to=81600p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=80695p to=81600p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=80695p to=81600p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=80695p to=81600p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=80695p to=81600p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=80695p to=81600p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=80695p to=81600p
.meas tran tq_ar0_100 when v(xdut.ar0)=0.9 cross=1 from=81500p to=82405p
.meas tran tq_br1_100 when v(xdut.br1)=0.9 cross=1 from=81500p to=82405p
.meas tran tl_s0_100 when v(xdut.s0)=0.9 cross=last from=81500p to=82405p
.meas tran tf_s0_100 when v(xdut.s0)=0.9 cross=1 from=81500p to=82405p
.meas tran tl_s1_100 when v(xdut.s1)=0.9 cross=last from=81500p to=82405p
.meas tran tf_s1_100 when v(xdut.s1)=0.9 cross=1 from=81500p to=82405p
.meas tran tl_s2_100 when v(xdut.s2)=0.9 cross=last from=81500p to=82405p
.meas tran tf_s2_100 when v(xdut.s2)=0.9 cross=1 from=81500p to=82405p
.meas tran tl_s3_100 when v(xdut.s3)=0.9 cross=last from=81500p to=82405p
.meas tran tf_s3_100 when v(xdut.s3)=0.9 cross=1 from=81500p to=82405p
.meas tran tl_c4_100 when v(xdut.c4)=0.9 cross=last from=81500p to=82405p
.meas tran tf_c4_100 when v(xdut.c4)=0.9 cross=1 from=81500p to=82405p
.meas tran tq_ar1_101 when v(xdut.ar1)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_ar2_101 when v(xdut.ar2)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_br0_101 when v(xdut.br0)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_br1_101 when v(xdut.br1)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_br3_101 when v(xdut.br3)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_cr_101 when v(xdut.cr)=0.9 cross=1 from=82305p to=83210p
.meas tran tl_s0_101 when v(xdut.s0)=0.9 cross=last from=82305p to=83210p
.meas tran tf_s0_101 when v(xdut.s0)=0.9 cross=1 from=82305p to=83210p
.meas tran tl_s1_101 when v(xdut.s1)=0.9 cross=last from=82305p to=83210p
.meas tran tf_s1_101 when v(xdut.s1)=0.9 cross=1 from=82305p to=83210p
.meas tran tl_s2_101 when v(xdut.s2)=0.9 cross=last from=82305p to=83210p
.meas tran tf_s2_101 when v(xdut.s2)=0.9 cross=1 from=82305p to=83210p
.meas tran tl_s3_101 when v(xdut.s3)=0.9 cross=last from=82305p to=83210p
.meas tran tf_s3_101 when v(xdut.s3)=0.9 cross=1 from=82305p to=83210p
.meas tran tl_c4_101 when v(xdut.c4)=0.9 cross=last from=82305p to=83210p
.meas tran tf_c4_101 when v(xdut.c4)=0.9 cross=1 from=82305p to=83210p
.meas tran tq_ar3_102 when v(xdut.ar3)=0.9 cross=1 from=83110p to=84015p
.meas tran tq_br0_102 when v(xdut.br0)=0.9 cross=1 from=83110p to=84015p
.meas tran tq_br1_102 when v(xdut.br1)=0.9 cross=1 from=83110p to=84015p
.meas tran tq_cr_102 when v(xdut.cr)=0.9 cross=1 from=83110p to=84015p
.meas tran tl_s0_102 when v(xdut.s0)=0.9 cross=last from=83110p to=84015p
.meas tran tf_s0_102 when v(xdut.s0)=0.9 cross=1 from=83110p to=84015p
.meas tran tl_s1_102 when v(xdut.s1)=0.9 cross=last from=83110p to=84015p
.meas tran tf_s1_102 when v(xdut.s1)=0.9 cross=1 from=83110p to=84015p
.meas tran tl_s2_102 when v(xdut.s2)=0.9 cross=last from=83110p to=84015p
.meas tran tf_s2_102 when v(xdut.s2)=0.9 cross=1 from=83110p to=84015p
.meas tran tl_s3_102 when v(xdut.s3)=0.9 cross=last from=83110p to=84015p
.meas tran tf_s3_102 when v(xdut.s3)=0.9 cross=1 from=83110p to=84015p
.meas tran tl_c4_102 when v(xdut.c4)=0.9 cross=last from=83110p to=84015p
.meas tran tf_c4_102 when v(xdut.c4)=0.9 cross=1 from=83110p to=84015p
.meas tran tq_ar0_103 when v(xdut.ar0)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_ar1_103 when v(xdut.ar1)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_ar2_103 when v(xdut.ar2)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_br0_103 when v(xdut.br0)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_br1_103 when v(xdut.br1)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_br3_103 when v(xdut.br3)=0.9 cross=1 from=83915p to=84820p
.meas tran tl_s0_103 when v(xdut.s0)=0.9 cross=last from=83915p to=84820p
.meas tran tf_s0_103 when v(xdut.s0)=0.9 cross=1 from=83915p to=84820p
.meas tran tl_s1_103 when v(xdut.s1)=0.9 cross=last from=83915p to=84820p
.meas tran tf_s1_103 when v(xdut.s1)=0.9 cross=1 from=83915p to=84820p
.meas tran tl_s2_103 when v(xdut.s2)=0.9 cross=last from=83915p to=84820p
.meas tran tf_s2_103 when v(xdut.s2)=0.9 cross=1 from=83915p to=84820p
.meas tran tl_s3_103 when v(xdut.s3)=0.9 cross=last from=83915p to=84820p
.meas tran tf_s3_103 when v(xdut.s3)=0.9 cross=1 from=83915p to=84820p
.meas tran tl_c4_103 when v(xdut.c4)=0.9 cross=last from=83915p to=84820p
.meas tran tf_c4_103 when v(xdut.c4)=0.9 cross=1 from=83915p to=84820p
.meas tran tq_ar1_104 when v(xdut.ar1)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_ar2_104 when v(xdut.ar2)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_ar3_104 when v(xdut.ar3)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_br0_104 when v(xdut.br0)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_br1_104 when v(xdut.br1)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_br2_104 when v(xdut.br2)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_cr_104 when v(xdut.cr)=0.9 cross=1 from=84720p to=85625p
.meas tran tl_s0_104 when v(xdut.s0)=0.9 cross=last from=84720p to=85625p
.meas tran tf_s0_104 when v(xdut.s0)=0.9 cross=1 from=84720p to=85625p
.meas tran tl_s1_104 when v(xdut.s1)=0.9 cross=last from=84720p to=85625p
.meas tran tf_s1_104 when v(xdut.s1)=0.9 cross=1 from=84720p to=85625p
.meas tran tl_s2_104 when v(xdut.s2)=0.9 cross=last from=84720p to=85625p
.meas tran tf_s2_104 when v(xdut.s2)=0.9 cross=1 from=84720p to=85625p
.meas tran tl_s3_104 when v(xdut.s3)=0.9 cross=last from=84720p to=85625p
.meas tran tf_s3_104 when v(xdut.s3)=0.9 cross=1 from=84720p to=85625p
.meas tran tl_c4_104 when v(xdut.c4)=0.9 cross=last from=84720p to=85625p
.meas tran tf_c4_104 when v(xdut.c4)=0.9 cross=1 from=84720p to=85625p
.meas tran tq_ar0_105 when v(xdut.ar0)=0.9 cross=1 from=85525p to=86430p
.meas tran tq_ar1_105 when v(xdut.ar1)=0.9 cross=1 from=85525p to=86430p
.meas tran tq_ar2_105 when v(xdut.ar2)=0.9 cross=1 from=85525p to=86430p
.meas tran tq_br0_105 when v(xdut.br0)=0.9 cross=1 from=85525p to=86430p
.meas tran tq_br1_105 when v(xdut.br1)=0.9 cross=1 from=85525p to=86430p
.meas tran tl_s0_105 when v(xdut.s0)=0.9 cross=last from=85525p to=86430p
.meas tran tf_s0_105 when v(xdut.s0)=0.9 cross=1 from=85525p to=86430p
.meas tran tl_s1_105 when v(xdut.s1)=0.9 cross=last from=85525p to=86430p
.meas tran tf_s1_105 when v(xdut.s1)=0.9 cross=1 from=85525p to=86430p
.meas tran tl_s2_105 when v(xdut.s2)=0.9 cross=last from=85525p to=86430p
.meas tran tf_s2_105 when v(xdut.s2)=0.9 cross=1 from=85525p to=86430p
.meas tran tl_s3_105 when v(xdut.s3)=0.9 cross=last from=85525p to=86430p
.meas tran tf_s3_105 when v(xdut.s3)=0.9 cross=1 from=85525p to=86430p
.meas tran tl_c4_105 when v(xdut.c4)=0.9 cross=last from=85525p to=86430p
.meas tran tf_c4_105 when v(xdut.c4)=0.9 cross=1 from=85525p to=86430p
.meas tran tq_br0_106 when v(xdut.br0)=0.9 cross=1 from=86330p to=87235p
.meas tran tq_cr_106 when v(xdut.cr)=0.9 cross=1 from=86330p to=87235p
.meas tran tl_s0_106 when v(xdut.s0)=0.9 cross=last from=86330p to=87235p
.meas tran tf_s0_106 when v(xdut.s0)=0.9 cross=1 from=86330p to=87235p
.meas tran tl_s1_106 when v(xdut.s1)=0.9 cross=last from=86330p to=87235p
.meas tran tf_s1_106 when v(xdut.s1)=0.9 cross=1 from=86330p to=87235p
.meas tran tl_s2_106 when v(xdut.s2)=0.9 cross=last from=86330p to=87235p
.meas tran tf_s2_106 when v(xdut.s2)=0.9 cross=1 from=86330p to=87235p
.meas tran tl_s3_106 when v(xdut.s3)=0.9 cross=last from=86330p to=87235p
.meas tran tf_s3_106 when v(xdut.s3)=0.9 cross=1 from=86330p to=87235p
.meas tran tl_c4_106 when v(xdut.c4)=0.9 cross=last from=86330p to=87235p
.meas tran tf_c4_106 when v(xdut.c4)=0.9 cross=1 from=86330p to=87235p
.meas tran tq_ar0_107 when v(xdut.ar0)=0.9 cross=1 from=87135p to=88040p
.meas tran tq_ar1_107 when v(xdut.ar1)=0.9 cross=1 from=87135p to=88040p
.meas tran tq_ar3_107 when v(xdut.ar3)=0.9 cross=1 from=87135p to=88040p
.meas tran tq_br0_107 when v(xdut.br0)=0.9 cross=1 from=87135p to=88040p
.meas tran tq_br2_107 when v(xdut.br2)=0.9 cross=1 from=87135p to=88040p
.meas tran tl_s0_107 when v(xdut.s0)=0.9 cross=last from=87135p to=88040p
.meas tran tf_s0_107 when v(xdut.s0)=0.9 cross=1 from=87135p to=88040p
.meas tran tl_s1_107 when v(xdut.s1)=0.9 cross=last from=87135p to=88040p
.meas tran tf_s1_107 when v(xdut.s1)=0.9 cross=1 from=87135p to=88040p
.meas tran tl_s2_107 when v(xdut.s2)=0.9 cross=last from=87135p to=88040p
.meas tran tf_s2_107 when v(xdut.s2)=0.9 cross=1 from=87135p to=88040p
.meas tran tl_s3_107 when v(xdut.s3)=0.9 cross=last from=87135p to=88040p
.meas tran tf_s3_107 when v(xdut.s3)=0.9 cross=1 from=87135p to=88040p
.meas tran tl_c4_107 when v(xdut.c4)=0.9 cross=last from=87135p to=88040p
.meas tran tf_c4_107 when v(xdut.c4)=0.9 cross=1 from=87135p to=88040p
.meas tran tq_ar0_108 when v(xdut.ar0)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_ar1_108 when v(xdut.ar1)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_ar3_108 when v(xdut.ar3)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_br0_108 when v(xdut.br0)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_br3_108 when v(xdut.br3)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_cr_108 when v(xdut.cr)=0.9 cross=1 from=87940p to=88845p
.meas tran tl_s0_108 when v(xdut.s0)=0.9 cross=last from=87940p to=88845p
.meas tran tf_s0_108 when v(xdut.s0)=0.9 cross=1 from=87940p to=88845p
.meas tran tl_s1_108 when v(xdut.s1)=0.9 cross=last from=87940p to=88845p
.meas tran tf_s1_108 when v(xdut.s1)=0.9 cross=1 from=87940p to=88845p
.meas tran tl_s2_108 when v(xdut.s2)=0.9 cross=last from=87940p to=88845p
.meas tran tf_s2_108 when v(xdut.s2)=0.9 cross=1 from=87940p to=88845p
.meas tran tl_s3_108 when v(xdut.s3)=0.9 cross=last from=87940p to=88845p
.meas tran tf_s3_108 when v(xdut.s3)=0.9 cross=1 from=87940p to=88845p
.meas tran tl_c4_108 when v(xdut.c4)=0.9 cross=last from=87940p to=88845p
.meas tran tf_c4_108 when v(xdut.c4)=0.9 cross=1 from=87940p to=88845p
.meas tran tq_ar1_109 when v(xdut.ar1)=0.9 cross=1 from=88745p to=89650p
.meas tran tq_ar2_109 when v(xdut.ar2)=0.9 cross=1 from=88745p to=89650p
.meas tran tq_ar3_109 when v(xdut.ar3)=0.9 cross=1 from=88745p to=89650p
.meas tran tl_s0_109 when v(xdut.s0)=0.9 cross=last from=88745p to=89650p
.meas tran tf_s0_109 when v(xdut.s0)=0.9 cross=1 from=88745p to=89650p
.meas tran tl_s1_109 when v(xdut.s1)=0.9 cross=last from=88745p to=89650p
.meas tran tf_s1_109 when v(xdut.s1)=0.9 cross=1 from=88745p to=89650p
.meas tran tl_s2_109 when v(xdut.s2)=0.9 cross=last from=88745p to=89650p
.meas tran tf_s2_109 when v(xdut.s2)=0.9 cross=1 from=88745p to=89650p
.meas tran tl_s3_109 when v(xdut.s3)=0.9 cross=last from=88745p to=89650p
.meas tran tf_s3_109 when v(xdut.s3)=0.9 cross=1 from=88745p to=89650p
.meas tran tl_c4_109 when v(xdut.c4)=0.9 cross=last from=88745p to=89650p
.meas tran tf_c4_109 when v(xdut.c4)=0.9 cross=1 from=88745p to=89650p
.meas tran tq_ar1_110 when v(xdut.ar1)=0.9 cross=1 from=89550p to=90455p
.meas tran tq_ar2_110 when v(xdut.ar2)=0.9 cross=1 from=89550p to=90455p
.meas tran tq_ar3_110 when v(xdut.ar3)=0.9 cross=1 from=89550p to=90455p
.meas tran tq_br1_110 when v(xdut.br1)=0.9 cross=1 from=89550p to=90455p
.meas tran tl_s0_110 when v(xdut.s0)=0.9 cross=last from=89550p to=90455p
.meas tran tf_s0_110 when v(xdut.s0)=0.9 cross=1 from=89550p to=90455p
.meas tran tl_s1_110 when v(xdut.s1)=0.9 cross=last from=89550p to=90455p
.meas tran tf_s1_110 when v(xdut.s1)=0.9 cross=1 from=89550p to=90455p
.meas tran tl_s2_110 when v(xdut.s2)=0.9 cross=last from=89550p to=90455p
.meas tran tf_s2_110 when v(xdut.s2)=0.9 cross=1 from=89550p to=90455p
.meas tran tl_s3_110 when v(xdut.s3)=0.9 cross=last from=89550p to=90455p
.meas tran tf_s3_110 when v(xdut.s3)=0.9 cross=1 from=89550p to=90455p
.meas tran tl_c4_110 when v(xdut.c4)=0.9 cross=last from=89550p to=90455p
.meas tran tf_c4_110 when v(xdut.c4)=0.9 cross=1 from=89550p to=90455p
.meas tran tq_ar3_111 when v(xdut.ar3)=0.9 cross=1 from=90355p to=91260p
.meas tran tq_br2_111 when v(xdut.br2)=0.9 cross=1 from=90355p to=91260p
.meas tran tq_br3_111 when v(xdut.br3)=0.9 cross=1 from=90355p to=91260p
.meas tran tl_s0_111 when v(xdut.s0)=0.9 cross=last from=90355p to=91260p
.meas tran tf_s0_111 when v(xdut.s0)=0.9 cross=1 from=90355p to=91260p
.meas tran tl_s1_111 when v(xdut.s1)=0.9 cross=last from=90355p to=91260p
.meas tran tf_s1_111 when v(xdut.s1)=0.9 cross=1 from=90355p to=91260p
.meas tran tl_s2_111 when v(xdut.s2)=0.9 cross=last from=90355p to=91260p
.meas tran tf_s2_111 when v(xdut.s2)=0.9 cross=1 from=90355p to=91260p
.meas tran tl_s3_111 when v(xdut.s3)=0.9 cross=last from=90355p to=91260p
.meas tran tf_s3_111 when v(xdut.s3)=0.9 cross=1 from=90355p to=91260p
.meas tran tl_c4_111 when v(xdut.c4)=0.9 cross=last from=90355p to=91260p
.meas tran tf_c4_111 when v(xdut.c4)=0.9 cross=1 from=90355p to=91260p
.meas tran tq_ar1_112 when v(xdut.ar1)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_ar3_112 when v(xdut.ar3)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_br1_112 when v(xdut.br1)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_br2_112 when v(xdut.br2)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_br3_112 when v(xdut.br3)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_cr_112 when v(xdut.cr)=0.9 cross=1 from=91160p to=92065p
.meas tran tl_s0_112 when v(xdut.s0)=0.9 cross=last from=91160p to=92065p
.meas tran tf_s0_112 when v(xdut.s0)=0.9 cross=1 from=91160p to=92065p
.meas tran tl_s1_112 when v(xdut.s1)=0.9 cross=last from=91160p to=92065p
.meas tran tf_s1_112 when v(xdut.s1)=0.9 cross=1 from=91160p to=92065p
.meas tran tl_s2_112 when v(xdut.s2)=0.9 cross=last from=91160p to=92065p
.meas tran tf_s2_112 when v(xdut.s2)=0.9 cross=1 from=91160p to=92065p
.meas tran tl_s3_112 when v(xdut.s3)=0.9 cross=last from=91160p to=92065p
.meas tran tf_s3_112 when v(xdut.s3)=0.9 cross=1 from=91160p to=92065p
.meas tran tl_c4_112 when v(xdut.c4)=0.9 cross=last from=91160p to=92065p
.meas tran tf_c4_112 when v(xdut.c4)=0.9 cross=1 from=91160p to=92065p
.meas tran tq_ar0_113 when v(xdut.ar0)=0.9 cross=1 from=91965p to=92870p
.meas tran tq_ar3_113 when v(xdut.ar3)=0.9 cross=1 from=91965p to=92870p
.meas tran tq_br0_113 when v(xdut.br0)=0.9 cross=1 from=91965p to=92870p
.meas tran tq_br1_113 when v(xdut.br1)=0.9 cross=1 from=91965p to=92870p
.meas tran tq_cr_113 when v(xdut.cr)=0.9 cross=1 from=91965p to=92870p
.meas tran tl_s0_113 when v(xdut.s0)=0.9 cross=last from=91965p to=92870p
.meas tran tf_s0_113 when v(xdut.s0)=0.9 cross=1 from=91965p to=92870p
.meas tran tl_s1_113 when v(xdut.s1)=0.9 cross=last from=91965p to=92870p
.meas tran tf_s1_113 when v(xdut.s1)=0.9 cross=1 from=91965p to=92870p
.meas tran tl_s2_113 when v(xdut.s2)=0.9 cross=last from=91965p to=92870p
.meas tran tf_s2_113 when v(xdut.s2)=0.9 cross=1 from=91965p to=92870p
.meas tran tl_s3_113 when v(xdut.s3)=0.9 cross=last from=91965p to=92870p
.meas tran tf_s3_113 when v(xdut.s3)=0.9 cross=1 from=91965p to=92870p
.meas tran tl_c4_113 when v(xdut.c4)=0.9 cross=last from=91965p to=92870p
.meas tran tf_c4_113 when v(xdut.c4)=0.9 cross=1 from=91965p to=92870p
.meas tran tq_ar2_114 when v(xdut.ar2)=0.9 cross=1 from=92770p to=93675p
.meas tran tq_ar3_114 when v(xdut.ar3)=0.9 cross=1 from=92770p to=93675p
.meas tran tq_br2_114 when v(xdut.br2)=0.9 cross=1 from=92770p to=93675p
.meas tran tq_cr_114 when v(xdut.cr)=0.9 cross=1 from=92770p to=93675p
.meas tran tl_s0_114 when v(xdut.s0)=0.9 cross=last from=92770p to=93675p
.meas tran tf_s0_114 when v(xdut.s0)=0.9 cross=1 from=92770p to=93675p
.meas tran tl_s1_114 when v(xdut.s1)=0.9 cross=last from=92770p to=93675p
.meas tran tf_s1_114 when v(xdut.s1)=0.9 cross=1 from=92770p to=93675p
.meas tran tl_s2_114 when v(xdut.s2)=0.9 cross=last from=92770p to=93675p
.meas tran tf_s2_114 when v(xdut.s2)=0.9 cross=1 from=92770p to=93675p
.meas tran tl_s3_114 when v(xdut.s3)=0.9 cross=last from=92770p to=93675p
.meas tran tf_s3_114 when v(xdut.s3)=0.9 cross=1 from=92770p to=93675p
.meas tran tl_c4_114 when v(xdut.c4)=0.9 cross=last from=92770p to=93675p
.meas tran tf_c4_114 when v(xdut.c4)=0.9 cross=1 from=92770p to=93675p
.meas tran tq_ar0_115 when v(xdut.ar0)=0.9 cross=1 from=93575p to=94480p
.meas tran tq_ar1_115 when v(xdut.ar1)=0.9 cross=1 from=93575p to=94480p
.meas tran tq_br1_115 when v(xdut.br1)=0.9 cross=1 from=93575p to=94480p
.meas tran tq_br2_115 when v(xdut.br2)=0.9 cross=1 from=93575p to=94480p
.meas tran tl_s0_115 when v(xdut.s0)=0.9 cross=last from=93575p to=94480p
.meas tran tf_s0_115 when v(xdut.s0)=0.9 cross=1 from=93575p to=94480p
.meas tran tl_s1_115 when v(xdut.s1)=0.9 cross=last from=93575p to=94480p
.meas tran tf_s1_115 when v(xdut.s1)=0.9 cross=1 from=93575p to=94480p
.meas tran tl_s2_115 when v(xdut.s2)=0.9 cross=last from=93575p to=94480p
.meas tran tf_s2_115 when v(xdut.s2)=0.9 cross=1 from=93575p to=94480p
.meas tran tl_s3_115 when v(xdut.s3)=0.9 cross=last from=93575p to=94480p
.meas tran tf_s3_115 when v(xdut.s3)=0.9 cross=1 from=93575p to=94480p
.meas tran tl_c4_115 when v(xdut.c4)=0.9 cross=last from=93575p to=94480p
.meas tran tf_c4_115 when v(xdut.c4)=0.9 cross=1 from=93575p to=94480p
.meas tran tq_br0_116 when v(xdut.br0)=0.9 cross=1 from=94380p to=95285p
.meas tran tq_br1_116 when v(xdut.br1)=0.9 cross=1 from=94380p to=95285p
.meas tran tl_s0_116 when v(xdut.s0)=0.9 cross=last from=94380p to=95285p
.meas tran tf_s0_116 when v(xdut.s0)=0.9 cross=1 from=94380p to=95285p
.meas tran tl_s1_116 when v(xdut.s1)=0.9 cross=last from=94380p to=95285p
.meas tran tf_s1_116 when v(xdut.s1)=0.9 cross=1 from=94380p to=95285p
.meas tran tl_s2_116 when v(xdut.s2)=0.9 cross=last from=94380p to=95285p
.meas tran tf_s2_116 when v(xdut.s2)=0.9 cross=1 from=94380p to=95285p
.meas tran tl_s3_116 when v(xdut.s3)=0.9 cross=last from=94380p to=95285p
.meas tran tf_s3_116 when v(xdut.s3)=0.9 cross=1 from=94380p to=95285p
.meas tran tl_c4_116 when v(xdut.c4)=0.9 cross=last from=94380p to=95285p
.meas tran tf_c4_116 when v(xdut.c4)=0.9 cross=1 from=94380p to=95285p
.meas tran tq_ar0_117 when v(xdut.ar0)=0.9 cross=1 from=95185p to=96090p
.meas tran tq_br1_117 when v(xdut.br1)=0.9 cross=1 from=95185p to=96090p
.meas tran tq_br3_117 when v(xdut.br3)=0.9 cross=1 from=95185p to=96090p
.meas tran tl_s0_117 when v(xdut.s0)=0.9 cross=last from=95185p to=96090p
.meas tran tf_s0_117 when v(xdut.s0)=0.9 cross=1 from=95185p to=96090p
.meas tran tl_s1_117 when v(xdut.s1)=0.9 cross=last from=95185p to=96090p
.meas tran tf_s1_117 when v(xdut.s1)=0.9 cross=1 from=95185p to=96090p
.meas tran tl_s2_117 when v(xdut.s2)=0.9 cross=last from=95185p to=96090p
.meas tran tf_s2_117 when v(xdut.s2)=0.9 cross=1 from=95185p to=96090p
.meas tran tl_s3_117 when v(xdut.s3)=0.9 cross=last from=95185p to=96090p
.meas tran tf_s3_117 when v(xdut.s3)=0.9 cross=1 from=95185p to=96090p
.meas tran tl_c4_117 when v(xdut.c4)=0.9 cross=last from=95185p to=96090p
.meas tran tf_c4_117 when v(xdut.c4)=0.9 cross=1 from=95185p to=96090p
.meas tran tq_ar1_118 when v(xdut.ar1)=0.9 cross=1 from=95990p to=96895p
.meas tran tq_ar2_118 when v(xdut.ar2)=0.9 cross=1 from=95990p to=96895p
.meas tran tq_ar3_118 when v(xdut.ar3)=0.9 cross=1 from=95990p to=96895p
.meas tran tq_cr_118 when v(xdut.cr)=0.9 cross=1 from=95990p to=96895p
.meas tran tl_s0_118 when v(xdut.s0)=0.9 cross=last from=95990p to=96895p
.meas tran tf_s0_118 when v(xdut.s0)=0.9 cross=1 from=95990p to=96895p
.meas tran tl_s1_118 when v(xdut.s1)=0.9 cross=last from=95990p to=96895p
.meas tran tf_s1_118 when v(xdut.s1)=0.9 cross=1 from=95990p to=96895p
.meas tran tl_s2_118 when v(xdut.s2)=0.9 cross=last from=95990p to=96895p
.meas tran tf_s2_118 when v(xdut.s2)=0.9 cross=1 from=95990p to=96895p
.meas tran tl_s3_118 when v(xdut.s3)=0.9 cross=last from=95990p to=96895p
.meas tran tf_s3_118 when v(xdut.s3)=0.9 cross=1 from=95990p to=96895p
.meas tran tl_c4_118 when v(xdut.c4)=0.9 cross=last from=95990p to=96895p
.meas tran tf_c4_118 when v(xdut.c4)=0.9 cross=1 from=95990p to=96895p
.meas tran tq_ar1_119 when v(xdut.ar1)=0.9 cross=1 from=96795p to=97700p
.meas tran tq_br0_119 when v(xdut.br0)=0.9 cross=1 from=96795p to=97700p
.meas tran tq_br2_119 when v(xdut.br2)=0.9 cross=1 from=96795p to=97700p
.meas tran tq_br3_119 when v(xdut.br3)=0.9 cross=1 from=96795p to=97700p
.meas tran tl_s0_119 when v(xdut.s0)=0.9 cross=last from=96795p to=97700p
.meas tran tf_s0_119 when v(xdut.s0)=0.9 cross=1 from=96795p to=97700p
.meas tran tl_s1_119 when v(xdut.s1)=0.9 cross=last from=96795p to=97700p
.meas tran tf_s1_119 when v(xdut.s1)=0.9 cross=1 from=96795p to=97700p
.meas tran tl_s2_119 when v(xdut.s2)=0.9 cross=last from=96795p to=97700p
.meas tran tf_s2_119 when v(xdut.s2)=0.9 cross=1 from=96795p to=97700p
.meas tran tl_s3_119 when v(xdut.s3)=0.9 cross=last from=96795p to=97700p
.meas tran tf_s3_119 when v(xdut.s3)=0.9 cross=1 from=96795p to=97700p
.meas tran tl_c4_119 when v(xdut.c4)=0.9 cross=last from=96795p to=97700p
.meas tran tf_c4_119 when v(xdut.c4)=0.9 cross=1 from=96795p to=97700p
.end
