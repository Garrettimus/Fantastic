; mus_desafio_ini: arcade (MAME, AY 1, quadros 520-684), envelope [12288]
mus_desafio_ini_0:
        dw 176,18, 176,9, 157,9, 140,9, 132,24, 125,6, 132,12, 111,6
        dw 83,12, 74,6, 83,12, 99,6, 93,6, 99,6, 111,6, 83,6
        dw 99,6, 111,6
        dw 0FFFFh
mus_desafio_ini_1:
        dw 210,18, 210,9, 198,9, 235,9, 210,21, 16582,3, 198,3, 16570,3
        dw 186,12, 186,3, 16516,3, 132,12, 132,3, 16495,3, 111,12, 111,3
        dw 16550,3, 166,6, 166,3, 16495,3, 111,3, 16550,3, 166,6, 166,3
        dw 16495,3, 111,3
        dw 0FFFFh
mus_desafio_ini_2:
        dw 0FFFFh
mus_desafio_ini: dw mus_desafio_ini_0,mus_desafio_ini_1,mus_desafio_ini_2, 7159   ; (ultimo: periodo do envelope)
