; mus_vida: arcade (MAME, AY 1, quadros 2598-2624), envelope [0, 12288]
mus_vida_0:
        dw 111,6, 148,6, 176,6, 99,6, 118,6
        dw 0FFFFh
mus_vida_1:
        dw 148,6, 176,6, 222,6, 118,6, 148,6
        dw 0FFFFh
mus_vida_2:
        dw 176,6, 222,6, 296,6, 148,6, 166,6
        dw 0FFFFh
mus_vida: dw mus_vida_0,mus_vida_1,mus_vida_2, 7159   ; (ultimo: periodo do envelope)
