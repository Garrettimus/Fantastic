; som da tela de credito (arcade, MAME: AY 1, 2 canais)
mus_credito_0:
        dw 93,6, 125,6, 93,6, 83,12, 0FFFFh
mus_credito_1:
        dw 125,6, 186,6, 125,6, 111,12, 0FFFFh
mus_credito_2:
        dw 0,30, 0FFFFh
mus_credito:  dw mus_credito_0,mus_credito_1,mus_credito_2, 7159
