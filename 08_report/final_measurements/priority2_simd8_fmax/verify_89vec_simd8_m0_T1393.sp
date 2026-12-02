* verify_89vec_simd8_m0_T1393.sp : Part II simd8 (post), vector every 1393 ps, written by run_simd.py
.include 02_spice/lib/common.sp
.include 02_spice/lib/dff.sp
.include 04_postlayout/simd8_pex.sp
Vdd vdd 0 {SUPPLY}
Va0 a0 0 PWL(0 1.8 12119p 1.8 12169p 0 14905p 0 14955p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 31621p 1.8 31671p 0 33014p 0 33064p 1.8 35800p 1.8 35850p 0 45551p 0 45601p 1.8 46944p 1.8 46994p 0 51123p 0 51173p 1.8 52516p 1.8 52566p 0 55302p 0 55352p 1.8 60874p 1.8 60924p 0 62267p 0 62317p 1.8 65053p 1.8 65103p 0 67839p 0 67889p 1.8 72018p 1.8 72068p 0 73411p 0 73461p 1.8 76197p 1.8 76247p 0 78983p 0 79033p 1.8 84555p 1.8 84605p 0 92913p 0 92963p 1.8 99878p 1.8 99928p 0 101271p 0 101321p 1.8 104057p 1.8 104107p 0 105450p 0 105500p 1.8 106843p 1.8 106893p 0 108236p 0 108286p 1.8 111022p 1.8 111072p 0 112415p 0 112465p 1.8 115201p 1.8 115251p 0 117987p 0 118037p 1.8 122166p 1.8 122216p 0 123559p 0 123609p 1.8)
Va1 a1 0 PWL(0 1.8 12119p 1.8 12169p 0 14905p 0 14955p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 28835p 1.8 28885p 0 31621p 0 31671p 1.8 37193p 1.8 37243p 0 38586p 0 38636p 1.8 44158p 1.8 44208p 0 45551p 0 45601p 1.8 46944p 1.8 46994p 0 48337p 0 48387p 1.8 49730p 1.8 49780p 0 56695p 0 56745p 1.8 58088p 1.8 58138p 0 59481p 0 59531p 1.8 60874p 1.8 60924p 0 63660p 0 63710p 1.8 65053p 1.8 65103p 0 67839p 0 67889p 1.8 69232p 1.8 69282p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 83162p 0 83212p 1.8 84555p 1.8 84605p 0 85948p 0 85998p 1.8 92913p 1.8 92963p 0 94306p 0 94356p 1.8 101271p 1.8 101321p 0 102664p 0 102714p 1.8 105450p 1.8 105500p 0 112415p 0 112465p 1.8 123559p 1.8 123609p 0)
Va2 a2 0 PWL(0 1.8 10726p 1.8 10776p 0 14905p 0 14955p 1.8 16298p 1.8 16348p 0 17691p 0 17741p 1.8 19084p 1.8 19134p 0 21870p 0 21920p 1.8 26049p 1.8 26099p 0 28835p 0 28885p 1.8 30228p 1.8 30278p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 41372p 0 41422p 1.8 45551p 1.8 45601p 0 46944p 0 46994p 1.8 48337p 1.8 48387p 0 51123p 0 51173p 1.8 53909p 1.8 53959p 0 55302p 0 55352p 1.8 56695p 1.8 56745p 0 65053p 0 65103p 1.8 72018p 1.8 72068p 0 76197p 0 76247p 1.8 80376p 1.8 80426p 0 84555p 0 84605p 1.8 87341p 1.8 87391p 0 88734p 0 88784p 1.8 90127p 1.8 90177p 0 91520p 0 91570p 1.8 92913p 1.8 92963p 0 94306p 0 94356p 1.8 95699p 1.8 95749p 0 97092p 0 97142p 1.8 98485p 1.8 98535p 0 99878p 0 99928p 1.8 102664p 1.8 102714p 0 106843p 0 106893p 1.8 108236p 1.8 108286p 0 109629p 0 109679p 1.8 111022p 1.8 111072p 0 115201p 0 115251p 1.8 119380p 1.8 119430p 0 120773p 0 120823p 1.8)
Va3 a3 0 PWL(0 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 12119p 1.8 12169p 0 16298p 0 16348p 1.8 17691p 1.8 17741p 0 19084p 0 19134p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 27442p 1.8 27492p 0 33014p 0 33064p 1.8 38586p 1.8 38636p 0 41372p 0 41422p 1.8 44158p 1.8 44208p 0 45551p 0 45601p 1.8 46944p 1.8 46994p 0 49730p 0 49780p 1.8 52516p 1.8 52566p 0 53909p 0 53959p 1.8 55302p 1.8 55352p 0 58088p 0 58138p 1.8 66446p 1.8 66496p 0 67839p 0 67889p 1.8 76197p 1.8 76247p 0 77590p 0 77640p 1.8 78983p 1.8 79033p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 83162p 0 83212p 1.8 85948p 1.8 85998p 0 88734p 0 88784p 1.8 91520p 1.8 91570p 0 94306p 0 94356p 1.8 97092p 1.8 97142p 0 99878p 0 99928p 1.8 101271p 1.8 101321p 0 102664p 0 102714p 1.8 105450p 1.8 105500p 0 108236p 0 108286p 1.8 109629p 1.8 109679p 0 111022p 0 111072p 1.8 113808p 1.8 113858p 0 116594p 0 116644p 1.8 120773p 1.8 120823p 0 123559p 0 123609p 1.8)
Va4 a4 0 PWL(0 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 23263p 1.8 23313p 0 27442p 0 27492p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 31621p 1.8 31671p 0 38586p 0 38636p 1.8 41372p 1.8 41422p 0 42765p 0 42815p 1.8 44158p 1.8 44208p 0 46944p 0 46994p 1.8 52516p 1.8 52566p 0 53909p 0 53959p 1.8 58088p 1.8 58138p 0 59481p 0 59531p 1.8 60874p 1.8 60924p 0 65053p 0 65103p 1.8 67839p 1.8 67889p 0 69232p 0 69282p 1.8 74804p 1.8 74854p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 83162p 0 83212p 1.8 90127p 1.8 90177p 0 91520p 0 91570p 1.8 92913p 1.8 92963p 0 97092p 0 97142p 1.8 99878p 1.8 99928p 0 102664p 0 102714p 1.8 104057p 1.8 104107p 0 106843p 0 106893p 1.8 108236p 1.8 108286p 0 111022p 0 111072p 1.8 116594p 1.8 116644p 0 117987p 0 118037p 1.8 119380p 1.8 119430p 0 120773p 0 120823p 1.8)
Va5 a5 0 PWL(0 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 23263p 1.8 23313p 0 26049p 0 26099p 1.8 27442p 1.8 27492p 0 31621p 0 31671p 1.8 35800p 1.8 35850p 0 38586p 0 38636p 1.8 41372p 1.8 41422p 0 42765p 0 42815p 1.8 49730p 1.8 49780p 0 52516p 0 52566p 1.8 53909p 1.8 53959p 0 55302p 0 55352p 1.8 56695p 1.8 56745p 0 58088p 0 58138p 1.8 60874p 1.8 60924p 0 69232p 0 69282p 1.8 74804p 1.8 74854p 0 76197p 0 76247p 1.8 77590p 1.8 77640p 0 78983p 0 79033p 1.8 80376p 1.8 80426p 0 83162p 0 83212p 1.8 88734p 1.8 88784p 0 91520p 0 91570p 1.8 92913p 1.8 92963p 0 95699p 0 95749p 1.8 97092p 1.8 97142p 0 101271p 0 101321p 1.8 104057p 1.8 104107p 0 108236p 0 108286p 1.8 111022p 1.8 111072p 0 112415p 0 112465p 1.8 113808p 1.8 113858p 0 116594p 0 116644p 1.8 119380p 1.8 119430p 0)
Va6 a6 0 PWL(0 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 13512p 1.8 13562p 0 14905p 0 14955p 1.8 19084p 1.8 19134p 0 21870p 0 21920p 1.8 23263p 1.8 23313p 0 27442p 0 27492p 1.8 28835p 1.8 28885p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 35800p 0 35850p 1.8 37193p 1.8 37243p 0 41372p 0 41422p 1.8 42765p 1.8 42815p 0 48337p 0 48387p 1.8 49730p 1.8 49780p 0 51123p 0 51173p 1.8 53909p 1.8 53959p 0 56695p 0 56745p 1.8 62267p 1.8 62317p 0 65053p 0 65103p 1.8 69232p 1.8 69282p 0 77590p 0 77640p 1.8 78983p 1.8 79033p 0 80376p 0 80426p 1.8 83162p 1.8 83212p 0 84555p 0 84605p 1.8 85948p 1.8 85998p 0 90127p 0 90177p 1.8 91520p 1.8 91570p 0 99878p 0 99928p 1.8 102664p 1.8 102714p 0 104057p 0 104107p 1.8 106843p 1.8 106893p 0 108236p 0 108286p 1.8 109629p 1.8 109679p 0 115201p 0 115251p 1.8 116594p 1.8 116644p 0 119380p 0 119430p 1.8 120773p 1.8 120823p 0 122166p 0 122216p 1.8 123559p 1.8 123609p 0)
Va7 a7 0 PWL(0 1.8 6547p 1.8 6597p 0 7940p 0 7990p 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 12119p 1.8 12169p 0 13512p 0 13562p 1.8 17691p 1.8 17741p 0 19084p 0 19134p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 23263p 1.8 23313p 0 27442p 0 27492p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 31621p 1.8 31671p 0 34407p 0 34457p 1.8 35800p 1.8 35850p 0 37193p 0 37243p 1.8 39979p 1.8 40029p 0 42765p 0 42815p 1.8 44158p 1.8 44208p 0 46944p 0 46994p 1.8 48337p 1.8 48387p 0 52516p 0 52566p 1.8 55302p 1.8 55352p 0 56695p 0 56745p 1.8 58088p 1.8 58138p 0 60874p 0 60924p 1.8 63660p 1.8 63710p 0 65053p 0 65103p 1.8 66446p 1.8 66496p 0 70625p 0 70675p 1.8 73411p 1.8 73461p 0 74804p 0 74854p 1.8 78983p 1.8 79033p 0 84555p 0 84605p 1.8 85948p 1.8 85998p 0 90127p 0 90177p 1.8 91520p 1.8 91570p 0 92913p 0 92963p 1.8 94306p 1.8 94356p 0 95699p 0 95749p 1.8 101271p 1.8 101321p 0 102664p 0 102714p 1.8 105450p 1.8 105500p 0 106843p 0 106893p 1.8 111022p 1.8 111072p 0 112415p 0 112465p 1.8 113808p 1.8 113858p 0 115201p 0 115251p 1.8 116594p 1.8 116644p 0 119380p 0 119430p 1.8 120773p 1.8 120823p 0 122166p 0 122216p 1.8)
Vb0 b0 0 PWL(0 0 7940p 0 7990p 1.8 9333p 1.8 9383p 0 10726p 0 10776p 1.8 12119p 1.8 12169p 0 16298p 0 16348p 1.8 17691p 1.8 17741p 0 19084p 0 19134p 1.8 20477p 1.8 20527p 0 26049p 0 26099p 1.8 28835p 1.8 28885p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 35800p 0 35850p 1.8 38586p 1.8 38636p 0 42765p 0 42815p 1.8 45551p 1.8 45601p 0 46944p 0 46994p 1.8 51123p 1.8 51173p 0 52516p 0 52566p 1.8 55302p 1.8 55352p 0 60874p 0 60924p 1.8 62267p 1.8 62317p 0 70625p 0 70675p 1.8 74804p 1.8 74854p 0 78983p 0 79033p 1.8 80376p 1.8 80426p 0 84555p 0 84605p 1.8 88734p 1.8 88784p 0 91520p 0 91570p 1.8 94306p 1.8 94356p 0 99878p 0 99928p 1.8 102664p 1.8 102714p 0 106843p 0 106893p 1.8 108236p 1.8 108286p 0 109629p 0 109679p 1.8 113808p 1.8 113858p 0 115201p 0 115251p 1.8 117987p 1.8 118037p 0 119380p 0 119430p 1.8 120773p 1.8 120823p 0 122166p 0 122216p 1.8 123559p 1.8 123609p 0)
Vb1 b1 0 PWL(0 0 9333p 0 9383p 1.8 12119p 1.8 12169p 0 14905p 0 14955p 1.8 20477p 1.8 20527p 0 26049p 0 26099p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 33014p 1.8 33064p 0 35800p 0 35850p 1.8 39979p 1.8 40029p 0 46944p 0 46994p 1.8 49730p 1.8 49780p 0 51123p 0 51173p 1.8 52516p 1.8 52566p 0 55302p 0 55352p 1.8 56695p 1.8 56745p 0 59481p 0 59531p 1.8 60874p 1.8 60924p 0 62267p 0 62317p 1.8 63660p 1.8 63710p 0 67839p 0 67889p 1.8 70625p 1.8 70675p 0 72018p 0 72068p 1.8 73411p 1.8 73461p 0 74804p 0 74854p 1.8 76197p 1.8 76247p 0 77590p 0 77640p 1.8 78983p 1.8 79033p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 85948p 0 85998p 1.8 90127p 1.8 90177p 0 92913p 0 92963p 1.8 94306p 1.8 94356p 0 95699p 0 95749p 1.8 97092p 1.8 97142p 0 101271p 0 101321p 1.8 102664p 1.8 102714p 0 106843p 0 106893p 1.8 109629p 1.8 109679p 0 115201p 0 115251p 1.8 116594p 1.8 116644p 0 117987p 0 118037p 1.8 119380p 1.8 119430p 0)
Vb2 b2 0 PWL(0 0 27442p 0 27492p 1.8 31621p 1.8 31671p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 37193p 0 37243p 1.8 38586p 1.8 38636p 0 39979p 0 40029p 1.8 41372p 1.8 41422p 0 44158p 0 44208p 1.8 45551p 1.8 45601p 0 46944p 0 46994p 1.8 48337p 1.8 48387p 0 49730p 0 49780p 1.8 56695p 1.8 56745p 0 58088p 0 58138p 1.8 59481p 1.8 59531p 0 60874p 0 60924p 1.8 67839p 1.8 67889p 0 69232p 0 69282p 1.8 72018p 1.8 72068p 0 73411p 0 73461p 1.8 77590p 1.8 77640p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 84555p 0 84605p 1.8 85948p 1.8 85998p 0 87341p 0 87391p 1.8 88734p 1.8 88784p 0 91520p 0 91570p 1.8 94306p 1.8 94356p 0 101271p 0 101321p 1.8 104057p 1.8 104107p 0 105450p 0 105500p 1.8 115201p 1.8 115251p 0 120773p 0 120823p 1.8 122166p 1.8 122216p 0 123559p 0 123609p 1.8)
Vb3 b3 0 PWL(0 0 9333p 0 9383p 1.8 10726p 1.8 10776p 0 14905p 0 14955p 1.8 16298p 1.8 16348p 0 17691p 0 17741p 1.8 19084p 1.8 19134p 0 26049p 0 26099p 1.8 27442p 1.8 27492p 0 28835p 0 28885p 1.8 31621p 1.8 31671p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 37193p 0 37243p 1.8 38586p 1.8 38636p 0 42765p 0 42815p 1.8 44158p 1.8 44208p 0 51123p 0 51173p 1.8 53909p 1.8 53959p 0 56695p 0 56745p 1.8 59481p 1.8 59531p 0 60874p 0 60924p 1.8 62267p 1.8 62317p 0 66446p 0 66496p 1.8 67839p 1.8 67889p 0 70625p 0 70675p 1.8 72018p 1.8 72068p 0 74804p 0 74854p 1.8 76197p 1.8 76247p 0 78983p 0 79033p 1.8 80376p 1.8 80426p 0 81769p 0 81819p 1.8 83162p 1.8 83212p 0 85948p 0 85998p 1.8 88734p 1.8 88784p 0 90127p 0 90177p 1.8 97092p 1.8 97142p 0 99878p 0 99928p 1.8 101271p 1.8 101321p 0 102664p 0 102714p 1.8 104057p 1.8 104107p 0 109629p 0 109679p 1.8 111022p 1.8 111072p 0 112415p 0 112465p 1.8 115201p 1.8 115251p 0 116594p 0 116644p 1.8 117987p 1.8 118037p 0 119380p 0 119430p 1.8 120773p 1.8 120823p 0 122166p 0 122216p 1.8)
Vb4 b4 0 PWL(0 0 13512p 0 13562p 1.8 14905p 1.8 14955p 0 19084p 0 19134p 1.8 20477p 1.8 20527p 0 23263p 0 23313p 1.8 28835p 1.8 28885p 0 33014p 0 33064p 1.8 34407p 1.8 34457p 0 35800p 0 35850p 1.8 37193p 1.8 37243p 0 44158p 0 44208p 1.8 45551p 1.8 45601p 0 51123p 0 51173p 1.8 52516p 1.8 52566p 0 56695p 0 56745p 1.8 59481p 1.8 59531p 0 60874p 0 60924p 1.8 62267p 1.8 62317p 0 63660p 0 63710p 1.8 65053p 1.8 65103p 0 70625p 0 70675p 1.8 72018p 1.8 72068p 0 74804p 0 74854p 1.8 76197p 1.8 76247p 0 78983p 0 79033p 1.8 81769p 1.8 81819p 0 84555p 0 84605p 1.8 87341p 1.8 87391p 0 88734p 0 88784p 1.8 95699p 1.8 95749p 0 97092p 0 97142p 1.8 105450p 1.8 105500p 0 112415p 0 112465p 1.8 113808p 1.8 113858p 0 116594p 0 116644p 1.8 120773p 1.8 120823p 0 123559p 0 123609p 1.8)
Vb5 b5 0 PWL(0 0 12119p 0 12169p 1.8 14905p 1.8 14955p 0 17691p 0 17741p 1.8 20477p 1.8 20527p 0 23263p 0 23313p 1.8 26049p 1.8 26099p 0 30228p 0 30278p 1.8 33014p 1.8 33064p 0 34407p 0 34457p 1.8 35800p 1.8 35850p 0 37193p 0 37243p 1.8 38586p 1.8 38636p 0 39979p 0 40029p 1.8 41372p 1.8 41422p 0 45551p 0 45601p 1.8 49730p 1.8 49780p 0 51123p 0 51173p 1.8 52516p 1.8 52566p 0 53909p 0 53959p 1.8 56695p 1.8 56745p 0 59481p 0 59531p 1.8 63660p 1.8 63710p 0 67839p 0 67889p 1.8 73411p 1.8 73461p 0 85948p 0 85998p 1.8 91520p 1.8 91570p 0 94306p 0 94356p 1.8 95699p 1.8 95749p 0 97092p 0 97142p 1.8 101271p 1.8 101321p 0 102664p 0 102714p 1.8 104057p 1.8 104107p 0 111022p 0 111072p 1.8 112415p 1.8 112465p 0 113808p 0 113858p 1.8 116594p 1.8 116644p 0 117987p 0 118037p 1.8 119380p 1.8 119430p 0)
Vb6 b6 0 PWL(0 0 23263p 0 23313p 1.8 26049p 1.8 26099p 0 27442p 0 27492p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 33014p 1.8 33064p 0 34407p 0 34457p 1.8 35800p 1.8 35850p 0 39979p 0 40029p 1.8 42765p 1.8 42815p 0 44158p 0 44208p 1.8 45551p 1.8 45601p 0 55302p 0 55352p 1.8 56695p 1.8 56745p 0 58088p 0 58138p 1.8 59481p 1.8 59531p 0 60874p 0 60924p 1.8 63660p 1.8 63710p 0 65053p 0 65103p 1.8 66446p 1.8 66496p 0 67839p 0 67889p 1.8 69232p 1.8 69282p 0 70625p 0 70675p 1.8 72018p 1.8 72068p 0 73411p 0 73461p 1.8 74804p 1.8 74854p 0 76197p 0 76247p 1.8 77590p 1.8 77640p 0 80376p 0 80426p 1.8 81769p 1.8 81819p 0 83162p 0 83212p 1.8 84555p 1.8 84605p 0 85948p 0 85998p 1.8 94306p 1.8 94356p 0 98485p 0 98535p 1.8 99878p 1.8 99928p 0 104057p 0 104107p 1.8 106843p 1.8 106893p 0 108236p 0 108286p 1.8 111022p 1.8 111072p 0 116594p 0 116644p 1.8 119380p 1.8 119430p 0 120773p 0 120823p 1.8)
Vb7 b7 0 PWL(0 0 6547p 0 6597p 1.8 7940p 1.8 7990p 0 12119p 0 12169p 1.8 13512p 1.8 13562p 0 17691p 0 17741p 1.8 19084p 1.8 19134p 0 23263p 0 23313p 1.8 28835p 1.8 28885p 0 30228p 0 30278p 1.8 33014p 1.8 33064p 0 34407p 0 34457p 1.8 39979p 1.8 40029p 0 42765p 0 42815p 1.8 46944p 1.8 46994p 0 51123p 0 51173p 1.8 55302p 1.8 55352p 0 58088p 0 58138p 1.8 60874p 1.8 60924p 0 62267p 0 62317p 1.8 65053p 1.8 65103p 0 69232p 0 69282p 1.8 70625p 1.8 70675p 0 73411p 0 73461p 1.8 74804p 1.8 74854p 0 76197p 0 76247p 1.8 80376p 1.8 80426p 0 83162p 0 83212p 1.8 85948p 1.8 85998p 0 87341p 0 87391p 1.8 90127p 1.8 90177p 0 91520p 0 91570p 1.8 95699p 1.8 95749p 0 97092p 0 97142p 1.8 99878p 1.8 99928p 0 101271p 0 101321p 1.8 102664p 1.8 102714p 0 105450p 0 105500p 1.8 108236p 1.8 108286p 0 116594p 0 116644p 1.8 117987p 1.8 118037p 0)
Vcin cin 0 PWL(0 0 2368p 0 2418p 1.8 5154p 1.8 5204p 0 10726p 0 10776p 1.8 12119p 1.8 12169p 0 16298p 0 16348p 1.8 17691p 1.8 17741p 0 19084p 0 19134p 1.8 20477p 1.8 20527p 0 21870p 0 21920p 1.8 23263p 1.8 23313p 0 24656p 0 24706p 1.8 26049p 1.8 26099p 0 28835p 0 28885p 1.8 33014p 1.8 33064p 0 45551p 0 45601p 1.8 46944p 1.8 46994p 0 53909p 0 53959p 1.8 58088p 1.8 58138p 0 62267p 0 62317p 1.8 65053p 1.8 65103p 0 70625p 0 70675p 1.8 72018p 1.8 72068p 0 77590p 0 77640p 1.8 78983p 1.8 79033p 0 80376p 0 80426p 1.8 83162p 1.8 83212p 0 88734p 0 88784p 1.8 92913p 1.8 92963p 0 95699p 0 95749p 1.8 98485p 1.8 98535p 0 101271p 0 101321p 1.8 102664p 1.8 102714p 0 104057p 0 104107p 1.8 105450p 1.8 105500p 0 108236p 0 108286p 1.8 111022p 1.8 111072p 0 113808p 0 113858p 1.8 115201p 1.8 115251p 0 120773p 0 120823p 1.8 122166p 1.8 122216p 0)
Vmode mode 0 PWL(0 0)
Xdut a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode s0 s1 s2 s3 s4 s5 s6 s7 c4 c8 vdd 0 simd8_pex
Xls0 s0 ls0 vdd inv wn=10 wp=20
Xls1 s1 ls1 vdd inv wn=10 wp=20
Xls2 s2 ls2 vdd inv wn=10 wp=20
Xls3 s3 ls3 vdd inv wn=10 wp=20
Xls4 s4 ls4 vdd inv wn=10 wp=20
Xls5 s5 ls5 vdd inv wn=10 wp=20
Xls6 s6 ls6 vdd inv wn=10 wp=20
Xls7 s7 ls7 vdd inv wn=10 wp=20
Xlc4 c4 lc4 vdd inv wn=10 wp=20
Xlc8 c8 lc8 vdd inv wn=10 wp=20
.tran 1p 125316p 0 2p
.meas tran v_s0_0 find v(s0) at=2323.35p
.meas tran v_s1_0 find v(s1) at=2323.35p
.meas tran v_s2_0 find v(s2) at=2323.35p
.meas tran v_s3_0 find v(s3) at=2323.35p
.meas tran v_s4_0 find v(s4) at=2323.35p
.meas tran v_s5_0 find v(s5) at=2323.35p
.meas tran v_s6_0 find v(s6) at=2323.35p
.meas tran v_s7_0 find v(s7) at=2323.35p
.meas tran v_c4_0 find v(c4) at=2323.35p
.meas tran v_c8_0 find v(c8) at=2323.35p
.meas tran v_s0_1 find v(s0) at=3716.35p
.meas tran v_s1_1 find v(s1) at=3716.35p
.meas tran v_s2_1 find v(s2) at=3716.35p
.meas tran v_s3_1 find v(s3) at=3716.35p
.meas tran v_s4_1 find v(s4) at=3716.35p
.meas tran v_s5_1 find v(s5) at=3716.35p
.meas tran v_s6_1 find v(s6) at=3716.35p
.meas tran v_s7_1 find v(s7) at=3716.35p
.meas tran v_c4_1 find v(c4) at=3716.35p
.meas tran v_c8_1 find v(c8) at=3716.35p
.meas tran tl_s0_1 when v(s0)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s1_1 when v(s1)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s2_1 when v(s2)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s3_1 when v(s3)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s4_1 when v(s4)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s5_1 when v(s5)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s6_1 when v(s6)=0.9 cross=last from=2393p to=3786p
.meas tran tl_s7_1 when v(s7)=0.9 cross=last from=2393p to=3786p
.meas tran tl_c4_1 when v(c4)=0.9 cross=last from=2393p to=3786p
.meas tran tl_c8_1 when v(c8)=0.9 cross=last from=2393p to=3786p
.meas tran v_s0_2 find v(s0) at=5109.35p
.meas tran v_s1_2 find v(s1) at=5109.35p
.meas tran v_s2_2 find v(s2) at=5109.35p
.meas tran v_s3_2 find v(s3) at=5109.35p
.meas tran v_s4_2 find v(s4) at=5109.35p
.meas tran v_s5_2 find v(s5) at=5109.35p
.meas tran v_s6_2 find v(s6) at=5109.35p
.meas tran v_s7_2 find v(s7) at=5109.35p
.meas tran v_c4_2 find v(c4) at=5109.35p
.meas tran v_c8_2 find v(c8) at=5109.35p
.meas tran tl_s0_2 when v(s0)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s1_2 when v(s1)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s2_2 when v(s2)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s3_2 when v(s3)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s4_2 when v(s4)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s5_2 when v(s5)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s6_2 when v(s6)=0.9 cross=last from=3786p to=5179p
.meas tran tl_s7_2 when v(s7)=0.9 cross=last from=3786p to=5179p
.meas tran tl_c4_2 when v(c4)=0.9 cross=last from=3786p to=5179p
.meas tran tl_c8_2 when v(c8)=0.9 cross=last from=3786p to=5179p
.meas tran v_s0_3 find v(s0) at=6502.35p
.meas tran v_s1_3 find v(s1) at=6502.35p
.meas tran v_s2_3 find v(s2) at=6502.35p
.meas tran v_s3_3 find v(s3) at=6502.35p
.meas tran v_s4_3 find v(s4) at=6502.35p
.meas tran v_s5_3 find v(s5) at=6502.35p
.meas tran v_s6_3 find v(s6) at=6502.35p
.meas tran v_s7_3 find v(s7) at=6502.35p
.meas tran v_c4_3 find v(c4) at=6502.35p
.meas tran v_c8_3 find v(c8) at=6502.35p
.meas tran tl_s0_3 when v(s0)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s1_3 when v(s1)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s2_3 when v(s2)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s3_3 when v(s3)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s4_3 when v(s4)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s5_3 when v(s5)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s6_3 when v(s6)=0.9 cross=last from=5179p to=6572p
.meas tran tl_s7_3 when v(s7)=0.9 cross=last from=5179p to=6572p
.meas tran tl_c4_3 when v(c4)=0.9 cross=last from=5179p to=6572p
.meas tran tl_c8_3 when v(c8)=0.9 cross=last from=5179p to=6572p
.meas tran v_s0_4 find v(s0) at=7895.35p
.meas tran v_s1_4 find v(s1) at=7895.35p
.meas tran v_s2_4 find v(s2) at=7895.35p
.meas tran v_s3_4 find v(s3) at=7895.35p
.meas tran v_s4_4 find v(s4) at=7895.35p
.meas tran v_s5_4 find v(s5) at=7895.35p
.meas tran v_s6_4 find v(s6) at=7895.35p
.meas tran v_s7_4 find v(s7) at=7895.35p
.meas tran v_c4_4 find v(c4) at=7895.35p
.meas tran v_c8_4 find v(c8) at=7895.35p
.meas tran tl_s0_4 when v(s0)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s1_4 when v(s1)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s2_4 when v(s2)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s3_4 when v(s3)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s4_4 when v(s4)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s5_4 when v(s5)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s6_4 when v(s6)=0.9 cross=last from=6572p to=7965p
.meas tran tl_s7_4 when v(s7)=0.9 cross=last from=6572p to=7965p
.meas tran tl_c4_4 when v(c4)=0.9 cross=last from=6572p to=7965p
.meas tran tl_c8_4 when v(c8)=0.9 cross=last from=6572p to=7965p
.meas tran v_s0_5 find v(s0) at=9288.35p
.meas tran v_s1_5 find v(s1) at=9288.35p
.meas tran v_s2_5 find v(s2) at=9288.35p
.meas tran v_s3_5 find v(s3) at=9288.35p
.meas tran v_s4_5 find v(s4) at=9288.35p
.meas tran v_s5_5 find v(s5) at=9288.35p
.meas tran v_s6_5 find v(s6) at=9288.35p
.meas tran v_s7_5 find v(s7) at=9288.35p
.meas tran v_c4_5 find v(c4) at=9288.35p
.meas tran v_c8_5 find v(c8) at=9288.35p
.meas tran tl_s0_5 when v(s0)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s1_5 when v(s1)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s2_5 when v(s2)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s3_5 when v(s3)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s4_5 when v(s4)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s5_5 when v(s5)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s6_5 when v(s6)=0.9 cross=last from=7965p to=9358p
.meas tran tl_s7_5 when v(s7)=0.9 cross=last from=7965p to=9358p
.meas tran tl_c4_5 when v(c4)=0.9 cross=last from=7965p to=9358p
.meas tran tl_c8_5 when v(c8)=0.9 cross=last from=7965p to=9358p
.meas tran v_s0_6 find v(s0) at=10681.4p
.meas tran v_s1_6 find v(s1) at=10681.4p
.meas tran v_s2_6 find v(s2) at=10681.4p
.meas tran v_s3_6 find v(s3) at=10681.4p
.meas tran v_s4_6 find v(s4) at=10681.4p
.meas tran v_s5_6 find v(s5) at=10681.4p
.meas tran v_s6_6 find v(s6) at=10681.4p
.meas tran v_s7_6 find v(s7) at=10681.4p
.meas tran v_c4_6 find v(c4) at=10681.4p
.meas tran v_c8_6 find v(c8) at=10681.4p
.meas tran tl_s0_6 when v(s0)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s1_6 when v(s1)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s2_6 when v(s2)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s3_6 when v(s3)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s4_6 when v(s4)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s5_6 when v(s5)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s6_6 when v(s6)=0.9 cross=last from=9358p to=10751p
.meas tran tl_s7_6 when v(s7)=0.9 cross=last from=9358p to=10751p
.meas tran tl_c4_6 when v(c4)=0.9 cross=last from=9358p to=10751p
.meas tran tl_c8_6 when v(c8)=0.9 cross=last from=9358p to=10751p
.meas tran v_s0_7 find v(s0) at=12074.4p
.meas tran v_s1_7 find v(s1) at=12074.4p
.meas tran v_s2_7 find v(s2) at=12074.4p
.meas tran v_s3_7 find v(s3) at=12074.4p
.meas tran v_s4_7 find v(s4) at=12074.4p
.meas tran v_s5_7 find v(s5) at=12074.4p
.meas tran v_s6_7 find v(s6) at=12074.4p
.meas tran v_s7_7 find v(s7) at=12074.4p
.meas tran v_c4_7 find v(c4) at=12074.4p
.meas tran v_c8_7 find v(c8) at=12074.4p
.meas tran tl_s0_7 when v(s0)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s1_7 when v(s1)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s2_7 when v(s2)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s3_7 when v(s3)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s4_7 when v(s4)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s5_7 when v(s5)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s6_7 when v(s6)=0.9 cross=last from=10751p to=12144p
.meas tran tl_s7_7 when v(s7)=0.9 cross=last from=10751p to=12144p
.meas tran tl_c4_7 when v(c4)=0.9 cross=last from=10751p to=12144p
.meas tran tl_c8_7 when v(c8)=0.9 cross=last from=10751p to=12144p
.meas tran v_s0_8 find v(s0) at=13467.4p
.meas tran v_s1_8 find v(s1) at=13467.4p
.meas tran v_s2_8 find v(s2) at=13467.4p
.meas tran v_s3_8 find v(s3) at=13467.4p
.meas tran v_s4_8 find v(s4) at=13467.4p
.meas tran v_s5_8 find v(s5) at=13467.4p
.meas tran v_s6_8 find v(s6) at=13467.4p
.meas tran v_s7_8 find v(s7) at=13467.4p
.meas tran v_c4_8 find v(c4) at=13467.4p
.meas tran v_c8_8 find v(c8) at=13467.4p
.meas tran tl_s0_8 when v(s0)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s1_8 when v(s1)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s2_8 when v(s2)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s3_8 when v(s3)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s4_8 when v(s4)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s5_8 when v(s5)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s6_8 when v(s6)=0.9 cross=last from=12144p to=13537p
.meas tran tl_s7_8 when v(s7)=0.9 cross=last from=12144p to=13537p
.meas tran tl_c4_8 when v(c4)=0.9 cross=last from=12144p to=13537p
.meas tran tl_c8_8 when v(c8)=0.9 cross=last from=12144p to=13537p
.meas tran v_s0_9 find v(s0) at=14860.4p
.meas tran v_s1_9 find v(s1) at=14860.4p
.meas tran v_s2_9 find v(s2) at=14860.4p
.meas tran v_s3_9 find v(s3) at=14860.4p
.meas tran v_s4_9 find v(s4) at=14860.4p
.meas tran v_s5_9 find v(s5) at=14860.4p
.meas tran v_s6_9 find v(s6) at=14860.4p
.meas tran v_s7_9 find v(s7) at=14860.4p
.meas tran v_c4_9 find v(c4) at=14860.4p
.meas tran v_c8_9 find v(c8) at=14860.4p
.meas tran tl_s0_9 when v(s0)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s1_9 when v(s1)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s2_9 when v(s2)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s3_9 when v(s3)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s4_9 when v(s4)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s5_9 when v(s5)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s6_9 when v(s6)=0.9 cross=last from=13537p to=14930p
.meas tran tl_s7_9 when v(s7)=0.9 cross=last from=13537p to=14930p
.meas tran tl_c4_9 when v(c4)=0.9 cross=last from=13537p to=14930p
.meas tran tl_c8_9 when v(c8)=0.9 cross=last from=13537p to=14930p
.meas tran v_s0_10 find v(s0) at=16253.4p
.meas tran v_s1_10 find v(s1) at=16253.4p
.meas tran v_s2_10 find v(s2) at=16253.4p
.meas tran v_s3_10 find v(s3) at=16253.4p
.meas tran v_s4_10 find v(s4) at=16253.4p
.meas tran v_s5_10 find v(s5) at=16253.4p
.meas tran v_s6_10 find v(s6) at=16253.4p
.meas tran v_s7_10 find v(s7) at=16253.4p
.meas tran v_c4_10 find v(c4) at=16253.4p
.meas tran v_c8_10 find v(c8) at=16253.4p
.meas tran tl_s0_10 when v(s0)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s1_10 when v(s1)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s2_10 when v(s2)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s3_10 when v(s3)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s4_10 when v(s4)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s5_10 when v(s5)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s6_10 when v(s6)=0.9 cross=last from=14930p to=16323p
.meas tran tl_s7_10 when v(s7)=0.9 cross=last from=14930p to=16323p
.meas tran tl_c4_10 when v(c4)=0.9 cross=last from=14930p to=16323p
.meas tran tl_c8_10 when v(c8)=0.9 cross=last from=14930p to=16323p
.meas tran v_s0_11 find v(s0) at=17646.3p
.meas tran v_s1_11 find v(s1) at=17646.3p
.meas tran v_s2_11 find v(s2) at=17646.3p
.meas tran v_s3_11 find v(s3) at=17646.3p
.meas tran v_s4_11 find v(s4) at=17646.3p
.meas tran v_s5_11 find v(s5) at=17646.3p
.meas tran v_s6_11 find v(s6) at=17646.3p
.meas tran v_s7_11 find v(s7) at=17646.3p
.meas tran v_c4_11 find v(c4) at=17646.3p
.meas tran v_c8_11 find v(c8) at=17646.3p
.meas tran tl_s0_11 when v(s0)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s1_11 when v(s1)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s2_11 when v(s2)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s3_11 when v(s3)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s4_11 when v(s4)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s5_11 when v(s5)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s6_11 when v(s6)=0.9 cross=last from=16323p to=17716p
.meas tran tl_s7_11 when v(s7)=0.9 cross=last from=16323p to=17716p
.meas tran tl_c4_11 when v(c4)=0.9 cross=last from=16323p to=17716p
.meas tran tl_c8_11 when v(c8)=0.9 cross=last from=16323p to=17716p
.meas tran v_s0_12 find v(s0) at=19039.3p
.meas tran v_s1_12 find v(s1) at=19039.3p
.meas tran v_s2_12 find v(s2) at=19039.3p
.meas tran v_s3_12 find v(s3) at=19039.3p
.meas tran v_s4_12 find v(s4) at=19039.3p
.meas tran v_s5_12 find v(s5) at=19039.3p
.meas tran v_s6_12 find v(s6) at=19039.3p
.meas tran v_s7_12 find v(s7) at=19039.3p
.meas tran v_c4_12 find v(c4) at=19039.3p
.meas tran v_c8_12 find v(c8) at=19039.3p
.meas tran tl_s0_12 when v(s0)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s1_12 when v(s1)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s2_12 when v(s2)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s3_12 when v(s3)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s4_12 when v(s4)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s5_12 when v(s5)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s6_12 when v(s6)=0.9 cross=last from=17716p to=19109p
.meas tran tl_s7_12 when v(s7)=0.9 cross=last from=17716p to=19109p
.meas tran tl_c4_12 when v(c4)=0.9 cross=last from=17716p to=19109p
.meas tran tl_c8_12 when v(c8)=0.9 cross=last from=17716p to=19109p
.meas tran v_s0_13 find v(s0) at=20432.3p
.meas tran v_s1_13 find v(s1) at=20432.3p
.meas tran v_s2_13 find v(s2) at=20432.3p
.meas tran v_s3_13 find v(s3) at=20432.3p
.meas tran v_s4_13 find v(s4) at=20432.3p
.meas tran v_s5_13 find v(s5) at=20432.3p
.meas tran v_s6_13 find v(s6) at=20432.3p
.meas tran v_s7_13 find v(s7) at=20432.3p
.meas tran v_c4_13 find v(c4) at=20432.3p
.meas tran v_c8_13 find v(c8) at=20432.3p
.meas tran tl_s0_13 when v(s0)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s1_13 when v(s1)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s2_13 when v(s2)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s3_13 when v(s3)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s4_13 when v(s4)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s5_13 when v(s5)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s6_13 when v(s6)=0.9 cross=last from=19109p to=20502p
.meas tran tl_s7_13 when v(s7)=0.9 cross=last from=19109p to=20502p
.meas tran tl_c4_13 when v(c4)=0.9 cross=last from=19109p to=20502p
.meas tran tl_c8_13 when v(c8)=0.9 cross=last from=19109p to=20502p
.meas tran v_s0_14 find v(s0) at=21825.3p
.meas tran v_s1_14 find v(s1) at=21825.3p
.meas tran v_s2_14 find v(s2) at=21825.3p
.meas tran v_s3_14 find v(s3) at=21825.3p
.meas tran v_s4_14 find v(s4) at=21825.3p
.meas tran v_s5_14 find v(s5) at=21825.3p
.meas tran v_s6_14 find v(s6) at=21825.3p
.meas tran v_s7_14 find v(s7) at=21825.3p
.meas tran v_c4_14 find v(c4) at=21825.3p
.meas tran v_c8_14 find v(c8) at=21825.3p
.meas tran tl_s0_14 when v(s0)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s1_14 when v(s1)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s2_14 when v(s2)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s3_14 when v(s3)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s4_14 when v(s4)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s5_14 when v(s5)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s6_14 when v(s6)=0.9 cross=last from=20502p to=21895p
.meas tran tl_s7_14 when v(s7)=0.9 cross=last from=20502p to=21895p
.meas tran tl_c4_14 when v(c4)=0.9 cross=last from=20502p to=21895p
.meas tran tl_c8_14 when v(c8)=0.9 cross=last from=20502p to=21895p
.meas tran v_s0_15 find v(s0) at=23218.3p
.meas tran v_s1_15 find v(s1) at=23218.3p
.meas tran v_s2_15 find v(s2) at=23218.3p
.meas tran v_s3_15 find v(s3) at=23218.3p
.meas tran v_s4_15 find v(s4) at=23218.3p
.meas tran v_s5_15 find v(s5) at=23218.3p
.meas tran v_s6_15 find v(s6) at=23218.3p
.meas tran v_s7_15 find v(s7) at=23218.3p
.meas tran v_c4_15 find v(c4) at=23218.3p
.meas tran v_c8_15 find v(c8) at=23218.3p
.meas tran tl_s0_15 when v(s0)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s1_15 when v(s1)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s2_15 when v(s2)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s3_15 when v(s3)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s4_15 when v(s4)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s5_15 when v(s5)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s6_15 when v(s6)=0.9 cross=last from=21895p to=23288p
.meas tran tl_s7_15 when v(s7)=0.9 cross=last from=21895p to=23288p
.meas tran tl_c4_15 when v(c4)=0.9 cross=last from=21895p to=23288p
.meas tran tl_c8_15 when v(c8)=0.9 cross=last from=21895p to=23288p
.meas tran v_s0_16 find v(s0) at=24611.3p
.meas tran v_s1_16 find v(s1) at=24611.3p
.meas tran v_s2_16 find v(s2) at=24611.3p
.meas tran v_s3_16 find v(s3) at=24611.3p
.meas tran v_s4_16 find v(s4) at=24611.3p
.meas tran v_s5_16 find v(s5) at=24611.3p
.meas tran v_s6_16 find v(s6) at=24611.3p
.meas tran v_s7_16 find v(s7) at=24611.3p
.meas tran v_c4_16 find v(c4) at=24611.3p
.meas tran v_c8_16 find v(c8) at=24611.3p
.meas tran tl_s0_16 when v(s0)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s1_16 when v(s1)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s2_16 when v(s2)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s3_16 when v(s3)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s4_16 when v(s4)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s5_16 when v(s5)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s6_16 when v(s6)=0.9 cross=last from=23288p to=24681p
.meas tran tl_s7_16 when v(s7)=0.9 cross=last from=23288p to=24681p
.meas tran tl_c4_16 when v(c4)=0.9 cross=last from=23288p to=24681p
.meas tran tl_c8_16 when v(c8)=0.9 cross=last from=23288p to=24681p
.meas tran v_s0_17 find v(s0) at=26004.3p
.meas tran v_s1_17 find v(s1) at=26004.3p
.meas tran v_s2_17 find v(s2) at=26004.3p
.meas tran v_s3_17 find v(s3) at=26004.3p
.meas tran v_s4_17 find v(s4) at=26004.3p
.meas tran v_s5_17 find v(s5) at=26004.3p
.meas tran v_s6_17 find v(s6) at=26004.3p
.meas tran v_s7_17 find v(s7) at=26004.3p
.meas tran v_c4_17 find v(c4) at=26004.3p
.meas tran v_c8_17 find v(c8) at=26004.3p
.meas tran tl_s0_17 when v(s0)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s1_17 when v(s1)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s2_17 when v(s2)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s3_17 when v(s3)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s4_17 when v(s4)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s5_17 when v(s5)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s6_17 when v(s6)=0.9 cross=last from=24681p to=26074p
.meas tran tl_s7_17 when v(s7)=0.9 cross=last from=24681p to=26074p
.meas tran tl_c4_17 when v(c4)=0.9 cross=last from=24681p to=26074p
.meas tran tl_c8_17 when v(c8)=0.9 cross=last from=24681p to=26074p
.meas tran v_s0_18 find v(s0) at=27397.3p
.meas tran v_s1_18 find v(s1) at=27397.3p
.meas tran v_s2_18 find v(s2) at=27397.3p
.meas tran v_s3_18 find v(s3) at=27397.3p
.meas tran v_s4_18 find v(s4) at=27397.3p
.meas tran v_s5_18 find v(s5) at=27397.3p
.meas tran v_s6_18 find v(s6) at=27397.3p
.meas tran v_s7_18 find v(s7) at=27397.3p
.meas tran v_c4_18 find v(c4) at=27397.3p
.meas tran v_c8_18 find v(c8) at=27397.3p
.meas tran tl_s0_18 when v(s0)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s1_18 when v(s1)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s2_18 when v(s2)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s3_18 when v(s3)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s4_18 when v(s4)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s5_18 when v(s5)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s6_18 when v(s6)=0.9 cross=last from=26074p to=27467p
.meas tran tl_s7_18 when v(s7)=0.9 cross=last from=26074p to=27467p
.meas tran tl_c4_18 when v(c4)=0.9 cross=last from=26074p to=27467p
.meas tran tl_c8_18 when v(c8)=0.9 cross=last from=26074p to=27467p
.meas tran v_s0_19 find v(s0) at=28790.3p
.meas tran v_s1_19 find v(s1) at=28790.3p
.meas tran v_s2_19 find v(s2) at=28790.3p
.meas tran v_s3_19 find v(s3) at=28790.3p
.meas tran v_s4_19 find v(s4) at=28790.3p
.meas tran v_s5_19 find v(s5) at=28790.3p
.meas tran v_s6_19 find v(s6) at=28790.3p
.meas tran v_s7_19 find v(s7) at=28790.3p
.meas tran v_c4_19 find v(c4) at=28790.3p
.meas tran v_c8_19 find v(c8) at=28790.3p
.meas tran tl_s0_19 when v(s0)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s1_19 when v(s1)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s2_19 when v(s2)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s3_19 when v(s3)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s4_19 when v(s4)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s5_19 when v(s5)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s6_19 when v(s6)=0.9 cross=last from=27467p to=28860p
.meas tran tl_s7_19 when v(s7)=0.9 cross=last from=27467p to=28860p
.meas tran tl_c4_19 when v(c4)=0.9 cross=last from=27467p to=28860p
.meas tran tl_c8_19 when v(c8)=0.9 cross=last from=27467p to=28860p
.meas tran v_s0_20 find v(s0) at=30183.3p
.meas tran v_s1_20 find v(s1) at=30183.3p
.meas tran v_s2_20 find v(s2) at=30183.3p
.meas tran v_s3_20 find v(s3) at=30183.3p
.meas tran v_s4_20 find v(s4) at=30183.3p
.meas tran v_s5_20 find v(s5) at=30183.3p
.meas tran v_s6_20 find v(s6) at=30183.3p
.meas tran v_s7_20 find v(s7) at=30183.3p
.meas tran v_c4_20 find v(c4) at=30183.3p
.meas tran v_c8_20 find v(c8) at=30183.3p
.meas tran tl_s0_20 when v(s0)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s1_20 when v(s1)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s2_20 when v(s2)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s3_20 when v(s3)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s4_20 when v(s4)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s5_20 when v(s5)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s6_20 when v(s6)=0.9 cross=last from=28860p to=30253p
.meas tran tl_s7_20 when v(s7)=0.9 cross=last from=28860p to=30253p
.meas tran tl_c4_20 when v(c4)=0.9 cross=last from=28860p to=30253p
.meas tran tl_c8_20 when v(c8)=0.9 cross=last from=28860p to=30253p
.meas tran v_s0_21 find v(s0) at=31576.3p
.meas tran v_s1_21 find v(s1) at=31576.3p
.meas tran v_s2_21 find v(s2) at=31576.3p
.meas tran v_s3_21 find v(s3) at=31576.3p
.meas tran v_s4_21 find v(s4) at=31576.3p
.meas tran v_s5_21 find v(s5) at=31576.3p
.meas tran v_s6_21 find v(s6) at=31576.3p
.meas tran v_s7_21 find v(s7) at=31576.3p
.meas tran v_c4_21 find v(c4) at=31576.3p
.meas tran v_c8_21 find v(c8) at=31576.3p
.meas tran tl_s0_21 when v(s0)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s1_21 when v(s1)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s2_21 when v(s2)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s3_21 when v(s3)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s4_21 when v(s4)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s5_21 when v(s5)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s6_21 when v(s6)=0.9 cross=last from=30253p to=31646p
.meas tran tl_s7_21 when v(s7)=0.9 cross=last from=30253p to=31646p
.meas tran tl_c4_21 when v(c4)=0.9 cross=last from=30253p to=31646p
.meas tran tl_c8_21 when v(c8)=0.9 cross=last from=30253p to=31646p
.meas tran v_s0_22 find v(s0) at=32969.3p
.meas tran v_s1_22 find v(s1) at=32969.3p
.meas tran v_s2_22 find v(s2) at=32969.3p
.meas tran v_s3_22 find v(s3) at=32969.3p
.meas tran v_s4_22 find v(s4) at=32969.3p
.meas tran v_s5_22 find v(s5) at=32969.3p
.meas tran v_s6_22 find v(s6) at=32969.3p
.meas tran v_s7_22 find v(s7) at=32969.3p
.meas tran v_c4_22 find v(c4) at=32969.3p
.meas tran v_c8_22 find v(c8) at=32969.3p
.meas tran tl_s0_22 when v(s0)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s1_22 when v(s1)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s2_22 when v(s2)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s3_22 when v(s3)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s4_22 when v(s4)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s5_22 when v(s5)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s6_22 when v(s6)=0.9 cross=last from=31646p to=33039p
.meas tran tl_s7_22 when v(s7)=0.9 cross=last from=31646p to=33039p
.meas tran tl_c4_22 when v(c4)=0.9 cross=last from=31646p to=33039p
.meas tran tl_c8_22 when v(c8)=0.9 cross=last from=31646p to=33039p
.meas tran v_s0_23 find v(s0) at=34362.3p
.meas tran v_s1_23 find v(s1) at=34362.3p
.meas tran v_s2_23 find v(s2) at=34362.3p
.meas tran v_s3_23 find v(s3) at=34362.3p
.meas tran v_s4_23 find v(s4) at=34362.3p
.meas tran v_s5_23 find v(s5) at=34362.3p
.meas tran v_s6_23 find v(s6) at=34362.3p
.meas tran v_s7_23 find v(s7) at=34362.3p
.meas tran v_c4_23 find v(c4) at=34362.3p
.meas tran v_c8_23 find v(c8) at=34362.3p
.meas tran tl_s0_23 when v(s0)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s1_23 when v(s1)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s2_23 when v(s2)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s3_23 when v(s3)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s4_23 when v(s4)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s5_23 when v(s5)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s6_23 when v(s6)=0.9 cross=last from=33039p to=34432p
.meas tran tl_s7_23 when v(s7)=0.9 cross=last from=33039p to=34432p
.meas tran tl_c4_23 when v(c4)=0.9 cross=last from=33039p to=34432p
.meas tran tl_c8_23 when v(c8)=0.9 cross=last from=33039p to=34432p
.meas tran v_s0_24 find v(s0) at=35755.3p
.meas tran v_s1_24 find v(s1) at=35755.3p
.meas tran v_s2_24 find v(s2) at=35755.3p
.meas tran v_s3_24 find v(s3) at=35755.3p
.meas tran v_s4_24 find v(s4) at=35755.3p
.meas tran v_s5_24 find v(s5) at=35755.3p
.meas tran v_s6_24 find v(s6) at=35755.3p
.meas tran v_s7_24 find v(s7) at=35755.3p
.meas tran v_c4_24 find v(c4) at=35755.3p
.meas tran v_c8_24 find v(c8) at=35755.3p
.meas tran tl_s0_24 when v(s0)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s1_24 when v(s1)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s2_24 when v(s2)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s3_24 when v(s3)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s4_24 when v(s4)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s5_24 when v(s5)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s6_24 when v(s6)=0.9 cross=last from=34432p to=35825p
.meas tran tl_s7_24 when v(s7)=0.9 cross=last from=34432p to=35825p
.meas tran tl_c4_24 when v(c4)=0.9 cross=last from=34432p to=35825p
.meas tran tl_c8_24 when v(c8)=0.9 cross=last from=34432p to=35825p
.meas tran v_s0_25 find v(s0) at=37148.3p
.meas tran v_s1_25 find v(s1) at=37148.3p
.meas tran v_s2_25 find v(s2) at=37148.3p
.meas tran v_s3_25 find v(s3) at=37148.3p
.meas tran v_s4_25 find v(s4) at=37148.3p
.meas tran v_s5_25 find v(s5) at=37148.3p
.meas tran v_s6_25 find v(s6) at=37148.3p
.meas tran v_s7_25 find v(s7) at=37148.3p
.meas tran v_c4_25 find v(c4) at=37148.3p
.meas tran v_c8_25 find v(c8) at=37148.3p
.meas tran tl_s0_25 when v(s0)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s1_25 when v(s1)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s2_25 when v(s2)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s3_25 when v(s3)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s4_25 when v(s4)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s5_25 when v(s5)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s6_25 when v(s6)=0.9 cross=last from=35825p to=37218p
.meas tran tl_s7_25 when v(s7)=0.9 cross=last from=35825p to=37218p
.meas tran tl_c4_25 when v(c4)=0.9 cross=last from=35825p to=37218p
.meas tran tl_c8_25 when v(c8)=0.9 cross=last from=35825p to=37218p
.meas tran v_s0_26 find v(s0) at=38541.3p
.meas tran v_s1_26 find v(s1) at=38541.3p
.meas tran v_s2_26 find v(s2) at=38541.3p
.meas tran v_s3_26 find v(s3) at=38541.3p
.meas tran v_s4_26 find v(s4) at=38541.3p
.meas tran v_s5_26 find v(s5) at=38541.3p
.meas tran v_s6_26 find v(s6) at=38541.3p
.meas tran v_s7_26 find v(s7) at=38541.3p
.meas tran v_c4_26 find v(c4) at=38541.3p
.meas tran v_c8_26 find v(c8) at=38541.3p
.meas tran tl_s0_26 when v(s0)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s1_26 when v(s1)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s2_26 when v(s2)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s3_26 when v(s3)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s4_26 when v(s4)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s5_26 when v(s5)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s6_26 when v(s6)=0.9 cross=last from=37218p to=38611p
.meas tran tl_s7_26 when v(s7)=0.9 cross=last from=37218p to=38611p
.meas tran tl_c4_26 when v(c4)=0.9 cross=last from=37218p to=38611p
.meas tran tl_c8_26 when v(c8)=0.9 cross=last from=37218p to=38611p
.meas tran v_s0_27 find v(s0) at=39934.3p
.meas tran v_s1_27 find v(s1) at=39934.3p
.meas tran v_s2_27 find v(s2) at=39934.3p
.meas tran v_s3_27 find v(s3) at=39934.3p
.meas tran v_s4_27 find v(s4) at=39934.3p
.meas tran v_s5_27 find v(s5) at=39934.3p
.meas tran v_s6_27 find v(s6) at=39934.3p
.meas tran v_s7_27 find v(s7) at=39934.3p
.meas tran v_c4_27 find v(c4) at=39934.3p
.meas tran v_c8_27 find v(c8) at=39934.3p
.meas tran tl_s0_27 when v(s0)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s1_27 when v(s1)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s2_27 when v(s2)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s3_27 when v(s3)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s4_27 when v(s4)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s5_27 when v(s5)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s6_27 when v(s6)=0.9 cross=last from=38611p to=40004p
.meas tran tl_s7_27 when v(s7)=0.9 cross=last from=38611p to=40004p
.meas tran tl_c4_27 when v(c4)=0.9 cross=last from=38611p to=40004p
.meas tran tl_c8_27 when v(c8)=0.9 cross=last from=38611p to=40004p
.meas tran v_s0_28 find v(s0) at=41327.3p
.meas tran v_s1_28 find v(s1) at=41327.3p
.meas tran v_s2_28 find v(s2) at=41327.3p
.meas tran v_s3_28 find v(s3) at=41327.3p
.meas tran v_s4_28 find v(s4) at=41327.3p
.meas tran v_s5_28 find v(s5) at=41327.3p
.meas tran v_s6_28 find v(s6) at=41327.3p
.meas tran v_s7_28 find v(s7) at=41327.3p
.meas tran v_c4_28 find v(c4) at=41327.3p
.meas tran v_c8_28 find v(c8) at=41327.3p
.meas tran tl_s0_28 when v(s0)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s1_28 when v(s1)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s2_28 when v(s2)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s3_28 when v(s3)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s4_28 when v(s4)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s5_28 when v(s5)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s6_28 when v(s6)=0.9 cross=last from=40004p to=41397p
.meas tran tl_s7_28 when v(s7)=0.9 cross=last from=40004p to=41397p
.meas tran tl_c4_28 when v(c4)=0.9 cross=last from=40004p to=41397p
.meas tran tl_c8_28 when v(c8)=0.9 cross=last from=40004p to=41397p
.meas tran v_s0_29 find v(s0) at=42720.3p
.meas tran v_s1_29 find v(s1) at=42720.3p
.meas tran v_s2_29 find v(s2) at=42720.3p
.meas tran v_s3_29 find v(s3) at=42720.3p
.meas tran v_s4_29 find v(s4) at=42720.3p
.meas tran v_s5_29 find v(s5) at=42720.3p
.meas tran v_s6_29 find v(s6) at=42720.3p
.meas tran v_s7_29 find v(s7) at=42720.3p
.meas tran v_c4_29 find v(c4) at=42720.3p
.meas tran v_c8_29 find v(c8) at=42720.3p
.meas tran tl_s0_29 when v(s0)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s1_29 when v(s1)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s2_29 when v(s2)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s3_29 when v(s3)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s4_29 when v(s4)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s5_29 when v(s5)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s6_29 when v(s6)=0.9 cross=last from=41397p to=42790p
.meas tran tl_s7_29 when v(s7)=0.9 cross=last from=41397p to=42790p
.meas tran tl_c4_29 when v(c4)=0.9 cross=last from=41397p to=42790p
.meas tran tl_c8_29 when v(c8)=0.9 cross=last from=41397p to=42790p
.meas tran v_s0_30 find v(s0) at=44113.3p
.meas tran v_s1_30 find v(s1) at=44113.3p
.meas tran v_s2_30 find v(s2) at=44113.3p
.meas tran v_s3_30 find v(s3) at=44113.3p
.meas tran v_s4_30 find v(s4) at=44113.3p
.meas tran v_s5_30 find v(s5) at=44113.3p
.meas tran v_s6_30 find v(s6) at=44113.3p
.meas tran v_s7_30 find v(s7) at=44113.3p
.meas tran v_c4_30 find v(c4) at=44113.3p
.meas tran v_c8_30 find v(c8) at=44113.3p
.meas tran tl_s0_30 when v(s0)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s1_30 when v(s1)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s2_30 when v(s2)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s3_30 when v(s3)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s4_30 when v(s4)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s5_30 when v(s5)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s6_30 when v(s6)=0.9 cross=last from=42790p to=44183p
.meas tran tl_s7_30 when v(s7)=0.9 cross=last from=42790p to=44183p
.meas tran tl_c4_30 when v(c4)=0.9 cross=last from=42790p to=44183p
.meas tran tl_c8_30 when v(c8)=0.9 cross=last from=42790p to=44183p
.meas tran v_s0_31 find v(s0) at=45506.3p
.meas tran v_s1_31 find v(s1) at=45506.3p
.meas tran v_s2_31 find v(s2) at=45506.3p
.meas tran v_s3_31 find v(s3) at=45506.3p
.meas tran v_s4_31 find v(s4) at=45506.3p
.meas tran v_s5_31 find v(s5) at=45506.3p
.meas tran v_s6_31 find v(s6) at=45506.3p
.meas tran v_s7_31 find v(s7) at=45506.3p
.meas tran v_c4_31 find v(c4) at=45506.3p
.meas tran v_c8_31 find v(c8) at=45506.3p
.meas tran tl_s0_31 when v(s0)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s1_31 when v(s1)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s2_31 when v(s2)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s3_31 when v(s3)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s4_31 when v(s4)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s5_31 when v(s5)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s6_31 when v(s6)=0.9 cross=last from=44183p to=45576p
.meas tran tl_s7_31 when v(s7)=0.9 cross=last from=44183p to=45576p
.meas tran tl_c4_31 when v(c4)=0.9 cross=last from=44183p to=45576p
.meas tran tl_c8_31 when v(c8)=0.9 cross=last from=44183p to=45576p
.meas tran v_s0_32 find v(s0) at=46899.3p
.meas tran v_s1_32 find v(s1) at=46899.3p
.meas tran v_s2_32 find v(s2) at=46899.3p
.meas tran v_s3_32 find v(s3) at=46899.3p
.meas tran v_s4_32 find v(s4) at=46899.3p
.meas tran v_s5_32 find v(s5) at=46899.3p
.meas tran v_s6_32 find v(s6) at=46899.3p
.meas tran v_s7_32 find v(s7) at=46899.3p
.meas tran v_c4_32 find v(c4) at=46899.3p
.meas tran v_c8_32 find v(c8) at=46899.3p
.meas tran tl_s0_32 when v(s0)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s1_32 when v(s1)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s2_32 when v(s2)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s3_32 when v(s3)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s4_32 when v(s4)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s5_32 when v(s5)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s6_32 when v(s6)=0.9 cross=last from=45576p to=46969p
.meas tran tl_s7_32 when v(s7)=0.9 cross=last from=45576p to=46969p
.meas tran tl_c4_32 when v(c4)=0.9 cross=last from=45576p to=46969p
.meas tran tl_c8_32 when v(c8)=0.9 cross=last from=45576p to=46969p
.meas tran v_s0_33 find v(s0) at=48292.3p
.meas tran v_s1_33 find v(s1) at=48292.3p
.meas tran v_s2_33 find v(s2) at=48292.3p
.meas tran v_s3_33 find v(s3) at=48292.3p
.meas tran v_s4_33 find v(s4) at=48292.3p
.meas tran v_s5_33 find v(s5) at=48292.3p
.meas tran v_s6_33 find v(s6) at=48292.3p
.meas tran v_s7_33 find v(s7) at=48292.3p
.meas tran v_c4_33 find v(c4) at=48292.3p
.meas tran v_c8_33 find v(c8) at=48292.3p
.meas tran tl_s0_33 when v(s0)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s1_33 when v(s1)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s2_33 when v(s2)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s3_33 when v(s3)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s4_33 when v(s4)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s5_33 when v(s5)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s6_33 when v(s6)=0.9 cross=last from=46969p to=48362p
.meas tran tl_s7_33 when v(s7)=0.9 cross=last from=46969p to=48362p
.meas tran tl_c4_33 when v(c4)=0.9 cross=last from=46969p to=48362p
.meas tran tl_c8_33 when v(c8)=0.9 cross=last from=46969p to=48362p
.meas tran v_s0_34 find v(s0) at=49685.3p
.meas tran v_s1_34 find v(s1) at=49685.3p
.meas tran v_s2_34 find v(s2) at=49685.3p
.meas tran v_s3_34 find v(s3) at=49685.3p
.meas tran v_s4_34 find v(s4) at=49685.3p
.meas tran v_s5_34 find v(s5) at=49685.3p
.meas tran v_s6_34 find v(s6) at=49685.3p
.meas tran v_s7_34 find v(s7) at=49685.3p
.meas tran v_c4_34 find v(c4) at=49685.3p
.meas tran v_c8_34 find v(c8) at=49685.3p
.meas tran tl_s0_34 when v(s0)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s1_34 when v(s1)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s2_34 when v(s2)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s3_34 when v(s3)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s4_34 when v(s4)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s5_34 when v(s5)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s6_34 when v(s6)=0.9 cross=last from=48362p to=49755p
.meas tran tl_s7_34 when v(s7)=0.9 cross=last from=48362p to=49755p
.meas tran tl_c4_34 when v(c4)=0.9 cross=last from=48362p to=49755p
.meas tran tl_c8_34 when v(c8)=0.9 cross=last from=48362p to=49755p
.meas tran v_s0_35 find v(s0) at=51078.3p
.meas tran v_s1_35 find v(s1) at=51078.3p
.meas tran v_s2_35 find v(s2) at=51078.3p
.meas tran v_s3_35 find v(s3) at=51078.3p
.meas tran v_s4_35 find v(s4) at=51078.3p
.meas tran v_s5_35 find v(s5) at=51078.3p
.meas tran v_s6_35 find v(s6) at=51078.3p
.meas tran v_s7_35 find v(s7) at=51078.3p
.meas tran v_c4_35 find v(c4) at=51078.3p
.meas tran v_c8_35 find v(c8) at=51078.3p
.meas tran tl_s0_35 when v(s0)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s1_35 when v(s1)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s2_35 when v(s2)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s3_35 when v(s3)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s4_35 when v(s4)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s5_35 when v(s5)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s6_35 when v(s6)=0.9 cross=last from=49755p to=51148p
.meas tran tl_s7_35 when v(s7)=0.9 cross=last from=49755p to=51148p
.meas tran tl_c4_35 when v(c4)=0.9 cross=last from=49755p to=51148p
.meas tran tl_c8_35 when v(c8)=0.9 cross=last from=49755p to=51148p
.meas tran v_s0_36 find v(s0) at=52471.3p
.meas tran v_s1_36 find v(s1) at=52471.3p
.meas tran v_s2_36 find v(s2) at=52471.3p
.meas tran v_s3_36 find v(s3) at=52471.3p
.meas tran v_s4_36 find v(s4) at=52471.3p
.meas tran v_s5_36 find v(s5) at=52471.3p
.meas tran v_s6_36 find v(s6) at=52471.3p
.meas tran v_s7_36 find v(s7) at=52471.3p
.meas tran v_c4_36 find v(c4) at=52471.3p
.meas tran v_c8_36 find v(c8) at=52471.3p
.meas tran tl_s0_36 when v(s0)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s1_36 when v(s1)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s2_36 when v(s2)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s3_36 when v(s3)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s4_36 when v(s4)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s5_36 when v(s5)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s6_36 when v(s6)=0.9 cross=last from=51148p to=52541p
.meas tran tl_s7_36 when v(s7)=0.9 cross=last from=51148p to=52541p
.meas tran tl_c4_36 when v(c4)=0.9 cross=last from=51148p to=52541p
.meas tran tl_c8_36 when v(c8)=0.9 cross=last from=51148p to=52541p
.meas tran v_s0_37 find v(s0) at=53864.3p
.meas tran v_s1_37 find v(s1) at=53864.3p
.meas tran v_s2_37 find v(s2) at=53864.3p
.meas tran v_s3_37 find v(s3) at=53864.3p
.meas tran v_s4_37 find v(s4) at=53864.3p
.meas tran v_s5_37 find v(s5) at=53864.3p
.meas tran v_s6_37 find v(s6) at=53864.3p
.meas tran v_s7_37 find v(s7) at=53864.3p
.meas tran v_c4_37 find v(c4) at=53864.3p
.meas tran v_c8_37 find v(c8) at=53864.3p
.meas tran tl_s0_37 when v(s0)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s1_37 when v(s1)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s2_37 when v(s2)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s3_37 when v(s3)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s4_37 when v(s4)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s5_37 when v(s5)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s6_37 when v(s6)=0.9 cross=last from=52541p to=53934p
.meas tran tl_s7_37 when v(s7)=0.9 cross=last from=52541p to=53934p
.meas tran tl_c4_37 when v(c4)=0.9 cross=last from=52541p to=53934p
.meas tran tl_c8_37 when v(c8)=0.9 cross=last from=52541p to=53934p
.meas tran v_s0_38 find v(s0) at=55257.3p
.meas tran v_s1_38 find v(s1) at=55257.3p
.meas tran v_s2_38 find v(s2) at=55257.3p
.meas tran v_s3_38 find v(s3) at=55257.3p
.meas tran v_s4_38 find v(s4) at=55257.3p
.meas tran v_s5_38 find v(s5) at=55257.3p
.meas tran v_s6_38 find v(s6) at=55257.3p
.meas tran v_s7_38 find v(s7) at=55257.3p
.meas tran v_c4_38 find v(c4) at=55257.3p
.meas tran v_c8_38 find v(c8) at=55257.3p
.meas tran tl_s0_38 when v(s0)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s1_38 when v(s1)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s2_38 when v(s2)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s3_38 when v(s3)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s4_38 when v(s4)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s5_38 when v(s5)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s6_38 when v(s6)=0.9 cross=last from=53934p to=55327p
.meas tran tl_s7_38 when v(s7)=0.9 cross=last from=53934p to=55327p
.meas tran tl_c4_38 when v(c4)=0.9 cross=last from=53934p to=55327p
.meas tran tl_c8_38 when v(c8)=0.9 cross=last from=53934p to=55327p
.meas tran v_s0_39 find v(s0) at=56650.3p
.meas tran v_s1_39 find v(s1) at=56650.3p
.meas tran v_s2_39 find v(s2) at=56650.3p
.meas tran v_s3_39 find v(s3) at=56650.3p
.meas tran v_s4_39 find v(s4) at=56650.3p
.meas tran v_s5_39 find v(s5) at=56650.3p
.meas tran v_s6_39 find v(s6) at=56650.3p
.meas tran v_s7_39 find v(s7) at=56650.3p
.meas tran v_c4_39 find v(c4) at=56650.3p
.meas tran v_c8_39 find v(c8) at=56650.3p
.meas tran tl_s0_39 when v(s0)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s1_39 when v(s1)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s2_39 when v(s2)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s3_39 when v(s3)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s4_39 when v(s4)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s5_39 when v(s5)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s6_39 when v(s6)=0.9 cross=last from=55327p to=56720p
.meas tran tl_s7_39 when v(s7)=0.9 cross=last from=55327p to=56720p
.meas tran tl_c4_39 when v(c4)=0.9 cross=last from=55327p to=56720p
.meas tran tl_c8_39 when v(c8)=0.9 cross=last from=55327p to=56720p
.meas tran v_s0_40 find v(s0) at=58043.3p
.meas tran v_s1_40 find v(s1) at=58043.3p
.meas tran v_s2_40 find v(s2) at=58043.3p
.meas tran v_s3_40 find v(s3) at=58043.3p
.meas tran v_s4_40 find v(s4) at=58043.3p
.meas tran v_s5_40 find v(s5) at=58043.3p
.meas tran v_s6_40 find v(s6) at=58043.3p
.meas tran v_s7_40 find v(s7) at=58043.3p
.meas tran v_c4_40 find v(c4) at=58043.3p
.meas tran v_c8_40 find v(c8) at=58043.3p
.meas tran tl_s0_40 when v(s0)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s1_40 when v(s1)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s2_40 when v(s2)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s3_40 when v(s3)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s4_40 when v(s4)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s5_40 when v(s5)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s6_40 when v(s6)=0.9 cross=last from=56720p to=58113p
.meas tran tl_s7_40 when v(s7)=0.9 cross=last from=56720p to=58113p
.meas tran tl_c4_40 when v(c4)=0.9 cross=last from=56720p to=58113p
.meas tran tl_c8_40 when v(c8)=0.9 cross=last from=56720p to=58113p
.meas tran v_s0_41 find v(s0) at=59436.3p
.meas tran v_s1_41 find v(s1) at=59436.3p
.meas tran v_s2_41 find v(s2) at=59436.3p
.meas tran v_s3_41 find v(s3) at=59436.3p
.meas tran v_s4_41 find v(s4) at=59436.3p
.meas tran v_s5_41 find v(s5) at=59436.3p
.meas tran v_s6_41 find v(s6) at=59436.3p
.meas tran v_s7_41 find v(s7) at=59436.3p
.meas tran v_c4_41 find v(c4) at=59436.3p
.meas tran v_c8_41 find v(c8) at=59436.3p
.meas tran tl_s0_41 when v(s0)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s1_41 when v(s1)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s2_41 when v(s2)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s3_41 when v(s3)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s4_41 when v(s4)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s5_41 when v(s5)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s6_41 when v(s6)=0.9 cross=last from=58113p to=59506p
.meas tran tl_s7_41 when v(s7)=0.9 cross=last from=58113p to=59506p
.meas tran tl_c4_41 when v(c4)=0.9 cross=last from=58113p to=59506p
.meas tran tl_c8_41 when v(c8)=0.9 cross=last from=58113p to=59506p
.meas tran v_s0_42 find v(s0) at=60829.3p
.meas tran v_s1_42 find v(s1) at=60829.3p
.meas tran v_s2_42 find v(s2) at=60829.3p
.meas tran v_s3_42 find v(s3) at=60829.3p
.meas tran v_s4_42 find v(s4) at=60829.3p
.meas tran v_s5_42 find v(s5) at=60829.3p
.meas tran v_s6_42 find v(s6) at=60829.3p
.meas tran v_s7_42 find v(s7) at=60829.3p
.meas tran v_c4_42 find v(c4) at=60829.3p
.meas tran v_c8_42 find v(c8) at=60829.3p
.meas tran tl_s0_42 when v(s0)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s1_42 when v(s1)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s2_42 when v(s2)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s3_42 when v(s3)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s4_42 when v(s4)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s5_42 when v(s5)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s6_42 when v(s6)=0.9 cross=last from=59506p to=60899p
.meas tran tl_s7_42 when v(s7)=0.9 cross=last from=59506p to=60899p
.meas tran tl_c4_42 when v(c4)=0.9 cross=last from=59506p to=60899p
.meas tran tl_c8_42 when v(c8)=0.9 cross=last from=59506p to=60899p
.meas tran v_s0_43 find v(s0) at=62222.3p
.meas tran v_s1_43 find v(s1) at=62222.3p
.meas tran v_s2_43 find v(s2) at=62222.3p
.meas tran v_s3_43 find v(s3) at=62222.3p
.meas tran v_s4_43 find v(s4) at=62222.3p
.meas tran v_s5_43 find v(s5) at=62222.3p
.meas tran v_s6_43 find v(s6) at=62222.3p
.meas tran v_s7_43 find v(s7) at=62222.3p
.meas tran v_c4_43 find v(c4) at=62222.3p
.meas tran v_c8_43 find v(c8) at=62222.3p
.meas tran tl_s0_43 when v(s0)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s1_43 when v(s1)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s2_43 when v(s2)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s3_43 when v(s3)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s4_43 when v(s4)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s5_43 when v(s5)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s6_43 when v(s6)=0.9 cross=last from=60899p to=62292p
.meas tran tl_s7_43 when v(s7)=0.9 cross=last from=60899p to=62292p
.meas tran tl_c4_43 when v(c4)=0.9 cross=last from=60899p to=62292p
.meas tran tl_c8_43 when v(c8)=0.9 cross=last from=60899p to=62292p
.meas tran v_s0_44 find v(s0) at=63615.3p
.meas tran v_s1_44 find v(s1) at=63615.3p
.meas tran v_s2_44 find v(s2) at=63615.3p
.meas tran v_s3_44 find v(s3) at=63615.3p
.meas tran v_s4_44 find v(s4) at=63615.3p
.meas tran v_s5_44 find v(s5) at=63615.3p
.meas tran v_s6_44 find v(s6) at=63615.3p
.meas tran v_s7_44 find v(s7) at=63615.3p
.meas tran v_c4_44 find v(c4) at=63615.3p
.meas tran v_c8_44 find v(c8) at=63615.3p
.meas tran tl_s0_44 when v(s0)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s1_44 when v(s1)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s2_44 when v(s2)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s3_44 when v(s3)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s4_44 when v(s4)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s5_44 when v(s5)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s6_44 when v(s6)=0.9 cross=last from=62292p to=63685p
.meas tran tl_s7_44 when v(s7)=0.9 cross=last from=62292p to=63685p
.meas tran tl_c4_44 when v(c4)=0.9 cross=last from=62292p to=63685p
.meas tran tl_c8_44 when v(c8)=0.9 cross=last from=62292p to=63685p
.meas tran v_s0_45 find v(s0) at=65008.3p
.meas tran v_s1_45 find v(s1) at=65008.3p
.meas tran v_s2_45 find v(s2) at=65008.3p
.meas tran v_s3_45 find v(s3) at=65008.3p
.meas tran v_s4_45 find v(s4) at=65008.3p
.meas tran v_s5_45 find v(s5) at=65008.3p
.meas tran v_s6_45 find v(s6) at=65008.3p
.meas tran v_s7_45 find v(s7) at=65008.3p
.meas tran v_c4_45 find v(c4) at=65008.3p
.meas tran v_c8_45 find v(c8) at=65008.3p
.meas tran tl_s0_45 when v(s0)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s1_45 when v(s1)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s2_45 when v(s2)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s3_45 when v(s3)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s4_45 when v(s4)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s5_45 when v(s5)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s6_45 when v(s6)=0.9 cross=last from=63685p to=65078p
.meas tran tl_s7_45 when v(s7)=0.9 cross=last from=63685p to=65078p
.meas tran tl_c4_45 when v(c4)=0.9 cross=last from=63685p to=65078p
.meas tran tl_c8_45 when v(c8)=0.9 cross=last from=63685p to=65078p
.meas tran v_s0_46 find v(s0) at=66401.4p
.meas tran v_s1_46 find v(s1) at=66401.4p
.meas tran v_s2_46 find v(s2) at=66401.4p
.meas tran v_s3_46 find v(s3) at=66401.4p
.meas tran v_s4_46 find v(s4) at=66401.4p
.meas tran v_s5_46 find v(s5) at=66401.4p
.meas tran v_s6_46 find v(s6) at=66401.4p
.meas tran v_s7_46 find v(s7) at=66401.4p
.meas tran v_c4_46 find v(c4) at=66401.4p
.meas tran v_c8_46 find v(c8) at=66401.4p
.meas tran tl_s0_46 when v(s0)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s1_46 when v(s1)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s2_46 when v(s2)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s3_46 when v(s3)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s4_46 when v(s4)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s5_46 when v(s5)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s6_46 when v(s6)=0.9 cross=last from=65078p to=66471p
.meas tran tl_s7_46 when v(s7)=0.9 cross=last from=65078p to=66471p
.meas tran tl_c4_46 when v(c4)=0.9 cross=last from=65078p to=66471p
.meas tran tl_c8_46 when v(c8)=0.9 cross=last from=65078p to=66471p
.meas tran v_s0_47 find v(s0) at=67794.4p
.meas tran v_s1_47 find v(s1) at=67794.4p
.meas tran v_s2_47 find v(s2) at=67794.4p
.meas tran v_s3_47 find v(s3) at=67794.4p
.meas tran v_s4_47 find v(s4) at=67794.4p
.meas tran v_s5_47 find v(s5) at=67794.4p
.meas tran v_s6_47 find v(s6) at=67794.4p
.meas tran v_s7_47 find v(s7) at=67794.4p
.meas tran v_c4_47 find v(c4) at=67794.4p
.meas tran v_c8_47 find v(c8) at=67794.4p
.meas tran tl_s0_47 when v(s0)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s1_47 when v(s1)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s2_47 when v(s2)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s3_47 when v(s3)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s4_47 when v(s4)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s5_47 when v(s5)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s6_47 when v(s6)=0.9 cross=last from=66471p to=67864p
.meas tran tl_s7_47 when v(s7)=0.9 cross=last from=66471p to=67864p
.meas tran tl_c4_47 when v(c4)=0.9 cross=last from=66471p to=67864p
.meas tran tl_c8_47 when v(c8)=0.9 cross=last from=66471p to=67864p
.meas tran v_s0_48 find v(s0) at=69187.4p
.meas tran v_s1_48 find v(s1) at=69187.4p
.meas tran v_s2_48 find v(s2) at=69187.4p
.meas tran v_s3_48 find v(s3) at=69187.4p
.meas tran v_s4_48 find v(s4) at=69187.4p
.meas tran v_s5_48 find v(s5) at=69187.4p
.meas tran v_s6_48 find v(s6) at=69187.4p
.meas tran v_s7_48 find v(s7) at=69187.4p
.meas tran v_c4_48 find v(c4) at=69187.4p
.meas tran v_c8_48 find v(c8) at=69187.4p
.meas tran tl_s0_48 when v(s0)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s1_48 when v(s1)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s2_48 when v(s2)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s3_48 when v(s3)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s4_48 when v(s4)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s5_48 when v(s5)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s6_48 when v(s6)=0.9 cross=last from=67864p to=69257p
.meas tran tl_s7_48 when v(s7)=0.9 cross=last from=67864p to=69257p
.meas tran tl_c4_48 when v(c4)=0.9 cross=last from=67864p to=69257p
.meas tran tl_c8_48 when v(c8)=0.9 cross=last from=67864p to=69257p
.meas tran v_s0_49 find v(s0) at=70580.4p
.meas tran v_s1_49 find v(s1) at=70580.4p
.meas tran v_s2_49 find v(s2) at=70580.4p
.meas tran v_s3_49 find v(s3) at=70580.4p
.meas tran v_s4_49 find v(s4) at=70580.4p
.meas tran v_s5_49 find v(s5) at=70580.4p
.meas tran v_s6_49 find v(s6) at=70580.4p
.meas tran v_s7_49 find v(s7) at=70580.4p
.meas tran v_c4_49 find v(c4) at=70580.4p
.meas tran v_c8_49 find v(c8) at=70580.4p
.meas tran tl_s0_49 when v(s0)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s1_49 when v(s1)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s2_49 when v(s2)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s3_49 when v(s3)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s4_49 when v(s4)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s5_49 when v(s5)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s6_49 when v(s6)=0.9 cross=last from=69257p to=70650p
.meas tran tl_s7_49 when v(s7)=0.9 cross=last from=69257p to=70650p
.meas tran tl_c4_49 when v(c4)=0.9 cross=last from=69257p to=70650p
.meas tran tl_c8_49 when v(c8)=0.9 cross=last from=69257p to=70650p
.meas tran v_s0_50 find v(s0) at=71973.4p
.meas tran v_s1_50 find v(s1) at=71973.4p
.meas tran v_s2_50 find v(s2) at=71973.4p
.meas tran v_s3_50 find v(s3) at=71973.4p
.meas tran v_s4_50 find v(s4) at=71973.4p
.meas tran v_s5_50 find v(s5) at=71973.4p
.meas tran v_s6_50 find v(s6) at=71973.4p
.meas tran v_s7_50 find v(s7) at=71973.4p
.meas tran v_c4_50 find v(c4) at=71973.4p
.meas tran v_c8_50 find v(c8) at=71973.4p
.meas tran tl_s0_50 when v(s0)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s1_50 when v(s1)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s2_50 when v(s2)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s3_50 when v(s3)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s4_50 when v(s4)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s5_50 when v(s5)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s6_50 when v(s6)=0.9 cross=last from=70650p to=72043p
.meas tran tl_s7_50 when v(s7)=0.9 cross=last from=70650p to=72043p
.meas tran tl_c4_50 when v(c4)=0.9 cross=last from=70650p to=72043p
.meas tran tl_c8_50 when v(c8)=0.9 cross=last from=70650p to=72043p
.meas tran v_s0_51 find v(s0) at=73366.4p
.meas tran v_s1_51 find v(s1) at=73366.4p
.meas tran v_s2_51 find v(s2) at=73366.4p
.meas tran v_s3_51 find v(s3) at=73366.4p
.meas tran v_s4_51 find v(s4) at=73366.4p
.meas tran v_s5_51 find v(s5) at=73366.4p
.meas tran v_s6_51 find v(s6) at=73366.4p
.meas tran v_s7_51 find v(s7) at=73366.4p
.meas tran v_c4_51 find v(c4) at=73366.4p
.meas tran v_c8_51 find v(c8) at=73366.4p
.meas tran tl_s0_51 when v(s0)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s1_51 when v(s1)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s2_51 when v(s2)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s3_51 when v(s3)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s4_51 when v(s4)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s5_51 when v(s5)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s6_51 when v(s6)=0.9 cross=last from=72043p to=73436p
.meas tran tl_s7_51 when v(s7)=0.9 cross=last from=72043p to=73436p
.meas tran tl_c4_51 when v(c4)=0.9 cross=last from=72043p to=73436p
.meas tran tl_c8_51 when v(c8)=0.9 cross=last from=72043p to=73436p
.meas tran v_s0_52 find v(s0) at=74759.4p
.meas tran v_s1_52 find v(s1) at=74759.4p
.meas tran v_s2_52 find v(s2) at=74759.4p
.meas tran v_s3_52 find v(s3) at=74759.4p
.meas tran v_s4_52 find v(s4) at=74759.4p
.meas tran v_s5_52 find v(s5) at=74759.4p
.meas tran v_s6_52 find v(s6) at=74759.4p
.meas tran v_s7_52 find v(s7) at=74759.4p
.meas tran v_c4_52 find v(c4) at=74759.4p
.meas tran v_c8_52 find v(c8) at=74759.4p
.meas tran tl_s0_52 when v(s0)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s1_52 when v(s1)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s2_52 when v(s2)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s3_52 when v(s3)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s4_52 when v(s4)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s5_52 when v(s5)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s6_52 when v(s6)=0.9 cross=last from=73436p to=74829p
.meas tran tl_s7_52 when v(s7)=0.9 cross=last from=73436p to=74829p
.meas tran tl_c4_52 when v(c4)=0.9 cross=last from=73436p to=74829p
.meas tran tl_c8_52 when v(c8)=0.9 cross=last from=73436p to=74829p
.meas tran v_s0_53 find v(s0) at=76152.4p
.meas tran v_s1_53 find v(s1) at=76152.4p
.meas tran v_s2_53 find v(s2) at=76152.4p
.meas tran v_s3_53 find v(s3) at=76152.4p
.meas tran v_s4_53 find v(s4) at=76152.4p
.meas tran v_s5_53 find v(s5) at=76152.4p
.meas tran v_s6_53 find v(s6) at=76152.4p
.meas tran v_s7_53 find v(s7) at=76152.4p
.meas tran v_c4_53 find v(c4) at=76152.4p
.meas tran v_c8_53 find v(c8) at=76152.4p
.meas tran tl_s0_53 when v(s0)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s1_53 when v(s1)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s2_53 when v(s2)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s3_53 when v(s3)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s4_53 when v(s4)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s5_53 when v(s5)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s6_53 when v(s6)=0.9 cross=last from=74829p to=76222p
.meas tran tl_s7_53 when v(s7)=0.9 cross=last from=74829p to=76222p
.meas tran tl_c4_53 when v(c4)=0.9 cross=last from=74829p to=76222p
.meas tran tl_c8_53 when v(c8)=0.9 cross=last from=74829p to=76222p
.meas tran v_s0_54 find v(s0) at=77545.4p
.meas tran v_s1_54 find v(s1) at=77545.4p
.meas tran v_s2_54 find v(s2) at=77545.4p
.meas tran v_s3_54 find v(s3) at=77545.4p
.meas tran v_s4_54 find v(s4) at=77545.4p
.meas tran v_s5_54 find v(s5) at=77545.4p
.meas tran v_s6_54 find v(s6) at=77545.4p
.meas tran v_s7_54 find v(s7) at=77545.4p
.meas tran v_c4_54 find v(c4) at=77545.4p
.meas tran v_c8_54 find v(c8) at=77545.4p
.meas tran tl_s0_54 when v(s0)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s1_54 when v(s1)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s2_54 when v(s2)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s3_54 when v(s3)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s4_54 when v(s4)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s5_54 when v(s5)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s6_54 when v(s6)=0.9 cross=last from=76222p to=77615p
.meas tran tl_s7_54 when v(s7)=0.9 cross=last from=76222p to=77615p
.meas tran tl_c4_54 when v(c4)=0.9 cross=last from=76222p to=77615p
.meas tran tl_c8_54 when v(c8)=0.9 cross=last from=76222p to=77615p
.meas tran v_s0_55 find v(s0) at=78938.4p
.meas tran v_s1_55 find v(s1) at=78938.4p
.meas tran v_s2_55 find v(s2) at=78938.4p
.meas tran v_s3_55 find v(s3) at=78938.4p
.meas tran v_s4_55 find v(s4) at=78938.4p
.meas tran v_s5_55 find v(s5) at=78938.4p
.meas tran v_s6_55 find v(s6) at=78938.4p
.meas tran v_s7_55 find v(s7) at=78938.4p
.meas tran v_c4_55 find v(c4) at=78938.4p
.meas tran v_c8_55 find v(c8) at=78938.4p
.meas tran tl_s0_55 when v(s0)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s1_55 when v(s1)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s2_55 when v(s2)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s3_55 when v(s3)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s4_55 when v(s4)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s5_55 when v(s5)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s6_55 when v(s6)=0.9 cross=last from=77615p to=79008p
.meas tran tl_s7_55 when v(s7)=0.9 cross=last from=77615p to=79008p
.meas tran tl_c4_55 when v(c4)=0.9 cross=last from=77615p to=79008p
.meas tran tl_c8_55 when v(c8)=0.9 cross=last from=77615p to=79008p
.meas tran v_s0_56 find v(s0) at=80331.4p
.meas tran v_s1_56 find v(s1) at=80331.4p
.meas tran v_s2_56 find v(s2) at=80331.4p
.meas tran v_s3_56 find v(s3) at=80331.4p
.meas tran v_s4_56 find v(s4) at=80331.4p
.meas tran v_s5_56 find v(s5) at=80331.4p
.meas tran v_s6_56 find v(s6) at=80331.4p
.meas tran v_s7_56 find v(s7) at=80331.4p
.meas tran v_c4_56 find v(c4) at=80331.4p
.meas tran v_c8_56 find v(c8) at=80331.4p
.meas tran tl_s0_56 when v(s0)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s1_56 when v(s1)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s2_56 when v(s2)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s3_56 when v(s3)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s4_56 when v(s4)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s5_56 when v(s5)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s6_56 when v(s6)=0.9 cross=last from=79008p to=80401p
.meas tran tl_s7_56 when v(s7)=0.9 cross=last from=79008p to=80401p
.meas tran tl_c4_56 when v(c4)=0.9 cross=last from=79008p to=80401p
.meas tran tl_c8_56 when v(c8)=0.9 cross=last from=79008p to=80401p
.meas tran v_s0_57 find v(s0) at=81724.4p
.meas tran v_s1_57 find v(s1) at=81724.4p
.meas tran v_s2_57 find v(s2) at=81724.4p
.meas tran v_s3_57 find v(s3) at=81724.4p
.meas tran v_s4_57 find v(s4) at=81724.4p
.meas tran v_s5_57 find v(s5) at=81724.4p
.meas tran v_s6_57 find v(s6) at=81724.4p
.meas tran v_s7_57 find v(s7) at=81724.4p
.meas tran v_c4_57 find v(c4) at=81724.4p
.meas tran v_c8_57 find v(c8) at=81724.4p
.meas tran tl_s0_57 when v(s0)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s1_57 when v(s1)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s2_57 when v(s2)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s3_57 when v(s3)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s4_57 when v(s4)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s5_57 when v(s5)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s6_57 when v(s6)=0.9 cross=last from=80401p to=81794p
.meas tran tl_s7_57 when v(s7)=0.9 cross=last from=80401p to=81794p
.meas tran tl_c4_57 when v(c4)=0.9 cross=last from=80401p to=81794p
.meas tran tl_c8_57 when v(c8)=0.9 cross=last from=80401p to=81794p
.meas tran v_s0_58 find v(s0) at=83117.4p
.meas tran v_s1_58 find v(s1) at=83117.4p
.meas tran v_s2_58 find v(s2) at=83117.4p
.meas tran v_s3_58 find v(s3) at=83117.4p
.meas tran v_s4_58 find v(s4) at=83117.4p
.meas tran v_s5_58 find v(s5) at=83117.4p
.meas tran v_s6_58 find v(s6) at=83117.4p
.meas tran v_s7_58 find v(s7) at=83117.4p
.meas tran v_c4_58 find v(c4) at=83117.4p
.meas tran v_c8_58 find v(c8) at=83117.4p
.meas tran tl_s0_58 when v(s0)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s1_58 when v(s1)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s2_58 when v(s2)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s3_58 when v(s3)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s4_58 when v(s4)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s5_58 when v(s5)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s6_58 when v(s6)=0.9 cross=last from=81794p to=83187p
.meas tran tl_s7_58 when v(s7)=0.9 cross=last from=81794p to=83187p
.meas tran tl_c4_58 when v(c4)=0.9 cross=last from=81794p to=83187p
.meas tran tl_c8_58 when v(c8)=0.9 cross=last from=81794p to=83187p
.meas tran v_s0_59 find v(s0) at=84510.4p
.meas tran v_s1_59 find v(s1) at=84510.4p
.meas tran v_s2_59 find v(s2) at=84510.4p
.meas tran v_s3_59 find v(s3) at=84510.4p
.meas tran v_s4_59 find v(s4) at=84510.4p
.meas tran v_s5_59 find v(s5) at=84510.4p
.meas tran v_s6_59 find v(s6) at=84510.4p
.meas tran v_s7_59 find v(s7) at=84510.4p
.meas tran v_c4_59 find v(c4) at=84510.4p
.meas tran v_c8_59 find v(c8) at=84510.4p
.meas tran tl_s0_59 when v(s0)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s1_59 when v(s1)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s2_59 when v(s2)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s3_59 when v(s3)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s4_59 when v(s4)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s5_59 when v(s5)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s6_59 when v(s6)=0.9 cross=last from=83187p to=84580p
.meas tran tl_s7_59 when v(s7)=0.9 cross=last from=83187p to=84580p
.meas tran tl_c4_59 when v(c4)=0.9 cross=last from=83187p to=84580p
.meas tran tl_c8_59 when v(c8)=0.9 cross=last from=83187p to=84580p
.meas tran v_s0_60 find v(s0) at=85903.4p
.meas tran v_s1_60 find v(s1) at=85903.4p
.meas tran v_s2_60 find v(s2) at=85903.4p
.meas tran v_s3_60 find v(s3) at=85903.4p
.meas tran v_s4_60 find v(s4) at=85903.4p
.meas tran v_s5_60 find v(s5) at=85903.4p
.meas tran v_s6_60 find v(s6) at=85903.4p
.meas tran v_s7_60 find v(s7) at=85903.4p
.meas tran v_c4_60 find v(c4) at=85903.4p
.meas tran v_c8_60 find v(c8) at=85903.4p
.meas tran tl_s0_60 when v(s0)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s1_60 when v(s1)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s2_60 when v(s2)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s3_60 when v(s3)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s4_60 when v(s4)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s5_60 when v(s5)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s6_60 when v(s6)=0.9 cross=last from=84580p to=85973p
.meas tran tl_s7_60 when v(s7)=0.9 cross=last from=84580p to=85973p
.meas tran tl_c4_60 when v(c4)=0.9 cross=last from=84580p to=85973p
.meas tran tl_c8_60 when v(c8)=0.9 cross=last from=84580p to=85973p
.meas tran v_s0_61 find v(s0) at=87296.4p
.meas tran v_s1_61 find v(s1) at=87296.4p
.meas tran v_s2_61 find v(s2) at=87296.4p
.meas tran v_s3_61 find v(s3) at=87296.4p
.meas tran v_s4_61 find v(s4) at=87296.4p
.meas tran v_s5_61 find v(s5) at=87296.4p
.meas tran v_s6_61 find v(s6) at=87296.4p
.meas tran v_s7_61 find v(s7) at=87296.4p
.meas tran v_c4_61 find v(c4) at=87296.4p
.meas tran v_c8_61 find v(c8) at=87296.4p
.meas tran tl_s0_61 when v(s0)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s1_61 when v(s1)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s2_61 when v(s2)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s3_61 when v(s3)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s4_61 when v(s4)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s5_61 when v(s5)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s6_61 when v(s6)=0.9 cross=last from=85973p to=87366p
.meas tran tl_s7_61 when v(s7)=0.9 cross=last from=85973p to=87366p
.meas tran tl_c4_61 when v(c4)=0.9 cross=last from=85973p to=87366p
.meas tran tl_c8_61 when v(c8)=0.9 cross=last from=85973p to=87366p
.meas tran v_s0_62 find v(s0) at=88689.4p
.meas tran v_s1_62 find v(s1) at=88689.4p
.meas tran v_s2_62 find v(s2) at=88689.4p
.meas tran v_s3_62 find v(s3) at=88689.4p
.meas tran v_s4_62 find v(s4) at=88689.4p
.meas tran v_s5_62 find v(s5) at=88689.4p
.meas tran v_s6_62 find v(s6) at=88689.4p
.meas tran v_s7_62 find v(s7) at=88689.4p
.meas tran v_c4_62 find v(c4) at=88689.4p
.meas tran v_c8_62 find v(c8) at=88689.4p
.meas tran tl_s0_62 when v(s0)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s1_62 when v(s1)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s2_62 when v(s2)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s3_62 when v(s3)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s4_62 when v(s4)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s5_62 when v(s5)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s6_62 when v(s6)=0.9 cross=last from=87366p to=88759p
.meas tran tl_s7_62 when v(s7)=0.9 cross=last from=87366p to=88759p
.meas tran tl_c4_62 when v(c4)=0.9 cross=last from=87366p to=88759p
.meas tran tl_c8_62 when v(c8)=0.9 cross=last from=87366p to=88759p
.meas tran v_s0_63 find v(s0) at=90082.4p
.meas tran v_s1_63 find v(s1) at=90082.4p
.meas tran v_s2_63 find v(s2) at=90082.4p
.meas tran v_s3_63 find v(s3) at=90082.4p
.meas tran v_s4_63 find v(s4) at=90082.4p
.meas tran v_s5_63 find v(s5) at=90082.4p
.meas tran v_s6_63 find v(s6) at=90082.4p
.meas tran v_s7_63 find v(s7) at=90082.4p
.meas tran v_c4_63 find v(c4) at=90082.4p
.meas tran v_c8_63 find v(c8) at=90082.4p
.meas tran tl_s0_63 when v(s0)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s1_63 when v(s1)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s2_63 when v(s2)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s3_63 when v(s3)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s4_63 when v(s4)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s5_63 when v(s5)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s6_63 when v(s6)=0.9 cross=last from=88759p to=90152p
.meas tran tl_s7_63 when v(s7)=0.9 cross=last from=88759p to=90152p
.meas tran tl_c4_63 when v(c4)=0.9 cross=last from=88759p to=90152p
.meas tran tl_c8_63 when v(c8)=0.9 cross=last from=88759p to=90152p
.meas tran v_s0_64 find v(s0) at=91475.4p
.meas tran v_s1_64 find v(s1) at=91475.4p
.meas tran v_s2_64 find v(s2) at=91475.4p
.meas tran v_s3_64 find v(s3) at=91475.4p
.meas tran v_s4_64 find v(s4) at=91475.4p
.meas tran v_s5_64 find v(s5) at=91475.4p
.meas tran v_s6_64 find v(s6) at=91475.4p
.meas tran v_s7_64 find v(s7) at=91475.4p
.meas tran v_c4_64 find v(c4) at=91475.4p
.meas tran v_c8_64 find v(c8) at=91475.4p
.meas tran tl_s0_64 when v(s0)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s1_64 when v(s1)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s2_64 when v(s2)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s3_64 when v(s3)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s4_64 when v(s4)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s5_64 when v(s5)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s6_64 when v(s6)=0.9 cross=last from=90152p to=91545p
.meas tran tl_s7_64 when v(s7)=0.9 cross=last from=90152p to=91545p
.meas tran tl_c4_64 when v(c4)=0.9 cross=last from=90152p to=91545p
.meas tran tl_c8_64 when v(c8)=0.9 cross=last from=90152p to=91545p
.meas tran v_s0_65 find v(s0) at=92868.4p
.meas tran v_s1_65 find v(s1) at=92868.4p
.meas tran v_s2_65 find v(s2) at=92868.4p
.meas tran v_s3_65 find v(s3) at=92868.4p
.meas tran v_s4_65 find v(s4) at=92868.4p
.meas tran v_s5_65 find v(s5) at=92868.4p
.meas tran v_s6_65 find v(s6) at=92868.4p
.meas tran v_s7_65 find v(s7) at=92868.4p
.meas tran v_c4_65 find v(c4) at=92868.4p
.meas tran v_c8_65 find v(c8) at=92868.4p
.meas tran tl_s0_65 when v(s0)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s1_65 when v(s1)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s2_65 when v(s2)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s3_65 when v(s3)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s4_65 when v(s4)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s5_65 when v(s5)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s6_65 when v(s6)=0.9 cross=last from=91545p to=92938p
.meas tran tl_s7_65 when v(s7)=0.9 cross=last from=91545p to=92938p
.meas tran tl_c4_65 when v(c4)=0.9 cross=last from=91545p to=92938p
.meas tran tl_c8_65 when v(c8)=0.9 cross=last from=91545p to=92938p
.meas tran v_s0_66 find v(s0) at=94261.4p
.meas tran v_s1_66 find v(s1) at=94261.4p
.meas tran v_s2_66 find v(s2) at=94261.4p
.meas tran v_s3_66 find v(s3) at=94261.4p
.meas tran v_s4_66 find v(s4) at=94261.4p
.meas tran v_s5_66 find v(s5) at=94261.4p
.meas tran v_s6_66 find v(s6) at=94261.4p
.meas tran v_s7_66 find v(s7) at=94261.4p
.meas tran v_c4_66 find v(c4) at=94261.4p
.meas tran v_c8_66 find v(c8) at=94261.4p
.meas tran tl_s0_66 when v(s0)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s1_66 when v(s1)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s2_66 when v(s2)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s3_66 when v(s3)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s4_66 when v(s4)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s5_66 when v(s5)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s6_66 when v(s6)=0.9 cross=last from=92938p to=94331p
.meas tran tl_s7_66 when v(s7)=0.9 cross=last from=92938p to=94331p
.meas tran tl_c4_66 when v(c4)=0.9 cross=last from=92938p to=94331p
.meas tran tl_c8_66 when v(c8)=0.9 cross=last from=92938p to=94331p
.meas tran v_s0_67 find v(s0) at=95654.4p
.meas tran v_s1_67 find v(s1) at=95654.4p
.meas tran v_s2_67 find v(s2) at=95654.4p
.meas tran v_s3_67 find v(s3) at=95654.4p
.meas tran v_s4_67 find v(s4) at=95654.4p
.meas tran v_s5_67 find v(s5) at=95654.4p
.meas tran v_s6_67 find v(s6) at=95654.4p
.meas tran v_s7_67 find v(s7) at=95654.4p
.meas tran v_c4_67 find v(c4) at=95654.4p
.meas tran v_c8_67 find v(c8) at=95654.4p
.meas tran tl_s0_67 when v(s0)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s1_67 when v(s1)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s2_67 when v(s2)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s3_67 when v(s3)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s4_67 when v(s4)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s5_67 when v(s5)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s6_67 when v(s6)=0.9 cross=last from=94331p to=95724p
.meas tran tl_s7_67 when v(s7)=0.9 cross=last from=94331p to=95724p
.meas tran tl_c4_67 when v(c4)=0.9 cross=last from=94331p to=95724p
.meas tran tl_c8_67 when v(c8)=0.9 cross=last from=94331p to=95724p
.meas tran v_s0_68 find v(s0) at=97047.4p
.meas tran v_s1_68 find v(s1) at=97047.4p
.meas tran v_s2_68 find v(s2) at=97047.4p
.meas tran v_s3_68 find v(s3) at=97047.4p
.meas tran v_s4_68 find v(s4) at=97047.4p
.meas tran v_s5_68 find v(s5) at=97047.4p
.meas tran v_s6_68 find v(s6) at=97047.4p
.meas tran v_s7_68 find v(s7) at=97047.4p
.meas tran v_c4_68 find v(c4) at=97047.4p
.meas tran v_c8_68 find v(c8) at=97047.4p
.meas tran tl_s0_68 when v(s0)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s1_68 when v(s1)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s2_68 when v(s2)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s3_68 when v(s3)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s4_68 when v(s4)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s5_68 when v(s5)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s6_68 when v(s6)=0.9 cross=last from=95724p to=97117p
.meas tran tl_s7_68 when v(s7)=0.9 cross=last from=95724p to=97117p
.meas tran tl_c4_68 when v(c4)=0.9 cross=last from=95724p to=97117p
.meas tran tl_c8_68 when v(c8)=0.9 cross=last from=95724p to=97117p
.meas tran v_s0_69 find v(s0) at=98440.4p
.meas tran v_s1_69 find v(s1) at=98440.4p
.meas tran v_s2_69 find v(s2) at=98440.4p
.meas tran v_s3_69 find v(s3) at=98440.4p
.meas tran v_s4_69 find v(s4) at=98440.4p
.meas tran v_s5_69 find v(s5) at=98440.4p
.meas tran v_s6_69 find v(s6) at=98440.4p
.meas tran v_s7_69 find v(s7) at=98440.4p
.meas tran v_c4_69 find v(c4) at=98440.4p
.meas tran v_c8_69 find v(c8) at=98440.4p
.meas tran tl_s0_69 when v(s0)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s1_69 when v(s1)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s2_69 when v(s2)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s3_69 when v(s3)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s4_69 when v(s4)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s5_69 when v(s5)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s6_69 when v(s6)=0.9 cross=last from=97117p to=98510p
.meas tran tl_s7_69 when v(s7)=0.9 cross=last from=97117p to=98510p
.meas tran tl_c4_69 when v(c4)=0.9 cross=last from=97117p to=98510p
.meas tran tl_c8_69 when v(c8)=0.9 cross=last from=97117p to=98510p
.meas tran v_s0_70 find v(s0) at=99833.4p
.meas tran v_s1_70 find v(s1) at=99833.4p
.meas tran v_s2_70 find v(s2) at=99833.4p
.meas tran v_s3_70 find v(s3) at=99833.4p
.meas tran v_s4_70 find v(s4) at=99833.4p
.meas tran v_s5_70 find v(s5) at=99833.4p
.meas tran v_s6_70 find v(s6) at=99833.4p
.meas tran v_s7_70 find v(s7) at=99833.4p
.meas tran v_c4_70 find v(c4) at=99833.4p
.meas tran v_c8_70 find v(c8) at=99833.4p
.meas tran tl_s0_70 when v(s0)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s1_70 when v(s1)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s2_70 when v(s2)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s3_70 when v(s3)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s4_70 when v(s4)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s5_70 when v(s5)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s6_70 when v(s6)=0.9 cross=last from=98510p to=99903p
.meas tran tl_s7_70 when v(s7)=0.9 cross=last from=98510p to=99903p
.meas tran tl_c4_70 when v(c4)=0.9 cross=last from=98510p to=99903p
.meas tran tl_c8_70 when v(c8)=0.9 cross=last from=98510p to=99903p
.meas tran v_s0_71 find v(s0) at=101226p
.meas tran v_s1_71 find v(s1) at=101226p
.meas tran v_s2_71 find v(s2) at=101226p
.meas tran v_s3_71 find v(s3) at=101226p
.meas tran v_s4_71 find v(s4) at=101226p
.meas tran v_s5_71 find v(s5) at=101226p
.meas tran v_s6_71 find v(s6) at=101226p
.meas tran v_s7_71 find v(s7) at=101226p
.meas tran v_c4_71 find v(c4) at=101226p
.meas tran v_c8_71 find v(c8) at=101226p
.meas tran tl_s0_71 when v(s0)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s1_71 when v(s1)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s2_71 when v(s2)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s3_71 when v(s3)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s4_71 when v(s4)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s5_71 when v(s5)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s6_71 when v(s6)=0.9 cross=last from=99903p to=101296p
.meas tran tl_s7_71 when v(s7)=0.9 cross=last from=99903p to=101296p
.meas tran tl_c4_71 when v(c4)=0.9 cross=last from=99903p to=101296p
.meas tran tl_c8_71 when v(c8)=0.9 cross=last from=99903p to=101296p
.meas tran v_s0_72 find v(s0) at=102619p
.meas tran v_s1_72 find v(s1) at=102619p
.meas tran v_s2_72 find v(s2) at=102619p
.meas tran v_s3_72 find v(s3) at=102619p
.meas tran v_s4_72 find v(s4) at=102619p
.meas tran v_s5_72 find v(s5) at=102619p
.meas tran v_s6_72 find v(s6) at=102619p
.meas tran v_s7_72 find v(s7) at=102619p
.meas tran v_c4_72 find v(c4) at=102619p
.meas tran v_c8_72 find v(c8) at=102619p
.meas tran tl_s0_72 when v(s0)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s1_72 when v(s1)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s2_72 when v(s2)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s3_72 when v(s3)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s4_72 when v(s4)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s5_72 when v(s5)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s6_72 when v(s6)=0.9 cross=last from=101296p to=102689p
.meas tran tl_s7_72 when v(s7)=0.9 cross=last from=101296p to=102689p
.meas tran tl_c4_72 when v(c4)=0.9 cross=last from=101296p to=102689p
.meas tran tl_c8_72 when v(c8)=0.9 cross=last from=101296p to=102689p
.meas tran v_s0_73 find v(s0) at=104012p
.meas tran v_s1_73 find v(s1) at=104012p
.meas tran v_s2_73 find v(s2) at=104012p
.meas tran v_s3_73 find v(s3) at=104012p
.meas tran v_s4_73 find v(s4) at=104012p
.meas tran v_s5_73 find v(s5) at=104012p
.meas tran v_s6_73 find v(s6) at=104012p
.meas tran v_s7_73 find v(s7) at=104012p
.meas tran v_c4_73 find v(c4) at=104012p
.meas tran v_c8_73 find v(c8) at=104012p
.meas tran tl_s0_73 when v(s0)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s1_73 when v(s1)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s2_73 when v(s2)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s3_73 when v(s3)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s4_73 when v(s4)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s5_73 when v(s5)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s6_73 when v(s6)=0.9 cross=last from=102689p to=104082p
.meas tran tl_s7_73 when v(s7)=0.9 cross=last from=102689p to=104082p
.meas tran tl_c4_73 when v(c4)=0.9 cross=last from=102689p to=104082p
.meas tran tl_c8_73 when v(c8)=0.9 cross=last from=102689p to=104082p
.meas tran v_s0_74 find v(s0) at=105405p
.meas tran v_s1_74 find v(s1) at=105405p
.meas tran v_s2_74 find v(s2) at=105405p
.meas tran v_s3_74 find v(s3) at=105405p
.meas tran v_s4_74 find v(s4) at=105405p
.meas tran v_s5_74 find v(s5) at=105405p
.meas tran v_s6_74 find v(s6) at=105405p
.meas tran v_s7_74 find v(s7) at=105405p
.meas tran v_c4_74 find v(c4) at=105405p
.meas tran v_c8_74 find v(c8) at=105405p
.meas tran tl_s0_74 when v(s0)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s1_74 when v(s1)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s2_74 when v(s2)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s3_74 when v(s3)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s4_74 when v(s4)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s5_74 when v(s5)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s6_74 when v(s6)=0.9 cross=last from=104082p to=105475p
.meas tran tl_s7_74 when v(s7)=0.9 cross=last from=104082p to=105475p
.meas tran tl_c4_74 when v(c4)=0.9 cross=last from=104082p to=105475p
.meas tran tl_c8_74 when v(c8)=0.9 cross=last from=104082p to=105475p
.meas tran v_s0_75 find v(s0) at=106798p
.meas tran v_s1_75 find v(s1) at=106798p
.meas tran v_s2_75 find v(s2) at=106798p
.meas tran v_s3_75 find v(s3) at=106798p
.meas tran v_s4_75 find v(s4) at=106798p
.meas tran v_s5_75 find v(s5) at=106798p
.meas tran v_s6_75 find v(s6) at=106798p
.meas tran v_s7_75 find v(s7) at=106798p
.meas tran v_c4_75 find v(c4) at=106798p
.meas tran v_c8_75 find v(c8) at=106798p
.meas tran tl_s0_75 when v(s0)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s1_75 when v(s1)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s2_75 when v(s2)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s3_75 when v(s3)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s4_75 when v(s4)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s5_75 when v(s5)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s6_75 when v(s6)=0.9 cross=last from=105475p to=106868p
.meas tran tl_s7_75 when v(s7)=0.9 cross=last from=105475p to=106868p
.meas tran tl_c4_75 when v(c4)=0.9 cross=last from=105475p to=106868p
.meas tran tl_c8_75 when v(c8)=0.9 cross=last from=105475p to=106868p
.meas tran v_s0_76 find v(s0) at=108191p
.meas tran v_s1_76 find v(s1) at=108191p
.meas tran v_s2_76 find v(s2) at=108191p
.meas tran v_s3_76 find v(s3) at=108191p
.meas tran v_s4_76 find v(s4) at=108191p
.meas tran v_s5_76 find v(s5) at=108191p
.meas tran v_s6_76 find v(s6) at=108191p
.meas tran v_s7_76 find v(s7) at=108191p
.meas tran v_c4_76 find v(c4) at=108191p
.meas tran v_c8_76 find v(c8) at=108191p
.meas tran tl_s0_76 when v(s0)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s1_76 when v(s1)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s2_76 when v(s2)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s3_76 when v(s3)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s4_76 when v(s4)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s5_76 when v(s5)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s6_76 when v(s6)=0.9 cross=last from=106868p to=108261p
.meas tran tl_s7_76 when v(s7)=0.9 cross=last from=106868p to=108261p
.meas tran tl_c4_76 when v(c4)=0.9 cross=last from=106868p to=108261p
.meas tran tl_c8_76 when v(c8)=0.9 cross=last from=106868p to=108261p
.meas tran v_s0_77 find v(s0) at=109584p
.meas tran v_s1_77 find v(s1) at=109584p
.meas tran v_s2_77 find v(s2) at=109584p
.meas tran v_s3_77 find v(s3) at=109584p
.meas tran v_s4_77 find v(s4) at=109584p
.meas tran v_s5_77 find v(s5) at=109584p
.meas tran v_s6_77 find v(s6) at=109584p
.meas tran v_s7_77 find v(s7) at=109584p
.meas tran v_c4_77 find v(c4) at=109584p
.meas tran v_c8_77 find v(c8) at=109584p
.meas tran tl_s0_77 when v(s0)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s1_77 when v(s1)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s2_77 when v(s2)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s3_77 when v(s3)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s4_77 when v(s4)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s5_77 when v(s5)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s6_77 when v(s6)=0.9 cross=last from=108261p to=109654p
.meas tran tl_s7_77 when v(s7)=0.9 cross=last from=108261p to=109654p
.meas tran tl_c4_77 when v(c4)=0.9 cross=last from=108261p to=109654p
.meas tran tl_c8_77 when v(c8)=0.9 cross=last from=108261p to=109654p
.meas tran v_s0_78 find v(s0) at=110977p
.meas tran v_s1_78 find v(s1) at=110977p
.meas tran v_s2_78 find v(s2) at=110977p
.meas tran v_s3_78 find v(s3) at=110977p
.meas tran v_s4_78 find v(s4) at=110977p
.meas tran v_s5_78 find v(s5) at=110977p
.meas tran v_s6_78 find v(s6) at=110977p
.meas tran v_s7_78 find v(s7) at=110977p
.meas tran v_c4_78 find v(c4) at=110977p
.meas tran v_c8_78 find v(c8) at=110977p
.meas tran tl_s0_78 when v(s0)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s1_78 when v(s1)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s2_78 when v(s2)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s3_78 when v(s3)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s4_78 when v(s4)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s5_78 when v(s5)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s6_78 when v(s6)=0.9 cross=last from=109654p to=111047p
.meas tran tl_s7_78 when v(s7)=0.9 cross=last from=109654p to=111047p
.meas tran tl_c4_78 when v(c4)=0.9 cross=last from=109654p to=111047p
.meas tran tl_c8_78 when v(c8)=0.9 cross=last from=109654p to=111047p
.meas tran v_s0_79 find v(s0) at=112370p
.meas tran v_s1_79 find v(s1) at=112370p
.meas tran v_s2_79 find v(s2) at=112370p
.meas tran v_s3_79 find v(s3) at=112370p
.meas tran v_s4_79 find v(s4) at=112370p
.meas tran v_s5_79 find v(s5) at=112370p
.meas tran v_s6_79 find v(s6) at=112370p
.meas tran v_s7_79 find v(s7) at=112370p
.meas tran v_c4_79 find v(c4) at=112370p
.meas tran v_c8_79 find v(c8) at=112370p
.meas tran tl_s0_79 when v(s0)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s1_79 when v(s1)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s2_79 when v(s2)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s3_79 when v(s3)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s4_79 when v(s4)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s5_79 when v(s5)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s6_79 when v(s6)=0.9 cross=last from=111047p to=112440p
.meas tran tl_s7_79 when v(s7)=0.9 cross=last from=111047p to=112440p
.meas tran tl_c4_79 when v(c4)=0.9 cross=last from=111047p to=112440p
.meas tran tl_c8_79 when v(c8)=0.9 cross=last from=111047p to=112440p
.meas tran v_s0_80 find v(s0) at=113763p
.meas tran v_s1_80 find v(s1) at=113763p
.meas tran v_s2_80 find v(s2) at=113763p
.meas tran v_s3_80 find v(s3) at=113763p
.meas tran v_s4_80 find v(s4) at=113763p
.meas tran v_s5_80 find v(s5) at=113763p
.meas tran v_s6_80 find v(s6) at=113763p
.meas tran v_s7_80 find v(s7) at=113763p
.meas tran v_c4_80 find v(c4) at=113763p
.meas tran v_c8_80 find v(c8) at=113763p
.meas tran tl_s0_80 when v(s0)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s1_80 when v(s1)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s2_80 when v(s2)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s3_80 when v(s3)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s4_80 when v(s4)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s5_80 when v(s5)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s6_80 when v(s6)=0.9 cross=last from=112440p to=113833p
.meas tran tl_s7_80 when v(s7)=0.9 cross=last from=112440p to=113833p
.meas tran tl_c4_80 when v(c4)=0.9 cross=last from=112440p to=113833p
.meas tran tl_c8_80 when v(c8)=0.9 cross=last from=112440p to=113833p
.meas tran v_s0_81 find v(s0) at=115156p
.meas tran v_s1_81 find v(s1) at=115156p
.meas tran v_s2_81 find v(s2) at=115156p
.meas tran v_s3_81 find v(s3) at=115156p
.meas tran v_s4_81 find v(s4) at=115156p
.meas tran v_s5_81 find v(s5) at=115156p
.meas tran v_s6_81 find v(s6) at=115156p
.meas tran v_s7_81 find v(s7) at=115156p
.meas tran v_c4_81 find v(c4) at=115156p
.meas tran v_c8_81 find v(c8) at=115156p
.meas tran tl_s0_81 when v(s0)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s1_81 when v(s1)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s2_81 when v(s2)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s3_81 when v(s3)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s4_81 when v(s4)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s5_81 when v(s5)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s6_81 when v(s6)=0.9 cross=last from=113833p to=115226p
.meas tran tl_s7_81 when v(s7)=0.9 cross=last from=113833p to=115226p
.meas tran tl_c4_81 when v(c4)=0.9 cross=last from=113833p to=115226p
.meas tran tl_c8_81 when v(c8)=0.9 cross=last from=113833p to=115226p
.meas tran v_s0_82 find v(s0) at=116549p
.meas tran v_s1_82 find v(s1) at=116549p
.meas tran v_s2_82 find v(s2) at=116549p
.meas tran v_s3_82 find v(s3) at=116549p
.meas tran v_s4_82 find v(s4) at=116549p
.meas tran v_s5_82 find v(s5) at=116549p
.meas tran v_s6_82 find v(s6) at=116549p
.meas tran v_s7_82 find v(s7) at=116549p
.meas tran v_c4_82 find v(c4) at=116549p
.meas tran v_c8_82 find v(c8) at=116549p
.meas tran tl_s0_82 when v(s0)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s1_82 when v(s1)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s2_82 when v(s2)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s3_82 when v(s3)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s4_82 when v(s4)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s5_82 when v(s5)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s6_82 when v(s6)=0.9 cross=last from=115226p to=116619p
.meas tran tl_s7_82 when v(s7)=0.9 cross=last from=115226p to=116619p
.meas tran tl_c4_82 when v(c4)=0.9 cross=last from=115226p to=116619p
.meas tran tl_c8_82 when v(c8)=0.9 cross=last from=115226p to=116619p
.meas tran v_s0_83 find v(s0) at=117942p
.meas tran v_s1_83 find v(s1) at=117942p
.meas tran v_s2_83 find v(s2) at=117942p
.meas tran v_s3_83 find v(s3) at=117942p
.meas tran v_s4_83 find v(s4) at=117942p
.meas tran v_s5_83 find v(s5) at=117942p
.meas tran v_s6_83 find v(s6) at=117942p
.meas tran v_s7_83 find v(s7) at=117942p
.meas tran v_c4_83 find v(c4) at=117942p
.meas tran v_c8_83 find v(c8) at=117942p
.meas tran tl_s0_83 when v(s0)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s1_83 when v(s1)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s2_83 when v(s2)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s3_83 when v(s3)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s4_83 when v(s4)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s5_83 when v(s5)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s6_83 when v(s6)=0.9 cross=last from=116619p to=118012p
.meas tran tl_s7_83 when v(s7)=0.9 cross=last from=116619p to=118012p
.meas tran tl_c4_83 when v(c4)=0.9 cross=last from=116619p to=118012p
.meas tran tl_c8_83 when v(c8)=0.9 cross=last from=116619p to=118012p
.meas tran v_s0_84 find v(s0) at=119335p
.meas tran v_s1_84 find v(s1) at=119335p
.meas tran v_s2_84 find v(s2) at=119335p
.meas tran v_s3_84 find v(s3) at=119335p
.meas tran v_s4_84 find v(s4) at=119335p
.meas tran v_s5_84 find v(s5) at=119335p
.meas tran v_s6_84 find v(s6) at=119335p
.meas tran v_s7_84 find v(s7) at=119335p
.meas tran v_c4_84 find v(c4) at=119335p
.meas tran v_c8_84 find v(c8) at=119335p
.meas tran tl_s0_84 when v(s0)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s1_84 when v(s1)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s2_84 when v(s2)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s3_84 when v(s3)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s4_84 when v(s4)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s5_84 when v(s5)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s6_84 when v(s6)=0.9 cross=last from=118012p to=119405p
.meas tran tl_s7_84 when v(s7)=0.9 cross=last from=118012p to=119405p
.meas tran tl_c4_84 when v(c4)=0.9 cross=last from=118012p to=119405p
.meas tran tl_c8_84 when v(c8)=0.9 cross=last from=118012p to=119405p
.meas tran v_s0_85 find v(s0) at=120728p
.meas tran v_s1_85 find v(s1) at=120728p
.meas tran v_s2_85 find v(s2) at=120728p
.meas tran v_s3_85 find v(s3) at=120728p
.meas tran v_s4_85 find v(s4) at=120728p
.meas tran v_s5_85 find v(s5) at=120728p
.meas tran v_s6_85 find v(s6) at=120728p
.meas tran v_s7_85 find v(s7) at=120728p
.meas tran v_c4_85 find v(c4) at=120728p
.meas tran v_c8_85 find v(c8) at=120728p
.meas tran tl_s0_85 when v(s0)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s1_85 when v(s1)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s2_85 when v(s2)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s3_85 when v(s3)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s4_85 when v(s4)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s5_85 when v(s5)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s6_85 when v(s6)=0.9 cross=last from=119405p to=120798p
.meas tran tl_s7_85 when v(s7)=0.9 cross=last from=119405p to=120798p
.meas tran tl_c4_85 when v(c4)=0.9 cross=last from=119405p to=120798p
.meas tran tl_c8_85 when v(c8)=0.9 cross=last from=119405p to=120798p
.meas tran v_s0_86 find v(s0) at=122121p
.meas tran v_s1_86 find v(s1) at=122121p
.meas tran v_s2_86 find v(s2) at=122121p
.meas tran v_s3_86 find v(s3) at=122121p
.meas tran v_s4_86 find v(s4) at=122121p
.meas tran v_s5_86 find v(s5) at=122121p
.meas tran v_s6_86 find v(s6) at=122121p
.meas tran v_s7_86 find v(s7) at=122121p
.meas tran v_c4_86 find v(c4) at=122121p
.meas tran v_c8_86 find v(c8) at=122121p
.meas tran tl_s0_86 when v(s0)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s1_86 when v(s1)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s2_86 when v(s2)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s3_86 when v(s3)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s4_86 when v(s4)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s5_86 when v(s5)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s6_86 when v(s6)=0.9 cross=last from=120798p to=122191p
.meas tran tl_s7_86 when v(s7)=0.9 cross=last from=120798p to=122191p
.meas tran tl_c4_86 when v(c4)=0.9 cross=last from=120798p to=122191p
.meas tran tl_c8_86 when v(c8)=0.9 cross=last from=120798p to=122191p
.meas tran v_s0_87 find v(s0) at=123514p
.meas tran v_s1_87 find v(s1) at=123514p
.meas tran v_s2_87 find v(s2) at=123514p
.meas tran v_s3_87 find v(s3) at=123514p
.meas tran v_s4_87 find v(s4) at=123514p
.meas tran v_s5_87 find v(s5) at=123514p
.meas tran v_s6_87 find v(s6) at=123514p
.meas tran v_s7_87 find v(s7) at=123514p
.meas tran v_c4_87 find v(c4) at=123514p
.meas tran v_c8_87 find v(c8) at=123514p
.meas tran tl_s0_87 when v(s0)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s1_87 when v(s1)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s2_87 when v(s2)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s3_87 when v(s3)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s4_87 when v(s4)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s5_87 when v(s5)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s6_87 when v(s6)=0.9 cross=last from=122191p to=123584p
.meas tran tl_s7_87 when v(s7)=0.9 cross=last from=122191p to=123584p
.meas tran tl_c4_87 when v(c4)=0.9 cross=last from=122191p to=123584p
.meas tran tl_c8_87 when v(c8)=0.9 cross=last from=122191p to=123584p
.meas tran v_s0_88 find v(s0) at=124907p
.meas tran v_s1_88 find v(s1) at=124907p
.meas tran v_s2_88 find v(s2) at=124907p
.meas tran v_s3_88 find v(s3) at=124907p
.meas tran v_s4_88 find v(s4) at=124907p
.meas tran v_s5_88 find v(s5) at=124907p
.meas tran v_s6_88 find v(s6) at=124907p
.meas tran v_s7_88 find v(s7) at=124907p
.meas tran v_c4_88 find v(c4) at=124907p
.meas tran v_c8_88 find v(c8) at=124907p
.meas tran tl_s0_88 when v(s0)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s1_88 when v(s1)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s2_88 when v(s2)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s3_88 when v(s3)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s4_88 when v(s4)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s5_88 when v(s5)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s6_88 when v(s6)=0.9 cross=last from=123584p to=124977p
.meas tran tl_s7_88 when v(s7)=0.9 cross=last from=123584p to=124977p
.meas tran tl_c4_88 when v(c4)=0.9 cross=last from=123584p to=124977p
.meas tran tl_c8_88 when v(c8)=0.9 cross=last from=123584p to=124977p
.end
