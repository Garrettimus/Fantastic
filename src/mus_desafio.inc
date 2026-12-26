; mus_desafio: arcade (MAME, AY 1, quadros 2254-2470), envelope [16384]
mus_desafio_0:
        dw 166,12, 125,6, 111,12, 93,6, 99,12, 74,6, 83,12, 66,6
        dw 62,12, 70,6, 79,12, 83,6, 93,12, 105,6, 111,18, 70,12
        dw 79,6, 83,12, 93,6, 105,6, 111,6, 125,6, 166,6, 125,6
        dw 132,6, 125,20
        dw 0FFFFh
mus_desafio_1:
        dw 0,18, 249,12, 249,6, 249,12, 249,6, 249,12, 249,6, 249,12
        dw 249,6, 249,12, 249,6, 249,12, 249,6, 0,36, 280,12, 280,6
        dw 280,6, 280,6, 280,6
        dw 0FFFFh
mus_desafio_2:
        dw 0FFFFh
mus_desafio: dw mus_desafio_0,mus_desafio_1,mus_desafio_2, 9545   ; (ultimo: periodo do envelope)
