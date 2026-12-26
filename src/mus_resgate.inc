; musica do resgate da nave (transcrita do video do arcade)
mus_resgate_0:
        dw 190,10, 0,2, 202,10, 0,2
        dw 226,10, 0,1, 254,11, 0,3, 285,9, 0,1
        dw 302,9, 0,4, 339,10, 0,7, 339,10, 0,2
        dw 381,10, 0,2, 339,11, 0,1, 302,19
        dw 0FFFFh
mus_resgate_1:
        dw 0,6, 226,10, 0,2, 302,11, 0,1
        dw 285,9, 0,3, 302,8, 0,4, 339,9, 0,3
        dw 285,10, 0,1, 302,17, 0,1, 285,11, 0,1
        dw 254,11, 0,1, 285,9, 0,3, 240,10
        dw 0FFFFh
mus_resgate_2:
        dw 0,10
        dw 0FFFFh
mus_resgate: dw mus_resgate_0,mus_resgate_1,mus_resgate_2, 0
