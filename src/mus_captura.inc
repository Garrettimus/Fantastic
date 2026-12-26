; mus_captura: arcade (MAME, AY 1, quadros 5579-5783), envelope [8192]
mus_captura_0:
        dw 148,6, 444,6, 166,6, 296,6, 186,6, 222,6, 198,6, 296,6
        dw 222,6, 280,6, 249,6, 296,6, 280,6, 333,6, 296,6, 280,6
        dw 333,6, 296,6, 296,6, 333,6, 280,6, 373,6, 249,6, 333,6
        dw 280,6, 296,6, 235,6, 296,6, 222,36
        dw 0FFFFh
mus_captura_1:
        dw 0FFFFh
mus_captura_2:
        dw 0FFFFh
mus_captura: dw mus_captura_0,mus_captura_1,mus_captura_2, 4773   ; (ultimo: periodo do envelope)
