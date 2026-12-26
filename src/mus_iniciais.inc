; mus_iniciais: arcade (MAME, AY 1, quadros 6422-6638), envelope [16384]
mus_iniciais_0:
        dw 186,6, 222,6, 280,6, 186,6, 222,6, 280,6, 186,6, 222,6
        dw 280,6, 186,6, 222,6, 186,6, 166,6, 210,6, 249,6, 166,6
        dw 210,6, 249,6, 166,6, 210,6, 249,6, 166,6, 210,6, 166,6
        dw 176,6, 210,6, 249,6, 176,6, 210,6, 249,6, 176,6, 210,6
        dw 249,6, 176,6, 210,6, 176,6
        dw 0FFFFh
mus_iniciais_1:
        dw 0FFFFh
mus_iniciais_2:
        dw 0FFFFh
mus_iniciais: dw mus_iniciais_0,mus_iniciais_1,mus_iniciais_2, 9545   ; (ultimo: periodo do envelope)
