; mus_inicio: arcade (MAME, AY 1, quadros 403-619), envelope [14336]
mus_inicio_0:
        dw 99,12, 125,6, 111,12, 93,6, 99,12, 125,6, 111,12, 83,6
        dw 74,12, 83,6, 93,12, 99,6, 111,12, 125,6, 132,12, 111,6
        dw 83,12, 74,6, 83,12, 99,6, 93,6, 99,6, 111,6, 83,6
        dw 99,6, 111,6
        dw 0FFFFh
mus_inicio_1:
        dw 0,66, 99,6, 93,12, 99,6, 111,12, 125,6, 166,12, 198,6
        dw 186,12, 186,6, 132,12, 132,6, 111,12, 111,6, 166,6, 166,6
        dw 111,6, 166,6, 166,6, 111,6
        dw 0FFFFh
mus_inicio_2:
        dw 0FFFFh
mus_inicio: dw mus_inicio_0,mus_inicio_1,mus_inicio_2, 8352   ; (ultimo: periodo do envelope)
