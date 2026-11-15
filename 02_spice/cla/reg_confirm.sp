* reg_confirm.sp : 120 extra random vectors. Clock period 751 ps, 120 vectors. Written by run_cla.py.
* Vector n = (A, B, C0): B21 EA1 CC0 D00 081 0A1 771 E70 BB1 670 4A0 BC1 371 6F0 DB1 781 1F1 C80 361 F80 E00 221 FD1 181 A00 6B1 551 640 4B1 381 031 2B0 810 5F0 FE0 250 A10 1C0 021 190 480 FA0 3D1 B91 420 EE0 D21 F30 BA0 E00 EE1 061 181 C20 FB1 D60 391 AB0 2D1 1B0 C81 690 E91 EA0 4F0 0D1 E81 390 5D1 FD0 8A0 CE0 C10 521 D10 E51 040 C01 FE1 3C0 2D1 351 FE0 CA1 6A1 241 A31 F21 0C0 761 930 951 7C1 0C0 B31 250 750 450 220 CB0 D90 B21 310 4A0 AD1 DE1 DF0 6A0 D31 331 D11 5D1 F30 601 A40 920 910 8B0 6B1 461
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 02_spice/lib/cla.sp
Vdd vdd 0 {SUPPLY}
Vclk clk 0 PULSE(0 {SUPPLY} 975p 50p 50p 325.5p 751p)
Va0 a0 0 PWL(0 1.8 1350.5p 1.8 1400.5p 0 2852.5p 0 2902.5p 1.8 3603.5p 1.8 3653.5p 0 5105.5p 0 5155.5p 1.8 5856.5p 1.8 5906.5p 0 6607.5p 0 6657.5p 1.8 7358.5p 1.8 7408.5p 0 8860.5p 0 8910.5p 1.8 10362.5p 1.8 10412.5p 0 11113.5p 0 11163.5p 1.8 13366.5p 1.8 13416.5p 0 14117.5p 0 14167.5p 1.8 15619.5p 1.8 15669.5p 0 17121.5p 0 17171.5p 1.8 18623.5p 1.8 18673.5p 0 20125.5p 0 20175.5p 1.8 20876.5p 1.8 20926.5p 0 22378.5p 0 22428.5p 1.8 23129.5p 1.8 23179.5p 0 25382.5p 0 25432.5p 1.8 26884.5p 1.8 26934.5p 0 28386.5p 0 28436.5p 1.8 29137.5p 1.8 29187.5p 0 29888.5p 0 29938.5p 1.8 30639.5p 1.8 30689.5p 0 31390.5p 0 31440.5p 1.8 33643.5p 1.8 33693.5p 0 35145.5p 0 35195.5p 1.8 37398.5p 1.8 37448.5p 0 39651.5p 0 39701.5p 1.8 40402.5p 1.8 40452.5p 0 41153.5p 0 41203.5p 1.8 43406.5p 1.8 43456.5p 0 44908.5p 0 44958.5p 1.8 45659.5p 1.8 45709.5p 0 50916.5p 0 50966.5p 1.8 53169.5p 1.8 53219.5p 0 55422.5p 0 55472.5p 1.8 56924.5p 1.8 56974.5p 0 59177.5p 0 59227.5p 1.8 60679.5p 1.8 60729.5p 0 61430.5p 0 61480.5p 1.8 62932.5p 1.8 62982.5p 0 65936.5p 0 65986.5p 1.8 66687.5p 1.8 66737.5p 0 67438.5p 0 67488.5p 1.8 70442.5p 1.8 70492.5p 0 71193.5p 0 71243.5p 1.8 71944.5p 1.8 71994.5p 0 72695.5p 0 72745.5p 1.8 73446.5p 1.8 73496.5p 0 75699.5p 0 75749.5p 1.8 77952.5p 1.8 78002.5p 0 79454.5p 0 79504.5p 1.8 80956.5p 1.8 81006.5p 0 81707.5p 0 81757.5p 1.8 85462.5p 1.8 85512.5p 0 86964.5p 0 87014.5p 1.8 88466.5p 1.8 88516.5p 0)
Va1 a1 0 PWL(0 1.8 2101.5p 1.8 2151.5p 0 5105.5p 0 5155.5p 1.8 8109.5p 1.8 8159.5p 0 8860.5p 0 8910.5p 1.8 11113.5p 1.8 11163.5p 0 11864.5p 0 11914.5p 1.8 12615.5p 1.8 12665.5p 0 14117.5p 0 14167.5p 1.8 17872.5p 1.8 17922.5p 0 18623.5p 0 18673.5p 1.8 20125.5p 1.8 20175.5p 0 20876.5p 0 20926.5p 1.8 21627.5p 1.8 21677.5p 0 22378.5p 0 22428.5p 1.8 23129.5p 1.8 23179.5p 0 23880.5p 0 23930.5p 1.8 24631.5p 1.8 24681.5p 0 26133.5p 0 26183.5p 1.8 28386.5p 1.8 28436.5p 0 31390.5p 0 31440.5p 1.8 33643.5p 1.8 33693.5p 0 34394.5p 0 34444.5p 1.8 35145.5p 1.8 35195.5p 0 35896.5p 0 35946.5p 1.8 38900.5p 1.8 38950.5p 0 41153.5p 0 41203.5p 1.8 41904.5p 1.8 41954.5p 0 42655.5p 0 42705.5p 1.8 44908.5p 1.8 44958.5p 0 46410.5p 0 46460.5p 1.8 48663.5p 1.8 48713.5p 0 50165.5p 0 50215.5p 1.8 51667.5p 1.8 51717.5p 0 52418.5p 0 52468.5p 1.8 53169.5p 1.8 53219.5p 0 56924.5p 0 56974.5p 1.8 57675.5p 1.8 57725.5p 0 59177.5p 0 59227.5p 1.8 62932.5p 1.8 62982.5p 0 63683.5p 0 63733.5p 1.8 66687.5p 1.8 66737.5p 0 67438.5p 0 67488.5p 1.8 68189.5p 1.8 68239.5p 0 69691.5p 0 69741.5p 1.8 70442.5p 1.8 70492.5p 0 71193.5p 0 71243.5p 1.8 73446.5p 1.8 73496.5p 0 74197.5p 0 74247.5p 1.8 74948.5p 1.8 74998.5p 0 76450.5p 0 76500.5p 1.8 77952.5p 1.8 78002.5p 0 78703.5p 0 78753.5p 1.8 79454.5p 1.8 79504.5p 0 80956.5p 0 81006.5p 1.8 81707.5p 1.8 81757.5p 0 82458.5p 0 82508.5p 1.8 83209.5p 1.8 83259.5p 0 84711.5p 0 84761.5p 1.8 86964.5p 1.8 87014.5p 0 89217.5p 0 89267.5p 1.8 89968.5p 1.8 90018.5p 0)
Va2 a2 0 PWL(0 0 1350.5p 0 1400.5p 1.8 3603.5p 1.8 3653.5p 0 5105.5p 0 5155.5p 1.8 6607.5p 1.8 6657.5p 0 7358.5p 0 7408.5p 1.8 8860.5p 1.8 8910.5p 0 10362.5p 0 10412.5p 1.8 12615.5p 1.8 12665.5p 0 13366.5p 0 13416.5p 1.8 14117.5p 1.8 14167.5p 0 14868.5p 0 14918.5p 1.8 16370.5p 1.8 16420.5p 0 17121.5p 0 17171.5p 1.8 17872.5p 1.8 17922.5p 0 19374.5p 0 19424.5p 1.8 22378.5p 1.8 22428.5p 0 25382.5p 0 25432.5p 1.8 26884.5p 1.8 26934.5p 0 30639.5p 0 30689.5p 1.8 32141.5p 1.8 32191.5p 0 33643.5p 0 33693.5p 1.8 36647.5p 1.8 36697.5p 0 37398.5p 0 37448.5p 1.8 38900.5p 1.8 38950.5p 0 40402.5p 0 40452.5p 1.8 42655.5p 1.8 42705.5p 0 45659.5p 0 45709.5p 1.8 49414.5p 1.8 49464.5p 0 50165.5p 0 50215.5p 1.8 50916.5p 1.8 50966.5p 0 51667.5p 0 51717.5p 1.8 53169.5p 1.8 53219.5p 0 53920.5p 0 53970.5p 1.8 57675.5p 1.8 57725.5p 0 58426.5p 0 58476.5p 1.8 59928.5p 1.8 59978.5p 0 62181.5p 0 62231.5p 1.8 64434.5p 1.8 64484.5p 0 65936.5p 0 65986.5p 1.8 66687.5p 1.8 66737.5p 0 67438.5p 0 67488.5p 1.8 68189.5p 1.8 68239.5p 0 69691.5p 0 69741.5p 1.8 70442.5p 1.8 70492.5p 0 72695.5p 0 72745.5p 1.8 74197.5p 1.8 74247.5p 0 74948.5p 0 74998.5p 1.8 76450.5p 1.8 76500.5p 0 77952.5p 0 78002.5p 1.8 78703.5p 1.8 78753.5p 0 79454.5p 0 79504.5p 1.8 82458.5p 1.8 82508.5p 0 83209.5p 0 83259.5p 1.8 86213.5p 1.8 86263.5p 0 89217.5p 0 89267.5p 1.8)
Va3 a3 0 PWL(0 1.8 3603.5p 1.8 3653.5p 0 5856.5p 0 5906.5p 1.8 7358.5p 1.8 7408.5p 0 8860.5p 0 8910.5p 1.8 9611.5p 1.8 9661.5p 0 11113.5p 0 11163.5p 1.8 11864.5p 1.8 11914.5p 0 13366.5p 0 13416.5p 1.8 14117.5p 1.8 14167.5p 0 14868.5p 0 14918.5p 1.8 16370.5p 1.8 16420.5p 0 17121.5p 0 17171.5p 1.8 17872.5p 1.8 17922.5p 0 18623.5p 0 18673.5p 1.8 19374.5p 1.8 19424.5p 0 24631.5p 0 24681.5p 1.8 25382.5p 1.8 25432.5p 0 26133.5p 0 26183.5p 1.8 26884.5p 1.8 26934.5p 0 27635.5p 0 27685.5p 1.8 28386.5p 1.8 28436.5p 0 31390.5p 0 31440.5p 1.8 32141.5p 1.8 32191.5p 0 32892.5p 0 32942.5p 1.8 33643.5p 1.8 33693.5p 0 34394.5p 0 34444.5p 1.8 38900.5p 1.8 38950.5p 0 40402.5p 0 40452.5p 1.8 42655.5p 1.8 42705.5p 0 43406.5p 0 43456.5p 1.8 44157.5p 1.8 44207.5p 0 45659.5p 0 45709.5p 1.8 46410.5p 1.8 46460.5p 0 47161.5p 0 47211.5p 1.8 48663.5p 1.8 48713.5p 0 50165.5p 0 50215.5p 1.8 50916.5p 1.8 50966.5p 0 52418.5p 0 52468.5p 1.8 55422.5p 1.8 55472.5p 0 56173.5p 0 56223.5p 1.8 57675.5p 1.8 57725.5p 0 58426.5p 0 58476.5p 1.8 59928.5p 1.8 59978.5p 0 62181.5p 0 62231.5p 1.8 63683.5p 1.8 63733.5p 0 65185.5p 0 65235.5p 1.8 66687.5p 1.8 66737.5p 0 68189.5p 0 68239.5p 1.8 69691.5p 1.8 69741.5p 0 71193.5p 0 71243.5p 1.8 71944.5p 1.8 71994.5p 0 74948.5p 0 74998.5p 1.8 77201.5p 1.8 77251.5p 0 78703.5p 0 78753.5p 1.8 80956.5p 1.8 81006.5p 0 81707.5p 0 81757.5p 1.8 82458.5p 1.8 82508.5p 0 83209.5p 0 83259.5p 1.8 83960.5p 1.8 84010.5p 0 84711.5p 0 84761.5p 1.8 85462.5p 1.8 85512.5p 0 86213.5p 0 86263.5p 1.8 89217.5p 1.8 89267.5p 0)
Vb0 b0 0 PWL(0 0 5105.5p 0 5155.5p 1.8 8109.5p 1.8 8159.5p 0 9611.5p 0 9661.5p 1.8 11864.5p 1.8 11914.5p 0 12615.5p 0 12665.5p 1.8 13366.5p 1.8 13416.5p 0 17121.5p 0 17171.5p 1.8 17872.5p 1.8 17922.5p 0 19374.5p 0 19424.5p 1.8 20876.5p 1.8 20926.5p 0 21627.5p 0 21677.5p 1.8 22378.5p 1.8 22428.5p 0 23129.5p 0 23179.5p 1.8 26133.5p 1.8 26183.5p 0 26884.5p 0 26934.5p 1.8 28386.5p 1.8 28436.5p 0 29888.5p 0 29938.5p 1.8 30639.5p 1.8 30689.5p 0 32141.5p 0 32191.5p 1.8 33643.5p 1.8 33693.5p 0 35896.5p 0 35946.5p 1.8 36647.5p 1.8 36697.5p 0 41153.5p 0 41203.5p 1.8 41904.5p 1.8 41954.5p 0 42655.5p 0 42705.5p 1.8 45659.5p 1.8 45709.5p 0 46410.5p 0 46460.5p 1.8 47912.5p 1.8 47962.5p 0 48663.5p 0 48713.5p 1.8 50165.5p 1.8 50215.5p 0 50916.5p 0 50966.5p 1.8 53169.5p 1.8 53219.5p 0 54671.5p 0 54721.5p 1.8 55422.5p 1.8 55472.5p 0 56173.5p 0 56223.5p 1.8 57675.5p 1.8 57725.5p 0 60679.5p 0 60729.5p 1.8 62181.5p 1.8 62231.5p 0 65185.5p 0 65235.5p 1.8 65936.5p 1.8 65986.5p 0 68189.5p 0 68239.5p 1.8 69691.5p 1.8 69741.5p 0 71193.5p 0 71243.5p 1.8 74197.5p 1.8 74247.5p 0 74948.5p 0 74998.5p 1.8 76450.5p 1.8 76500.5p 0 77201.5p 0 77251.5p 1.8 77952.5p 1.8 78002.5p 0 78703.5p 0 78753.5p 1.8 79454.5p 1.8 79504.5p 0 80205.5p 0 80255.5p 1.8 80956.5p 1.8 81006.5p 0 81707.5p 0 81757.5p 1.8 85462.5p 1.8 85512.5p 0 87715.5p 0 87765.5p 1.8 89968.5p 1.8 90018.5p 0)
Vb1 b1 0 PWL(0 1.8 2101.5p 1.8 2151.5p 0 4354.5p 0 4404.5p 1.8 8860.5p 1.8 8910.5p 0 9611.5p 0 9661.5p 1.8 11864.5p 1.8 11914.5p 0 12615.5p 0 12665.5p 1.8 13366.5p 1.8 13416.5p 0 14117.5p 0 14167.5p 1.8 14868.5p 1.8 14918.5p 0 16370.5p 0 16420.5p 1.8 17121.5p 1.8 17171.5p 0 19374.5p 0 19424.5p 1.8 20125.5p 1.8 20175.5p 0 21627.5p 0 21677.5p 1.8 22378.5p 1.8 22428.5p 0 23129.5p 0 23179.5p 1.8 24631.5p 1.8 24681.5p 0 25382.5p 0 25432.5p 1.8 26884.5p 1.8 26934.5p 0 29137.5p 0 29187.5p 1.8 29888.5p 1.8 29938.5p 0 31390.5p 0 31440.5p 1.8 32141.5p 1.8 32191.5p 0 33643.5p 0 33693.5p 1.8 37398.5p 1.8 37448.5p 0 38149.5p 0 38199.5p 1.8 39651.5p 1.8 39701.5p 0 40402.5p 0 40452.5p 1.8 42655.5p 1.8 42705.5p 0 43406.5p 0 43456.5p 1.8 44157.5p 1.8 44207.5p 0 44908.5p 0 44958.5p 1.8 45659.5p 1.8 45709.5p 0 47912.5p 0 47962.5p 1.8 49414.5p 1.8 49464.5p 0 53169.5p 0 53219.5p 1.8 54671.5p 1.8 54721.5p 0 55422.5p 0 55472.5p 1.8 56173.5p 1.8 56223.5p 0 59177.5p 0 59227.5p 1.8 59928.5p 1.8 59978.5p 0 62181.5p 0 62231.5p 1.8 64434.5p 1.8 64484.5p 0 65185.5p 0 65235.5p 1.8 66687.5p 1.8 66737.5p 0 67438.5p 0 67488.5p 1.8 68940.5p 1.8 68990.5p 0 71193.5p 0 71243.5p 1.8 71944.5p 1.8 71994.5p 0 74197.5p 0 74247.5p 1.8 75699.5p 1.8 75749.5p 0 76450.5p 0 76500.5p 1.8 77201.5p 1.8 77251.5p 0 77952.5p 0 78002.5p 1.8 78703.5p 1.8 78753.5p 0 79454.5p 0 79504.5p 1.8 83209.5p 1.8 83259.5p 0 84711.5p 0 84761.5p 1.8 85462.5p 1.8 85512.5p 0 86964.5p 0 87014.5p 1.8 87715.5p 1.8 87765.5p 0 88466.5p 0 88516.5p 1.8)
Vb2 b2 0 PWL(0 0 2101.5p 0 2151.5p 1.8 2852.5p 1.8 2902.5p 0 5105.5p 0 5155.5p 1.8 6607.5p 1.8 6657.5p 0 7358.5p 0 7408.5p 1.8 8109.5p 1.8 8159.5p 0 8860.5p 0 8910.5p 1.8 11113.5p 1.8 11163.5p 0 12615.5p 0 12665.5p 1.8 13366.5p 1.8 13416.5p 0 14117.5p 0 14167.5p 1.8 14868.5p 1.8 14918.5p 0 17121.5p 0 17171.5p 1.8 17872.5p 1.8 17922.5p 0 20125.5p 0 20175.5p 1.8 21627.5p 1.8 21677.5p 0 25382.5p 0 25432.5p 1.8 27635.5p 1.8 27685.5p 0 28386.5p 0 28436.5p 1.8 29137.5p 1.8 29187.5p 0 32141.5p 0 32191.5p 1.8 32892.5p 1.8 32942.5p 0 34394.5p 0 34444.5p 1.8 35145.5p 1.8 35195.5p 0 38149.5p 0 38199.5p 1.8 39651.5p 1.8 39701.5p 0 41904.5p 0 41954.5p 1.8 42655.5p 1.8 42705.5p 0 44157.5p 0 44207.5p 1.8 44908.5p 1.8 44958.5p 0 48663.5p 0 48713.5p 1.8 50165.5p 1.8 50215.5p 0 51667.5p 0 51717.5p 1.8 53169.5p 1.8 53219.5p 0 53920.5p 0 53970.5p 1.8 54671.5p 1.8 54721.5p 0 56924.5p 0 56974.5p 1.8 58426.5p 1.8 58476.5p 0 59177.5p 0 59227.5p 1.8 62932.5p 1.8 62982.5p 0 64434.5p 0 64484.5p 1.8 65185.5p 1.8 65235.5p 0 66687.5p 0 66737.5p 1.8 68189.5p 1.8 68239.5p 0 68940.5p 0 68990.5p 1.8 71193.5p 1.8 71243.5p 0 71944.5p 0 71994.5p 1.8 74197.5p 1.8 74247.5p 0 78703.5p 0 78753.5p 1.8 80956.5p 1.8 81006.5p 0 83960.5p 0 84010.5p 1.8 84711.5p 1.8 84761.5p 0 86213.5p 0 86263.5p 1.8 86964.5p 1.8 87014.5p 0 89968.5p 0 90018.5p 1.8)
Vb3 b3 0 PWL(0 0 1350.5p 0 1400.5p 1.8 2852.5p 1.8 2902.5p 0 3603.5p 0 3653.5p 1.8 5105.5p 1.8 5155.5p 0 6607.5p 0 6657.5p 1.8 7358.5p 1.8 7408.5p 0 8109.5p 0 8159.5p 1.8 9611.5p 1.8 9661.5p 0 10362.5p 0 10412.5p 1.8 14117.5p 1.8 14167.5p 0 14868.5p 0 14918.5p 1.8 15619.5p 1.8 15669.5p 0 17121.5p 0 17171.5p 1.8 18623.5p 1.8 18673.5p 0 19374.5p 0 19424.5p 1.8 20125.5p 1.8 20175.5p 0 21627.5p 0 21677.5p 1.8 23129.5p 1.8 23179.5p 0 23880.5p 0 23930.5p 1.8 24631.5p 1.8 24681.5p 0 25382.5p 0 25432.5p 1.8 26884.5p 1.8 26934.5p 0 28386.5p 0 28436.5p 1.8 29137.5p 1.8 29187.5p 0 29888.5p 0 29938.5p 1.8 33643.5p 1.8 33693.5p 0 34394.5p 0 34444.5p 1.8 35145.5p 1.8 35195.5p 0 36647.5p 0 36697.5p 1.8 37398.5p 1.8 37448.5p 0 38149.5p 0 38199.5p 1.8 38900.5p 1.8 38950.5p 0 39651.5p 0 39701.5p 1.8 40402.5p 1.8 40452.5p 0 41153.5p 0 41203.5p 1.8 41904.5p 1.8 41954.5p 0 42655.5p 0 42705.5p 1.8 54671.5p 1.8 54721.5p 0 59177.5p 0 59227.5p 1.8 61430.5p 1.8 61480.5p 0 62181.5p 0 62231.5p 1.8 64434.5p 1.8 64484.5p 0 66687.5p 0 66737.5p 1.8 67438.5p 1.8 67488.5p 0 69691.5p 0 69741.5p 1.8 71193.5p 1.8 71243.5p 0 74948.5p 0 74998.5p 1.8 76450.5p 1.8 76500.5p 0 77952.5p 0 78002.5p 1.8 81707.5p 1.8 81757.5p 0 83960.5p 0 84010.5p 1.8 84711.5p 1.8 84761.5p 0 88466.5p 0 88516.5p 1.8 89968.5p 1.8 90018.5p 0)
Vc0 c0 0 PWL(0 1.8 2101.5p 1.8 2151.5p 0 3603.5p 0 3653.5p 1.8 5856.5p 1.8 5906.5p 0 6607.5p 0 6657.5p 1.8 7358.5p 1.8 7408.5p 0 8860.5p 0 8910.5p 1.8 10362.5p 1.8 10412.5p 0 11113.5p 0 11163.5p 1.8 13366.5p 1.8 13416.5p 0 14117.5p 0 14167.5p 1.8 14868.5p 1.8 14918.5p 0 16370.5p 0 16420.5p 1.8 18623.5p 1.8 18673.5p 0 19374.5p 0 19424.5p 1.8 20876.5p 1.8 20926.5p 0 21627.5p 0 21677.5p 1.8 23880.5p 1.8 23930.5p 0 29137.5p 0 29187.5p 1.8 29888.5p 1.8 29938.5p 0 32141.5p 0 32191.5p 1.8 33643.5p 1.8 33693.5p 0 35145.5p 0 35195.5p 1.8 35896.5p 1.8 35946.5p 0 38149.5p 0 38199.5p 1.8 40402.5p 1.8 40452.5p 0 41153.5p 0 41203.5p 1.8 41904.5p 1.8 41954.5p 0 42655.5p 0 42705.5p 1.8 43406.5p 1.8 43456.5p 0 44157.5p 0 44207.5p 1.8 44908.5p 1.8 44958.5p 0 45659.5p 0 45709.5p 1.8 46410.5p 1.8 46460.5p 0 47161.5p 0 47211.5p 1.8 47912.5p 1.8 47962.5p 0 49414.5p 0 49464.5p 1.8 50916.5p 1.8 50966.5p 0 51667.5p 0 51717.5p 1.8 52418.5p 1.8 52468.5p 0 55422.5p 0 55472.5p 1.8 56173.5p 1.8 56223.5p 0 56924.5p 0 56974.5p 1.8 57675.5p 1.8 57725.5p 0 58426.5p 0 58476.5p 1.8 59928.5p 1.8 59978.5p 0 60679.5p 0 60729.5p 1.8 62181.5p 1.8 62231.5p 0 62932.5p 0 62982.5p 1.8 66687.5p 1.8 66737.5p 0 67438.5p 0 67488.5p 1.8 68189.5p 1.8 68239.5p 0 68940.5p 0 68990.5p 1.8 70442.5p 1.8 70492.5p 0 71193.5p 0 71243.5p 1.8 71944.5p 1.8 71994.5p 0 76450.5p 0 76500.5p 1.8 77201.5p 1.8 77251.5p 0 78703.5p 0 78753.5p 1.8 80205.5p 1.8 80255.5p 0 81707.5p 0 81757.5p 1.8 84711.5p 1.8 84761.5p 0 85462.5p 0 85512.5p 1.8 86213.5p 1.8 86263.5p 0 89217.5p 0 89267.5p 1.8)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk qs0 qs1 qs2 qs3 qc4 vdd cla4_reg
Xl0 qs0 l0 vdd inv wn=10 wp=20
Xl1 qs1 l1 vdd inv wn=10 wp=20
Xl2 qs2 l2 vdd inv wn=10 wp=20
Xl3 qs3 l3 vdd inv wn=10 wp=20
Xl4 qc4 l4 vdd inv wn=10 wp=20
.tran 1p 91871p 0 2p
.meas tran v_qs0_0 find v(qs0) at=2426.9p
.meas tran v_qs1_0 find v(qs1) at=2426.9p
.meas tran v_qs2_0 find v(qs2) at=2426.9p
.meas tran v_qs3_0 find v(qs3) at=2426.9p
.meas tran v_qc4_0 find v(qc4) at=2426.9p
.meas tran v_qs0_1 find v(qs0) at=3177.9p
.meas tran v_qs1_1 find v(qs1) at=3177.9p
.meas tran v_qs2_1 find v(qs2) at=3177.9p
.meas tran v_qs3_1 find v(qs3) at=3177.9p
.meas tran v_qc4_1 find v(qc4) at=3177.9p
.meas tran v_qs0_2 find v(qs0) at=3928.9p
.meas tran v_qs1_2 find v(qs1) at=3928.9p
.meas tran v_qs2_2 find v(qs2) at=3928.9p
.meas tran v_qs3_2 find v(qs3) at=3928.9p
.meas tran v_qc4_2 find v(qc4) at=3928.9p
.meas tran v_qs0_3 find v(qs0) at=4679.9p
.meas tran v_qs1_3 find v(qs1) at=4679.9p
.meas tran v_qs2_3 find v(qs2) at=4679.9p
.meas tran v_qs3_3 find v(qs3) at=4679.9p
.meas tran v_qc4_3 find v(qc4) at=4679.9p
.meas tran v_qs0_4 find v(qs0) at=5430.9p
.meas tran v_qs1_4 find v(qs1) at=5430.9p
.meas tran v_qs2_4 find v(qs2) at=5430.9p
.meas tran v_qs3_4 find v(qs3) at=5430.9p
.meas tran v_qc4_4 find v(qc4) at=5430.9p
.meas tran v_qs0_5 find v(qs0) at=6181.9p
.meas tran v_qs1_5 find v(qs1) at=6181.9p
.meas tran v_qs2_5 find v(qs2) at=6181.9p
.meas tran v_qs3_5 find v(qs3) at=6181.9p
.meas tran v_qc4_5 find v(qc4) at=6181.9p
.meas tran v_qs0_6 find v(qs0) at=6932.9p
.meas tran v_qs1_6 find v(qs1) at=6932.9p
.meas tran v_qs2_6 find v(qs2) at=6932.9p
.meas tran v_qs3_6 find v(qs3) at=6932.9p
.meas tran v_qc4_6 find v(qc4) at=6932.9p
.meas tran v_qs0_7 find v(qs0) at=7683.9p
.meas tran v_qs1_7 find v(qs1) at=7683.9p
.meas tran v_qs2_7 find v(qs2) at=7683.9p
.meas tran v_qs3_7 find v(qs3) at=7683.9p
.meas tran v_qc4_7 find v(qc4) at=7683.9p
.meas tran v_qs0_8 find v(qs0) at=8434.9p
.meas tran v_qs1_8 find v(qs1) at=8434.9p
.meas tran v_qs2_8 find v(qs2) at=8434.9p
.meas tran v_qs3_8 find v(qs3) at=8434.9p
.meas tran v_qc4_8 find v(qc4) at=8434.9p
.meas tran v_qs0_9 find v(qs0) at=9185.9p
.meas tran v_qs1_9 find v(qs1) at=9185.9p
.meas tran v_qs2_9 find v(qs2) at=9185.9p
.meas tran v_qs3_9 find v(qs3) at=9185.9p
.meas tran v_qc4_9 find v(qc4) at=9185.9p
.meas tran v_qs0_10 find v(qs0) at=9936.9p
.meas tran v_qs1_10 find v(qs1) at=9936.9p
.meas tran v_qs2_10 find v(qs2) at=9936.9p
.meas tran v_qs3_10 find v(qs3) at=9936.9p
.meas tran v_qc4_10 find v(qc4) at=9936.9p
.meas tran v_qs0_11 find v(qs0) at=10687.9p
.meas tran v_qs1_11 find v(qs1) at=10687.9p
.meas tran v_qs2_11 find v(qs2) at=10687.9p
.meas tran v_qs3_11 find v(qs3) at=10687.9p
.meas tran v_qc4_11 find v(qc4) at=10687.9p
.meas tran v_qs0_12 find v(qs0) at=11438.9p
.meas tran v_qs1_12 find v(qs1) at=11438.9p
.meas tran v_qs2_12 find v(qs2) at=11438.9p
.meas tran v_qs3_12 find v(qs3) at=11438.9p
.meas tran v_qc4_12 find v(qc4) at=11438.9p
.meas tran v_qs0_13 find v(qs0) at=12189.9p
.meas tran v_qs1_13 find v(qs1) at=12189.9p
.meas tran v_qs2_13 find v(qs2) at=12189.9p
.meas tran v_qs3_13 find v(qs3) at=12189.9p
.meas tran v_qc4_13 find v(qc4) at=12189.9p
.meas tran v_qs0_14 find v(qs0) at=12940.9p
.meas tran v_qs1_14 find v(qs1) at=12940.9p
.meas tran v_qs2_14 find v(qs2) at=12940.9p
.meas tran v_qs3_14 find v(qs3) at=12940.9p
.meas tran v_qc4_14 find v(qc4) at=12940.9p
.meas tran v_qs0_15 find v(qs0) at=13691.9p
.meas tran v_qs1_15 find v(qs1) at=13691.9p
.meas tran v_qs2_15 find v(qs2) at=13691.9p
.meas tran v_qs3_15 find v(qs3) at=13691.9p
.meas tran v_qc4_15 find v(qc4) at=13691.9p
.meas tran v_qs0_16 find v(qs0) at=14442.9p
.meas tran v_qs1_16 find v(qs1) at=14442.9p
.meas tran v_qs2_16 find v(qs2) at=14442.9p
.meas tran v_qs3_16 find v(qs3) at=14442.9p
.meas tran v_qc4_16 find v(qc4) at=14442.9p
.meas tran v_qs0_17 find v(qs0) at=15193.9p
.meas tran v_qs1_17 find v(qs1) at=15193.9p
.meas tran v_qs2_17 find v(qs2) at=15193.9p
.meas tran v_qs3_17 find v(qs3) at=15193.9p
.meas tran v_qc4_17 find v(qc4) at=15193.9p
.meas tran v_qs0_18 find v(qs0) at=15944.9p
.meas tran v_qs1_18 find v(qs1) at=15944.9p
.meas tran v_qs2_18 find v(qs2) at=15944.9p
.meas tran v_qs3_18 find v(qs3) at=15944.9p
.meas tran v_qc4_18 find v(qc4) at=15944.9p
.meas tran v_qs0_19 find v(qs0) at=16695.9p
.meas tran v_qs1_19 find v(qs1) at=16695.9p
.meas tran v_qs2_19 find v(qs2) at=16695.9p
.meas tran v_qs3_19 find v(qs3) at=16695.9p
.meas tran v_qc4_19 find v(qc4) at=16695.9p
.meas tran v_qs0_20 find v(qs0) at=17446.9p
.meas tran v_qs1_20 find v(qs1) at=17446.9p
.meas tran v_qs2_20 find v(qs2) at=17446.9p
.meas tran v_qs3_20 find v(qs3) at=17446.9p
.meas tran v_qc4_20 find v(qc4) at=17446.9p
.meas tran v_qs0_21 find v(qs0) at=18197.9p
.meas tran v_qs1_21 find v(qs1) at=18197.9p
.meas tran v_qs2_21 find v(qs2) at=18197.9p
.meas tran v_qs3_21 find v(qs3) at=18197.9p
.meas tran v_qc4_21 find v(qc4) at=18197.9p
.meas tran v_qs0_22 find v(qs0) at=18948.9p
.meas tran v_qs1_22 find v(qs1) at=18948.9p
.meas tran v_qs2_22 find v(qs2) at=18948.9p
.meas tran v_qs3_22 find v(qs3) at=18948.9p
.meas tran v_qc4_22 find v(qc4) at=18948.9p
.meas tran v_qs0_23 find v(qs0) at=19699.9p
.meas tran v_qs1_23 find v(qs1) at=19699.9p
.meas tran v_qs2_23 find v(qs2) at=19699.9p
.meas tran v_qs3_23 find v(qs3) at=19699.9p
.meas tran v_qc4_23 find v(qc4) at=19699.9p
.meas tran v_qs0_24 find v(qs0) at=20450.9p
.meas tran v_qs1_24 find v(qs1) at=20450.9p
.meas tran v_qs2_24 find v(qs2) at=20450.9p
.meas tran v_qs3_24 find v(qs3) at=20450.9p
.meas tran v_qc4_24 find v(qc4) at=20450.9p
.meas tran v_qs0_25 find v(qs0) at=21201.9p
.meas tran v_qs1_25 find v(qs1) at=21201.9p
.meas tran v_qs2_25 find v(qs2) at=21201.9p
.meas tran v_qs3_25 find v(qs3) at=21201.9p
.meas tran v_qc4_25 find v(qc4) at=21201.9p
.meas tran v_qs0_26 find v(qs0) at=21952.9p
.meas tran v_qs1_26 find v(qs1) at=21952.9p
.meas tran v_qs2_26 find v(qs2) at=21952.9p
.meas tran v_qs3_26 find v(qs3) at=21952.9p
.meas tran v_qc4_26 find v(qc4) at=21952.9p
.meas tran v_qs0_27 find v(qs0) at=22703.9p
.meas tran v_qs1_27 find v(qs1) at=22703.9p
.meas tran v_qs2_27 find v(qs2) at=22703.9p
.meas tran v_qs3_27 find v(qs3) at=22703.9p
.meas tran v_qc4_27 find v(qc4) at=22703.9p
.meas tran v_qs0_28 find v(qs0) at=23454.9p
.meas tran v_qs1_28 find v(qs1) at=23454.9p
.meas tran v_qs2_28 find v(qs2) at=23454.9p
.meas tran v_qs3_28 find v(qs3) at=23454.9p
.meas tran v_qc4_28 find v(qc4) at=23454.9p
.meas tran v_qs0_29 find v(qs0) at=24205.9p
.meas tran v_qs1_29 find v(qs1) at=24205.9p
.meas tran v_qs2_29 find v(qs2) at=24205.9p
.meas tran v_qs3_29 find v(qs3) at=24205.9p
.meas tran v_qc4_29 find v(qc4) at=24205.9p
.meas tran v_qs0_30 find v(qs0) at=24956.9p
.meas tran v_qs1_30 find v(qs1) at=24956.9p
.meas tran v_qs2_30 find v(qs2) at=24956.9p
.meas tran v_qs3_30 find v(qs3) at=24956.9p
.meas tran v_qc4_30 find v(qc4) at=24956.9p
.meas tran v_qs0_31 find v(qs0) at=25707.9p
.meas tran v_qs1_31 find v(qs1) at=25707.9p
.meas tran v_qs2_31 find v(qs2) at=25707.9p
.meas tran v_qs3_31 find v(qs3) at=25707.9p
.meas tran v_qc4_31 find v(qc4) at=25707.9p
.meas tran v_qs0_32 find v(qs0) at=26458.9p
.meas tran v_qs1_32 find v(qs1) at=26458.9p
.meas tran v_qs2_32 find v(qs2) at=26458.9p
.meas tran v_qs3_32 find v(qs3) at=26458.9p
.meas tran v_qc4_32 find v(qc4) at=26458.9p
.meas tran v_qs0_33 find v(qs0) at=27209.9p
.meas tran v_qs1_33 find v(qs1) at=27209.9p
.meas tran v_qs2_33 find v(qs2) at=27209.9p
.meas tran v_qs3_33 find v(qs3) at=27209.9p
.meas tran v_qc4_33 find v(qc4) at=27209.9p
.meas tran v_qs0_34 find v(qs0) at=27960.9p
.meas tran v_qs1_34 find v(qs1) at=27960.9p
.meas tran v_qs2_34 find v(qs2) at=27960.9p
.meas tran v_qs3_34 find v(qs3) at=27960.9p
.meas tran v_qc4_34 find v(qc4) at=27960.9p
.meas tran v_qs0_35 find v(qs0) at=28711.9p
.meas tran v_qs1_35 find v(qs1) at=28711.9p
.meas tran v_qs2_35 find v(qs2) at=28711.9p
.meas tran v_qs3_35 find v(qs3) at=28711.9p
.meas tran v_qc4_35 find v(qc4) at=28711.9p
.meas tran v_qs0_36 find v(qs0) at=29462.9p
.meas tran v_qs1_36 find v(qs1) at=29462.9p
.meas tran v_qs2_36 find v(qs2) at=29462.9p
.meas tran v_qs3_36 find v(qs3) at=29462.9p
.meas tran v_qc4_36 find v(qc4) at=29462.9p
.meas tran v_qs0_37 find v(qs0) at=30213.9p
.meas tran v_qs1_37 find v(qs1) at=30213.9p
.meas tran v_qs2_37 find v(qs2) at=30213.9p
.meas tran v_qs3_37 find v(qs3) at=30213.9p
.meas tran v_qc4_37 find v(qc4) at=30213.9p
.meas tran v_qs0_38 find v(qs0) at=30964.9p
.meas tran v_qs1_38 find v(qs1) at=30964.9p
.meas tran v_qs2_38 find v(qs2) at=30964.9p
.meas tran v_qs3_38 find v(qs3) at=30964.9p
.meas tran v_qc4_38 find v(qc4) at=30964.9p
.meas tran v_qs0_39 find v(qs0) at=31715.9p
.meas tran v_qs1_39 find v(qs1) at=31715.9p
.meas tran v_qs2_39 find v(qs2) at=31715.9p
.meas tran v_qs3_39 find v(qs3) at=31715.9p
.meas tran v_qc4_39 find v(qc4) at=31715.9p
.meas tran v_qs0_40 find v(qs0) at=32466.9p
.meas tran v_qs1_40 find v(qs1) at=32466.9p
.meas tran v_qs2_40 find v(qs2) at=32466.9p
.meas tran v_qs3_40 find v(qs3) at=32466.9p
.meas tran v_qc4_40 find v(qc4) at=32466.9p
.meas tran v_qs0_41 find v(qs0) at=33217.9p
.meas tran v_qs1_41 find v(qs1) at=33217.9p
.meas tran v_qs2_41 find v(qs2) at=33217.9p
.meas tran v_qs3_41 find v(qs3) at=33217.9p
.meas tran v_qc4_41 find v(qc4) at=33217.9p
.meas tran v_qs0_42 find v(qs0) at=33968.9p
.meas tran v_qs1_42 find v(qs1) at=33968.9p
.meas tran v_qs2_42 find v(qs2) at=33968.9p
.meas tran v_qs3_42 find v(qs3) at=33968.9p
.meas tran v_qc4_42 find v(qc4) at=33968.9p
.meas tran v_qs0_43 find v(qs0) at=34719.9p
.meas tran v_qs1_43 find v(qs1) at=34719.9p
.meas tran v_qs2_43 find v(qs2) at=34719.9p
.meas tran v_qs3_43 find v(qs3) at=34719.9p
.meas tran v_qc4_43 find v(qc4) at=34719.9p
.meas tran v_qs0_44 find v(qs0) at=35470.9p
.meas tran v_qs1_44 find v(qs1) at=35470.9p
.meas tran v_qs2_44 find v(qs2) at=35470.9p
.meas tran v_qs3_44 find v(qs3) at=35470.9p
.meas tran v_qc4_44 find v(qc4) at=35470.9p
.meas tran v_qs0_45 find v(qs0) at=36221.9p
.meas tran v_qs1_45 find v(qs1) at=36221.9p
.meas tran v_qs2_45 find v(qs2) at=36221.9p
.meas tran v_qs3_45 find v(qs3) at=36221.9p
.meas tran v_qc4_45 find v(qc4) at=36221.9p
.meas tran v_qs0_46 find v(qs0) at=36972.9p
.meas tran v_qs1_46 find v(qs1) at=36972.9p
.meas tran v_qs2_46 find v(qs2) at=36972.9p
.meas tran v_qs3_46 find v(qs3) at=36972.9p
.meas tran v_qc4_46 find v(qc4) at=36972.9p
.meas tran v_qs0_47 find v(qs0) at=37723.9p
.meas tran v_qs1_47 find v(qs1) at=37723.9p
.meas tran v_qs2_47 find v(qs2) at=37723.9p
.meas tran v_qs3_47 find v(qs3) at=37723.9p
.meas tran v_qc4_47 find v(qc4) at=37723.9p
.meas tran v_qs0_48 find v(qs0) at=38474.9p
.meas tran v_qs1_48 find v(qs1) at=38474.9p
.meas tran v_qs2_48 find v(qs2) at=38474.9p
.meas tran v_qs3_48 find v(qs3) at=38474.9p
.meas tran v_qc4_48 find v(qc4) at=38474.9p
.meas tran v_qs0_49 find v(qs0) at=39225.9p
.meas tran v_qs1_49 find v(qs1) at=39225.9p
.meas tran v_qs2_49 find v(qs2) at=39225.9p
.meas tran v_qs3_49 find v(qs3) at=39225.9p
.meas tran v_qc4_49 find v(qc4) at=39225.9p
.meas tran v_qs0_50 find v(qs0) at=39976.9p
.meas tran v_qs1_50 find v(qs1) at=39976.9p
.meas tran v_qs2_50 find v(qs2) at=39976.9p
.meas tran v_qs3_50 find v(qs3) at=39976.9p
.meas tran v_qc4_50 find v(qc4) at=39976.9p
.meas tran v_qs0_51 find v(qs0) at=40727.9p
.meas tran v_qs1_51 find v(qs1) at=40727.9p
.meas tran v_qs2_51 find v(qs2) at=40727.9p
.meas tran v_qs3_51 find v(qs3) at=40727.9p
.meas tran v_qc4_51 find v(qc4) at=40727.9p
.meas tran v_qs0_52 find v(qs0) at=41478.9p
.meas tran v_qs1_52 find v(qs1) at=41478.9p
.meas tran v_qs2_52 find v(qs2) at=41478.9p
.meas tran v_qs3_52 find v(qs3) at=41478.9p
.meas tran v_qc4_52 find v(qc4) at=41478.9p
.meas tran v_qs0_53 find v(qs0) at=42229.9p
.meas tran v_qs1_53 find v(qs1) at=42229.9p
.meas tran v_qs2_53 find v(qs2) at=42229.9p
.meas tran v_qs3_53 find v(qs3) at=42229.9p
.meas tran v_qc4_53 find v(qc4) at=42229.9p
.meas tran v_qs0_54 find v(qs0) at=42980.9p
.meas tran v_qs1_54 find v(qs1) at=42980.9p
.meas tran v_qs2_54 find v(qs2) at=42980.9p
.meas tran v_qs3_54 find v(qs3) at=42980.9p
.meas tran v_qc4_54 find v(qc4) at=42980.9p
.meas tran v_qs0_55 find v(qs0) at=43731.9p
.meas tran v_qs1_55 find v(qs1) at=43731.9p
.meas tran v_qs2_55 find v(qs2) at=43731.9p
.meas tran v_qs3_55 find v(qs3) at=43731.9p
.meas tran v_qc4_55 find v(qc4) at=43731.9p
.meas tran v_qs0_56 find v(qs0) at=44482.9p
.meas tran v_qs1_56 find v(qs1) at=44482.9p
.meas tran v_qs2_56 find v(qs2) at=44482.9p
.meas tran v_qs3_56 find v(qs3) at=44482.9p
.meas tran v_qc4_56 find v(qc4) at=44482.9p
.meas tran v_qs0_57 find v(qs0) at=45233.9p
.meas tran v_qs1_57 find v(qs1) at=45233.9p
.meas tran v_qs2_57 find v(qs2) at=45233.9p
.meas tran v_qs3_57 find v(qs3) at=45233.9p
.meas tran v_qc4_57 find v(qc4) at=45233.9p
.meas tran v_qs0_58 find v(qs0) at=45984.9p
.meas tran v_qs1_58 find v(qs1) at=45984.9p
.meas tran v_qs2_58 find v(qs2) at=45984.9p
.meas tran v_qs3_58 find v(qs3) at=45984.9p
.meas tran v_qc4_58 find v(qc4) at=45984.9p
.meas tran v_qs0_59 find v(qs0) at=46735.9p
.meas tran v_qs1_59 find v(qs1) at=46735.9p
.meas tran v_qs2_59 find v(qs2) at=46735.9p
.meas tran v_qs3_59 find v(qs3) at=46735.9p
.meas tran v_qc4_59 find v(qc4) at=46735.9p
.meas tran v_qs0_60 find v(qs0) at=47486.9p
.meas tran v_qs1_60 find v(qs1) at=47486.9p
.meas tran v_qs2_60 find v(qs2) at=47486.9p
.meas tran v_qs3_60 find v(qs3) at=47486.9p
.meas tran v_qc4_60 find v(qc4) at=47486.9p
.meas tran v_qs0_61 find v(qs0) at=48237.9p
.meas tran v_qs1_61 find v(qs1) at=48237.9p
.meas tran v_qs2_61 find v(qs2) at=48237.9p
.meas tran v_qs3_61 find v(qs3) at=48237.9p
.meas tran v_qc4_61 find v(qc4) at=48237.9p
.meas tran v_qs0_62 find v(qs0) at=48988.9p
.meas tran v_qs1_62 find v(qs1) at=48988.9p
.meas tran v_qs2_62 find v(qs2) at=48988.9p
.meas tran v_qs3_62 find v(qs3) at=48988.9p
.meas tran v_qc4_62 find v(qc4) at=48988.9p
.meas tran v_qs0_63 find v(qs0) at=49739.9p
.meas tran v_qs1_63 find v(qs1) at=49739.9p
.meas tran v_qs2_63 find v(qs2) at=49739.9p
.meas tran v_qs3_63 find v(qs3) at=49739.9p
.meas tran v_qc4_63 find v(qc4) at=49739.9p
.meas tran v_qs0_64 find v(qs0) at=50490.9p
.meas tran v_qs1_64 find v(qs1) at=50490.9p
.meas tran v_qs2_64 find v(qs2) at=50490.9p
.meas tran v_qs3_64 find v(qs3) at=50490.9p
.meas tran v_qc4_64 find v(qc4) at=50490.9p
.meas tran v_qs0_65 find v(qs0) at=51241.9p
.meas tran v_qs1_65 find v(qs1) at=51241.9p
.meas tran v_qs2_65 find v(qs2) at=51241.9p
.meas tran v_qs3_65 find v(qs3) at=51241.9p
.meas tran v_qc4_65 find v(qc4) at=51241.9p
.meas tran v_qs0_66 find v(qs0) at=51992.9p
.meas tran v_qs1_66 find v(qs1) at=51992.9p
.meas tran v_qs2_66 find v(qs2) at=51992.9p
.meas tran v_qs3_66 find v(qs3) at=51992.9p
.meas tran v_qc4_66 find v(qc4) at=51992.9p
.meas tran v_qs0_67 find v(qs0) at=52743.9p
.meas tran v_qs1_67 find v(qs1) at=52743.9p
.meas tran v_qs2_67 find v(qs2) at=52743.9p
.meas tran v_qs3_67 find v(qs3) at=52743.9p
.meas tran v_qc4_67 find v(qc4) at=52743.9p
.meas tran v_qs0_68 find v(qs0) at=53494.9p
.meas tran v_qs1_68 find v(qs1) at=53494.9p
.meas tran v_qs2_68 find v(qs2) at=53494.9p
.meas tran v_qs3_68 find v(qs3) at=53494.9p
.meas tran v_qc4_68 find v(qc4) at=53494.9p
.meas tran v_qs0_69 find v(qs0) at=54245.9p
.meas tran v_qs1_69 find v(qs1) at=54245.9p
.meas tran v_qs2_69 find v(qs2) at=54245.9p
.meas tran v_qs3_69 find v(qs3) at=54245.9p
.meas tran v_qc4_69 find v(qc4) at=54245.9p
.meas tran v_qs0_70 find v(qs0) at=54996.9p
.meas tran v_qs1_70 find v(qs1) at=54996.9p
.meas tran v_qs2_70 find v(qs2) at=54996.9p
.meas tran v_qs3_70 find v(qs3) at=54996.9p
.meas tran v_qc4_70 find v(qc4) at=54996.9p
.meas tran v_qs0_71 find v(qs0) at=55747.9p
.meas tran v_qs1_71 find v(qs1) at=55747.9p
.meas tran v_qs2_71 find v(qs2) at=55747.9p
.meas tran v_qs3_71 find v(qs3) at=55747.9p
.meas tran v_qc4_71 find v(qc4) at=55747.9p
.meas tran v_qs0_72 find v(qs0) at=56498.9p
.meas tran v_qs1_72 find v(qs1) at=56498.9p
.meas tran v_qs2_72 find v(qs2) at=56498.9p
.meas tran v_qs3_72 find v(qs3) at=56498.9p
.meas tran v_qc4_72 find v(qc4) at=56498.9p
.meas tran v_qs0_73 find v(qs0) at=57249.9p
.meas tran v_qs1_73 find v(qs1) at=57249.9p
.meas tran v_qs2_73 find v(qs2) at=57249.9p
.meas tran v_qs3_73 find v(qs3) at=57249.9p
.meas tran v_qc4_73 find v(qc4) at=57249.9p
.meas tran v_qs0_74 find v(qs0) at=58000.9p
.meas tran v_qs1_74 find v(qs1) at=58000.9p
.meas tran v_qs2_74 find v(qs2) at=58000.9p
.meas tran v_qs3_74 find v(qs3) at=58000.9p
.meas tran v_qc4_74 find v(qc4) at=58000.9p
.meas tran v_qs0_75 find v(qs0) at=58751.9p
.meas tran v_qs1_75 find v(qs1) at=58751.9p
.meas tran v_qs2_75 find v(qs2) at=58751.9p
.meas tran v_qs3_75 find v(qs3) at=58751.9p
.meas tran v_qc4_75 find v(qc4) at=58751.9p
.meas tran v_qs0_76 find v(qs0) at=59502.9p
.meas tran v_qs1_76 find v(qs1) at=59502.9p
.meas tran v_qs2_76 find v(qs2) at=59502.9p
.meas tran v_qs3_76 find v(qs3) at=59502.9p
.meas tran v_qc4_76 find v(qc4) at=59502.9p
.meas tran v_qs0_77 find v(qs0) at=60253.9p
.meas tran v_qs1_77 find v(qs1) at=60253.9p
.meas tran v_qs2_77 find v(qs2) at=60253.9p
.meas tran v_qs3_77 find v(qs3) at=60253.9p
.meas tran v_qc4_77 find v(qc4) at=60253.9p
.meas tran v_qs0_78 find v(qs0) at=61004.9p
.meas tran v_qs1_78 find v(qs1) at=61004.9p
.meas tran v_qs2_78 find v(qs2) at=61004.9p
.meas tran v_qs3_78 find v(qs3) at=61004.9p
.meas tran v_qc4_78 find v(qc4) at=61004.9p
.meas tran v_qs0_79 find v(qs0) at=61755.9p
.meas tran v_qs1_79 find v(qs1) at=61755.9p
.meas tran v_qs2_79 find v(qs2) at=61755.9p
.meas tran v_qs3_79 find v(qs3) at=61755.9p
.meas tran v_qc4_79 find v(qc4) at=61755.9p
.meas tran v_qs0_80 find v(qs0) at=62506.9p
.meas tran v_qs1_80 find v(qs1) at=62506.9p
.meas tran v_qs2_80 find v(qs2) at=62506.9p
.meas tran v_qs3_80 find v(qs3) at=62506.9p
.meas tran v_qc4_80 find v(qc4) at=62506.9p
.meas tran v_qs0_81 find v(qs0) at=63257.9p
.meas tran v_qs1_81 find v(qs1) at=63257.9p
.meas tran v_qs2_81 find v(qs2) at=63257.9p
.meas tran v_qs3_81 find v(qs3) at=63257.9p
.meas tran v_qc4_81 find v(qc4) at=63257.9p
.meas tran v_qs0_82 find v(qs0) at=64008.9p
.meas tran v_qs1_82 find v(qs1) at=64008.9p
.meas tran v_qs2_82 find v(qs2) at=64008.9p
.meas tran v_qs3_82 find v(qs3) at=64008.9p
.meas tran v_qc4_82 find v(qc4) at=64008.9p
.meas tran v_qs0_83 find v(qs0) at=64759.9p
.meas tran v_qs1_83 find v(qs1) at=64759.9p
.meas tran v_qs2_83 find v(qs2) at=64759.9p
.meas tran v_qs3_83 find v(qs3) at=64759.9p
.meas tran v_qc4_83 find v(qc4) at=64759.9p
.meas tran v_qs0_84 find v(qs0) at=65510.9p
.meas tran v_qs1_84 find v(qs1) at=65510.9p
.meas tran v_qs2_84 find v(qs2) at=65510.9p
.meas tran v_qs3_84 find v(qs3) at=65510.9p
.meas tran v_qc4_84 find v(qc4) at=65510.9p
.meas tran v_qs0_85 find v(qs0) at=66261.9p
.meas tran v_qs1_85 find v(qs1) at=66261.9p
.meas tran v_qs2_85 find v(qs2) at=66261.9p
.meas tran v_qs3_85 find v(qs3) at=66261.9p
.meas tran v_qc4_85 find v(qc4) at=66261.9p
.meas tran v_qs0_86 find v(qs0) at=67012.9p
.meas tran v_qs1_86 find v(qs1) at=67012.9p
.meas tran v_qs2_86 find v(qs2) at=67012.9p
.meas tran v_qs3_86 find v(qs3) at=67012.9p
.meas tran v_qc4_86 find v(qc4) at=67012.9p
.meas tran v_qs0_87 find v(qs0) at=67763.9p
.meas tran v_qs1_87 find v(qs1) at=67763.9p
.meas tran v_qs2_87 find v(qs2) at=67763.9p
.meas tran v_qs3_87 find v(qs3) at=67763.9p
.meas tran v_qc4_87 find v(qc4) at=67763.9p
.meas tran v_qs0_88 find v(qs0) at=68514.9p
.meas tran v_qs1_88 find v(qs1) at=68514.9p
.meas tran v_qs2_88 find v(qs2) at=68514.9p
.meas tran v_qs3_88 find v(qs3) at=68514.9p
.meas tran v_qc4_88 find v(qc4) at=68514.9p
.meas tran v_qs0_89 find v(qs0) at=69265.9p
.meas tran v_qs1_89 find v(qs1) at=69265.9p
.meas tran v_qs2_89 find v(qs2) at=69265.9p
.meas tran v_qs3_89 find v(qs3) at=69265.9p
.meas tran v_qc4_89 find v(qc4) at=69265.9p
.meas tran v_qs0_90 find v(qs0) at=70016.9p
.meas tran v_qs1_90 find v(qs1) at=70016.9p
.meas tran v_qs2_90 find v(qs2) at=70016.9p
.meas tran v_qs3_90 find v(qs3) at=70016.9p
.meas tran v_qc4_90 find v(qc4) at=70016.9p
.meas tran v_qs0_91 find v(qs0) at=70767.9p
.meas tran v_qs1_91 find v(qs1) at=70767.9p
.meas tran v_qs2_91 find v(qs2) at=70767.9p
.meas tran v_qs3_91 find v(qs3) at=70767.9p
.meas tran v_qc4_91 find v(qc4) at=70767.9p
.meas tran v_qs0_92 find v(qs0) at=71518.9p
.meas tran v_qs1_92 find v(qs1) at=71518.9p
.meas tran v_qs2_92 find v(qs2) at=71518.9p
.meas tran v_qs3_92 find v(qs3) at=71518.9p
.meas tran v_qc4_92 find v(qc4) at=71518.9p
.meas tran v_qs0_93 find v(qs0) at=72269.9p
.meas tran v_qs1_93 find v(qs1) at=72269.9p
.meas tran v_qs2_93 find v(qs2) at=72269.9p
.meas tran v_qs3_93 find v(qs3) at=72269.9p
.meas tran v_qc4_93 find v(qc4) at=72269.9p
.meas tran v_qs0_94 find v(qs0) at=73020.9p
.meas tran v_qs1_94 find v(qs1) at=73020.9p
.meas tran v_qs2_94 find v(qs2) at=73020.9p
.meas tran v_qs3_94 find v(qs3) at=73020.9p
.meas tran v_qc4_94 find v(qc4) at=73020.9p
.meas tran v_qs0_95 find v(qs0) at=73771.9p
.meas tran v_qs1_95 find v(qs1) at=73771.9p
.meas tran v_qs2_95 find v(qs2) at=73771.9p
.meas tran v_qs3_95 find v(qs3) at=73771.9p
.meas tran v_qc4_95 find v(qc4) at=73771.9p
.meas tran v_qs0_96 find v(qs0) at=74522.9p
.meas tran v_qs1_96 find v(qs1) at=74522.9p
.meas tran v_qs2_96 find v(qs2) at=74522.9p
.meas tran v_qs3_96 find v(qs3) at=74522.9p
.meas tran v_qc4_96 find v(qc4) at=74522.9p
.meas tran v_qs0_97 find v(qs0) at=75273.9p
.meas tran v_qs1_97 find v(qs1) at=75273.9p
.meas tran v_qs2_97 find v(qs2) at=75273.9p
.meas tran v_qs3_97 find v(qs3) at=75273.9p
.meas tran v_qc4_97 find v(qc4) at=75273.9p
.meas tran v_qs0_98 find v(qs0) at=76024.9p
.meas tran v_qs1_98 find v(qs1) at=76024.9p
.meas tran v_qs2_98 find v(qs2) at=76024.9p
.meas tran v_qs3_98 find v(qs3) at=76024.9p
.meas tran v_qc4_98 find v(qc4) at=76024.9p
.meas tran v_qs0_99 find v(qs0) at=76775.9p
.meas tran v_qs1_99 find v(qs1) at=76775.9p
.meas tran v_qs2_99 find v(qs2) at=76775.9p
.meas tran v_qs3_99 find v(qs3) at=76775.9p
.meas tran v_qc4_99 find v(qc4) at=76775.9p
.meas tran v_qs0_100 find v(qs0) at=77526.9p
.meas tran v_qs1_100 find v(qs1) at=77526.9p
.meas tran v_qs2_100 find v(qs2) at=77526.9p
.meas tran v_qs3_100 find v(qs3) at=77526.9p
.meas tran v_qc4_100 find v(qc4) at=77526.9p
.meas tran v_qs0_101 find v(qs0) at=78277.9p
.meas tran v_qs1_101 find v(qs1) at=78277.9p
.meas tran v_qs2_101 find v(qs2) at=78277.9p
.meas tran v_qs3_101 find v(qs3) at=78277.9p
.meas tran v_qc4_101 find v(qc4) at=78277.9p
.meas tran v_qs0_102 find v(qs0) at=79028.9p
.meas tran v_qs1_102 find v(qs1) at=79028.9p
.meas tran v_qs2_102 find v(qs2) at=79028.9p
.meas tran v_qs3_102 find v(qs3) at=79028.9p
.meas tran v_qc4_102 find v(qc4) at=79028.9p
.meas tran v_qs0_103 find v(qs0) at=79779.9p
.meas tran v_qs1_103 find v(qs1) at=79779.9p
.meas tran v_qs2_103 find v(qs2) at=79779.9p
.meas tran v_qs3_103 find v(qs3) at=79779.9p
.meas tran v_qc4_103 find v(qc4) at=79779.9p
.meas tran v_qs0_104 find v(qs0) at=80530.9p
.meas tran v_qs1_104 find v(qs1) at=80530.9p
.meas tran v_qs2_104 find v(qs2) at=80530.9p
.meas tran v_qs3_104 find v(qs3) at=80530.9p
.meas tran v_qc4_104 find v(qc4) at=80530.9p
.meas tran v_qs0_105 find v(qs0) at=81281.9p
.meas tran v_qs1_105 find v(qs1) at=81281.9p
.meas tran v_qs2_105 find v(qs2) at=81281.9p
.meas tran v_qs3_105 find v(qs3) at=81281.9p
.meas tran v_qc4_105 find v(qc4) at=81281.9p
.meas tran v_qs0_106 find v(qs0) at=82032.9p
.meas tran v_qs1_106 find v(qs1) at=82032.9p
.meas tran v_qs2_106 find v(qs2) at=82032.9p
.meas tran v_qs3_106 find v(qs3) at=82032.9p
.meas tran v_qc4_106 find v(qc4) at=82032.9p
.meas tran v_qs0_107 find v(qs0) at=82783.9p
.meas tran v_qs1_107 find v(qs1) at=82783.9p
.meas tran v_qs2_107 find v(qs2) at=82783.9p
.meas tran v_qs3_107 find v(qs3) at=82783.9p
.meas tran v_qc4_107 find v(qc4) at=82783.9p
.meas tran v_qs0_108 find v(qs0) at=83534.9p
.meas tran v_qs1_108 find v(qs1) at=83534.9p
.meas tran v_qs2_108 find v(qs2) at=83534.9p
.meas tran v_qs3_108 find v(qs3) at=83534.9p
.meas tran v_qc4_108 find v(qc4) at=83534.9p
.meas tran v_qs0_109 find v(qs0) at=84285.9p
.meas tran v_qs1_109 find v(qs1) at=84285.9p
.meas tran v_qs2_109 find v(qs2) at=84285.9p
.meas tran v_qs3_109 find v(qs3) at=84285.9p
.meas tran v_qc4_109 find v(qc4) at=84285.9p
.meas tran v_qs0_110 find v(qs0) at=85036.9p
.meas tran v_qs1_110 find v(qs1) at=85036.9p
.meas tran v_qs2_110 find v(qs2) at=85036.9p
.meas tran v_qs3_110 find v(qs3) at=85036.9p
.meas tran v_qc4_110 find v(qc4) at=85036.9p
.meas tran v_qs0_111 find v(qs0) at=85787.9p
.meas tran v_qs1_111 find v(qs1) at=85787.9p
.meas tran v_qs2_111 find v(qs2) at=85787.9p
.meas tran v_qs3_111 find v(qs3) at=85787.9p
.meas tran v_qc4_111 find v(qc4) at=85787.9p
.meas tran v_qs0_112 find v(qs0) at=86538.9p
.meas tran v_qs1_112 find v(qs1) at=86538.9p
.meas tran v_qs2_112 find v(qs2) at=86538.9p
.meas tran v_qs3_112 find v(qs3) at=86538.9p
.meas tran v_qc4_112 find v(qc4) at=86538.9p
.meas tran v_qs0_113 find v(qs0) at=87289.9p
.meas tran v_qs1_113 find v(qs1) at=87289.9p
.meas tran v_qs2_113 find v(qs2) at=87289.9p
.meas tran v_qs3_113 find v(qs3) at=87289.9p
.meas tran v_qc4_113 find v(qc4) at=87289.9p
.meas tran v_qs0_114 find v(qs0) at=88040.9p
.meas tran v_qs1_114 find v(qs1) at=88040.9p
.meas tran v_qs2_114 find v(qs2) at=88040.9p
.meas tran v_qs3_114 find v(qs3) at=88040.9p
.meas tran v_qc4_114 find v(qc4) at=88040.9p
.meas tran v_qs0_115 find v(qs0) at=88791.9p
.meas tran v_qs1_115 find v(qs1) at=88791.9p
.meas tran v_qs2_115 find v(qs2) at=88791.9p
.meas tran v_qs3_115 find v(qs3) at=88791.9p
.meas tran v_qc4_115 find v(qc4) at=88791.9p
.meas tran v_qs0_116 find v(qs0) at=89542.9p
.meas tran v_qs1_116 find v(qs1) at=89542.9p
.meas tran v_qs2_116 find v(qs2) at=89542.9p
.meas tran v_qs3_116 find v(qs3) at=89542.9p
.meas tran v_qc4_116 find v(qc4) at=89542.9p
.meas tran v_qs0_117 find v(qs0) at=90293.9p
.meas tran v_qs1_117 find v(qs1) at=90293.9p
.meas tran v_qs2_117 find v(qs2) at=90293.9p
.meas tran v_qs3_117 find v(qs3) at=90293.9p
.meas tran v_qc4_117 find v(qc4) at=90293.9p
.meas tran v_qs0_118 find v(qs0) at=91044.9p
.meas tran v_qs1_118 find v(qs1) at=91044.9p
.meas tran v_qs2_118 find v(qs2) at=91044.9p
.meas tran v_qs3_118 find v(qs3) at=91044.9p
.meas tran v_qc4_118 find v(qc4) at=91044.9p
.meas tran v_qs0_119 find v(qs0) at=91795.9p
.meas tran v_qs1_119 find v(qs1) at=91795.9p
.meas tran v_qs2_119 find v(qs2) at=91795.9p
.meas tran v_qs3_119 find v(qs3) at=91795.9p
.meas tran v_qc4_119 find v(qc4) at=91795.9p
.meas tran tq_ar0_1 when v(xdut.ar0)=0.9 cross=1 from=1751p to=2602p
.meas tran tq_ar2_1 when v(xdut.ar2)=0.9 cross=1 from=1751p to=2602p
.meas tran tq_br3_1 when v(xdut.br3)=0.9 cross=1 from=1751p to=2602p
.meas tran tl_s0_1 when v(xdut.s0)=0.9 cross=last from=1751p to=2602p
.meas tran tf_s0_1 when v(xdut.s0)=0.9 cross=1 from=1751p to=2602p
.meas tran tl_s1_1 when v(xdut.s1)=0.9 cross=last from=1751p to=2602p
.meas tran tf_s1_1 when v(xdut.s1)=0.9 cross=1 from=1751p to=2602p
.meas tran tl_s2_1 when v(xdut.s2)=0.9 cross=last from=1751p to=2602p
.meas tran tf_s2_1 when v(xdut.s2)=0.9 cross=1 from=1751p to=2602p
.meas tran tl_s3_1 when v(xdut.s3)=0.9 cross=last from=1751p to=2602p
.meas tran tf_s3_1 when v(xdut.s3)=0.9 cross=1 from=1751p to=2602p
.meas tran tl_c4_1 when v(xdut.c4)=0.9 cross=last from=1751p to=2602p
.meas tran tf_c4_1 when v(xdut.c4)=0.9 cross=1 from=1751p to=2602p
.meas tran tq_ar1_2 when v(xdut.ar1)=0.9 cross=1 from=2502p to=3353p
.meas tran tq_br1_2 when v(xdut.br1)=0.9 cross=1 from=2502p to=3353p
.meas tran tq_br2_2 when v(xdut.br2)=0.9 cross=1 from=2502p to=3353p
.meas tran tq_cr_2 when v(xdut.cr)=0.9 cross=1 from=2502p to=3353p
.meas tran tl_s0_2 when v(xdut.s0)=0.9 cross=last from=2502p to=3353p
.meas tran tf_s0_2 when v(xdut.s0)=0.9 cross=1 from=2502p to=3353p
.meas tran tl_s1_2 when v(xdut.s1)=0.9 cross=last from=2502p to=3353p
.meas tran tf_s1_2 when v(xdut.s1)=0.9 cross=1 from=2502p to=3353p
.meas tran tl_s2_2 when v(xdut.s2)=0.9 cross=last from=2502p to=3353p
.meas tran tf_s2_2 when v(xdut.s2)=0.9 cross=1 from=2502p to=3353p
.meas tran tl_s3_2 when v(xdut.s3)=0.9 cross=last from=2502p to=3353p
.meas tran tf_s3_2 when v(xdut.s3)=0.9 cross=1 from=2502p to=3353p
.meas tran tl_c4_2 when v(xdut.c4)=0.9 cross=last from=2502p to=3353p
.meas tran tf_c4_2 when v(xdut.c4)=0.9 cross=1 from=2502p to=3353p
.meas tran tq_ar0_3 when v(xdut.ar0)=0.9 cross=1 from=3253p to=4104p
.meas tran tq_br2_3 when v(xdut.br2)=0.9 cross=1 from=3253p to=4104p
.meas tran tq_br3_3 when v(xdut.br3)=0.9 cross=1 from=3253p to=4104p
.meas tran tl_s0_3 when v(xdut.s0)=0.9 cross=last from=3253p to=4104p
.meas tran tf_s0_3 when v(xdut.s0)=0.9 cross=1 from=3253p to=4104p
.meas tran tl_s1_3 when v(xdut.s1)=0.9 cross=last from=3253p to=4104p
.meas tran tf_s1_3 when v(xdut.s1)=0.9 cross=1 from=3253p to=4104p
.meas tran tl_s2_3 when v(xdut.s2)=0.9 cross=last from=3253p to=4104p
.meas tran tf_s2_3 when v(xdut.s2)=0.9 cross=1 from=3253p to=4104p
.meas tran tl_s3_3 when v(xdut.s3)=0.9 cross=last from=3253p to=4104p
.meas tran tf_s3_3 when v(xdut.s3)=0.9 cross=1 from=3253p to=4104p
.meas tran tl_c4_3 when v(xdut.c4)=0.9 cross=last from=3253p to=4104p
.meas tran tf_c4_3 when v(xdut.c4)=0.9 cross=1 from=3253p to=4104p
.meas tran tq_ar0_4 when v(xdut.ar0)=0.9 cross=1 from=4004p to=4855p
.meas tran tq_ar2_4 when v(xdut.ar2)=0.9 cross=1 from=4004p to=4855p
.meas tran tq_ar3_4 when v(xdut.ar3)=0.9 cross=1 from=4004p to=4855p
.meas tran tq_br3_4 when v(xdut.br3)=0.9 cross=1 from=4004p to=4855p
.meas tran tq_cr_4 when v(xdut.cr)=0.9 cross=1 from=4004p to=4855p
.meas tran tl_s0_4 when v(xdut.s0)=0.9 cross=last from=4004p to=4855p
.meas tran tf_s0_4 when v(xdut.s0)=0.9 cross=1 from=4004p to=4855p
.meas tran tl_s1_4 when v(xdut.s1)=0.9 cross=last from=4004p to=4855p
.meas tran tf_s1_4 when v(xdut.s1)=0.9 cross=1 from=4004p to=4855p
.meas tran tl_s2_4 when v(xdut.s2)=0.9 cross=last from=4004p to=4855p
.meas tran tf_s2_4 when v(xdut.s2)=0.9 cross=1 from=4004p to=4855p
.meas tran tl_s3_4 when v(xdut.s3)=0.9 cross=last from=4004p to=4855p
.meas tran tf_s3_4 when v(xdut.s3)=0.9 cross=1 from=4004p to=4855p
.meas tran tl_c4_4 when v(xdut.c4)=0.9 cross=last from=4004p to=4855p
.meas tran tf_c4_4 when v(xdut.c4)=0.9 cross=1 from=4004p to=4855p
.meas tran tq_br1_5 when v(xdut.br1)=0.9 cross=1 from=4755p to=5606p
.meas tran tl_s0_5 when v(xdut.s0)=0.9 cross=last from=4755p to=5606p
.meas tran tf_s0_5 when v(xdut.s0)=0.9 cross=1 from=4755p to=5606p
.meas tran tl_s1_5 when v(xdut.s1)=0.9 cross=last from=4755p to=5606p
.meas tran tf_s1_5 when v(xdut.s1)=0.9 cross=1 from=4755p to=5606p
.meas tran tl_s2_5 when v(xdut.s2)=0.9 cross=last from=4755p to=5606p
.meas tran tf_s2_5 when v(xdut.s2)=0.9 cross=1 from=4755p to=5606p
.meas tran tl_s3_5 when v(xdut.s3)=0.9 cross=last from=4755p to=5606p
.meas tran tf_s3_5 when v(xdut.s3)=0.9 cross=1 from=4755p to=5606p
.meas tran tl_c4_5 when v(xdut.c4)=0.9 cross=last from=4755p to=5606p
.meas tran tf_c4_5 when v(xdut.c4)=0.9 cross=1 from=4755p to=5606p
.meas tran tq_ar0_6 when v(xdut.ar0)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_ar1_6 when v(xdut.ar1)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_ar2_6 when v(xdut.ar2)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_br0_6 when v(xdut.br0)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_br2_6 when v(xdut.br2)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_br3_6 when v(xdut.br3)=0.9 cross=1 from=5506p to=6357p
.meas tran tl_s0_6 when v(xdut.s0)=0.9 cross=last from=5506p to=6357p
.meas tran tf_s0_6 when v(xdut.s0)=0.9 cross=1 from=5506p to=6357p
.meas tran tl_s1_6 when v(xdut.s1)=0.9 cross=last from=5506p to=6357p
.meas tran tf_s1_6 when v(xdut.s1)=0.9 cross=1 from=5506p to=6357p
.meas tran tl_s2_6 when v(xdut.s2)=0.9 cross=last from=5506p to=6357p
.meas tran tf_s2_6 when v(xdut.s2)=0.9 cross=1 from=5506p to=6357p
.meas tran tl_s3_6 when v(xdut.s3)=0.9 cross=last from=5506p to=6357p
.meas tran tf_s3_6 when v(xdut.s3)=0.9 cross=1 from=5506p to=6357p
.meas tran tl_c4_6 when v(xdut.c4)=0.9 cross=last from=5506p to=6357p
.meas tran tf_c4_6 when v(xdut.c4)=0.9 cross=1 from=5506p to=6357p
.meas tran tq_ar0_7 when v(xdut.ar0)=0.9 cross=1 from=6257p to=7108p
.meas tran tq_ar3_7 when v(xdut.ar3)=0.9 cross=1 from=6257p to=7108p
.meas tran tq_cr_7 when v(xdut.cr)=0.9 cross=1 from=6257p to=7108p
.meas tran tl_s0_7 when v(xdut.s0)=0.9 cross=last from=6257p to=7108p
.meas tran tf_s0_7 when v(xdut.s0)=0.9 cross=1 from=6257p to=7108p
.meas tran tl_s1_7 when v(xdut.s1)=0.9 cross=last from=6257p to=7108p
.meas tran tf_s1_7 when v(xdut.s1)=0.9 cross=1 from=6257p to=7108p
.meas tran tl_s2_7 when v(xdut.s2)=0.9 cross=last from=6257p to=7108p
.meas tran tf_s2_7 when v(xdut.s2)=0.9 cross=1 from=6257p to=7108p
.meas tran tl_s3_7 when v(xdut.s3)=0.9 cross=last from=6257p to=7108p
.meas tran tf_s3_7 when v(xdut.s3)=0.9 cross=1 from=6257p to=7108p
.meas tran tl_c4_7 when v(xdut.c4)=0.9 cross=last from=6257p to=7108p
.meas tran tf_c4_7 when v(xdut.c4)=0.9 cross=1 from=6257p to=7108p
.meas tran tq_ar0_8 when v(xdut.ar0)=0.9 cross=1 from=7008p to=7859p
.meas tran tq_ar2_8 when v(xdut.ar2)=0.9 cross=1 from=7008p to=7859p
.meas tran tq_br2_8 when v(xdut.br2)=0.9 cross=1 from=7008p to=7859p
.meas tran tq_br3_8 when v(xdut.br3)=0.9 cross=1 from=7008p to=7859p
.meas tran tq_cr_8 when v(xdut.cr)=0.9 cross=1 from=7008p to=7859p
.meas tran tl_s0_8 when v(xdut.s0)=0.9 cross=last from=7008p to=7859p
.meas tran tf_s0_8 when v(xdut.s0)=0.9 cross=1 from=7008p to=7859p
.meas tran tl_s1_8 when v(xdut.s1)=0.9 cross=last from=7008p to=7859p
.meas tran tf_s1_8 when v(xdut.s1)=0.9 cross=1 from=7008p to=7859p
.meas tran tl_s2_8 when v(xdut.s2)=0.9 cross=last from=7008p to=7859p
.meas tran tf_s2_8 when v(xdut.s2)=0.9 cross=1 from=7008p to=7859p
.meas tran tl_s3_8 when v(xdut.s3)=0.9 cross=last from=7008p to=7859p
.meas tran tf_s3_8 when v(xdut.s3)=0.9 cross=1 from=7008p to=7859p
.meas tran tl_c4_8 when v(xdut.c4)=0.9 cross=last from=7008p to=7859p
.meas tran tf_c4_8 when v(xdut.c4)=0.9 cross=1 from=7008p to=7859p
.meas tran tq_ar0_9 when v(xdut.ar0)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_ar2_9 when v(xdut.ar2)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_ar3_9 when v(xdut.ar3)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_br2_9 when v(xdut.br2)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_br3_9 when v(xdut.br3)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_cr_9 when v(xdut.cr)=0.9 cross=1 from=7759p to=8610p
.meas tran tl_s0_9 when v(xdut.s0)=0.9 cross=last from=7759p to=8610p
.meas tran tf_s0_9 when v(xdut.s0)=0.9 cross=1 from=7759p to=8610p
.meas tran tl_s1_9 when v(xdut.s1)=0.9 cross=last from=7759p to=8610p
.meas tran tf_s1_9 when v(xdut.s1)=0.9 cross=1 from=7759p to=8610p
.meas tran tl_s2_9 when v(xdut.s2)=0.9 cross=last from=7759p to=8610p
.meas tran tf_s2_9 when v(xdut.s2)=0.9 cross=1 from=7759p to=8610p
.meas tran tl_s3_9 when v(xdut.s3)=0.9 cross=last from=7759p to=8610p
.meas tran tf_s3_9 when v(xdut.s3)=0.9 cross=1 from=7759p to=8610p
.meas tran tl_c4_9 when v(xdut.c4)=0.9 cross=last from=7759p to=8610p
.meas tran tf_c4_9 when v(xdut.c4)=0.9 cross=1 from=7759p to=8610p
.meas tran tq_ar1_10 when v(xdut.ar1)=0.9 cross=1 from=8510p to=9361p
.meas tran tq_br0_10 when v(xdut.br0)=0.9 cross=1 from=8510p to=9361p
.meas tran tq_br2_10 when v(xdut.br2)=0.9 cross=1 from=8510p to=9361p
.meas tran tq_br3_10 when v(xdut.br3)=0.9 cross=1 from=8510p to=9361p
.meas tran tl_s0_10 when v(xdut.s0)=0.9 cross=last from=8510p to=9361p
.meas tran tf_s0_10 when v(xdut.s0)=0.9 cross=1 from=8510p to=9361p
.meas tran tl_s1_10 when v(xdut.s1)=0.9 cross=last from=8510p to=9361p
.meas tran tf_s1_10 when v(xdut.s1)=0.9 cross=1 from=8510p to=9361p
.meas tran tl_s2_10 when v(xdut.s2)=0.9 cross=last from=8510p to=9361p
.meas tran tf_s2_10 when v(xdut.s2)=0.9 cross=1 from=8510p to=9361p
.meas tran tl_s3_10 when v(xdut.s3)=0.9 cross=last from=8510p to=9361p
.meas tran tf_s3_10 when v(xdut.s3)=0.9 cross=1 from=8510p to=9361p
.meas tran tl_c4_10 when v(xdut.c4)=0.9 cross=last from=8510p to=9361p
.meas tran tf_c4_10 when v(xdut.c4)=0.9 cross=1 from=8510p to=9361p
.meas tran tq_ar0_11 when v(xdut.ar0)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_ar1_11 when v(xdut.ar1)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_ar2_11 when v(xdut.ar2)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_ar3_11 when v(xdut.ar3)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_br1_11 when v(xdut.br1)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_br2_11 when v(xdut.br2)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_cr_11 when v(xdut.cr)=0.9 cross=1 from=9261p to=10112p
.meas tran tl_s0_11 when v(xdut.s0)=0.9 cross=last from=9261p to=10112p
.meas tran tf_s0_11 when v(xdut.s0)=0.9 cross=1 from=9261p to=10112p
.meas tran tl_s1_11 when v(xdut.s1)=0.9 cross=last from=9261p to=10112p
.meas tran tf_s1_11 when v(xdut.s1)=0.9 cross=1 from=9261p to=10112p
.meas tran tl_s2_11 when v(xdut.s2)=0.9 cross=last from=9261p to=10112p
.meas tran tf_s2_11 when v(xdut.s2)=0.9 cross=1 from=9261p to=10112p
.meas tran tl_s3_11 when v(xdut.s3)=0.9 cross=last from=9261p to=10112p
.meas tran tf_s3_11 when v(xdut.s3)=0.9 cross=1 from=9261p to=10112p
.meas tran tl_c4_11 when v(xdut.c4)=0.9 cross=last from=9261p to=10112p
.meas tran tf_c4_11 when v(xdut.c4)=0.9 cross=1 from=9261p to=10112p
.meas tran tq_ar3_12 when v(xdut.ar3)=0.9 cross=1 from=10012p to=10863p
.meas tran tq_br0_12 when v(xdut.br0)=0.9 cross=1 from=10012p to=10863p
.meas tran tq_br1_12 when v(xdut.br1)=0.9 cross=1 from=10012p to=10863p
.meas tran tq_br3_12 when v(xdut.br3)=0.9 cross=1 from=10012p to=10863p
.meas tran tl_s0_12 when v(xdut.s0)=0.9 cross=last from=10012p to=10863p
.meas tran tf_s0_12 when v(xdut.s0)=0.9 cross=1 from=10012p to=10863p
.meas tran tl_s1_12 when v(xdut.s1)=0.9 cross=last from=10012p to=10863p
.meas tran tf_s1_12 when v(xdut.s1)=0.9 cross=1 from=10012p to=10863p
.meas tran tl_s2_12 when v(xdut.s2)=0.9 cross=last from=10012p to=10863p
.meas tran tf_s2_12 when v(xdut.s2)=0.9 cross=1 from=10012p to=10863p
.meas tran tl_s3_12 when v(xdut.s3)=0.9 cross=last from=10012p to=10863p
.meas tran tf_s3_12 when v(xdut.s3)=0.9 cross=1 from=10012p to=10863p
.meas tran tl_c4_12 when v(xdut.c4)=0.9 cross=last from=10012p to=10863p
.meas tran tf_c4_12 when v(xdut.c4)=0.9 cross=1 from=10012p to=10863p
.meas tran tq_ar0_13 when v(xdut.ar0)=0.9 cross=1 from=10763p to=11614p
.meas tran tq_ar2_13 when v(xdut.ar2)=0.9 cross=1 from=10763p to=11614p
.meas tran tq_br3_13 when v(xdut.br3)=0.9 cross=1 from=10763p to=11614p
.meas tran tq_cr_13 when v(xdut.cr)=0.9 cross=1 from=10763p to=11614p
.meas tran tl_s0_13 when v(xdut.s0)=0.9 cross=last from=10763p to=11614p
.meas tran tf_s0_13 when v(xdut.s0)=0.9 cross=1 from=10763p to=11614p
.meas tran tl_s1_13 when v(xdut.s1)=0.9 cross=last from=10763p to=11614p
.meas tran tf_s1_13 when v(xdut.s1)=0.9 cross=1 from=10763p to=11614p
.meas tran tl_s2_13 when v(xdut.s2)=0.9 cross=last from=10763p to=11614p
.meas tran tf_s2_13 when v(xdut.s2)=0.9 cross=1 from=10763p to=11614p
.meas tran tl_s3_13 when v(xdut.s3)=0.9 cross=last from=10763p to=11614p
.meas tran tf_s3_13 when v(xdut.s3)=0.9 cross=1 from=10763p to=11614p
.meas tran tl_c4_13 when v(xdut.c4)=0.9 cross=last from=10763p to=11614p
.meas tran tf_c4_13 when v(xdut.c4)=0.9 cross=1 from=10763p to=11614p
.meas tran tq_ar0_14 when v(xdut.ar0)=0.9 cross=1 from=11514p to=12365p
.meas tran tq_ar1_14 when v(xdut.ar1)=0.9 cross=1 from=11514p to=12365p
.meas tran tq_ar3_14 when v(xdut.ar3)=0.9 cross=1 from=11514p to=12365p
.meas tran tq_br2_14 when v(xdut.br2)=0.9 cross=1 from=11514p to=12365p
.meas tran tq_cr_14 when v(xdut.cr)=0.9 cross=1 from=11514p to=12365p
.meas tran tl_s0_14 when v(xdut.s0)=0.9 cross=last from=11514p to=12365p
.meas tran tf_s0_14 when v(xdut.s0)=0.9 cross=1 from=11514p to=12365p
.meas tran tl_s1_14 when v(xdut.s1)=0.9 cross=last from=11514p to=12365p
.meas tran tf_s1_14 when v(xdut.s1)=0.9 cross=1 from=11514p to=12365p
.meas tran tl_s2_14 when v(xdut.s2)=0.9 cross=last from=11514p to=12365p
.meas tran tf_s2_14 when v(xdut.s2)=0.9 cross=1 from=11514p to=12365p
.meas tran tl_s3_14 when v(xdut.s3)=0.9 cross=last from=11514p to=12365p
.meas tran tf_s3_14 when v(xdut.s3)=0.9 cross=1 from=11514p to=12365p
.meas tran tl_c4_14 when v(xdut.c4)=0.9 cross=last from=11514p to=12365p
.meas tran tf_c4_14 when v(xdut.c4)=0.9 cross=1 from=11514p to=12365p
.meas tran tq_ar1_15 when v(xdut.ar1)=0.9 cross=1 from=12265p to=13116p
.meas tran tq_ar3_15 when v(xdut.ar3)=0.9 cross=1 from=12265p to=13116p
.meas tran tq_br0_15 when v(xdut.br0)=0.9 cross=1 from=12265p to=13116p
.meas tran tq_br1_15 when v(xdut.br1)=0.9 cross=1 from=12265p to=13116p
.meas tran tl_s0_15 when v(xdut.s0)=0.9 cross=last from=12265p to=13116p
.meas tran tf_s0_15 when v(xdut.s0)=0.9 cross=1 from=12265p to=13116p
.meas tran tl_s1_15 when v(xdut.s1)=0.9 cross=last from=12265p to=13116p
.meas tran tf_s1_15 when v(xdut.s1)=0.9 cross=1 from=12265p to=13116p
.meas tran tl_s2_15 when v(xdut.s2)=0.9 cross=last from=12265p to=13116p
.meas tran tf_s2_15 when v(xdut.s2)=0.9 cross=1 from=12265p to=13116p
.meas tran tl_s3_15 when v(xdut.s3)=0.9 cross=last from=12265p to=13116p
.meas tran tf_s3_15 when v(xdut.s3)=0.9 cross=1 from=12265p to=13116p
.meas tran tl_c4_15 when v(xdut.c4)=0.9 cross=last from=12265p to=13116p
.meas tran tf_c4_15 when v(xdut.c4)=0.9 cross=1 from=12265p to=13116p
.meas tran tq_ar1_16 when v(xdut.ar1)=0.9 cross=1 from=13016p to=13867p
.meas tran tq_ar2_16 when v(xdut.ar2)=0.9 cross=1 from=13016p to=13867p
.meas tran tq_br0_16 when v(xdut.br0)=0.9 cross=1 from=13016p to=13867p
.meas tran tq_br1_16 when v(xdut.br1)=0.9 cross=1 from=13016p to=13867p
.meas tran tq_br2_16 when v(xdut.br2)=0.9 cross=1 from=13016p to=13867p
.meas tran tl_s0_16 when v(xdut.s0)=0.9 cross=last from=13016p to=13867p
.meas tran tf_s0_16 when v(xdut.s0)=0.9 cross=1 from=13016p to=13867p
.meas tran tl_s1_16 when v(xdut.s1)=0.9 cross=last from=13016p to=13867p
.meas tran tf_s1_16 when v(xdut.s1)=0.9 cross=1 from=13016p to=13867p
.meas tran tl_s2_16 when v(xdut.s2)=0.9 cross=last from=13016p to=13867p
.meas tran tf_s2_16 when v(xdut.s2)=0.9 cross=1 from=13016p to=13867p
.meas tran tl_s3_16 when v(xdut.s3)=0.9 cross=last from=13016p to=13867p
.meas tran tf_s3_16 when v(xdut.s3)=0.9 cross=1 from=13016p to=13867p
.meas tran tl_c4_16 when v(xdut.c4)=0.9 cross=last from=13016p to=13867p
.meas tran tf_c4_16 when v(xdut.c4)=0.9 cross=1 from=13016p to=13867p
.meas tran tq_ar0_17 when v(xdut.ar0)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_ar2_17 when v(xdut.ar2)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_ar3_17 when v(xdut.ar3)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_br0_17 when v(xdut.br0)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_br1_17 when v(xdut.br1)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_br2_17 when v(xdut.br2)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_cr_17 when v(xdut.cr)=0.9 cross=1 from=13767p to=14618p
.meas tran tl_s0_17 when v(xdut.s0)=0.9 cross=last from=13767p to=14618p
.meas tran tf_s0_17 when v(xdut.s0)=0.9 cross=1 from=13767p to=14618p
.meas tran tl_s1_17 when v(xdut.s1)=0.9 cross=last from=13767p to=14618p
.meas tran tf_s1_17 when v(xdut.s1)=0.9 cross=1 from=13767p to=14618p
.meas tran tl_s2_17 when v(xdut.s2)=0.9 cross=last from=13767p to=14618p
.meas tran tf_s2_17 when v(xdut.s2)=0.9 cross=1 from=13767p to=14618p
.meas tran tl_s3_17 when v(xdut.s3)=0.9 cross=last from=13767p to=14618p
.meas tran tf_s3_17 when v(xdut.s3)=0.9 cross=1 from=13767p to=14618p
.meas tran tl_c4_17 when v(xdut.c4)=0.9 cross=last from=13767p to=14618p
.meas tran tf_c4_17 when v(xdut.c4)=0.9 cross=1 from=13767p to=14618p
.meas tran tq_ar0_18 when v(xdut.ar0)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_ar1_18 when v(xdut.ar1)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_ar2_18 when v(xdut.ar2)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_ar3_18 when v(xdut.ar3)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_br1_18 when v(xdut.br1)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_br2_18 when v(xdut.br2)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_br3_18 when v(xdut.br3)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_cr_18 when v(xdut.cr)=0.9 cross=1 from=14518p to=15369p
.meas tran tl_s0_18 when v(xdut.s0)=0.9 cross=last from=14518p to=15369p
.meas tran tf_s0_18 when v(xdut.s0)=0.9 cross=1 from=14518p to=15369p
.meas tran tl_s1_18 when v(xdut.s1)=0.9 cross=last from=14518p to=15369p
.meas tran tf_s1_18 when v(xdut.s1)=0.9 cross=1 from=14518p to=15369p
.meas tran tl_s2_18 when v(xdut.s2)=0.9 cross=last from=14518p to=15369p
.meas tran tf_s2_18 when v(xdut.s2)=0.9 cross=1 from=14518p to=15369p
.meas tran tl_s3_18 when v(xdut.s3)=0.9 cross=last from=14518p to=15369p
.meas tran tf_s3_18 when v(xdut.s3)=0.9 cross=1 from=14518p to=15369p
.meas tran tl_c4_18 when v(xdut.c4)=0.9 cross=last from=14518p to=15369p
.meas tran tf_c4_18 when v(xdut.c4)=0.9 cross=1 from=14518p to=15369p
.meas tran tq_ar2_19 when v(xdut.ar2)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_ar3_19 when v(xdut.ar3)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_br1_19 when v(xdut.br1)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_br2_19 when v(xdut.br2)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_br3_19 when v(xdut.br3)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_cr_19 when v(xdut.cr)=0.9 cross=1 from=15269p to=16120p
.meas tran tl_s0_19 when v(xdut.s0)=0.9 cross=last from=15269p to=16120p
.meas tran tf_s0_19 when v(xdut.s0)=0.9 cross=1 from=15269p to=16120p
.meas tran tl_s1_19 when v(xdut.s1)=0.9 cross=last from=15269p to=16120p
.meas tran tf_s1_19 when v(xdut.s1)=0.9 cross=1 from=15269p to=16120p
.meas tran tl_s2_19 when v(xdut.s2)=0.9 cross=last from=15269p to=16120p
.meas tran tf_s2_19 when v(xdut.s2)=0.9 cross=1 from=15269p to=16120p
.meas tran tl_s3_19 when v(xdut.s3)=0.9 cross=last from=15269p to=16120p
.meas tran tf_s3_19 when v(xdut.s3)=0.9 cross=1 from=15269p to=16120p
.meas tran tl_c4_19 when v(xdut.c4)=0.9 cross=last from=15269p to=16120p
.meas tran tf_c4_19 when v(xdut.c4)=0.9 cross=1 from=15269p to=16120p
.meas tran tq_ar0_20 when v(xdut.ar0)=0.9 cross=1 from=16020p to=16871p
.meas tran tq_br3_20 when v(xdut.br3)=0.9 cross=1 from=16020p to=16871p
.meas tran tl_s0_20 when v(xdut.s0)=0.9 cross=last from=16020p to=16871p
.meas tran tf_s0_20 when v(xdut.s0)=0.9 cross=1 from=16020p to=16871p
.meas tran tl_s1_20 when v(xdut.s1)=0.9 cross=last from=16020p to=16871p
.meas tran tf_s1_20 when v(xdut.s1)=0.9 cross=1 from=16020p to=16871p
.meas tran tl_s2_20 when v(xdut.s2)=0.9 cross=last from=16020p to=16871p
.meas tran tf_s2_20 when v(xdut.s2)=0.9 cross=1 from=16020p to=16871p
.meas tran tl_s3_20 when v(xdut.s3)=0.9 cross=last from=16020p to=16871p
.meas tran tf_s3_20 when v(xdut.s3)=0.9 cross=1 from=16020p to=16871p
.meas tran tl_c4_20 when v(xdut.c4)=0.9 cross=last from=16020p to=16871p
.meas tran tf_c4_20 when v(xdut.c4)=0.9 cross=1 from=16020p to=16871p
.meas tran tq_ar2_21 when v(xdut.ar2)=0.9 cross=1 from=16771p to=17622p
.meas tran tq_ar3_21 when v(xdut.ar3)=0.9 cross=1 from=16771p to=17622p
.meas tran tq_br1_21 when v(xdut.br1)=0.9 cross=1 from=16771p to=17622p
.meas tran tq_cr_21 when v(xdut.cr)=0.9 cross=1 from=16771p to=17622p
.meas tran tl_s0_21 when v(xdut.s0)=0.9 cross=last from=16771p to=17622p
.meas tran tf_s0_21 when v(xdut.s0)=0.9 cross=1 from=16771p to=17622p
.meas tran tl_s1_21 when v(xdut.s1)=0.9 cross=last from=16771p to=17622p
.meas tran tf_s1_21 when v(xdut.s1)=0.9 cross=1 from=16771p to=17622p
.meas tran tl_s2_21 when v(xdut.s2)=0.9 cross=last from=16771p to=17622p
.meas tran tf_s2_21 when v(xdut.s2)=0.9 cross=1 from=16771p to=17622p
.meas tran tl_s3_21 when v(xdut.s3)=0.9 cross=last from=16771p to=17622p
.meas tran tf_s3_21 when v(xdut.s3)=0.9 cross=1 from=16771p to=17622p
.meas tran tl_c4_21 when v(xdut.c4)=0.9 cross=last from=16771p to=17622p
.meas tran tf_c4_21 when v(xdut.c4)=0.9 cross=1 from=16771p to=17622p
.meas tran tq_ar0_22 when v(xdut.ar0)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_ar2_22 when v(xdut.ar2)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_ar3_22 when v(xdut.ar3)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_br0_22 when v(xdut.br0)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_br1_22 when v(xdut.br1)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_br2_22 when v(xdut.br2)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_br3_22 when v(xdut.br3)=0.9 cross=1 from=17522p to=18373p
.meas tran tl_s0_22 when v(xdut.s0)=0.9 cross=last from=17522p to=18373p
.meas tran tf_s0_22 when v(xdut.s0)=0.9 cross=1 from=17522p to=18373p
.meas tran tl_s1_22 when v(xdut.s1)=0.9 cross=last from=17522p to=18373p
.meas tran tf_s1_22 when v(xdut.s1)=0.9 cross=1 from=17522p to=18373p
.meas tran tl_s2_22 when v(xdut.s2)=0.9 cross=last from=17522p to=18373p
.meas tran tf_s2_22 when v(xdut.s2)=0.9 cross=1 from=17522p to=18373p
.meas tran tl_s3_22 when v(xdut.s3)=0.9 cross=last from=17522p to=18373p
.meas tran tf_s3_22 when v(xdut.s3)=0.9 cross=1 from=17522p to=18373p
.meas tran tl_c4_22 when v(xdut.c4)=0.9 cross=last from=17522p to=18373p
.meas tran tf_c4_22 when v(xdut.c4)=0.9 cross=1 from=17522p to=18373p
.meas tran tq_ar1_23 when v(xdut.ar1)=0.9 cross=1 from=18273p to=19124p
.meas tran tq_ar2_23 when v(xdut.ar2)=0.9 cross=1 from=18273p to=19124p
.meas tran tq_ar3_23 when v(xdut.ar3)=0.9 cross=1 from=18273p to=19124p
.meas tran tq_br0_23 when v(xdut.br0)=0.9 cross=1 from=18273p to=19124p
.meas tran tq_br2_23 when v(xdut.br2)=0.9 cross=1 from=18273p to=19124p
.meas tran tl_s0_23 when v(xdut.s0)=0.9 cross=last from=18273p to=19124p
.meas tran tf_s0_23 when v(xdut.s0)=0.9 cross=1 from=18273p to=19124p
.meas tran tl_s1_23 when v(xdut.s1)=0.9 cross=last from=18273p to=19124p
.meas tran tf_s1_23 when v(xdut.s1)=0.9 cross=1 from=18273p to=19124p
.meas tran tl_s2_23 when v(xdut.s2)=0.9 cross=last from=18273p to=19124p
.meas tran tf_s2_23 when v(xdut.s2)=0.9 cross=1 from=18273p to=19124p
.meas tran tl_s3_23 when v(xdut.s3)=0.9 cross=last from=18273p to=19124p
.meas tran tf_s3_23 when v(xdut.s3)=0.9 cross=1 from=18273p to=19124p
.meas tran tl_c4_23 when v(xdut.c4)=0.9 cross=last from=18273p to=19124p
.meas tran tf_c4_23 when v(xdut.c4)=0.9 cross=1 from=18273p to=19124p
.meas tran tq_ar0_24 when v(xdut.ar0)=0.9 cross=1 from=19024p to=19875p
.meas tran tq_ar1_24 when v(xdut.ar1)=0.9 cross=1 from=19024p to=19875p
.meas tran tq_ar3_24 when v(xdut.ar3)=0.9 cross=1 from=19024p to=19875p
.meas tran tq_br3_24 when v(xdut.br3)=0.9 cross=1 from=19024p to=19875p
.meas tran tq_cr_24 when v(xdut.cr)=0.9 cross=1 from=19024p to=19875p
.meas tran tl_s0_24 when v(xdut.s0)=0.9 cross=last from=19024p to=19875p
.meas tran tf_s0_24 when v(xdut.s0)=0.9 cross=1 from=19024p to=19875p
.meas tran tl_s1_24 when v(xdut.s1)=0.9 cross=last from=19024p to=19875p
.meas tran tf_s1_24 when v(xdut.s1)=0.9 cross=1 from=19024p to=19875p
.meas tran tl_s2_24 when v(xdut.s2)=0.9 cross=last from=19024p to=19875p
.meas tran tf_s2_24 when v(xdut.s2)=0.9 cross=1 from=19024p to=19875p
.meas tran tl_s3_24 when v(xdut.s3)=0.9 cross=last from=19024p to=19875p
.meas tran tf_s3_24 when v(xdut.s3)=0.9 cross=1 from=19024p to=19875p
.meas tran tl_c4_24 when v(xdut.c4)=0.9 cross=last from=19024p to=19875p
.meas tran tf_c4_24 when v(xdut.c4)=0.9 cross=1 from=19024p to=19875p
.meas tran tq_ar2_25 when v(xdut.ar2)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_ar3_25 when v(xdut.ar3)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_br0_25 when v(xdut.br0)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_br1_25 when v(xdut.br1)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_br3_25 when v(xdut.br3)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_cr_25 when v(xdut.cr)=0.9 cross=1 from=19775p to=20626p
.meas tran tl_s0_25 when v(xdut.s0)=0.9 cross=last from=19775p to=20626p
.meas tran tf_s0_25 when v(xdut.s0)=0.9 cross=1 from=19775p to=20626p
.meas tran tl_s1_25 when v(xdut.s1)=0.9 cross=last from=19775p to=20626p
.meas tran tf_s1_25 when v(xdut.s1)=0.9 cross=1 from=19775p to=20626p
.meas tran tl_s2_25 when v(xdut.s2)=0.9 cross=last from=19775p to=20626p
.meas tran tf_s2_25 when v(xdut.s2)=0.9 cross=1 from=19775p to=20626p
.meas tran tl_s3_25 when v(xdut.s3)=0.9 cross=last from=19775p to=20626p
.meas tran tf_s3_25 when v(xdut.s3)=0.9 cross=1 from=19775p to=20626p
.meas tran tl_c4_25 when v(xdut.c4)=0.9 cross=last from=19775p to=20626p
.meas tran tf_c4_25 when v(xdut.c4)=0.9 cross=1 from=19775p to=20626p
.meas tran tq_ar0_26 when v(xdut.ar0)=0.9 cross=1 from=20526p to=21377p
.meas tran tq_ar1_26 when v(xdut.ar1)=0.9 cross=1 from=20526p to=21377p
.meas tran tq_br1_26 when v(xdut.br1)=0.9 cross=1 from=20526p to=21377p
.meas tran tq_br2_26 when v(xdut.br2)=0.9 cross=1 from=20526p to=21377p
.meas tran tq_br3_26 when v(xdut.br3)=0.9 cross=1 from=20526p to=21377p
.meas tran tl_s0_26 when v(xdut.s0)=0.9 cross=last from=20526p to=21377p
.meas tran tf_s0_26 when v(xdut.s0)=0.9 cross=1 from=20526p to=21377p
.meas tran tl_s1_26 when v(xdut.s1)=0.9 cross=last from=20526p to=21377p
.meas tran tf_s1_26 when v(xdut.s1)=0.9 cross=1 from=20526p to=21377p
.meas tran tl_s2_26 when v(xdut.s2)=0.9 cross=last from=20526p to=21377p
.meas tran tf_s2_26 when v(xdut.s2)=0.9 cross=1 from=20526p to=21377p
.meas tran tl_s3_26 when v(xdut.s3)=0.9 cross=last from=20526p to=21377p
.meas tran tf_s3_26 when v(xdut.s3)=0.9 cross=1 from=20526p to=21377p
.meas tran tl_c4_26 when v(xdut.c4)=0.9 cross=last from=20526p to=21377p
.meas tran tf_c4_26 when v(xdut.c4)=0.9 cross=1 from=20526p to=21377p
.meas tran tq_ar0_27 when v(xdut.ar0)=0.9 cross=1 from=21277p to=22128p
.meas tran tq_ar1_27 when v(xdut.ar1)=0.9 cross=1 from=21277p to=22128p
.meas tran tq_br0_27 when v(xdut.br0)=0.9 cross=1 from=21277p to=22128p
.meas tran tq_cr_27 when v(xdut.cr)=0.9 cross=1 from=21277p to=22128p
.meas tran tl_s0_27 when v(xdut.s0)=0.9 cross=last from=21277p to=22128p
.meas tran tf_s0_27 when v(xdut.s0)=0.9 cross=1 from=21277p to=22128p
.meas tran tl_s1_27 when v(xdut.s1)=0.9 cross=last from=21277p to=22128p
.meas tran tf_s1_27 when v(xdut.s1)=0.9 cross=1 from=21277p to=22128p
.meas tran tl_s2_27 when v(xdut.s2)=0.9 cross=last from=21277p to=22128p
.meas tran tf_s2_27 when v(xdut.s2)=0.9 cross=1 from=21277p to=22128p
.meas tran tl_s3_27 when v(xdut.s3)=0.9 cross=last from=21277p to=22128p
.meas tran tf_s3_27 when v(xdut.s3)=0.9 cross=1 from=21277p to=22128p
.meas tran tl_c4_27 when v(xdut.c4)=0.9 cross=last from=21277p to=22128p
.meas tran tf_c4_27 when v(xdut.c4)=0.9 cross=1 from=21277p to=22128p
.meas tran tq_ar1_28 when v(xdut.ar1)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_br0_28 when v(xdut.br0)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_br1_28 when v(xdut.br1)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_br2_28 when v(xdut.br2)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_br3_28 when v(xdut.br3)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_cr_28 when v(xdut.cr)=0.9 cross=1 from=22028p to=22879p
.meas tran tl_s0_28 when v(xdut.s0)=0.9 cross=last from=22028p to=22879p
.meas tran tf_s0_28 when v(xdut.s0)=0.9 cross=1 from=22028p to=22879p
.meas tran tl_s1_28 when v(xdut.s1)=0.9 cross=last from=22028p to=22879p
.meas tran tf_s1_28 when v(xdut.s1)=0.9 cross=1 from=22028p to=22879p
.meas tran tl_s2_28 when v(xdut.s2)=0.9 cross=last from=22028p to=22879p
.meas tran tf_s2_28 when v(xdut.s2)=0.9 cross=1 from=22028p to=22879p
.meas tran tl_s3_28 when v(xdut.s3)=0.9 cross=last from=22028p to=22879p
.meas tran tf_s3_28 when v(xdut.s3)=0.9 cross=1 from=22028p to=22879p
.meas tran tl_c4_28 when v(xdut.c4)=0.9 cross=last from=22028p to=22879p
.meas tran tf_c4_28 when v(xdut.c4)=0.9 cross=1 from=22028p to=22879p
.meas tran tq_ar0_29 when v(xdut.ar0)=0.9 cross=1 from=22779p to=23630p
.meas tran tq_ar1_29 when v(xdut.ar1)=0.9 cross=1 from=22779p to=23630p
.meas tran tq_ar2_29 when v(xdut.ar2)=0.9 cross=1 from=22779p to=23630p
.meas tran tq_br0_29 when v(xdut.br0)=0.9 cross=1 from=22779p to=23630p
.meas tran tq_br1_29 when v(xdut.br1)=0.9 cross=1 from=22779p to=23630p
.meas tran tl_s0_29 when v(xdut.s0)=0.9 cross=last from=22779p to=23630p
.meas tran tf_s0_29 when v(xdut.s0)=0.9 cross=1 from=22779p to=23630p
.meas tran tl_s1_29 when v(xdut.s1)=0.9 cross=last from=22779p to=23630p
.meas tran tf_s1_29 when v(xdut.s1)=0.9 cross=1 from=22779p to=23630p
.meas tran tl_s2_29 when v(xdut.s2)=0.9 cross=last from=22779p to=23630p
.meas tran tf_s2_29 when v(xdut.s2)=0.9 cross=1 from=22779p to=23630p
.meas tran tl_s3_29 when v(xdut.s3)=0.9 cross=last from=22779p to=23630p
.meas tran tf_s3_29 when v(xdut.s3)=0.9 cross=1 from=22779p to=23630p
.meas tran tl_c4_29 when v(xdut.c4)=0.9 cross=last from=22779p to=23630p
.meas tran tf_c4_29 when v(xdut.c4)=0.9 cross=1 from=22779p to=23630p
.meas tran tq_ar0_30 when v(xdut.ar0)=0.9 cross=1 from=23530p to=24381p
.meas tran tq_ar1_30 when v(xdut.ar1)=0.9 cross=1 from=23530p to=24381p
.meas tran tq_br0_30 when v(xdut.br0)=0.9 cross=1 from=23530p to=24381p
.meas tran tq_br1_30 when v(xdut.br1)=0.9 cross=1 from=23530p to=24381p
.meas tran tq_br3_30 when v(xdut.br3)=0.9 cross=1 from=23530p to=24381p
.meas tran tl_s0_30 when v(xdut.s0)=0.9 cross=last from=23530p to=24381p
.meas tran tf_s0_30 when v(xdut.s0)=0.9 cross=1 from=23530p to=24381p
.meas tran tl_s1_30 when v(xdut.s1)=0.9 cross=last from=23530p to=24381p
.meas tran tf_s1_30 when v(xdut.s1)=0.9 cross=1 from=23530p to=24381p
.meas tran tl_s2_30 when v(xdut.s2)=0.9 cross=last from=23530p to=24381p
.meas tran tf_s2_30 when v(xdut.s2)=0.9 cross=1 from=23530p to=24381p
.meas tran tl_s3_30 when v(xdut.s3)=0.9 cross=last from=23530p to=24381p
.meas tran tf_s3_30 when v(xdut.s3)=0.9 cross=1 from=23530p to=24381p
.meas tran tl_c4_30 when v(xdut.c4)=0.9 cross=last from=23530p to=24381p
.meas tran tf_c4_30 when v(xdut.c4)=0.9 cross=1 from=23530p to=24381p
.meas tran tq_ar1_31 when v(xdut.ar1)=0.9 cross=1 from=24281p to=25132p
.meas tran tq_br3_31 when v(xdut.br3)=0.9 cross=1 from=24281p to=25132p
.meas tran tq_cr_31 when v(xdut.cr)=0.9 cross=1 from=24281p to=25132p
.meas tran tl_s0_31 when v(xdut.s0)=0.9 cross=last from=24281p to=25132p
.meas tran tf_s0_31 when v(xdut.s0)=0.9 cross=1 from=24281p to=25132p
.meas tran tl_s1_31 when v(xdut.s1)=0.9 cross=last from=24281p to=25132p
.meas tran tf_s1_31 when v(xdut.s1)=0.9 cross=1 from=24281p to=25132p
.meas tran tl_s2_31 when v(xdut.s2)=0.9 cross=last from=24281p to=25132p
.meas tran tf_s2_31 when v(xdut.s2)=0.9 cross=1 from=24281p to=25132p
.meas tran tl_s3_31 when v(xdut.s3)=0.9 cross=last from=24281p to=25132p
.meas tran tf_s3_31 when v(xdut.s3)=0.9 cross=1 from=24281p to=25132p
.meas tran tl_c4_31 when v(xdut.c4)=0.9 cross=last from=24281p to=25132p
.meas tran tf_c4_31 when v(xdut.c4)=0.9 cross=1 from=24281p to=25132p
.meas tran tq_ar1_32 when v(xdut.ar1)=0.9 cross=1 from=25032p to=25883p
.meas tran tq_ar3_32 when v(xdut.ar3)=0.9 cross=1 from=25032p to=25883p
.meas tran tq_br1_32 when v(xdut.br1)=0.9 cross=1 from=25032p to=25883p
.meas tran tq_br3_32 when v(xdut.br3)=0.9 cross=1 from=25032p to=25883p
.meas tran tl_s0_32 when v(xdut.s0)=0.9 cross=last from=25032p to=25883p
.meas tran tf_s0_32 when v(xdut.s0)=0.9 cross=1 from=25032p to=25883p
.meas tran tl_s1_32 when v(xdut.s1)=0.9 cross=last from=25032p to=25883p
.meas tran tf_s1_32 when v(xdut.s1)=0.9 cross=1 from=25032p to=25883p
.meas tran tl_s2_32 when v(xdut.s2)=0.9 cross=last from=25032p to=25883p
.meas tran tf_s2_32 when v(xdut.s2)=0.9 cross=1 from=25032p to=25883p
.meas tran tl_s3_32 when v(xdut.s3)=0.9 cross=last from=25032p to=25883p
.meas tran tf_s3_32 when v(xdut.s3)=0.9 cross=1 from=25032p to=25883p
.meas tran tl_c4_32 when v(xdut.c4)=0.9 cross=last from=25032p to=25883p
.meas tran tf_c4_32 when v(xdut.c4)=0.9 cross=1 from=25032p to=25883p
.meas tran tq_ar0_33 when v(xdut.ar0)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_ar2_33 when v(xdut.ar2)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_ar3_33 when v(xdut.ar3)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_br1_33 when v(xdut.br1)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_br2_33 when v(xdut.br2)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_br3_33 when v(xdut.br3)=0.9 cross=1 from=25783p to=26634p
.meas tran tl_s0_33 when v(xdut.s0)=0.9 cross=last from=25783p to=26634p
.meas tran tf_s0_33 when v(xdut.s0)=0.9 cross=1 from=25783p to=26634p
.meas tran tl_s1_33 when v(xdut.s1)=0.9 cross=last from=25783p to=26634p
.meas tran tf_s1_33 when v(xdut.s1)=0.9 cross=1 from=25783p to=26634p
.meas tran tl_s2_33 when v(xdut.s2)=0.9 cross=last from=25783p to=26634p
.meas tran tf_s2_33 when v(xdut.s2)=0.9 cross=1 from=25783p to=26634p
.meas tran tl_s3_33 when v(xdut.s3)=0.9 cross=last from=25783p to=26634p
.meas tran tf_s3_33 when v(xdut.s3)=0.9 cross=1 from=25783p to=26634p
.meas tran tl_c4_33 when v(xdut.c4)=0.9 cross=last from=25783p to=26634p
.meas tran tf_c4_33 when v(xdut.c4)=0.9 cross=1 from=25783p to=26634p
.meas tran tq_ar1_34 when v(xdut.ar1)=0.9 cross=1 from=26534p to=27385p
.meas tran tq_ar3_34 when v(xdut.ar3)=0.9 cross=1 from=26534p to=27385p
.meas tran tq_br0_34 when v(xdut.br0)=0.9 cross=1 from=26534p to=27385p
.meas tran tl_s0_34 when v(xdut.s0)=0.9 cross=last from=26534p to=27385p
.meas tran tf_s0_34 when v(xdut.s0)=0.9 cross=1 from=26534p to=27385p
.meas tran tl_s1_34 when v(xdut.s1)=0.9 cross=last from=26534p to=27385p
.meas tran tf_s1_34 when v(xdut.s1)=0.9 cross=1 from=26534p to=27385p
.meas tran tl_s2_34 when v(xdut.s2)=0.9 cross=last from=26534p to=27385p
.meas tran tf_s2_34 when v(xdut.s2)=0.9 cross=1 from=26534p to=27385p
.meas tran tl_s3_34 when v(xdut.s3)=0.9 cross=last from=26534p to=27385p
.meas tran tf_s3_34 when v(xdut.s3)=0.9 cross=1 from=26534p to=27385p
.meas tran tl_c4_34 when v(xdut.c4)=0.9 cross=last from=26534p to=27385p
.meas tran tf_c4_34 when v(xdut.c4)=0.9 cross=1 from=26534p to=27385p
.meas tran tq_ar0_35 when v(xdut.ar0)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_ar2_35 when v(xdut.ar2)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_ar3_35 when v(xdut.ar3)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_br0_35 when v(xdut.br0)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_br1_35 when v(xdut.br1)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_br3_35 when v(xdut.br3)=0.9 cross=1 from=27285p to=28136p
.meas tran tl_s0_35 when v(xdut.s0)=0.9 cross=last from=27285p to=28136p
.meas tran tf_s0_35 when v(xdut.s0)=0.9 cross=1 from=27285p to=28136p
.meas tran tl_s1_35 when v(xdut.s1)=0.9 cross=last from=27285p to=28136p
.meas tran tf_s1_35 when v(xdut.s1)=0.9 cross=1 from=27285p to=28136p
.meas tran tl_s2_35 when v(xdut.s2)=0.9 cross=last from=27285p to=28136p
.meas tran tf_s2_35 when v(xdut.s2)=0.9 cross=1 from=27285p to=28136p
.meas tran tl_s3_35 when v(xdut.s3)=0.9 cross=last from=27285p to=28136p
.meas tran tf_s3_35 when v(xdut.s3)=0.9 cross=1 from=27285p to=28136p
.meas tran tl_c4_35 when v(xdut.c4)=0.9 cross=last from=27285p to=28136p
.meas tran tf_c4_35 when v(xdut.c4)=0.9 cross=1 from=27285p to=28136p
.meas tran tq_ar3_36 when v(xdut.ar3)=0.9 cross=1 from=28036p to=28887p
.meas tran tq_br2_36 when v(xdut.br2)=0.9 cross=1 from=28036p to=28887p
.meas tran tl_s0_36 when v(xdut.s0)=0.9 cross=last from=28036p to=28887p
.meas tran tf_s0_36 when v(xdut.s0)=0.9 cross=1 from=28036p to=28887p
.meas tran tl_s1_36 when v(xdut.s1)=0.9 cross=last from=28036p to=28887p
.meas tran tf_s1_36 when v(xdut.s1)=0.9 cross=1 from=28036p to=28887p
.meas tran tl_s2_36 when v(xdut.s2)=0.9 cross=last from=28036p to=28887p
.meas tran tf_s2_36 when v(xdut.s2)=0.9 cross=1 from=28036p to=28887p
.meas tran tl_s3_36 when v(xdut.s3)=0.9 cross=last from=28036p to=28887p
.meas tran tf_s3_36 when v(xdut.s3)=0.9 cross=1 from=28036p to=28887p
.meas tran tl_c4_36 when v(xdut.c4)=0.9 cross=last from=28036p to=28887p
.meas tran tf_c4_36 when v(xdut.c4)=0.9 cross=1 from=28036p to=28887p
.meas tran tq_ar0_37 when v(xdut.ar0)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_ar1_37 when v(xdut.ar1)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_ar3_37 when v(xdut.ar3)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_br0_37 when v(xdut.br0)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_br2_37 when v(xdut.br2)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_br3_37 when v(xdut.br3)=0.9 cross=1 from=28787p to=29638p
.meas tran tl_s0_37 when v(xdut.s0)=0.9 cross=last from=28787p to=29638p
.meas tran tf_s0_37 when v(xdut.s0)=0.9 cross=1 from=28787p to=29638p
.meas tran tl_s1_37 when v(xdut.s1)=0.9 cross=last from=28787p to=29638p
.meas tran tf_s1_37 when v(xdut.s1)=0.9 cross=1 from=28787p to=29638p
.meas tran tl_s2_37 when v(xdut.s2)=0.9 cross=last from=28787p to=29638p
.meas tran tf_s2_37 when v(xdut.s2)=0.9 cross=1 from=28787p to=29638p
.meas tran tl_s3_37 when v(xdut.s3)=0.9 cross=last from=28787p to=29638p
.meas tran tf_s3_37 when v(xdut.s3)=0.9 cross=1 from=28787p to=29638p
.meas tran tl_c4_37 when v(xdut.c4)=0.9 cross=last from=28787p to=29638p
.meas tran tf_c4_37 when v(xdut.c4)=0.9 cross=1 from=28787p to=29638p
.meas tran tq_ar0_38 when v(xdut.ar0)=0.9 cross=1 from=29538p to=30389p
.meas tran tq_br1_38 when v(xdut.br1)=0.9 cross=1 from=29538p to=30389p
.meas tran tq_br2_38 when v(xdut.br2)=0.9 cross=1 from=29538p to=30389p
.meas tran tq_br3_38 when v(xdut.br3)=0.9 cross=1 from=29538p to=30389p
.meas tran tq_cr_38 when v(xdut.cr)=0.9 cross=1 from=29538p to=30389p
.meas tran tl_s0_38 when v(xdut.s0)=0.9 cross=last from=29538p to=30389p
.meas tran tf_s0_38 when v(xdut.s0)=0.9 cross=1 from=29538p to=30389p
.meas tran tl_s1_38 when v(xdut.s1)=0.9 cross=last from=29538p to=30389p
.meas tran tf_s1_38 when v(xdut.s1)=0.9 cross=1 from=29538p to=30389p
.meas tran tl_s2_38 when v(xdut.s2)=0.9 cross=last from=29538p to=30389p
.meas tran tf_s2_38 when v(xdut.s2)=0.9 cross=1 from=29538p to=30389p
.meas tran tl_s3_38 when v(xdut.s3)=0.9 cross=last from=29538p to=30389p
.meas tran tf_s3_38 when v(xdut.s3)=0.9 cross=1 from=29538p to=30389p
.meas tran tl_c4_38 when v(xdut.c4)=0.9 cross=last from=29538p to=30389p
.meas tran tf_c4_38 when v(xdut.c4)=0.9 cross=1 from=29538p to=30389p
.meas tran tq_ar0_39 when v(xdut.ar0)=0.9 cross=1 from=30289p to=31140p
.meas tran tq_br0_39 when v(xdut.br0)=0.9 cross=1 from=30289p to=31140p
.meas tran tq_br1_39 when v(xdut.br1)=0.9 cross=1 from=30289p to=31140p
.meas tran tq_br3_39 when v(xdut.br3)=0.9 cross=1 from=30289p to=31140p
.meas tran tq_cr_39 when v(xdut.cr)=0.9 cross=1 from=30289p to=31140p
.meas tran tl_s0_39 when v(xdut.s0)=0.9 cross=last from=30289p to=31140p
.meas tran tf_s0_39 when v(xdut.s0)=0.9 cross=1 from=30289p to=31140p
.meas tran tl_s1_39 when v(xdut.s1)=0.9 cross=last from=30289p to=31140p
.meas tran tf_s1_39 when v(xdut.s1)=0.9 cross=1 from=30289p to=31140p
.meas tran tl_s2_39 when v(xdut.s2)=0.9 cross=last from=30289p to=31140p
.meas tran tf_s2_39 when v(xdut.s2)=0.9 cross=1 from=30289p to=31140p
.meas tran tl_s3_39 when v(xdut.s3)=0.9 cross=last from=30289p to=31140p
.meas tran tf_s3_39 when v(xdut.s3)=0.9 cross=1 from=30289p to=31140p
.meas tran tl_c4_39 when v(xdut.c4)=0.9 cross=last from=30289p to=31140p
.meas tran tf_c4_39 when v(xdut.c4)=0.9 cross=1 from=30289p to=31140p
.meas tran tq_ar0_40 when v(xdut.ar0)=0.9 cross=1 from=31040p to=31891p
.meas tran tq_ar2_40 when v(xdut.ar2)=0.9 cross=1 from=31040p to=31891p
.meas tran tq_br0_40 when v(xdut.br0)=0.9 cross=1 from=31040p to=31891p
.meas tran tl_s0_40 when v(xdut.s0)=0.9 cross=last from=31040p to=31891p
.meas tran tf_s0_40 when v(xdut.s0)=0.9 cross=1 from=31040p to=31891p
.meas tran tl_s1_40 when v(xdut.s1)=0.9 cross=last from=31040p to=31891p
.meas tran tf_s1_40 when v(xdut.s1)=0.9 cross=1 from=31040p to=31891p
.meas tran tl_s2_40 when v(xdut.s2)=0.9 cross=last from=31040p to=31891p
.meas tran tf_s2_40 when v(xdut.s2)=0.9 cross=1 from=31040p to=31891p
.meas tran tl_s3_40 when v(xdut.s3)=0.9 cross=last from=31040p to=31891p
.meas tran tf_s3_40 when v(xdut.s3)=0.9 cross=1 from=31040p to=31891p
.meas tran tl_c4_40 when v(xdut.c4)=0.9 cross=last from=31040p to=31891p
.meas tran tf_c4_40 when v(xdut.c4)=0.9 cross=1 from=31040p to=31891p
.meas tran tq_ar0_41 when v(xdut.ar0)=0.9 cross=1 from=31791p to=32642p
.meas tran tq_ar1_41 when v(xdut.ar1)=0.9 cross=1 from=31791p to=32642p
.meas tran tq_ar3_41 when v(xdut.ar3)=0.9 cross=1 from=31791p to=32642p
.meas tran tq_br1_41 when v(xdut.br1)=0.9 cross=1 from=31791p to=32642p
.meas tran tl_s0_41 when v(xdut.s0)=0.9 cross=last from=31791p to=32642p
.meas tran tf_s0_41 when v(xdut.s0)=0.9 cross=1 from=31791p to=32642p
.meas tran tl_s1_41 when v(xdut.s1)=0.9 cross=last from=31791p to=32642p
.meas tran tf_s1_41 when v(xdut.s1)=0.9 cross=1 from=31791p to=32642p
.meas tran tl_s2_41 when v(xdut.s2)=0.9 cross=last from=31791p to=32642p
.meas tran tf_s2_41 when v(xdut.s2)=0.9 cross=1 from=31791p to=32642p
.meas tran tl_s3_41 when v(xdut.s3)=0.9 cross=last from=31791p to=32642p
.meas tran tf_s3_41 when v(xdut.s3)=0.9 cross=1 from=31791p to=32642p
.meas tran tl_c4_41 when v(xdut.c4)=0.9 cross=last from=31791p to=32642p
.meas tran tf_c4_41 when v(xdut.c4)=0.9 cross=1 from=31791p to=32642p
.meas tran tq_ar2_42 when v(xdut.ar2)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_ar3_42 when v(xdut.ar3)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_br0_42 when v(xdut.br0)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_br1_42 when v(xdut.br1)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_br2_42 when v(xdut.br2)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_cr_42 when v(xdut.cr)=0.9 cross=1 from=32542p to=33393p
.meas tran tl_s0_42 when v(xdut.s0)=0.9 cross=last from=32542p to=33393p
.meas tran tf_s0_42 when v(xdut.s0)=0.9 cross=1 from=32542p to=33393p
.meas tran tl_s1_42 when v(xdut.s1)=0.9 cross=last from=32542p to=33393p
.meas tran tf_s1_42 when v(xdut.s1)=0.9 cross=1 from=32542p to=33393p
.meas tran tl_s2_42 when v(xdut.s2)=0.9 cross=last from=32542p to=33393p
.meas tran tf_s2_42 when v(xdut.s2)=0.9 cross=1 from=32542p to=33393p
.meas tran tl_s3_42 when v(xdut.s3)=0.9 cross=last from=32542p to=33393p
.meas tran tf_s3_42 when v(xdut.s3)=0.9 cross=1 from=32542p to=33393p
.meas tran tl_c4_42 when v(xdut.c4)=0.9 cross=last from=32542p to=33393p
.meas tran tf_c4_42 when v(xdut.c4)=0.9 cross=1 from=32542p to=33393p
.meas tran tq_ar3_43 when v(xdut.ar3)=0.9 cross=1 from=33293p to=34144p
.meas tran tq_br2_43 when v(xdut.br2)=0.9 cross=1 from=33293p to=34144p
.meas tran tl_s0_43 when v(xdut.s0)=0.9 cross=last from=33293p to=34144p
.meas tran tf_s0_43 when v(xdut.s0)=0.9 cross=1 from=33293p to=34144p
.meas tran tl_s1_43 when v(xdut.s1)=0.9 cross=last from=33293p to=34144p
.meas tran tf_s1_43 when v(xdut.s1)=0.9 cross=1 from=33293p to=34144p
.meas tran tl_s2_43 when v(xdut.s2)=0.9 cross=last from=33293p to=34144p
.meas tran tf_s2_43 when v(xdut.s2)=0.9 cross=1 from=33293p to=34144p
.meas tran tl_s3_43 when v(xdut.s3)=0.9 cross=last from=33293p to=34144p
.meas tran tf_s3_43 when v(xdut.s3)=0.9 cross=1 from=33293p to=34144p
.meas tran tl_c4_43 when v(xdut.c4)=0.9 cross=last from=33293p to=34144p
.meas tran tf_c4_43 when v(xdut.c4)=0.9 cross=1 from=33293p to=34144p
.meas tran tq_ar0_44 when v(xdut.ar0)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_ar1_44 when v(xdut.ar1)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_ar2_44 when v(xdut.ar2)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_ar3_44 when v(xdut.ar3)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_br0_44 when v(xdut.br0)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_br1_44 when v(xdut.br1)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_br3_44 when v(xdut.br3)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_cr_44 when v(xdut.cr)=0.9 cross=1 from=34044p to=34895p
.meas tran tl_s0_44 when v(xdut.s0)=0.9 cross=last from=34044p to=34895p
.meas tran tf_s0_44 when v(xdut.s0)=0.9 cross=1 from=34044p to=34895p
.meas tran tl_s1_44 when v(xdut.s1)=0.9 cross=last from=34044p to=34895p
.meas tran tf_s1_44 when v(xdut.s1)=0.9 cross=1 from=34044p to=34895p
.meas tran tl_s2_44 when v(xdut.s2)=0.9 cross=last from=34044p to=34895p
.meas tran tf_s2_44 when v(xdut.s2)=0.9 cross=1 from=34044p to=34895p
.meas tran tl_s3_44 when v(xdut.s3)=0.9 cross=last from=34044p to=34895p
.meas tran tf_s3_44 when v(xdut.s3)=0.9 cross=1 from=34044p to=34895p
.meas tran tl_c4_44 when v(xdut.c4)=0.9 cross=last from=34044p to=34895p
.meas tran tf_c4_44 when v(xdut.c4)=0.9 cross=1 from=34044p to=34895p
.meas tran tq_ar1_45 when v(xdut.ar1)=0.9 cross=1 from=34795p to=35646p
.meas tran tq_ar3_45 when v(xdut.ar3)=0.9 cross=1 from=34795p to=35646p
.meas tran tq_br2_45 when v(xdut.br2)=0.9 cross=1 from=34795p to=35646p
.meas tran tq_br3_45 when v(xdut.br3)=0.9 cross=1 from=34795p to=35646p
.meas tran tl_s0_45 when v(xdut.s0)=0.9 cross=last from=34795p to=35646p
.meas tran tf_s0_45 when v(xdut.s0)=0.9 cross=1 from=34795p to=35646p
.meas tran tl_s1_45 when v(xdut.s1)=0.9 cross=last from=34795p to=35646p
.meas tran tf_s1_45 when v(xdut.s1)=0.9 cross=1 from=34795p to=35646p
.meas tran tl_s2_45 when v(xdut.s2)=0.9 cross=last from=34795p to=35646p
.meas tran tf_s2_45 when v(xdut.s2)=0.9 cross=1 from=34795p to=35646p
.meas tran tl_s3_45 when v(xdut.s3)=0.9 cross=last from=34795p to=35646p
.meas tran tf_s3_45 when v(xdut.s3)=0.9 cross=1 from=34795p to=35646p
.meas tran tl_c4_45 when v(xdut.c4)=0.9 cross=last from=34795p to=35646p
.meas tran tf_c4_45 when v(xdut.c4)=0.9 cross=1 from=34795p to=35646p
.meas tran tq_ar0_46 when v(xdut.ar0)=0.9 cross=1 from=35546p to=36397p
.meas tran tq_ar1_46 when v(xdut.ar1)=0.9 cross=1 from=35546p to=36397p
.meas tran tq_br2_46 when v(xdut.br2)=0.9 cross=1 from=35546p to=36397p
.meas tran tq_br3_46 when v(xdut.br3)=0.9 cross=1 from=35546p to=36397p
.meas tran tq_cr_46 when v(xdut.cr)=0.9 cross=1 from=35546p to=36397p
.meas tran tl_s0_46 when v(xdut.s0)=0.9 cross=last from=35546p to=36397p
.meas tran tf_s0_46 when v(xdut.s0)=0.9 cross=1 from=35546p to=36397p
.meas tran tl_s1_46 when v(xdut.s1)=0.9 cross=last from=35546p to=36397p
.meas tran tf_s1_46 when v(xdut.s1)=0.9 cross=1 from=35546p to=36397p
.meas tran tl_s2_46 when v(xdut.s2)=0.9 cross=last from=35546p to=36397p
.meas tran tf_s2_46 when v(xdut.s2)=0.9 cross=1 from=35546p to=36397p
.meas tran tl_s3_46 when v(xdut.s3)=0.9 cross=last from=35546p to=36397p
.meas tran tf_s3_46 when v(xdut.s3)=0.9 cross=1 from=35546p to=36397p
.meas tran tl_c4_46 when v(xdut.c4)=0.9 cross=last from=35546p to=36397p
.meas tran tf_c4_46 when v(xdut.c4)=0.9 cross=1 from=35546p to=36397p
.meas tran tq_ar1_47 when v(xdut.ar1)=0.9 cross=1 from=36297p to=37148p
.meas tran tq_br0_47 when v(xdut.br0)=0.9 cross=1 from=36297p to=37148p
.meas tran tq_cr_47 when v(xdut.cr)=0.9 cross=1 from=36297p to=37148p
.meas tran tl_s0_47 when v(xdut.s0)=0.9 cross=last from=36297p to=37148p
.meas tran tf_s0_47 when v(xdut.s0)=0.9 cross=1 from=36297p to=37148p
.meas tran tl_s1_47 when v(xdut.s1)=0.9 cross=last from=36297p to=37148p
.meas tran tf_s1_47 when v(xdut.s1)=0.9 cross=1 from=36297p to=37148p
.meas tran tl_s2_47 when v(xdut.s2)=0.9 cross=last from=36297p to=37148p
.meas tran tf_s2_47 when v(xdut.s2)=0.9 cross=1 from=36297p to=37148p
.meas tran tl_s3_47 when v(xdut.s3)=0.9 cross=last from=36297p to=37148p
.meas tran tf_s3_47 when v(xdut.s3)=0.9 cross=1 from=36297p to=37148p
.meas tran tl_c4_47 when v(xdut.c4)=0.9 cross=last from=36297p to=37148p
.meas tran tf_c4_47 when v(xdut.c4)=0.9 cross=1 from=36297p to=37148p
.meas tran tq_ar2_48 when v(xdut.ar2)=0.9 cross=1 from=37048p to=37899p
.meas tran tq_br0_48 when v(xdut.br0)=0.9 cross=1 from=37048p to=37899p
.meas tran tq_br3_48 when v(xdut.br3)=0.9 cross=1 from=37048p to=37899p
.meas tran tl_s0_48 when v(xdut.s0)=0.9 cross=last from=37048p to=37899p
.meas tran tf_s0_48 when v(xdut.s0)=0.9 cross=1 from=37048p to=37899p
.meas tran tl_s1_48 when v(xdut.s1)=0.9 cross=last from=37048p to=37899p
.meas tran tf_s1_48 when v(xdut.s1)=0.9 cross=1 from=37048p to=37899p
.meas tran tl_s2_48 when v(xdut.s2)=0.9 cross=last from=37048p to=37899p
.meas tran tf_s2_48 when v(xdut.s2)=0.9 cross=1 from=37048p to=37899p
.meas tran tl_s3_48 when v(xdut.s3)=0.9 cross=last from=37048p to=37899p
.meas tran tf_s3_48 when v(xdut.s3)=0.9 cross=1 from=37048p to=37899p
.meas tran tl_c4_48 when v(xdut.c4)=0.9 cross=last from=37048p to=37899p
.meas tran tf_c4_48 when v(xdut.c4)=0.9 cross=1 from=37048p to=37899p
.meas tran tq_ar0_49 when v(xdut.ar0)=0.9 cross=1 from=37799p to=38650p
.meas tran tq_ar2_49 when v(xdut.ar2)=0.9 cross=1 from=37799p to=38650p
.meas tran tq_br1_49 when v(xdut.br1)=0.9 cross=1 from=37799p to=38650p
.meas tran tq_br3_49 when v(xdut.br3)=0.9 cross=1 from=37799p to=38650p
.meas tran tl_s0_49 when v(xdut.s0)=0.9 cross=last from=37799p to=38650p
.meas tran tf_s0_49 when v(xdut.s0)=0.9 cross=1 from=37799p to=38650p
.meas tran tl_s1_49 when v(xdut.s1)=0.9 cross=last from=37799p to=38650p
.meas tran tf_s1_49 when v(xdut.s1)=0.9 cross=1 from=37799p to=38650p
.meas tran tl_s2_49 when v(xdut.s2)=0.9 cross=last from=37799p to=38650p
.meas tran tf_s2_49 when v(xdut.s2)=0.9 cross=1 from=37799p to=38650p
.meas tran tl_s3_49 when v(xdut.s3)=0.9 cross=last from=37799p to=38650p
.meas tran tf_s3_49 when v(xdut.s3)=0.9 cross=1 from=37799p to=38650p
.meas tran tl_c4_49 when v(xdut.c4)=0.9 cross=last from=37799p to=38650p
.meas tran tf_c4_49 when v(xdut.c4)=0.9 cross=1 from=37799p to=38650p
.meas tran tq_br1_50 when v(xdut.br1)=0.9 cross=1 from=38550p to=39401p
.meas tran tq_br2_50 when v(xdut.br2)=0.9 cross=1 from=38550p to=39401p
.meas tran tq_br3_50 when v(xdut.br3)=0.9 cross=1 from=38550p to=39401p
.meas tran tq_cr_50 when v(xdut.cr)=0.9 cross=1 from=38550p to=39401p
.meas tran tl_s0_50 when v(xdut.s0)=0.9 cross=last from=38550p to=39401p
.meas tran tf_s0_50 when v(xdut.s0)=0.9 cross=1 from=38550p to=39401p
.meas tran tl_s1_50 when v(xdut.s1)=0.9 cross=last from=38550p to=39401p
.meas tran tf_s1_50 when v(xdut.s1)=0.9 cross=1 from=38550p to=39401p
.meas tran tl_s2_50 when v(xdut.s2)=0.9 cross=last from=38550p to=39401p
.meas tran tf_s2_50 when v(xdut.s2)=0.9 cross=1 from=38550p to=39401p
.meas tran tl_s3_50 when v(xdut.s3)=0.9 cross=last from=38550p to=39401p
.meas tran tf_s3_50 when v(xdut.s3)=0.9 cross=1 from=38550p to=39401p
.meas tran tl_c4_50 when v(xdut.c4)=0.9 cross=last from=38550p to=39401p
.meas tran tf_c4_50 when v(xdut.c4)=0.9 cross=1 from=38550p to=39401p
.meas tran tq_ar1_51 when v(xdut.ar1)=0.9 cross=1 from=39301p to=40152p
.meas tran tq_ar2_51 when v(xdut.ar2)=0.9 cross=1 from=39301p to=40152p
.meas tran tq_ar3_51 when v(xdut.ar3)=0.9 cross=1 from=39301p to=40152p
.meas tran tq_br3_51 when v(xdut.br3)=0.9 cross=1 from=39301p to=40152p
.meas tran tl_s0_51 when v(xdut.s0)=0.9 cross=last from=39301p to=40152p
.meas tran tf_s0_51 when v(xdut.s0)=0.9 cross=1 from=39301p to=40152p
.meas tran tl_s1_51 when v(xdut.s1)=0.9 cross=last from=39301p to=40152p
.meas tran tf_s1_51 when v(xdut.s1)=0.9 cross=1 from=39301p to=40152p
.meas tran tl_s2_51 when v(xdut.s2)=0.9 cross=last from=39301p to=40152p
.meas tran tf_s2_51 when v(xdut.s2)=0.9 cross=1 from=39301p to=40152p
.meas tran tl_s3_51 when v(xdut.s3)=0.9 cross=last from=39301p to=40152p
.meas tran tf_s3_51 when v(xdut.s3)=0.9 cross=1 from=39301p to=40152p
.meas tran tl_c4_51 when v(xdut.c4)=0.9 cross=last from=39301p to=40152p
.meas tran tf_c4_51 when v(xdut.c4)=0.9 cross=1 from=39301p to=40152p
.meas tran tq_ar0_52 when v(xdut.ar0)=0.9 cross=1 from=40052p to=40903p
.meas tran tq_br1_52 when v(xdut.br1)=0.9 cross=1 from=40052p to=40903p
.meas tran tq_br2_52 when v(xdut.br2)=0.9 cross=1 from=40052p to=40903p
.meas tran tq_br3_52 when v(xdut.br3)=0.9 cross=1 from=40052p to=40903p
.meas tran tl_s0_52 when v(xdut.s0)=0.9 cross=last from=40052p to=40903p
.meas tran tf_s0_52 when v(xdut.s0)=0.9 cross=1 from=40052p to=40903p
.meas tran tl_s1_52 when v(xdut.s1)=0.9 cross=last from=40052p to=40903p
.meas tran tf_s1_52 when v(xdut.s1)=0.9 cross=1 from=40052p to=40903p
.meas tran tl_s2_52 when v(xdut.s2)=0.9 cross=last from=40052p to=40903p
.meas tran tf_s2_52 when v(xdut.s2)=0.9 cross=1 from=40052p to=40903p
.meas tran tl_s3_52 when v(xdut.s3)=0.9 cross=last from=40052p to=40903p
.meas tran tf_s3_52 when v(xdut.s3)=0.9 cross=1 from=40052p to=40903p
.meas tran tl_c4_52 when v(xdut.c4)=0.9 cross=last from=40052p to=40903p
.meas tran tf_c4_52 when v(xdut.c4)=0.9 cross=1 from=40052p to=40903p
.meas tran tq_ar0_53 when v(xdut.ar0)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_ar2_53 when v(xdut.ar2)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_ar3_53 when v(xdut.ar3)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_br1_53 when v(xdut.br1)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_br3_53 when v(xdut.br3)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_cr_53 when v(xdut.cr)=0.9 cross=1 from=40803p to=41654p
.meas tran tl_s0_53 when v(xdut.s0)=0.9 cross=last from=40803p to=41654p
.meas tran tf_s0_53 when v(xdut.s0)=0.9 cross=1 from=40803p to=41654p
.meas tran tl_s1_53 when v(xdut.s1)=0.9 cross=last from=40803p to=41654p
.meas tran tf_s1_53 when v(xdut.s1)=0.9 cross=1 from=40803p to=41654p
.meas tran tl_s2_53 when v(xdut.s2)=0.9 cross=last from=40803p to=41654p
.meas tran tf_s2_53 when v(xdut.s2)=0.9 cross=1 from=40803p to=41654p
.meas tran tl_s3_53 when v(xdut.s3)=0.9 cross=last from=40803p to=41654p
.meas tran tf_s3_53 when v(xdut.s3)=0.9 cross=1 from=40803p to=41654p
.meas tran tl_c4_53 when v(xdut.c4)=0.9 cross=last from=40803p to=41654p
.meas tran tf_c4_53 when v(xdut.c4)=0.9 cross=1 from=40803p to=41654p
.meas tran tq_ar0_54 when v(xdut.ar0)=0.9 cross=1 from=41554p to=42405p
.meas tran tq_ar1_54 when v(xdut.ar1)=0.9 cross=1 from=41554p to=42405p
.meas tran tq_br0_54 when v(xdut.br0)=0.9 cross=1 from=41554p to=42405p
.meas tran tq_br3_54 when v(xdut.br3)=0.9 cross=1 from=41554p to=42405p
.meas tran tq_cr_54 when v(xdut.cr)=0.9 cross=1 from=41554p to=42405p
.meas tran tl_s0_54 when v(xdut.s0)=0.9 cross=last from=41554p to=42405p
.meas tran tf_s0_54 when v(xdut.s0)=0.9 cross=1 from=41554p to=42405p
.meas tran tl_s1_54 when v(xdut.s1)=0.9 cross=last from=41554p to=42405p
.meas tran tf_s1_54 when v(xdut.s1)=0.9 cross=1 from=41554p to=42405p
.meas tran tl_s2_54 when v(xdut.s2)=0.9 cross=last from=41554p to=42405p
.meas tran tf_s2_54 when v(xdut.s2)=0.9 cross=1 from=41554p to=42405p
.meas tran tl_s3_54 when v(xdut.s3)=0.9 cross=last from=41554p to=42405p
.meas tran tf_s3_54 when v(xdut.s3)=0.9 cross=1 from=41554p to=42405p
.meas tran tl_c4_54 when v(xdut.c4)=0.9 cross=last from=41554p to=42405p
.meas tran tf_c4_54 when v(xdut.c4)=0.9 cross=1 from=41554p to=42405p
.meas tran tq_ar1_55 when v(xdut.ar1)=0.9 cross=1 from=42305p to=43156p
.meas tran tq_br0_55 when v(xdut.br0)=0.9 cross=1 from=42305p to=43156p
.meas tran tq_br2_55 when v(xdut.br2)=0.9 cross=1 from=42305p to=43156p
.meas tran tq_br3_55 when v(xdut.br3)=0.9 cross=1 from=42305p to=43156p
.meas tran tq_cr_55 when v(xdut.cr)=0.9 cross=1 from=42305p to=43156p
.meas tran tl_s0_55 when v(xdut.s0)=0.9 cross=last from=42305p to=43156p
.meas tran tf_s0_55 when v(xdut.s0)=0.9 cross=1 from=42305p to=43156p
.meas tran tl_s1_55 when v(xdut.s1)=0.9 cross=last from=42305p to=43156p
.meas tran tf_s1_55 when v(xdut.s1)=0.9 cross=1 from=42305p to=43156p
.meas tran tl_s2_55 when v(xdut.s2)=0.9 cross=last from=42305p to=43156p
.meas tran tf_s2_55 when v(xdut.s2)=0.9 cross=1 from=42305p to=43156p
.meas tran tl_s3_55 when v(xdut.s3)=0.9 cross=last from=42305p to=43156p
.meas tran tf_s3_55 when v(xdut.s3)=0.9 cross=1 from=42305p to=43156p
.meas tran tl_c4_55 when v(xdut.c4)=0.9 cross=last from=42305p to=43156p
.meas tran tf_c4_55 when v(xdut.c4)=0.9 cross=1 from=42305p to=43156p
.meas tran tq_ar1_56 when v(xdut.ar1)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_ar2_56 when v(xdut.ar2)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_ar3_56 when v(xdut.ar3)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_br0_56 when v(xdut.br0)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_br1_56 when v(xdut.br1)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_br2_56 when v(xdut.br2)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_br3_56 when v(xdut.br3)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_cr_56 when v(xdut.cr)=0.9 cross=1 from=43056p to=43907p
.meas tran tl_s0_56 when v(xdut.s0)=0.9 cross=last from=43056p to=43907p
.meas tran tf_s0_56 when v(xdut.s0)=0.9 cross=1 from=43056p to=43907p
.meas tran tl_s1_56 when v(xdut.s1)=0.9 cross=last from=43056p to=43907p
.meas tran tf_s1_56 when v(xdut.s1)=0.9 cross=1 from=43056p to=43907p
.meas tran tl_s2_56 when v(xdut.s2)=0.9 cross=last from=43056p to=43907p
.meas tran tf_s2_56 when v(xdut.s2)=0.9 cross=1 from=43056p to=43907p
.meas tran tl_s3_56 when v(xdut.s3)=0.9 cross=last from=43056p to=43907p
.meas tran tf_s3_56 when v(xdut.s3)=0.9 cross=1 from=43056p to=43907p
.meas tran tl_c4_56 when v(xdut.c4)=0.9 cross=last from=43056p to=43907p
.meas tran tf_c4_56 when v(xdut.c4)=0.9 cross=1 from=43056p to=43907p
.meas tran tq_ar0_57 when v(xdut.ar0)=0.9 cross=1 from=43807p to=44658p
.meas tran tq_ar3_57 when v(xdut.ar3)=0.9 cross=1 from=43807p to=44658p
.meas tran tq_br1_57 when v(xdut.br1)=0.9 cross=1 from=43807p to=44658p
.meas tran tq_cr_57 when v(xdut.cr)=0.9 cross=1 from=43807p to=44658p
.meas tran tl_s0_57 when v(xdut.s0)=0.9 cross=last from=43807p to=44658p
.meas tran tf_s0_57 when v(xdut.s0)=0.9 cross=1 from=43807p to=44658p
.meas tran tl_s1_57 when v(xdut.s1)=0.9 cross=last from=43807p to=44658p
.meas tran tf_s1_57 when v(xdut.s1)=0.9 cross=1 from=43807p to=44658p
.meas tran tl_s2_57 when v(xdut.s2)=0.9 cross=last from=43807p to=44658p
.meas tran tf_s2_57 when v(xdut.s2)=0.9 cross=1 from=43807p to=44658p
.meas tran tl_s3_57 when v(xdut.s3)=0.9 cross=last from=43807p to=44658p
.meas tran tf_s3_57 when v(xdut.s3)=0.9 cross=1 from=43807p to=44658p
.meas tran tl_c4_57 when v(xdut.c4)=0.9 cross=last from=43807p to=44658p
.meas tran tf_c4_57 when v(xdut.c4)=0.9 cross=1 from=43807p to=44658p
.meas tran tq_ar3_58 when v(xdut.ar3)=0.9 cross=1 from=44558p to=45409p
.meas tran tq_br1_58 when v(xdut.br1)=0.9 cross=1 from=44558p to=45409p
.meas tran tq_br2_58 when v(xdut.br2)=0.9 cross=1 from=44558p to=45409p
.meas tran tq_cr_58 when v(xdut.cr)=0.9 cross=1 from=44558p to=45409p
.meas tran tl_s0_58 when v(xdut.s0)=0.9 cross=last from=44558p to=45409p
.meas tran tf_s0_58 when v(xdut.s0)=0.9 cross=1 from=44558p to=45409p
.meas tran tl_s1_58 when v(xdut.s1)=0.9 cross=last from=44558p to=45409p
.meas tran tf_s1_58 when v(xdut.s1)=0.9 cross=1 from=44558p to=45409p
.meas tran tl_s2_58 when v(xdut.s2)=0.9 cross=last from=44558p to=45409p
.meas tran tf_s2_58 when v(xdut.s2)=0.9 cross=1 from=44558p to=45409p
.meas tran tl_s3_58 when v(xdut.s3)=0.9 cross=last from=44558p to=45409p
.meas tran tf_s3_58 when v(xdut.s3)=0.9 cross=1 from=44558p to=45409p
.meas tran tl_c4_58 when v(xdut.c4)=0.9 cross=last from=44558p to=45409p
.meas tran tf_c4_58 when v(xdut.c4)=0.9 cross=1 from=44558p to=45409p
.meas tran tq_ar0_59 when v(xdut.ar0)=0.9 cross=1 from=45309p to=46160p
.meas tran tq_ar1_59 when v(xdut.ar1)=0.9 cross=1 from=45309p to=46160p
.meas tran tq_br1_59 when v(xdut.br1)=0.9 cross=1 from=45309p to=46160p
.meas tran tq_br2_59 when v(xdut.br2)=0.9 cross=1 from=45309p to=46160p
.meas tran tq_cr_59 when v(xdut.cr)=0.9 cross=1 from=45309p to=46160p
.meas tran tl_s0_59 when v(xdut.s0)=0.9 cross=last from=45309p to=46160p
.meas tran tf_s0_59 when v(xdut.s0)=0.9 cross=1 from=45309p to=46160p
.meas tran tl_s1_59 when v(xdut.s1)=0.9 cross=last from=45309p to=46160p
.meas tran tf_s1_59 when v(xdut.s1)=0.9 cross=1 from=45309p to=46160p
.meas tran tl_s2_59 when v(xdut.s2)=0.9 cross=last from=45309p to=46160p
.meas tran tf_s2_59 when v(xdut.s2)=0.9 cross=1 from=45309p to=46160p
.meas tran tl_s3_59 when v(xdut.s3)=0.9 cross=last from=45309p to=46160p
.meas tran tf_s3_59 when v(xdut.s3)=0.9 cross=1 from=45309p to=46160p
.meas tran tl_c4_59 when v(xdut.c4)=0.9 cross=last from=45309p to=46160p
.meas tran tf_c4_59 when v(xdut.c4)=0.9 cross=1 from=45309p to=46160p
.meas tran tq_ar0_60 when v(xdut.ar0)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_ar2_60 when v(xdut.ar2)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_ar3_60 when v(xdut.ar3)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_br0_60 when v(xdut.br0)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_br1_60 when v(xdut.br1)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_cr_60 when v(xdut.cr)=0.9 cross=1 from=46060p to=46911p
.meas tran tl_s0_60 when v(xdut.s0)=0.9 cross=last from=46060p to=46911p
.meas tran tf_s0_60 when v(xdut.s0)=0.9 cross=1 from=46060p to=46911p
.meas tran tl_s1_60 when v(xdut.s1)=0.9 cross=last from=46060p to=46911p
.meas tran tf_s1_60 when v(xdut.s1)=0.9 cross=1 from=46060p to=46911p
.meas tran tl_s2_60 when v(xdut.s2)=0.9 cross=last from=46060p to=46911p
.meas tran tf_s2_60 when v(xdut.s2)=0.9 cross=1 from=46060p to=46911p
.meas tran tl_s3_60 when v(xdut.s3)=0.9 cross=last from=46060p to=46911p
.meas tran tf_s3_60 when v(xdut.s3)=0.9 cross=1 from=46060p to=46911p
.meas tran tl_c4_60 when v(xdut.c4)=0.9 cross=last from=46060p to=46911p
.meas tran tf_c4_60 when v(xdut.c4)=0.9 cross=1 from=46060p to=46911p
.meas tran tq_ar1_61 when v(xdut.ar1)=0.9 cross=1 from=46811p to=47662p
.meas tran tq_ar3_61 when v(xdut.ar3)=0.9 cross=1 from=46811p to=47662p
.meas tran tq_br0_61 when v(xdut.br0)=0.9 cross=1 from=46811p to=47662p
.meas tran tq_cr_61 when v(xdut.cr)=0.9 cross=1 from=46811p to=47662p
.meas tran tl_s0_61 when v(xdut.s0)=0.9 cross=last from=46811p to=47662p
.meas tran tf_s0_61 when v(xdut.s0)=0.9 cross=1 from=46811p to=47662p
.meas tran tl_s1_61 when v(xdut.s1)=0.9 cross=last from=46811p to=47662p
.meas tran tf_s1_61 when v(xdut.s1)=0.9 cross=1 from=46811p to=47662p
.meas tran tl_s2_61 when v(xdut.s2)=0.9 cross=last from=46811p to=47662p
.meas tran tf_s2_61 when v(xdut.s2)=0.9 cross=1 from=46811p to=47662p
.meas tran tl_s3_61 when v(xdut.s3)=0.9 cross=last from=46811p to=47662p
.meas tran tf_s3_61 when v(xdut.s3)=0.9 cross=1 from=46811p to=47662p
.meas tran tl_c4_61 when v(xdut.c4)=0.9 cross=last from=46811p to=47662p
.meas tran tf_c4_61 when v(xdut.c4)=0.9 cross=1 from=46811p to=47662p
.meas tran tq_ar3_62 when v(xdut.ar3)=0.9 cross=1 from=47562p to=48413p
.meas tran tq_cr_62 when v(xdut.cr)=0.9 cross=1 from=47562p to=48413p
.meas tran tl_s0_62 when v(xdut.s0)=0.9 cross=last from=47562p to=48413p
.meas tran tf_s0_62 when v(xdut.s0)=0.9 cross=1 from=47562p to=48413p
.meas tran tl_s1_62 when v(xdut.s1)=0.9 cross=last from=47562p to=48413p
.meas tran tf_s1_62 when v(xdut.s1)=0.9 cross=1 from=47562p to=48413p
.meas tran tl_s2_62 when v(xdut.s2)=0.9 cross=last from=47562p to=48413p
.meas tran tf_s2_62 when v(xdut.s2)=0.9 cross=1 from=47562p to=48413p
.meas tran tl_s3_62 when v(xdut.s3)=0.9 cross=last from=47562p to=48413p
.meas tran tf_s3_62 when v(xdut.s3)=0.9 cross=1 from=47562p to=48413p
.meas tran tl_c4_62 when v(xdut.c4)=0.9 cross=last from=47562p to=48413p
.meas tran tf_c4_62 when v(xdut.c4)=0.9 cross=1 from=47562p to=48413p
.meas tran tq_br0_63 when v(xdut.br0)=0.9 cross=1 from=48313p to=49164p
.meas tran tq_br1_63 when v(xdut.br1)=0.9 cross=1 from=48313p to=49164p
.meas tran tq_cr_63 when v(xdut.cr)=0.9 cross=1 from=48313p to=49164p
.meas tran tl_s0_63 when v(xdut.s0)=0.9 cross=last from=48313p to=49164p
.meas tran tf_s0_63 when v(xdut.s0)=0.9 cross=1 from=48313p to=49164p
.meas tran tl_s1_63 when v(xdut.s1)=0.9 cross=last from=48313p to=49164p
.meas tran tf_s1_63 when v(xdut.s1)=0.9 cross=1 from=48313p to=49164p
.meas tran tl_s2_63 when v(xdut.s2)=0.9 cross=last from=48313p to=49164p
.meas tran tf_s2_63 when v(xdut.s2)=0.9 cross=1 from=48313p to=49164p
.meas tran tl_s3_63 when v(xdut.s3)=0.9 cross=last from=48313p to=49164p
.meas tran tf_s3_63 when v(xdut.s3)=0.9 cross=1 from=48313p to=49164p
.meas tran tl_c4_63 when v(xdut.c4)=0.9 cross=last from=48313p to=49164p
.meas tran tf_c4_63 when v(xdut.c4)=0.9 cross=1 from=48313p to=49164p
.meas tran tq_ar1_64 when v(xdut.ar1)=0.9 cross=1 from=49064p to=49915p
.meas tran tq_ar3_64 when v(xdut.ar3)=0.9 cross=1 from=49064p to=49915p
.meas tran tq_br0_64 when v(xdut.br0)=0.9 cross=1 from=49064p to=49915p
.meas tran tq_br2_64 when v(xdut.br2)=0.9 cross=1 from=49064p to=49915p
.meas tran tl_s0_64 when v(xdut.s0)=0.9 cross=last from=49064p to=49915p
.meas tran tf_s0_64 when v(xdut.s0)=0.9 cross=1 from=49064p to=49915p
.meas tran tl_s1_64 when v(xdut.s1)=0.9 cross=last from=49064p to=49915p
.meas tran tf_s1_64 when v(xdut.s1)=0.9 cross=1 from=49064p to=49915p
.meas tran tl_s2_64 when v(xdut.s2)=0.9 cross=last from=49064p to=49915p
.meas tran tf_s2_64 when v(xdut.s2)=0.9 cross=1 from=49064p to=49915p
.meas tran tl_s3_64 when v(xdut.s3)=0.9 cross=last from=49064p to=49915p
.meas tran tf_s3_64 when v(xdut.s3)=0.9 cross=1 from=49064p to=49915p
.meas tran tl_c4_64 when v(xdut.c4)=0.9 cross=last from=49064p to=49915p
.meas tran tf_c4_64 when v(xdut.c4)=0.9 cross=1 from=49064p to=49915p
.meas tran tq_ar2_65 when v(xdut.ar2)=0.9 cross=1 from=49815p to=50666p
.meas tran tq_br1_65 when v(xdut.br1)=0.9 cross=1 from=49815p to=50666p
.meas tran tq_cr_65 when v(xdut.cr)=0.9 cross=1 from=49815p to=50666p
.meas tran tl_s0_65 when v(xdut.s0)=0.9 cross=last from=49815p to=50666p
.meas tran tf_s0_65 when v(xdut.s0)=0.9 cross=1 from=49815p to=50666p
.meas tran tl_s1_65 when v(xdut.s1)=0.9 cross=last from=49815p to=50666p
.meas tran tf_s1_65 when v(xdut.s1)=0.9 cross=1 from=49815p to=50666p
.meas tran tl_s2_65 when v(xdut.s2)=0.9 cross=last from=49815p to=50666p
.meas tran tf_s2_65 when v(xdut.s2)=0.9 cross=1 from=49815p to=50666p
.meas tran tl_s3_65 when v(xdut.s3)=0.9 cross=last from=49815p to=50666p
.meas tran tf_s3_65 when v(xdut.s3)=0.9 cross=1 from=49815p to=50666p
.meas tran tl_c4_65 when v(xdut.c4)=0.9 cross=last from=49815p to=50666p
.meas tran tf_c4_65 when v(xdut.c4)=0.9 cross=1 from=49815p to=50666p
.meas tran tq_ar1_66 when v(xdut.ar1)=0.9 cross=1 from=50566p to=51417p
.meas tran tq_ar2_66 when v(xdut.ar2)=0.9 cross=1 from=50566p to=51417p
.meas tran tq_ar3_66 when v(xdut.ar3)=0.9 cross=1 from=50566p to=51417p
.meas tran tq_br0_66 when v(xdut.br0)=0.9 cross=1 from=50566p to=51417p
.meas tran tq_br2_66 when v(xdut.br2)=0.9 cross=1 from=50566p to=51417p
.meas tran tl_s0_66 when v(xdut.s0)=0.9 cross=last from=50566p to=51417p
.meas tran tf_s0_66 when v(xdut.s0)=0.9 cross=1 from=50566p to=51417p
.meas tran tl_s1_66 when v(xdut.s1)=0.9 cross=last from=50566p to=51417p
.meas tran tf_s1_66 when v(xdut.s1)=0.9 cross=1 from=50566p to=51417p
.meas tran tl_s2_66 when v(xdut.s2)=0.9 cross=last from=50566p to=51417p
.meas tran tf_s2_66 when v(xdut.s2)=0.9 cross=1 from=50566p to=51417p
.meas tran tl_s3_66 when v(xdut.s3)=0.9 cross=last from=50566p to=51417p
.meas tran tf_s3_66 when v(xdut.s3)=0.9 cross=1 from=50566p to=51417p
.meas tran tl_c4_66 when v(xdut.c4)=0.9 cross=last from=50566p to=51417p
.meas tran tf_c4_66 when v(xdut.c4)=0.9 cross=1 from=50566p to=51417p
.meas tran tq_ar0_67 when v(xdut.ar0)=0.9 cross=1 from=51317p to=52168p
.meas tran tq_ar2_67 when v(xdut.ar2)=0.9 cross=1 from=51317p to=52168p
.meas tran tq_ar3_67 when v(xdut.ar3)=0.9 cross=1 from=51317p to=52168p
.meas tran tq_br0_67 when v(xdut.br0)=0.9 cross=1 from=51317p to=52168p
.meas tran tq_cr_67 when v(xdut.cr)=0.9 cross=1 from=51317p to=52168p
.meas tran tl_s0_67 when v(xdut.s0)=0.9 cross=last from=51317p to=52168p
.meas tran tf_s0_67 when v(xdut.s0)=0.9 cross=1 from=51317p to=52168p
.meas tran tl_s1_67 when v(xdut.s1)=0.9 cross=last from=51317p to=52168p
.meas tran tf_s1_67 when v(xdut.s1)=0.9 cross=1 from=51317p to=52168p
.meas tran tl_s2_67 when v(xdut.s2)=0.9 cross=last from=51317p to=52168p
.meas tran tf_s2_67 when v(xdut.s2)=0.9 cross=1 from=51317p to=52168p
.meas tran tl_s3_67 when v(xdut.s3)=0.9 cross=last from=51317p to=52168p
.meas tran tf_s3_67 when v(xdut.s3)=0.9 cross=1 from=51317p to=52168p
.meas tran tl_c4_67 when v(xdut.c4)=0.9 cross=last from=51317p to=52168p
.meas tran tf_c4_67 when v(xdut.c4)=0.9 cross=1 from=51317p to=52168p
.meas tran tq_ar1_68 when v(xdut.ar1)=0.9 cross=1 from=52068p to=52919p
.meas tran tq_ar2_68 when v(xdut.ar2)=0.9 cross=1 from=52068p to=52919p
.meas tran tq_br2_68 when v(xdut.br2)=0.9 cross=1 from=52068p to=52919p
.meas tran tq_cr_68 when v(xdut.cr)=0.9 cross=1 from=52068p to=52919p
.meas tran tl_s0_68 when v(xdut.s0)=0.9 cross=last from=52068p to=52919p
.meas tran tf_s0_68 when v(xdut.s0)=0.9 cross=1 from=52068p to=52919p
.meas tran tl_s1_68 when v(xdut.s1)=0.9 cross=last from=52068p to=52919p
.meas tran tf_s1_68 when v(xdut.s1)=0.9 cross=1 from=52068p to=52919p
.meas tran tl_s2_68 when v(xdut.s2)=0.9 cross=last from=52068p to=52919p
.meas tran tf_s2_68 when v(xdut.s2)=0.9 cross=1 from=52068p to=52919p
.meas tran tl_s3_68 when v(xdut.s3)=0.9 cross=last from=52068p to=52919p
.meas tran tf_s3_68 when v(xdut.s3)=0.9 cross=1 from=52068p to=52919p
.meas tran tl_c4_68 when v(xdut.c4)=0.9 cross=last from=52068p to=52919p
.meas tran tf_c4_68 when v(xdut.c4)=0.9 cross=1 from=52068p to=52919p
.meas tran tq_ar1_69 when v(xdut.ar1)=0.9 cross=1 from=52819p to=53670p
.meas tran tq_ar3_69 when v(xdut.ar3)=0.9 cross=1 from=52819p to=53670p
.meas tran tq_cr_69 when v(xdut.cr)=0.9 cross=1 from=52819p to=53670p
.meas tran tl_s0_69 when v(xdut.s0)=0.9 cross=last from=52819p to=53670p
.meas tran tf_s0_69 when v(xdut.s0)=0.9 cross=1 from=52819p to=53670p
.meas tran tl_s1_69 when v(xdut.s1)=0.9 cross=last from=52819p to=53670p
.meas tran tf_s1_69 when v(xdut.s1)=0.9 cross=1 from=52819p to=53670p
.meas tran tl_s2_69 when v(xdut.s2)=0.9 cross=last from=52819p to=53670p
.meas tran tf_s2_69 when v(xdut.s2)=0.9 cross=1 from=52819p to=53670p
.meas tran tl_s3_69 when v(xdut.s3)=0.9 cross=last from=52819p to=53670p
.meas tran tf_s3_69 when v(xdut.s3)=0.9 cross=1 from=52819p to=53670p
.meas tran tl_c4_69 when v(xdut.c4)=0.9 cross=last from=52819p to=53670p
.meas tran tf_c4_69 when v(xdut.c4)=0.9 cross=1 from=52819p to=53670p
.meas tran tq_ar0_70 when v(xdut.ar0)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_ar1_70 when v(xdut.ar1)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_ar2_70 when v(xdut.ar2)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_br0_70 when v(xdut.br0)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_br1_70 when v(xdut.br1)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_br2_70 when v(xdut.br2)=0.9 cross=1 from=53570p to=54421p
.meas tran tl_s0_70 when v(xdut.s0)=0.9 cross=last from=53570p to=54421p
.meas tran tf_s0_70 when v(xdut.s0)=0.9 cross=1 from=53570p to=54421p
.meas tran tl_s1_70 when v(xdut.s1)=0.9 cross=last from=53570p to=54421p
.meas tran tf_s1_70 when v(xdut.s1)=0.9 cross=1 from=53570p to=54421p
.meas tran tl_s2_70 when v(xdut.s2)=0.9 cross=last from=53570p to=54421p
.meas tran tf_s2_70 when v(xdut.s2)=0.9 cross=1 from=53570p to=54421p
.meas tran tl_s3_70 when v(xdut.s3)=0.9 cross=last from=53570p to=54421p
.meas tran tf_s3_70 when v(xdut.s3)=0.9 cross=1 from=53570p to=54421p
.meas tran tl_c4_70 when v(xdut.c4)=0.9 cross=last from=53570p to=54421p
.meas tran tf_c4_70 when v(xdut.c4)=0.9 cross=1 from=53570p to=54421p
.meas tran tq_ar2_71 when v(xdut.ar2)=0.9 cross=1 from=54321p to=55172p
.meas tran tq_br2_71 when v(xdut.br2)=0.9 cross=1 from=54321p to=55172p
.meas tran tl_s0_71 when v(xdut.s0)=0.9 cross=last from=54321p to=55172p
.meas tran tf_s0_71 when v(xdut.s0)=0.9 cross=1 from=54321p to=55172p
.meas tran tl_s1_71 when v(xdut.s1)=0.9 cross=last from=54321p to=55172p
.meas tran tf_s1_71 when v(xdut.s1)=0.9 cross=1 from=54321p to=55172p
.meas tran tl_s2_71 when v(xdut.s2)=0.9 cross=last from=54321p to=55172p
.meas tran tf_s2_71 when v(xdut.s2)=0.9 cross=1 from=54321p to=55172p
.meas tran tl_s3_71 when v(xdut.s3)=0.9 cross=last from=54321p to=55172p
.meas tran tf_s3_71 when v(xdut.s3)=0.9 cross=1 from=54321p to=55172p
.meas tran tl_c4_71 when v(xdut.c4)=0.9 cross=last from=54321p to=55172p
.meas tran tf_c4_71 when v(xdut.c4)=0.9 cross=1 from=54321p to=55172p
.meas tran tq_br0_72 when v(xdut.br0)=0.9 cross=1 from=55072p to=55923p
.meas tran tq_br1_72 when v(xdut.br1)=0.9 cross=1 from=55072p to=55923p
.meas tran tq_br2_72 when v(xdut.br2)=0.9 cross=1 from=55072p to=55923p
.meas tran tq_br3_72 when v(xdut.br3)=0.9 cross=1 from=55072p to=55923p
.meas tran tl_s0_72 when v(xdut.s0)=0.9 cross=last from=55072p to=55923p
.meas tran tf_s0_72 when v(xdut.s0)=0.9 cross=1 from=55072p to=55923p
.meas tran tl_s1_72 when v(xdut.s1)=0.9 cross=last from=55072p to=55923p
.meas tran tf_s1_72 when v(xdut.s1)=0.9 cross=1 from=55072p to=55923p
.meas tran tl_s2_72 when v(xdut.s2)=0.9 cross=last from=55072p to=55923p
.meas tran tf_s2_72 when v(xdut.s2)=0.9 cross=1 from=55072p to=55923p
.meas tran tl_s3_72 when v(xdut.s3)=0.9 cross=last from=55072p to=55923p
.meas tran tf_s3_72 when v(xdut.s3)=0.9 cross=1 from=55072p to=55923p
.meas tran tl_c4_72 when v(xdut.c4)=0.9 cross=last from=55072p to=55923p
.meas tran tf_c4_72 when v(xdut.c4)=0.9 cross=1 from=55072p to=55923p
.meas tran tq_ar0_73 when v(xdut.ar0)=0.9 cross=1 from=55823p to=56674p
.meas tran tq_ar3_73 when v(xdut.ar3)=0.9 cross=1 from=55823p to=56674p
.meas tran tq_br0_73 when v(xdut.br0)=0.9 cross=1 from=55823p to=56674p
.meas tran tq_br1_73 when v(xdut.br1)=0.9 cross=1 from=55823p to=56674p
.meas tran tq_cr_73 when v(xdut.cr)=0.9 cross=1 from=55823p to=56674p
.meas tran tl_s0_73 when v(xdut.s0)=0.9 cross=last from=55823p to=56674p
.meas tran tf_s0_73 when v(xdut.s0)=0.9 cross=1 from=55823p to=56674p
.meas tran tl_s1_73 when v(xdut.s1)=0.9 cross=last from=55823p to=56674p
.meas tran tf_s1_73 when v(xdut.s1)=0.9 cross=1 from=55823p to=56674p
.meas tran tl_s2_73 when v(xdut.s2)=0.9 cross=last from=55823p to=56674p
.meas tran tf_s2_73 when v(xdut.s2)=0.9 cross=1 from=55823p to=56674p
.meas tran tl_s3_73 when v(xdut.s3)=0.9 cross=last from=55823p to=56674p
.meas tran tf_s3_73 when v(xdut.s3)=0.9 cross=1 from=55823p to=56674p
.meas tran tl_c4_73 when v(xdut.c4)=0.9 cross=last from=55823p to=56674p
.meas tran tf_c4_73 when v(xdut.c4)=0.9 cross=1 from=55823p to=56674p
.meas tran tq_ar3_74 when v(xdut.ar3)=0.9 cross=1 from=56574p to=57425p
.meas tran tq_br0_74 when v(xdut.br0)=0.9 cross=1 from=56574p to=57425p
.meas tran tq_br1_74 when v(xdut.br1)=0.9 cross=1 from=56574p to=57425p
.meas tran tq_cr_74 when v(xdut.cr)=0.9 cross=1 from=56574p to=57425p
.meas tran tl_s0_74 when v(xdut.s0)=0.9 cross=last from=56574p to=57425p
.meas tran tf_s0_74 when v(xdut.s0)=0.9 cross=1 from=56574p to=57425p
.meas tran tl_s1_74 when v(xdut.s1)=0.9 cross=last from=56574p to=57425p
.meas tran tf_s1_74 when v(xdut.s1)=0.9 cross=1 from=56574p to=57425p
.meas tran tl_s2_74 when v(xdut.s2)=0.9 cross=last from=56574p to=57425p
.meas tran tf_s2_74 when v(xdut.s2)=0.9 cross=1 from=56574p to=57425p
.meas tran tl_s3_74 when v(xdut.s3)=0.9 cross=last from=56574p to=57425p
.meas tran tf_s3_74 when v(xdut.s3)=0.9 cross=1 from=56574p to=57425p
.meas tran tl_c4_74 when v(xdut.c4)=0.9 cross=last from=56574p to=57425p
.meas tran tf_c4_74 when v(xdut.c4)=0.9 cross=1 from=56574p to=57425p
.meas tran tq_ar0_75 when v(xdut.ar0)=0.9 cross=1 from=57325p to=58176p
.meas tran tq_ar1_75 when v(xdut.ar1)=0.9 cross=1 from=57325p to=58176p
.meas tran tq_br2_75 when v(xdut.br2)=0.9 cross=1 from=57325p to=58176p
.meas tran tq_cr_75 when v(xdut.cr)=0.9 cross=1 from=57325p to=58176p
.meas tran tl_s0_75 when v(xdut.s0)=0.9 cross=last from=57325p to=58176p
.meas tran tf_s0_75 when v(xdut.s0)=0.9 cross=1 from=57325p to=58176p
.meas tran tl_s1_75 when v(xdut.s1)=0.9 cross=last from=57325p to=58176p
.meas tran tf_s1_75 when v(xdut.s1)=0.9 cross=1 from=57325p to=58176p
.meas tran tl_s2_75 when v(xdut.s2)=0.9 cross=last from=57325p to=58176p
.meas tran tf_s2_75 when v(xdut.s2)=0.9 cross=1 from=57325p to=58176p
.meas tran tl_s3_75 when v(xdut.s3)=0.9 cross=last from=57325p to=58176p
.meas tran tf_s3_75 when v(xdut.s3)=0.9 cross=1 from=57325p to=58176p
.meas tran tl_c4_75 when v(xdut.c4)=0.9 cross=last from=57325p to=58176p
.meas tran tf_c4_75 when v(xdut.c4)=0.9 cross=1 from=57325p to=58176p
.meas tran tq_ar1_76 when v(xdut.ar1)=0.9 cross=1 from=58076p to=58927p
.meas tran tq_ar2_76 when v(xdut.ar2)=0.9 cross=1 from=58076p to=58927p
.meas tran tq_ar3_76 when v(xdut.ar3)=0.9 cross=1 from=58076p to=58927p
.meas tran tq_br0_76 when v(xdut.br0)=0.9 cross=1 from=58076p to=58927p
.meas tran tq_cr_76 when v(xdut.cr)=0.9 cross=1 from=58076p to=58927p
.meas tran tl_s0_76 when v(xdut.s0)=0.9 cross=last from=58076p to=58927p
.meas tran tf_s0_76 when v(xdut.s0)=0.9 cross=1 from=58076p to=58927p
.meas tran tl_s1_76 when v(xdut.s1)=0.9 cross=last from=58076p to=58927p
.meas tran tf_s1_76 when v(xdut.s1)=0.9 cross=1 from=58076p to=58927p
.meas tran tl_s2_76 when v(xdut.s2)=0.9 cross=last from=58076p to=58927p
.meas tran tf_s2_76 when v(xdut.s2)=0.9 cross=1 from=58076p to=58927p
.meas tran tl_s3_76 when v(xdut.s3)=0.9 cross=last from=58076p to=58927p
.meas tran tf_s3_76 when v(xdut.s3)=0.9 cross=1 from=58076p to=58927p
.meas tran tl_c4_76 when v(xdut.c4)=0.9 cross=last from=58076p to=58927p
.meas tran tf_c4_76 when v(xdut.c4)=0.9 cross=1 from=58076p to=58927p
.meas tran tq_ar2_77 when v(xdut.ar2)=0.9 cross=1 from=58827p to=59678p
.meas tran tq_ar3_77 when v(xdut.ar3)=0.9 cross=1 from=58827p to=59678p
.meas tran tq_br2_77 when v(xdut.br2)=0.9 cross=1 from=58827p to=59678p
.meas tran tq_cr_77 when v(xdut.cr)=0.9 cross=1 from=58827p to=59678p
.meas tran tl_s0_77 when v(xdut.s0)=0.9 cross=last from=58827p to=59678p
.meas tran tf_s0_77 when v(xdut.s0)=0.9 cross=1 from=58827p to=59678p
.meas tran tl_s1_77 when v(xdut.s1)=0.9 cross=last from=58827p to=59678p
.meas tran tf_s1_77 when v(xdut.s1)=0.9 cross=1 from=58827p to=59678p
.meas tran tl_s2_77 when v(xdut.s2)=0.9 cross=last from=58827p to=59678p
.meas tran tf_s2_77 when v(xdut.s2)=0.9 cross=1 from=58827p to=59678p
.meas tran tl_s3_77 when v(xdut.s3)=0.9 cross=last from=58827p to=59678p
.meas tran tf_s3_77 when v(xdut.s3)=0.9 cross=1 from=58827p to=59678p
.meas tran tl_c4_77 when v(xdut.c4)=0.9 cross=last from=58827p to=59678p
.meas tran tf_c4_77 when v(xdut.c4)=0.9 cross=1 from=58827p to=59678p
.meas tran tq_ar0_78 when v(xdut.ar0)=0.9 cross=1 from=59578p to=60429p
.meas tran tq_ar1_78 when v(xdut.ar1)=0.9 cross=1 from=59578p to=60429p
.meas tran tq_br1_78 when v(xdut.br1)=0.9 cross=1 from=59578p to=60429p
.meas tran tq_br2_78 when v(xdut.br2)=0.9 cross=1 from=59578p to=60429p
.meas tran tq_br3_78 when v(xdut.br3)=0.9 cross=1 from=59578p to=60429p
.meas tran tl_s0_78 when v(xdut.s0)=0.9 cross=last from=59578p to=60429p
.meas tran tf_s0_78 when v(xdut.s0)=0.9 cross=1 from=59578p to=60429p
.meas tran tl_s1_78 when v(xdut.s1)=0.9 cross=last from=59578p to=60429p
.meas tran tf_s1_78 when v(xdut.s1)=0.9 cross=1 from=59578p to=60429p
.meas tran tl_s2_78 when v(xdut.s2)=0.9 cross=last from=59578p to=60429p
.meas tran tf_s2_78 when v(xdut.s2)=0.9 cross=1 from=59578p to=60429p
.meas tran tl_s3_78 when v(xdut.s3)=0.9 cross=last from=59578p to=60429p
.meas tran tf_s3_78 when v(xdut.s3)=0.9 cross=1 from=59578p to=60429p
.meas tran tl_c4_78 when v(xdut.c4)=0.9 cross=last from=59578p to=60429p
.meas tran tf_c4_78 when v(xdut.c4)=0.9 cross=1 from=59578p to=60429p
.meas tran tq_ar2_79 when v(xdut.ar2)=0.9 cross=1 from=60329p to=61180p
.meas tran tq_ar3_79 when v(xdut.ar3)=0.9 cross=1 from=60329p to=61180p
.meas tran tq_br1_79 when v(xdut.br1)=0.9 cross=1 from=60329p to=61180p
.meas tran tq_cr_79 when v(xdut.cr)=0.9 cross=1 from=60329p to=61180p
.meas tran tl_s0_79 when v(xdut.s0)=0.9 cross=last from=60329p to=61180p
.meas tran tf_s0_79 when v(xdut.s0)=0.9 cross=1 from=60329p to=61180p
.meas tran tl_s1_79 when v(xdut.s1)=0.9 cross=last from=60329p to=61180p
.meas tran tf_s1_79 when v(xdut.s1)=0.9 cross=1 from=60329p to=61180p
.meas tran tl_s2_79 when v(xdut.s2)=0.9 cross=last from=60329p to=61180p
.meas tran tf_s2_79 when v(xdut.s2)=0.9 cross=1 from=60329p to=61180p
.meas tran tl_s3_79 when v(xdut.s3)=0.9 cross=last from=60329p to=61180p
.meas tran tf_s3_79 when v(xdut.s3)=0.9 cross=1 from=60329p to=61180p
.meas tran tl_c4_79 when v(xdut.c4)=0.9 cross=last from=60329p to=61180p
.meas tran tf_c4_79 when v(xdut.c4)=0.9 cross=1 from=60329p to=61180p
.meas tran tq_ar0_80 when v(xdut.ar0)=0.9 cross=1 from=61080p to=61931p
.meas tran tq_br0_80 when v(xdut.br0)=0.9 cross=1 from=61080p to=61931p
.meas tran tq_cr_80 when v(xdut.cr)=0.9 cross=1 from=61080p to=61931p
.meas tran tl_s0_80 when v(xdut.s0)=0.9 cross=last from=61080p to=61931p
.meas tran tf_s0_80 when v(xdut.s0)=0.9 cross=1 from=61080p to=61931p
.meas tran tl_s1_80 when v(xdut.s1)=0.9 cross=last from=61080p to=61931p
.meas tran tf_s1_80 when v(xdut.s1)=0.9 cross=1 from=61080p to=61931p
.meas tran tl_s2_80 when v(xdut.s2)=0.9 cross=last from=61080p to=61931p
.meas tran tf_s2_80 when v(xdut.s2)=0.9 cross=1 from=61080p to=61931p
.meas tran tl_s3_80 when v(xdut.s3)=0.9 cross=last from=61080p to=61931p
.meas tran tf_s3_80 when v(xdut.s3)=0.9 cross=1 from=61080p to=61931p
.meas tran tl_c4_80 when v(xdut.c4)=0.9 cross=last from=61080p to=61931p
.meas tran tf_c4_80 when v(xdut.c4)=0.9 cross=1 from=61080p to=61931p
.meas tran tq_ar0_81 when v(xdut.ar0)=0.9 cross=1 from=61831p to=62682p
.meas tran tq_br3_81 when v(xdut.br3)=0.9 cross=1 from=61831p to=62682p
.meas tran tl_s0_81 when v(xdut.s0)=0.9 cross=last from=61831p to=62682p
.meas tran tf_s0_81 when v(xdut.s0)=0.9 cross=1 from=61831p to=62682p
.meas tran tl_s1_81 when v(xdut.s1)=0.9 cross=last from=61831p to=62682p
.meas tran tf_s1_81 when v(xdut.s1)=0.9 cross=1 from=61831p to=62682p
.meas tran tl_s2_81 when v(xdut.s2)=0.9 cross=last from=61831p to=62682p
.meas tran tf_s2_81 when v(xdut.s2)=0.9 cross=1 from=61831p to=62682p
.meas tran tl_s3_81 when v(xdut.s3)=0.9 cross=last from=61831p to=62682p
.meas tran tf_s3_81 when v(xdut.s3)=0.9 cross=1 from=61831p to=62682p
.meas tran tl_c4_81 when v(xdut.c4)=0.9 cross=last from=61831p to=62682p
.meas tran tf_c4_81 when v(xdut.c4)=0.9 cross=1 from=61831p to=62682p
.meas tran tq_ar2_82 when v(xdut.ar2)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_ar3_82 when v(xdut.ar3)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_br0_82 when v(xdut.br0)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_br1_82 when v(xdut.br1)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_br3_82 when v(xdut.br3)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_cr_82 when v(xdut.cr)=0.9 cross=1 from=62582p to=63433p
.meas tran tl_s0_82 when v(xdut.s0)=0.9 cross=last from=62582p to=63433p
.meas tran tf_s0_82 when v(xdut.s0)=0.9 cross=1 from=62582p to=63433p
.meas tran tl_s1_82 when v(xdut.s1)=0.9 cross=last from=62582p to=63433p
.meas tran tf_s1_82 when v(xdut.s1)=0.9 cross=1 from=62582p to=63433p
.meas tran tl_s2_82 when v(xdut.s2)=0.9 cross=last from=62582p to=63433p
.meas tran tf_s2_82 when v(xdut.s2)=0.9 cross=1 from=62582p to=63433p
.meas tran tl_s3_82 when v(xdut.s3)=0.9 cross=last from=62582p to=63433p
.meas tran tf_s3_82 when v(xdut.s3)=0.9 cross=1 from=62582p to=63433p
.meas tran tl_c4_82 when v(xdut.c4)=0.9 cross=last from=62582p to=63433p
.meas tran tf_c4_82 when v(xdut.c4)=0.9 cross=1 from=62582p to=63433p
.meas tran tq_ar0_83 when v(xdut.ar0)=0.9 cross=1 from=63333p to=64184p
.meas tran tq_ar1_83 when v(xdut.ar1)=0.9 cross=1 from=63333p to=64184p
.meas tran tq_br2_83 when v(xdut.br2)=0.9 cross=1 from=63333p to=64184p
.meas tran tq_cr_83 when v(xdut.cr)=0.9 cross=1 from=63333p to=64184p
.meas tran tl_s0_83 when v(xdut.s0)=0.9 cross=last from=63333p to=64184p
.meas tran tf_s0_83 when v(xdut.s0)=0.9 cross=1 from=63333p to=64184p
.meas tran tl_s1_83 when v(xdut.s1)=0.9 cross=last from=63333p to=64184p
.meas tran tf_s1_83 when v(xdut.s1)=0.9 cross=1 from=63333p to=64184p
.meas tran tl_s2_83 when v(xdut.s2)=0.9 cross=last from=63333p to=64184p
.meas tran tf_s2_83 when v(xdut.s2)=0.9 cross=1 from=63333p to=64184p
.meas tran tl_s3_83 when v(xdut.s3)=0.9 cross=last from=63333p to=64184p
.meas tran tf_s3_83 when v(xdut.s3)=0.9 cross=1 from=63333p to=64184p
.meas tran tl_c4_83 when v(xdut.c4)=0.9 cross=last from=63333p to=64184p
.meas tran tf_c4_83 when v(xdut.c4)=0.9 cross=1 from=63333p to=64184p
.meas tran tq_ar1_84 when v(xdut.ar1)=0.9 cross=1 from=64084p to=64935p
.meas tran tq_ar3_84 when v(xdut.ar3)=0.9 cross=1 from=64084p to=64935p
.meas tran tl_s0_84 when v(xdut.s0)=0.9 cross=last from=64084p to=64935p
.meas tran tf_s0_84 when v(xdut.s0)=0.9 cross=1 from=64084p to=64935p
.meas tran tl_s1_84 when v(xdut.s1)=0.9 cross=last from=64084p to=64935p
.meas tran tf_s1_84 when v(xdut.s1)=0.9 cross=1 from=64084p to=64935p
.meas tran tl_s2_84 when v(xdut.s2)=0.9 cross=last from=64084p to=64935p
.meas tran tf_s2_84 when v(xdut.s2)=0.9 cross=1 from=64084p to=64935p
.meas tran tl_s3_84 when v(xdut.s3)=0.9 cross=last from=64084p to=64935p
.meas tran tf_s3_84 when v(xdut.s3)=0.9 cross=1 from=64084p to=64935p
.meas tran tl_c4_84 when v(xdut.c4)=0.9 cross=last from=64084p to=64935p
.meas tran tf_c4_84 when v(xdut.c4)=0.9 cross=1 from=64084p to=64935p
.meas tran tq_ar2_85 when v(xdut.ar2)=0.9 cross=1 from=64835p to=65686p
.meas tran tq_br1_85 when v(xdut.br1)=0.9 cross=1 from=64835p to=65686p
.meas tran tq_br2_85 when v(xdut.br2)=0.9 cross=1 from=64835p to=65686p
.meas tran tq_br3_85 when v(xdut.br3)=0.9 cross=1 from=64835p to=65686p
.meas tran tl_s0_85 when v(xdut.s0)=0.9 cross=last from=64835p to=65686p
.meas tran tf_s0_85 when v(xdut.s0)=0.9 cross=1 from=64835p to=65686p
.meas tran tl_s1_85 when v(xdut.s1)=0.9 cross=last from=64835p to=65686p
.meas tran tf_s1_85 when v(xdut.s1)=0.9 cross=1 from=64835p to=65686p
.meas tran tl_s2_85 when v(xdut.s2)=0.9 cross=last from=64835p to=65686p
.meas tran tf_s2_85 when v(xdut.s2)=0.9 cross=1 from=64835p to=65686p
.meas tran tl_s3_85 when v(xdut.s3)=0.9 cross=last from=64835p to=65686p
.meas tran tf_s3_85 when v(xdut.s3)=0.9 cross=1 from=64835p to=65686p
.meas tran tl_c4_85 when v(xdut.c4)=0.9 cross=last from=64835p to=65686p
.meas tran tf_c4_85 when v(xdut.c4)=0.9 cross=1 from=64835p to=65686p
.meas tran tq_ar3_86 when v(xdut.ar3)=0.9 cross=1 from=65586p to=66437p
.meas tran tq_br0_86 when v(xdut.br0)=0.9 cross=1 from=65586p to=66437p
.meas tran tq_br1_86 when v(xdut.br1)=0.9 cross=1 from=65586p to=66437p
.meas tran tq_br2_86 when v(xdut.br2)=0.9 cross=1 from=65586p to=66437p
.meas tran tl_s0_86 when v(xdut.s0)=0.9 cross=last from=65586p to=66437p
.meas tran tf_s0_86 when v(xdut.s0)=0.9 cross=1 from=65586p to=66437p
.meas tran tl_s1_86 when v(xdut.s1)=0.9 cross=last from=65586p to=66437p
.meas tran tf_s1_86 when v(xdut.s1)=0.9 cross=1 from=65586p to=66437p
.meas tran tl_s2_86 when v(xdut.s2)=0.9 cross=last from=65586p to=66437p
.meas tran tf_s2_86 when v(xdut.s2)=0.9 cross=1 from=65586p to=66437p
.meas tran tl_s3_86 when v(xdut.s3)=0.9 cross=last from=65586p to=66437p
.meas tran tf_s3_86 when v(xdut.s3)=0.9 cross=1 from=65586p to=66437p
.meas tran tl_c4_86 when v(xdut.c4)=0.9 cross=last from=65586p to=66437p
.meas tran tf_c4_86 when v(xdut.c4)=0.9 cross=1 from=65586p to=66437p
.meas tran tq_ar0_87 when v(xdut.ar0)=0.9 cross=1 from=66337p to=67188p
.meas tran tq_ar2_87 when v(xdut.ar2)=0.9 cross=1 from=66337p to=67188p
.meas tran tq_br0_87 when v(xdut.br0)=0.9 cross=1 from=66337p to=67188p
.meas tran tl_s0_87 when v(xdut.s0)=0.9 cross=last from=66337p to=67188p
.meas tran tf_s0_87 when v(xdut.s0)=0.9 cross=1 from=66337p to=67188p
.meas tran tl_s1_87 when v(xdut.s1)=0.9 cross=last from=66337p to=67188p
.meas tran tf_s1_87 when v(xdut.s1)=0.9 cross=1 from=66337p to=67188p
.meas tran tl_s2_87 when v(xdut.s2)=0.9 cross=last from=66337p to=67188p
.meas tran tf_s2_87 when v(xdut.s2)=0.9 cross=1 from=66337p to=67188p
.meas tran tl_s3_87 when v(xdut.s3)=0.9 cross=last from=66337p to=67188p
.meas tran tf_s3_87 when v(xdut.s3)=0.9 cross=1 from=66337p to=67188p
.meas tran tl_c4_87 when v(xdut.c4)=0.9 cross=last from=66337p to=67188p
.meas tran tf_c4_87 when v(xdut.c4)=0.9 cross=1 from=66337p to=67188p
.meas tran tq_ar0_88 when v(xdut.ar0)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_ar1_88 when v(xdut.ar1)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_ar2_88 when v(xdut.ar2)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_ar3_88 when v(xdut.ar3)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_br1_88 when v(xdut.br1)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_br2_88 when v(xdut.br2)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_br3_88 when v(xdut.br3)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_cr_88 when v(xdut.cr)=0.9 cross=1 from=67088p to=67939p
.meas tran tl_s0_88 when v(xdut.s0)=0.9 cross=last from=67088p to=67939p
.meas tran tf_s0_88 when v(xdut.s0)=0.9 cross=1 from=67088p to=67939p
.meas tran tl_s1_88 when v(xdut.s1)=0.9 cross=last from=67088p to=67939p
.meas tran tf_s1_88 when v(xdut.s1)=0.9 cross=1 from=67088p to=67939p
.meas tran tl_s2_88 when v(xdut.s2)=0.9 cross=last from=67088p to=67939p
.meas tran tf_s2_88 when v(xdut.s2)=0.9 cross=1 from=67088p to=67939p
.meas tran tl_s3_88 when v(xdut.s3)=0.9 cross=last from=67088p to=67939p
.meas tran tf_s3_88 when v(xdut.s3)=0.9 cross=1 from=67088p to=67939p
.meas tran tl_c4_88 when v(xdut.c4)=0.9 cross=last from=67088p to=67939p
.meas tran tf_c4_88 when v(xdut.c4)=0.9 cross=1 from=67088p to=67939p
.meas tran tq_ar0_89 when v(xdut.ar0)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_ar1_89 when v(xdut.ar1)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_ar2_89 when v(xdut.ar2)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_br1_89 when v(xdut.br1)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_br3_89 when v(xdut.br3)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_cr_89 when v(xdut.cr)=0.9 cross=1 from=67839p to=68690p
.meas tran tl_s0_89 when v(xdut.s0)=0.9 cross=last from=67839p to=68690p
.meas tran tf_s0_89 when v(xdut.s0)=0.9 cross=1 from=67839p to=68690p
.meas tran tl_s1_89 when v(xdut.s1)=0.9 cross=last from=67839p to=68690p
.meas tran tf_s1_89 when v(xdut.s1)=0.9 cross=1 from=67839p to=68690p
.meas tran tl_s2_89 when v(xdut.s2)=0.9 cross=last from=67839p to=68690p
.meas tran tf_s2_89 when v(xdut.s2)=0.9 cross=1 from=67839p to=68690p
.meas tran tl_s3_89 when v(xdut.s3)=0.9 cross=last from=67839p to=68690p
.meas tran tf_s3_89 when v(xdut.s3)=0.9 cross=1 from=67839p to=68690p
.meas tran tl_c4_89 when v(xdut.c4)=0.9 cross=last from=67839p to=68690p
.meas tran tf_c4_89 when v(xdut.c4)=0.9 cross=1 from=67839p to=68690p
.meas tran tq_ar1_90 when v(xdut.ar1)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_ar2_90 when v(xdut.ar2)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_ar3_90 when v(xdut.ar3)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_br0_90 when v(xdut.br0)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_br2_90 when v(xdut.br2)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_cr_90 when v(xdut.cr)=0.9 cross=1 from=68590p to=69441p
.meas tran tl_s0_90 when v(xdut.s0)=0.9 cross=last from=68590p to=69441p
.meas tran tf_s0_90 when v(xdut.s0)=0.9 cross=1 from=68590p to=69441p
.meas tran tl_s1_90 when v(xdut.s1)=0.9 cross=last from=68590p to=69441p
.meas tran tf_s1_90 when v(xdut.s1)=0.9 cross=1 from=68590p to=69441p
.meas tran tl_s2_90 when v(xdut.s2)=0.9 cross=last from=68590p to=69441p
.meas tran tf_s2_90 when v(xdut.s2)=0.9 cross=1 from=68590p to=69441p
.meas tran tl_s3_90 when v(xdut.s3)=0.9 cross=last from=68590p to=69441p
.meas tran tf_s3_90 when v(xdut.s3)=0.9 cross=1 from=68590p to=69441p
.meas tran tl_c4_90 when v(xdut.c4)=0.9 cross=last from=68590p to=69441p
.meas tran tf_c4_90 when v(xdut.c4)=0.9 cross=1 from=68590p to=69441p
.meas tran tq_br1_91 when v(xdut.br1)=0.9 cross=1 from=69341p to=70192p
.meas tran tq_br2_91 when v(xdut.br2)=0.9 cross=1 from=69341p to=70192p
.meas tran tq_cr_91 when v(xdut.cr)=0.9 cross=1 from=69341p to=70192p
.meas tran tl_s0_91 when v(xdut.s0)=0.9 cross=last from=69341p to=70192p
.meas tran tf_s0_91 when v(xdut.s0)=0.9 cross=1 from=69341p to=70192p
.meas tran tl_s1_91 when v(xdut.s1)=0.9 cross=last from=69341p to=70192p
.meas tran tf_s1_91 when v(xdut.s1)=0.9 cross=1 from=69341p to=70192p
.meas tran tl_s2_91 when v(xdut.s2)=0.9 cross=last from=69341p to=70192p
.meas tran tf_s2_91 when v(xdut.s2)=0.9 cross=1 from=69341p to=70192p
.meas tran tl_s3_91 when v(xdut.s3)=0.9 cross=last from=69341p to=70192p
.meas tran tf_s3_91 when v(xdut.s3)=0.9 cross=1 from=69341p to=70192p
.meas tran tl_c4_91 when v(xdut.c4)=0.9 cross=last from=69341p to=70192p
.meas tran tf_c4_91 when v(xdut.c4)=0.9 cross=1 from=69341p to=70192p
.meas tran tq_ar1_92 when v(xdut.ar1)=0.9 cross=1 from=70092p to=70943p
.meas tran tq_ar2_92 when v(xdut.ar2)=0.9 cross=1 from=70092p to=70943p
.meas tran tq_ar3_92 when v(xdut.ar3)=0.9 cross=1 from=70092p to=70943p
.meas tran tq_br0_92 when v(xdut.br0)=0.9 cross=1 from=70092p to=70943p
.meas tran tq_br3_92 when v(xdut.br3)=0.9 cross=1 from=70092p to=70943p
.meas tran tl_s0_92 when v(xdut.s0)=0.9 cross=last from=70092p to=70943p
.meas tran tf_s0_92 when v(xdut.s0)=0.9 cross=1 from=70092p to=70943p
.meas tran tl_s1_92 when v(xdut.s1)=0.9 cross=last from=70092p to=70943p
.meas tran tf_s1_92 when v(xdut.s1)=0.9 cross=1 from=70092p to=70943p
.meas tran tl_s2_92 when v(xdut.s2)=0.9 cross=last from=70092p to=70943p
.meas tran tf_s2_92 when v(xdut.s2)=0.9 cross=1 from=70092p to=70943p
.meas tran tl_s3_92 when v(xdut.s3)=0.9 cross=last from=70092p to=70943p
.meas tran tf_s3_92 when v(xdut.s3)=0.9 cross=1 from=70092p to=70943p
.meas tran tl_c4_92 when v(xdut.c4)=0.9 cross=last from=70092p to=70943p
.meas tran tf_c4_92 when v(xdut.c4)=0.9 cross=1 from=70092p to=70943p
.meas tran tq_ar0_93 when v(xdut.ar0)=0.9 cross=1 from=70843p to=71694p
.meas tran tq_ar1_93 when v(xdut.ar1)=0.9 cross=1 from=70843p to=71694p
.meas tran tq_ar2_93 when v(xdut.ar2)=0.9 cross=1 from=70843p to=71694p
.meas tran tq_cr_93 when v(xdut.cr)=0.9 cross=1 from=70843p to=71694p
.meas tran tl_s0_93 when v(xdut.s0)=0.9 cross=last from=70843p to=71694p
.meas tran tf_s0_93 when v(xdut.s0)=0.9 cross=1 from=70843p to=71694p
.meas tran tl_s1_93 when v(xdut.s1)=0.9 cross=last from=70843p to=71694p
.meas tran tf_s1_93 when v(xdut.s1)=0.9 cross=1 from=70843p to=71694p
.meas tran tl_s2_93 when v(xdut.s2)=0.9 cross=last from=70843p to=71694p
.meas tran tf_s2_93 when v(xdut.s2)=0.9 cross=1 from=70843p to=71694p
.meas tran tl_s3_93 when v(xdut.s3)=0.9 cross=last from=70843p to=71694p
.meas tran tf_s3_93 when v(xdut.s3)=0.9 cross=1 from=70843p to=71694p
.meas tran tl_c4_93 when v(xdut.c4)=0.9 cross=last from=70843p to=71694p
.meas tran tf_c4_93 when v(xdut.c4)=0.9 cross=1 from=70843p to=71694p
.meas tran tq_ar0_94 when v(xdut.ar0)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_ar1_94 when v(xdut.ar1)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_ar3_94 when v(xdut.ar3)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_br0_94 when v(xdut.br0)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_br1_94 when v(xdut.br1)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_br2_94 when v(xdut.br2)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_br3_94 when v(xdut.br3)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_cr_94 when v(xdut.cr)=0.9 cross=1 from=71594p to=72445p
.meas tran tl_s0_94 when v(xdut.s0)=0.9 cross=last from=71594p to=72445p
.meas tran tf_s0_94 when v(xdut.s0)=0.9 cross=1 from=71594p to=72445p
.meas tran tl_s1_94 when v(xdut.s1)=0.9 cross=last from=71594p to=72445p
.meas tran tf_s1_94 when v(xdut.s1)=0.9 cross=1 from=71594p to=72445p
.meas tran tl_s2_94 when v(xdut.s2)=0.9 cross=last from=71594p to=72445p
.meas tran tf_s2_94 when v(xdut.s2)=0.9 cross=1 from=71594p to=72445p
.meas tran tl_s3_94 when v(xdut.s3)=0.9 cross=last from=71594p to=72445p
.meas tran tf_s3_94 when v(xdut.s3)=0.9 cross=1 from=71594p to=72445p
.meas tran tl_c4_94 when v(xdut.c4)=0.9 cross=last from=71594p to=72445p
.meas tran tf_c4_94 when v(xdut.c4)=0.9 cross=1 from=71594p to=72445p
.meas tran tq_ar0_95 when v(xdut.ar0)=0.9 cross=1 from=72345p to=73196p
.meas tran tq_ar3_95 when v(xdut.ar3)=0.9 cross=1 from=72345p to=73196p
.meas tran tq_br1_95 when v(xdut.br1)=0.9 cross=1 from=72345p to=73196p
.meas tran tq_br2_95 when v(xdut.br2)=0.9 cross=1 from=72345p to=73196p
.meas tran tq_cr_95 when v(xdut.cr)=0.9 cross=1 from=72345p to=73196p
.meas tran tl_s0_95 when v(xdut.s0)=0.9 cross=last from=72345p to=73196p
.meas tran tf_s0_95 when v(xdut.s0)=0.9 cross=1 from=72345p to=73196p
.meas tran tl_s1_95 when v(xdut.s1)=0.9 cross=last from=72345p to=73196p
.meas tran tf_s1_95 when v(xdut.s1)=0.9 cross=1 from=72345p to=73196p
.meas tran tl_s2_95 when v(xdut.s2)=0.9 cross=last from=72345p to=73196p
.meas tran tf_s2_95 when v(xdut.s2)=0.9 cross=1 from=72345p to=73196p
.meas tran tl_s3_95 when v(xdut.s3)=0.9 cross=last from=72345p to=73196p
.meas tran tf_s3_95 when v(xdut.s3)=0.9 cross=1 from=72345p to=73196p
.meas tran tl_c4_95 when v(xdut.c4)=0.9 cross=last from=72345p to=73196p
.meas tran tf_c4_95 when v(xdut.c4)=0.9 cross=1 from=72345p to=73196p
.meas tran tq_ar0_96 when v(xdut.ar0)=0.9 cross=1 from=73096p to=73947p
.meas tran tq_ar2_96 when v(xdut.ar2)=0.9 cross=1 from=73096p to=73947p
.meas tran tl_s0_96 when v(xdut.s0)=0.9 cross=last from=73096p to=73947p
.meas tran tf_s0_96 when v(xdut.s0)=0.9 cross=1 from=73096p to=73947p
.meas tran tl_s1_96 when v(xdut.s1)=0.9 cross=last from=73096p to=73947p
.meas tran tf_s1_96 when v(xdut.s1)=0.9 cross=1 from=73096p to=73947p
.meas tran tl_s2_96 when v(xdut.s2)=0.9 cross=last from=73096p to=73947p
.meas tran tf_s2_96 when v(xdut.s2)=0.9 cross=1 from=73096p to=73947p
.meas tran tl_s3_96 when v(xdut.s3)=0.9 cross=last from=73096p to=73947p
.meas tran tf_s3_96 when v(xdut.s3)=0.9 cross=1 from=73096p to=73947p
.meas tran tl_c4_96 when v(xdut.c4)=0.9 cross=last from=73096p to=73947p
.meas tran tf_c4_96 when v(xdut.c4)=0.9 cross=1 from=73096p to=73947p
.meas tran tq_ar0_97 when v(xdut.ar0)=0.9 cross=1 from=73847p to=74698p
.meas tran tq_ar1_97 when v(xdut.ar1)=0.9 cross=1 from=73847p to=74698p
.meas tran tl_s0_97 when v(xdut.s0)=0.9 cross=last from=73847p to=74698p
.meas tran tf_s0_97 when v(xdut.s0)=0.9 cross=1 from=73847p to=74698p
.meas tran tl_s1_97 when v(xdut.s1)=0.9 cross=last from=73847p to=74698p
.meas tran tf_s1_97 when v(xdut.s1)=0.9 cross=1 from=73847p to=74698p
.meas tran tl_s2_97 when v(xdut.s2)=0.9 cross=last from=73847p to=74698p
.meas tran tf_s2_97 when v(xdut.s2)=0.9 cross=1 from=73847p to=74698p
.meas tran tl_s3_97 when v(xdut.s3)=0.9 cross=last from=73847p to=74698p
.meas tran tf_s3_97 when v(xdut.s3)=0.9 cross=1 from=73847p to=74698p
.meas tran tl_c4_97 when v(xdut.c4)=0.9 cross=last from=73847p to=74698p
.meas tran tf_c4_97 when v(xdut.c4)=0.9 cross=1 from=73847p to=74698p
.meas tran tq_ar1_98 when v(xdut.ar1)=0.9 cross=1 from=74598p to=75449p
.meas tran tq_ar2_98 when v(xdut.ar2)=0.9 cross=1 from=74598p to=75449p
.meas tran tq_br0_98 when v(xdut.br0)=0.9 cross=1 from=74598p to=75449p
.meas tran tq_br1_98 when v(xdut.br1)=0.9 cross=1 from=74598p to=75449p
.meas tran tq_br2_98 when v(xdut.br2)=0.9 cross=1 from=74598p to=75449p
.meas tran tl_s0_98 when v(xdut.s0)=0.9 cross=last from=74598p to=75449p
.meas tran tf_s0_98 when v(xdut.s0)=0.9 cross=1 from=74598p to=75449p
.meas tran tl_s1_98 when v(xdut.s1)=0.9 cross=last from=74598p to=75449p
.meas tran tf_s1_98 when v(xdut.s1)=0.9 cross=1 from=74598p to=75449p
.meas tran tl_s2_98 when v(xdut.s2)=0.9 cross=last from=74598p to=75449p
.meas tran tf_s2_98 when v(xdut.s2)=0.9 cross=1 from=74598p to=75449p
.meas tran tl_s3_98 when v(xdut.s3)=0.9 cross=last from=74598p to=75449p
.meas tran tf_s3_98 when v(xdut.s3)=0.9 cross=1 from=74598p to=75449p
.meas tran tl_c4_98 when v(xdut.c4)=0.9 cross=last from=74598p to=75449p
.meas tran tf_c4_98 when v(xdut.c4)=0.9 cross=1 from=74598p to=75449p
.meas tran tq_ar1_99 when v(xdut.ar1)=0.9 cross=1 from=75349p to=76200p
.meas tran tq_ar2_99 when v(xdut.ar2)=0.9 cross=1 from=75349p to=76200p
.meas tran tq_ar3_99 when v(xdut.ar3)=0.9 cross=1 from=75349p to=76200p
.meas tran tq_br0_99 when v(xdut.br0)=0.9 cross=1 from=75349p to=76200p
.meas tran tq_br3_99 when v(xdut.br3)=0.9 cross=1 from=75349p to=76200p
.meas tran tl_s0_99 when v(xdut.s0)=0.9 cross=last from=75349p to=76200p
.meas tran tf_s0_99 when v(xdut.s0)=0.9 cross=1 from=75349p to=76200p
.meas tran tl_s1_99 when v(xdut.s1)=0.9 cross=last from=75349p to=76200p
.meas tran tf_s1_99 when v(xdut.s1)=0.9 cross=1 from=75349p to=76200p
.meas tran tl_s2_99 when v(xdut.s2)=0.9 cross=last from=75349p to=76200p
.meas tran tf_s2_99 when v(xdut.s2)=0.9 cross=1 from=75349p to=76200p
.meas tran tl_s3_99 when v(xdut.s3)=0.9 cross=last from=75349p to=76200p
.meas tran tf_s3_99 when v(xdut.s3)=0.9 cross=1 from=75349p to=76200p
.meas tran tl_c4_99 when v(xdut.c4)=0.9 cross=last from=75349p to=76200p
.meas tran tf_c4_99 when v(xdut.c4)=0.9 cross=1 from=75349p to=76200p
.meas tran tq_ar0_100 when v(xdut.ar0)=0.9 cross=1 from=76100p to=76951p
.meas tran tq_br1_100 when v(xdut.br1)=0.9 cross=1 from=76100p to=76951p
.meas tran tl_s0_100 when v(xdut.s0)=0.9 cross=last from=76100p to=76951p
.meas tran tf_s0_100 when v(xdut.s0)=0.9 cross=1 from=76100p to=76951p
.meas tran tl_s1_100 when v(xdut.s1)=0.9 cross=last from=76100p to=76951p
.meas tran tf_s1_100 when v(xdut.s1)=0.9 cross=1 from=76100p to=76951p
.meas tran tl_s2_100 when v(xdut.s2)=0.9 cross=last from=76100p to=76951p
.meas tran tf_s2_100 when v(xdut.s2)=0.9 cross=1 from=76100p to=76951p
.meas tran tl_s3_100 when v(xdut.s3)=0.9 cross=last from=76100p to=76951p
.meas tran tf_s3_100 when v(xdut.s3)=0.9 cross=1 from=76100p to=76951p
.meas tran tl_c4_100 when v(xdut.c4)=0.9 cross=last from=76100p to=76951p
.meas tran tf_c4_100 when v(xdut.c4)=0.9 cross=1 from=76100p to=76951p
.meas tran tq_ar1_101 when v(xdut.ar1)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_ar2_101 when v(xdut.ar2)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_br0_101 when v(xdut.br0)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_br1_101 when v(xdut.br1)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_br3_101 when v(xdut.br3)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_cr_101 when v(xdut.cr)=0.9 cross=1 from=76851p to=77702p
.meas tran tl_s0_101 when v(xdut.s0)=0.9 cross=last from=76851p to=77702p
.meas tran tf_s0_101 when v(xdut.s0)=0.9 cross=1 from=76851p to=77702p
.meas tran tl_s1_101 when v(xdut.s1)=0.9 cross=last from=76851p to=77702p
.meas tran tf_s1_101 when v(xdut.s1)=0.9 cross=1 from=76851p to=77702p
.meas tran tl_s2_101 when v(xdut.s2)=0.9 cross=last from=76851p to=77702p
.meas tran tf_s2_101 when v(xdut.s2)=0.9 cross=1 from=76851p to=77702p
.meas tran tl_s3_101 when v(xdut.s3)=0.9 cross=last from=76851p to=77702p
.meas tran tf_s3_101 when v(xdut.s3)=0.9 cross=1 from=76851p to=77702p
.meas tran tl_c4_101 when v(xdut.c4)=0.9 cross=last from=76851p to=77702p
.meas tran tf_c4_101 when v(xdut.c4)=0.9 cross=1 from=76851p to=77702p
.meas tran tq_ar3_102 when v(xdut.ar3)=0.9 cross=1 from=77602p to=78453p
.meas tran tq_br0_102 when v(xdut.br0)=0.9 cross=1 from=77602p to=78453p
.meas tran tq_br1_102 when v(xdut.br1)=0.9 cross=1 from=77602p to=78453p
.meas tran tq_cr_102 when v(xdut.cr)=0.9 cross=1 from=77602p to=78453p
.meas tran tl_s0_102 when v(xdut.s0)=0.9 cross=last from=77602p to=78453p
.meas tran tf_s0_102 when v(xdut.s0)=0.9 cross=1 from=77602p to=78453p
.meas tran tl_s1_102 when v(xdut.s1)=0.9 cross=last from=77602p to=78453p
.meas tran tf_s1_102 when v(xdut.s1)=0.9 cross=1 from=77602p to=78453p
.meas tran tl_s2_102 when v(xdut.s2)=0.9 cross=last from=77602p to=78453p
.meas tran tf_s2_102 when v(xdut.s2)=0.9 cross=1 from=77602p to=78453p
.meas tran tl_s3_102 when v(xdut.s3)=0.9 cross=last from=77602p to=78453p
.meas tran tf_s3_102 when v(xdut.s3)=0.9 cross=1 from=77602p to=78453p
.meas tran tl_c4_102 when v(xdut.c4)=0.9 cross=last from=77602p to=78453p
.meas tran tf_c4_102 when v(xdut.c4)=0.9 cross=1 from=77602p to=78453p
.meas tran tq_ar0_103 when v(xdut.ar0)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_ar1_103 when v(xdut.ar1)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_ar2_103 when v(xdut.ar2)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_br0_103 when v(xdut.br0)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_br1_103 when v(xdut.br1)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_br3_103 when v(xdut.br3)=0.9 cross=1 from=78353p to=79204p
.meas tran tl_s0_103 when v(xdut.s0)=0.9 cross=last from=78353p to=79204p
.meas tran tf_s0_103 when v(xdut.s0)=0.9 cross=1 from=78353p to=79204p
.meas tran tl_s1_103 when v(xdut.s1)=0.9 cross=last from=78353p to=79204p
.meas tran tf_s1_103 when v(xdut.s1)=0.9 cross=1 from=78353p to=79204p
.meas tran tl_s2_103 when v(xdut.s2)=0.9 cross=last from=78353p to=79204p
.meas tran tf_s2_103 when v(xdut.s2)=0.9 cross=1 from=78353p to=79204p
.meas tran tl_s3_103 when v(xdut.s3)=0.9 cross=last from=78353p to=79204p
.meas tran tf_s3_103 when v(xdut.s3)=0.9 cross=1 from=78353p to=79204p
.meas tran tl_c4_103 when v(xdut.c4)=0.9 cross=last from=78353p to=79204p
.meas tran tf_c4_103 when v(xdut.c4)=0.9 cross=1 from=78353p to=79204p
.meas tran tq_ar1_104 when v(xdut.ar1)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_ar2_104 when v(xdut.ar2)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_ar3_104 when v(xdut.ar3)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_br0_104 when v(xdut.br0)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_br1_104 when v(xdut.br1)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_br2_104 when v(xdut.br2)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_cr_104 when v(xdut.cr)=0.9 cross=1 from=79104p to=79955p
.meas tran tl_s0_104 when v(xdut.s0)=0.9 cross=last from=79104p to=79955p
.meas tran tf_s0_104 when v(xdut.s0)=0.9 cross=1 from=79104p to=79955p
.meas tran tl_s1_104 when v(xdut.s1)=0.9 cross=last from=79104p to=79955p
.meas tran tf_s1_104 when v(xdut.s1)=0.9 cross=1 from=79104p to=79955p
.meas tran tl_s2_104 when v(xdut.s2)=0.9 cross=last from=79104p to=79955p
.meas tran tf_s2_104 when v(xdut.s2)=0.9 cross=1 from=79104p to=79955p
.meas tran tl_s3_104 when v(xdut.s3)=0.9 cross=last from=79104p to=79955p
.meas tran tf_s3_104 when v(xdut.s3)=0.9 cross=1 from=79104p to=79955p
.meas tran tl_c4_104 when v(xdut.c4)=0.9 cross=last from=79104p to=79955p
.meas tran tf_c4_104 when v(xdut.c4)=0.9 cross=1 from=79104p to=79955p
.meas tran tq_ar0_105 when v(xdut.ar0)=0.9 cross=1 from=79855p to=80706p
.meas tran tq_ar1_105 when v(xdut.ar1)=0.9 cross=1 from=79855p to=80706p
.meas tran tq_ar2_105 when v(xdut.ar2)=0.9 cross=1 from=79855p to=80706p
.meas tran tq_br0_105 when v(xdut.br0)=0.9 cross=1 from=79855p to=80706p
.meas tran tq_br1_105 when v(xdut.br1)=0.9 cross=1 from=79855p to=80706p
.meas tran tl_s0_105 when v(xdut.s0)=0.9 cross=last from=79855p to=80706p
.meas tran tf_s0_105 when v(xdut.s0)=0.9 cross=1 from=79855p to=80706p
.meas tran tl_s1_105 when v(xdut.s1)=0.9 cross=last from=79855p to=80706p
.meas tran tf_s1_105 when v(xdut.s1)=0.9 cross=1 from=79855p to=80706p
.meas tran tl_s2_105 when v(xdut.s2)=0.9 cross=last from=79855p to=80706p
.meas tran tf_s2_105 when v(xdut.s2)=0.9 cross=1 from=79855p to=80706p
.meas tran tl_s3_105 when v(xdut.s3)=0.9 cross=last from=79855p to=80706p
.meas tran tf_s3_105 when v(xdut.s3)=0.9 cross=1 from=79855p to=80706p
.meas tran tl_c4_105 when v(xdut.c4)=0.9 cross=last from=79855p to=80706p
.meas tran tf_c4_105 when v(xdut.c4)=0.9 cross=1 from=79855p to=80706p
.meas tran tq_br0_106 when v(xdut.br0)=0.9 cross=1 from=80606p to=81457p
.meas tran tq_cr_106 when v(xdut.cr)=0.9 cross=1 from=80606p to=81457p
.meas tran tl_s0_106 when v(xdut.s0)=0.9 cross=last from=80606p to=81457p
.meas tran tf_s0_106 when v(xdut.s0)=0.9 cross=1 from=80606p to=81457p
.meas tran tl_s1_106 when v(xdut.s1)=0.9 cross=last from=80606p to=81457p
.meas tran tf_s1_106 when v(xdut.s1)=0.9 cross=1 from=80606p to=81457p
.meas tran tl_s2_106 when v(xdut.s2)=0.9 cross=last from=80606p to=81457p
.meas tran tf_s2_106 when v(xdut.s2)=0.9 cross=1 from=80606p to=81457p
.meas tran tl_s3_106 when v(xdut.s3)=0.9 cross=last from=80606p to=81457p
.meas tran tf_s3_106 when v(xdut.s3)=0.9 cross=1 from=80606p to=81457p
.meas tran tl_c4_106 when v(xdut.c4)=0.9 cross=last from=80606p to=81457p
.meas tran tf_c4_106 when v(xdut.c4)=0.9 cross=1 from=80606p to=81457p
.meas tran tq_ar0_107 when v(xdut.ar0)=0.9 cross=1 from=81357p to=82208p
.meas tran tq_ar1_107 when v(xdut.ar1)=0.9 cross=1 from=81357p to=82208p
.meas tran tq_ar3_107 when v(xdut.ar3)=0.9 cross=1 from=81357p to=82208p
.meas tran tq_br0_107 when v(xdut.br0)=0.9 cross=1 from=81357p to=82208p
.meas tran tq_br2_107 when v(xdut.br2)=0.9 cross=1 from=81357p to=82208p
.meas tran tl_s0_107 when v(xdut.s0)=0.9 cross=last from=81357p to=82208p
.meas tran tf_s0_107 when v(xdut.s0)=0.9 cross=1 from=81357p to=82208p
.meas tran tl_s1_107 when v(xdut.s1)=0.9 cross=last from=81357p to=82208p
.meas tran tf_s1_107 when v(xdut.s1)=0.9 cross=1 from=81357p to=82208p
.meas tran tl_s2_107 when v(xdut.s2)=0.9 cross=last from=81357p to=82208p
.meas tran tf_s2_107 when v(xdut.s2)=0.9 cross=1 from=81357p to=82208p
.meas tran tl_s3_107 when v(xdut.s3)=0.9 cross=last from=81357p to=82208p
.meas tran tf_s3_107 when v(xdut.s3)=0.9 cross=1 from=81357p to=82208p
.meas tran tl_c4_107 when v(xdut.c4)=0.9 cross=last from=81357p to=82208p
.meas tran tf_c4_107 when v(xdut.c4)=0.9 cross=1 from=81357p to=82208p
.meas tran tq_ar0_108 when v(xdut.ar0)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_ar1_108 when v(xdut.ar1)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_ar3_108 when v(xdut.ar3)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_br0_108 when v(xdut.br0)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_br3_108 when v(xdut.br3)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_cr_108 when v(xdut.cr)=0.9 cross=1 from=82108p to=82959p
.meas tran tl_s0_108 when v(xdut.s0)=0.9 cross=last from=82108p to=82959p
.meas tran tf_s0_108 when v(xdut.s0)=0.9 cross=1 from=82108p to=82959p
.meas tran tl_s1_108 when v(xdut.s1)=0.9 cross=last from=82108p to=82959p
.meas tran tf_s1_108 when v(xdut.s1)=0.9 cross=1 from=82108p to=82959p
.meas tran tl_s2_108 when v(xdut.s2)=0.9 cross=last from=82108p to=82959p
.meas tran tf_s2_108 when v(xdut.s2)=0.9 cross=1 from=82108p to=82959p
.meas tran tl_s3_108 when v(xdut.s3)=0.9 cross=last from=82108p to=82959p
.meas tran tf_s3_108 when v(xdut.s3)=0.9 cross=1 from=82108p to=82959p
.meas tran tl_c4_108 when v(xdut.c4)=0.9 cross=last from=82108p to=82959p
.meas tran tf_c4_108 when v(xdut.c4)=0.9 cross=1 from=82108p to=82959p
.meas tran tq_ar1_109 when v(xdut.ar1)=0.9 cross=1 from=82859p to=83710p
.meas tran tq_ar2_109 when v(xdut.ar2)=0.9 cross=1 from=82859p to=83710p
.meas tran tq_ar3_109 when v(xdut.ar3)=0.9 cross=1 from=82859p to=83710p
.meas tran tl_s0_109 when v(xdut.s0)=0.9 cross=last from=82859p to=83710p
.meas tran tf_s0_109 when v(xdut.s0)=0.9 cross=1 from=82859p to=83710p
.meas tran tl_s1_109 when v(xdut.s1)=0.9 cross=last from=82859p to=83710p
.meas tran tf_s1_109 when v(xdut.s1)=0.9 cross=1 from=82859p to=83710p
.meas tran tl_s2_109 when v(xdut.s2)=0.9 cross=last from=82859p to=83710p
.meas tran tf_s2_109 when v(xdut.s2)=0.9 cross=1 from=82859p to=83710p
.meas tran tl_s3_109 when v(xdut.s3)=0.9 cross=last from=82859p to=83710p
.meas tran tf_s3_109 when v(xdut.s3)=0.9 cross=1 from=82859p to=83710p
.meas tran tl_c4_109 when v(xdut.c4)=0.9 cross=last from=82859p to=83710p
.meas tran tf_c4_109 when v(xdut.c4)=0.9 cross=1 from=82859p to=83710p
.meas tran tq_ar1_110 when v(xdut.ar1)=0.9 cross=1 from=83610p to=84461p
.meas tran tq_ar2_110 when v(xdut.ar2)=0.9 cross=1 from=83610p to=84461p
.meas tran tq_ar3_110 when v(xdut.ar3)=0.9 cross=1 from=83610p to=84461p
.meas tran tq_br1_110 when v(xdut.br1)=0.9 cross=1 from=83610p to=84461p
.meas tran tl_s0_110 when v(xdut.s0)=0.9 cross=last from=83610p to=84461p
.meas tran tf_s0_110 when v(xdut.s0)=0.9 cross=1 from=83610p to=84461p
.meas tran tl_s1_110 when v(xdut.s1)=0.9 cross=last from=83610p to=84461p
.meas tran tf_s1_110 when v(xdut.s1)=0.9 cross=1 from=83610p to=84461p
.meas tran tl_s2_110 when v(xdut.s2)=0.9 cross=last from=83610p to=84461p
.meas tran tf_s2_110 when v(xdut.s2)=0.9 cross=1 from=83610p to=84461p
.meas tran tl_s3_110 when v(xdut.s3)=0.9 cross=last from=83610p to=84461p
.meas tran tf_s3_110 when v(xdut.s3)=0.9 cross=1 from=83610p to=84461p
.meas tran tl_c4_110 when v(xdut.c4)=0.9 cross=last from=83610p to=84461p
.meas tran tf_c4_110 when v(xdut.c4)=0.9 cross=1 from=83610p to=84461p
.meas tran tq_ar3_111 when v(xdut.ar3)=0.9 cross=1 from=84361p to=85212p
.meas tran tq_br2_111 when v(xdut.br2)=0.9 cross=1 from=84361p to=85212p
.meas tran tq_br3_111 when v(xdut.br3)=0.9 cross=1 from=84361p to=85212p
.meas tran tl_s0_111 when v(xdut.s0)=0.9 cross=last from=84361p to=85212p
.meas tran tf_s0_111 when v(xdut.s0)=0.9 cross=1 from=84361p to=85212p
.meas tran tl_s1_111 when v(xdut.s1)=0.9 cross=last from=84361p to=85212p
.meas tran tf_s1_111 when v(xdut.s1)=0.9 cross=1 from=84361p to=85212p
.meas tran tl_s2_111 when v(xdut.s2)=0.9 cross=last from=84361p to=85212p
.meas tran tf_s2_111 when v(xdut.s2)=0.9 cross=1 from=84361p to=85212p
.meas tran tl_s3_111 when v(xdut.s3)=0.9 cross=last from=84361p to=85212p
.meas tran tf_s3_111 when v(xdut.s3)=0.9 cross=1 from=84361p to=85212p
.meas tran tl_c4_111 when v(xdut.c4)=0.9 cross=last from=84361p to=85212p
.meas tran tf_c4_111 when v(xdut.c4)=0.9 cross=1 from=84361p to=85212p
.meas tran tq_ar1_112 when v(xdut.ar1)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_ar3_112 when v(xdut.ar3)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_br1_112 when v(xdut.br1)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_br2_112 when v(xdut.br2)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_br3_112 when v(xdut.br3)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_cr_112 when v(xdut.cr)=0.9 cross=1 from=85112p to=85963p
.meas tran tl_s0_112 when v(xdut.s0)=0.9 cross=last from=85112p to=85963p
.meas tran tf_s0_112 when v(xdut.s0)=0.9 cross=1 from=85112p to=85963p
.meas tran tl_s1_112 when v(xdut.s1)=0.9 cross=last from=85112p to=85963p
.meas tran tf_s1_112 when v(xdut.s1)=0.9 cross=1 from=85112p to=85963p
.meas tran tl_s2_112 when v(xdut.s2)=0.9 cross=last from=85112p to=85963p
.meas tran tf_s2_112 when v(xdut.s2)=0.9 cross=1 from=85112p to=85963p
.meas tran tl_s3_112 when v(xdut.s3)=0.9 cross=last from=85112p to=85963p
.meas tran tf_s3_112 when v(xdut.s3)=0.9 cross=1 from=85112p to=85963p
.meas tran tl_c4_112 when v(xdut.c4)=0.9 cross=last from=85112p to=85963p
.meas tran tf_c4_112 when v(xdut.c4)=0.9 cross=1 from=85112p to=85963p
.meas tran tq_ar0_113 when v(xdut.ar0)=0.9 cross=1 from=85863p to=86714p
.meas tran tq_ar3_113 when v(xdut.ar3)=0.9 cross=1 from=85863p to=86714p
.meas tran tq_br0_113 when v(xdut.br0)=0.9 cross=1 from=85863p to=86714p
.meas tran tq_br1_113 when v(xdut.br1)=0.9 cross=1 from=85863p to=86714p
.meas tran tq_cr_113 when v(xdut.cr)=0.9 cross=1 from=85863p to=86714p
.meas tran tl_s0_113 when v(xdut.s0)=0.9 cross=last from=85863p to=86714p
.meas tran tf_s0_113 when v(xdut.s0)=0.9 cross=1 from=85863p to=86714p
.meas tran tl_s1_113 when v(xdut.s1)=0.9 cross=last from=85863p to=86714p
.meas tran tf_s1_113 when v(xdut.s1)=0.9 cross=1 from=85863p to=86714p
.meas tran tl_s2_113 when v(xdut.s2)=0.9 cross=last from=85863p to=86714p
.meas tran tf_s2_113 when v(xdut.s2)=0.9 cross=1 from=85863p to=86714p
.meas tran tl_s3_113 when v(xdut.s3)=0.9 cross=last from=85863p to=86714p
.meas tran tf_s3_113 when v(xdut.s3)=0.9 cross=1 from=85863p to=86714p
.meas tran tl_c4_113 when v(xdut.c4)=0.9 cross=last from=85863p to=86714p
.meas tran tf_c4_113 when v(xdut.c4)=0.9 cross=1 from=85863p to=86714p
.meas tran tq_ar2_114 when v(xdut.ar2)=0.9 cross=1 from=86614p to=87465p
.meas tran tq_ar3_114 when v(xdut.ar3)=0.9 cross=1 from=86614p to=87465p
.meas tran tq_br2_114 when v(xdut.br2)=0.9 cross=1 from=86614p to=87465p
.meas tran tq_cr_114 when v(xdut.cr)=0.9 cross=1 from=86614p to=87465p
.meas tran tl_s0_114 when v(xdut.s0)=0.9 cross=last from=86614p to=87465p
.meas tran tf_s0_114 when v(xdut.s0)=0.9 cross=1 from=86614p to=87465p
.meas tran tl_s1_114 when v(xdut.s1)=0.9 cross=last from=86614p to=87465p
.meas tran tf_s1_114 when v(xdut.s1)=0.9 cross=1 from=86614p to=87465p
.meas tran tl_s2_114 when v(xdut.s2)=0.9 cross=last from=86614p to=87465p
.meas tran tf_s2_114 when v(xdut.s2)=0.9 cross=1 from=86614p to=87465p
.meas tran tl_s3_114 when v(xdut.s3)=0.9 cross=last from=86614p to=87465p
.meas tran tf_s3_114 when v(xdut.s3)=0.9 cross=1 from=86614p to=87465p
.meas tran tl_c4_114 when v(xdut.c4)=0.9 cross=last from=86614p to=87465p
.meas tran tf_c4_114 when v(xdut.c4)=0.9 cross=1 from=86614p to=87465p
.meas tran tq_ar0_115 when v(xdut.ar0)=0.9 cross=1 from=87365p to=88216p
.meas tran tq_ar1_115 when v(xdut.ar1)=0.9 cross=1 from=87365p to=88216p
.meas tran tq_br1_115 when v(xdut.br1)=0.9 cross=1 from=87365p to=88216p
.meas tran tq_br2_115 when v(xdut.br2)=0.9 cross=1 from=87365p to=88216p
.meas tran tl_s0_115 when v(xdut.s0)=0.9 cross=last from=87365p to=88216p
.meas tran tf_s0_115 when v(xdut.s0)=0.9 cross=1 from=87365p to=88216p
.meas tran tl_s1_115 when v(xdut.s1)=0.9 cross=last from=87365p to=88216p
.meas tran tf_s1_115 when v(xdut.s1)=0.9 cross=1 from=87365p to=88216p
.meas tran tl_s2_115 when v(xdut.s2)=0.9 cross=last from=87365p to=88216p
.meas tran tf_s2_115 when v(xdut.s2)=0.9 cross=1 from=87365p to=88216p
.meas tran tl_s3_115 when v(xdut.s3)=0.9 cross=last from=87365p to=88216p
.meas tran tf_s3_115 when v(xdut.s3)=0.9 cross=1 from=87365p to=88216p
.meas tran tl_c4_115 when v(xdut.c4)=0.9 cross=last from=87365p to=88216p
.meas tran tf_c4_115 when v(xdut.c4)=0.9 cross=1 from=87365p to=88216p
.meas tran tq_br0_116 when v(xdut.br0)=0.9 cross=1 from=88116p to=88967p
.meas tran tq_br1_116 when v(xdut.br1)=0.9 cross=1 from=88116p to=88967p
.meas tran tl_s0_116 when v(xdut.s0)=0.9 cross=last from=88116p to=88967p
.meas tran tf_s0_116 when v(xdut.s0)=0.9 cross=1 from=88116p to=88967p
.meas tran tl_s1_116 when v(xdut.s1)=0.9 cross=last from=88116p to=88967p
.meas tran tf_s1_116 when v(xdut.s1)=0.9 cross=1 from=88116p to=88967p
.meas tran tl_s2_116 when v(xdut.s2)=0.9 cross=last from=88116p to=88967p
.meas tran tf_s2_116 when v(xdut.s2)=0.9 cross=1 from=88116p to=88967p
.meas tran tl_s3_116 when v(xdut.s3)=0.9 cross=last from=88116p to=88967p
.meas tran tf_s3_116 when v(xdut.s3)=0.9 cross=1 from=88116p to=88967p
.meas tran tl_c4_116 when v(xdut.c4)=0.9 cross=last from=88116p to=88967p
.meas tran tf_c4_116 when v(xdut.c4)=0.9 cross=1 from=88116p to=88967p
.meas tran tq_ar0_117 when v(xdut.ar0)=0.9 cross=1 from=88867p to=89718p
.meas tran tq_br1_117 when v(xdut.br1)=0.9 cross=1 from=88867p to=89718p
.meas tran tq_br3_117 when v(xdut.br3)=0.9 cross=1 from=88867p to=89718p
.meas tran tl_s0_117 when v(xdut.s0)=0.9 cross=last from=88867p to=89718p
.meas tran tf_s0_117 when v(xdut.s0)=0.9 cross=1 from=88867p to=89718p
.meas tran tl_s1_117 when v(xdut.s1)=0.9 cross=last from=88867p to=89718p
.meas tran tf_s1_117 when v(xdut.s1)=0.9 cross=1 from=88867p to=89718p
.meas tran tl_s2_117 when v(xdut.s2)=0.9 cross=last from=88867p to=89718p
.meas tran tf_s2_117 when v(xdut.s2)=0.9 cross=1 from=88867p to=89718p
.meas tran tl_s3_117 when v(xdut.s3)=0.9 cross=last from=88867p to=89718p
.meas tran tf_s3_117 when v(xdut.s3)=0.9 cross=1 from=88867p to=89718p
.meas tran tl_c4_117 when v(xdut.c4)=0.9 cross=last from=88867p to=89718p
.meas tran tf_c4_117 when v(xdut.c4)=0.9 cross=1 from=88867p to=89718p
.meas tran tq_ar1_118 when v(xdut.ar1)=0.9 cross=1 from=89618p to=90469p
.meas tran tq_ar2_118 when v(xdut.ar2)=0.9 cross=1 from=89618p to=90469p
.meas tran tq_ar3_118 when v(xdut.ar3)=0.9 cross=1 from=89618p to=90469p
.meas tran tq_cr_118 when v(xdut.cr)=0.9 cross=1 from=89618p to=90469p
.meas tran tl_s0_118 when v(xdut.s0)=0.9 cross=last from=89618p to=90469p
.meas tran tf_s0_118 when v(xdut.s0)=0.9 cross=1 from=89618p to=90469p
.meas tran tl_s1_118 when v(xdut.s1)=0.9 cross=last from=89618p to=90469p
.meas tran tf_s1_118 when v(xdut.s1)=0.9 cross=1 from=89618p to=90469p
.meas tran tl_s2_118 when v(xdut.s2)=0.9 cross=last from=89618p to=90469p
.meas tran tf_s2_118 when v(xdut.s2)=0.9 cross=1 from=89618p to=90469p
.meas tran tl_s3_118 when v(xdut.s3)=0.9 cross=last from=89618p to=90469p
.meas tran tf_s3_118 when v(xdut.s3)=0.9 cross=1 from=89618p to=90469p
.meas tran tl_c4_118 when v(xdut.c4)=0.9 cross=last from=89618p to=90469p
.meas tran tf_c4_118 when v(xdut.c4)=0.9 cross=1 from=89618p to=90469p
.meas tran tq_ar1_119 when v(xdut.ar1)=0.9 cross=1 from=90369p to=91220p
.meas tran tq_br0_119 when v(xdut.br0)=0.9 cross=1 from=90369p to=91220p
.meas tran tq_br2_119 when v(xdut.br2)=0.9 cross=1 from=90369p to=91220p
.meas tran tq_br3_119 when v(xdut.br3)=0.9 cross=1 from=90369p to=91220p
.meas tran tl_s0_119 when v(xdut.s0)=0.9 cross=last from=90369p to=91220p
.meas tran tf_s0_119 when v(xdut.s0)=0.9 cross=1 from=90369p to=91220p
.meas tran tl_s1_119 when v(xdut.s1)=0.9 cross=last from=90369p to=91220p
.meas tran tf_s1_119 when v(xdut.s1)=0.9 cross=1 from=90369p to=91220p
.meas tran tl_s2_119 when v(xdut.s2)=0.9 cross=last from=90369p to=91220p
.meas tran tf_s2_119 when v(xdut.s2)=0.9 cross=1 from=90369p to=91220p
.meas tran tl_s3_119 when v(xdut.s3)=0.9 cross=last from=90369p to=91220p
.meas tran tf_s3_119 when v(xdut.s3)=0.9 cross=1 from=90369p to=91220p
.meas tran tl_c4_119 when v(xdut.c4)=0.9 cross=last from=90369p to=91220p
.meas tran tf_c4_119 when v(xdut.c4)=0.9 cross=1 from=90369p to=91220p
.end
