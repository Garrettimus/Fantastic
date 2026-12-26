; gerado por gen_txt.py
sc_attract:
        db 1
        db 5,30
        db 2
        dw t_fant
        db 96,32,7
        db 5,120
        db 4,76,58
        db 4,156,58
        db 2
        dw t_pont
        db 104,56,7
        db 5,100
        db 3,80,78,76
        db 2
        dw t_p1
        db 112,80,7
        db 5,20
        db 3,120,78,92
        db 2
        dw t_p2
        db 112,96,7
        db 5,80
        db 3,0,27,130
        db 3,0,92,130
        db 3,0,118,116
        db 3,0,147,130
        db 3,0,200,130
        db 3,120,164,146
        db 3,120,182,146
        db 3,120,219,146
        db 5,80
        db 15
        db 1
        db 5,30
        db 2
        dw t_her
        db 88,64,7
        db 2
        dw t_5m
        db 88,88,7
        db 2
        dw t_tab
        db 16,120,3
        db 12,136,12
        db 5,250
        db 5,100
        db 7,0
sc_credit:
        db 1
        db 5,20
        db 2
        dw t_use
        db 88,72,7
        db 2
        dw t_1j
        db 96,88,7
        db 2
        dw t_b1
        db 24,120,3
        db 2
        dw t_b2
        db 24,136,3
        db 2
        dw t_b3
        db 24,152,3
        db 2
        dw t_cr
        db 152,204,3
        db 5,255
        db 5,255
        db 7,1
sc_intro:
        db 1
        db 5,20
        db 2
        dw t_jog
        db 92,104,3
        db 5,120
        db 8,104
        db 6
        db 9
        db 5,120
        db 8,104
        db 7,3
sc_stage:
        db 5,90
        db 9
        db 5,120
        db 8,104
        db 7,6
sc_over:
        db 2
        dw t_over
        db 84,112,3
        db 5,200
        db 7,7
sc_result:
        db 1
        db 5,30
        db 2
        dw t_res
        db 80,96,7
        db 5,30
        db 2
        dw t_disp
        db 16,128,3
        db 10,0,168,128
        db 5,30
        db 2
        dw t_cert
        db 16,152,3
        db 10,1,168,152
        db 5,30
        db 2
        dw t_pct
        db 16,176,3
        db 10,2,168,176
        db 5,250
        db 5,50
        db 11
sc_entry:
        db 1
        db 2
        dw t_ent
        db 56,40,7
        db 2
        dw t_nome
        db 88,53,7
        db 2
        dw t_l1
        db 56,73,7
        db 2
        dw t_l2
        db 56,86,7
        db 2
        dw t_l3
        db 56,99,3
        db 2
        dw t_erafim
        db 184,99,3
        db 2
        dw t_reg
        db 64,119,3
        db 12,139,13
        db 13
sc_fin:
        db 8,119
        db 2
        dw t_benv
        db 64,119,3
        db 5,150
        db 7,0
sc_chal:
        db 5,60
        db 14
        db 5,250
        db 5,50
        db 8,128
        db 8,144
        db 7,5
t_fant: db 22,17,30,36,17,35,36,25,19,255   ; FANTASTIC
t_pont: db 32,31,30,36,31,35,255   ; PONTOS
t_p1: db 5,0,16,16,16,1,0,0,255   ; 50   100
t_p2: db 8,0,16,16,16,1,6,0,255   ; 80   160
t_her: db 31,35,16,24,21,34,31,25,35,255   ; OS HEROIS
t_5m: db 5,16,29,21,28,24,31,34,21,35,255   ; 5 MELHORES
t_tab: db 29,21,28,24,31,34,21,35,16,32,28,17,19,17,34,21,35,16,30,31,29,21,255   ; MELHORES PLACARES NOME
t_use: db 37,35,21,16,35,45,16,18,31,36,44,31,255   ; USE SÓ BOTÃO
t_1j: db 1,16,26,31,23,17,20,31,34,255   ; 1 JOGADOR
t_b1: db 32,34,25,29,21,25,34,31,16,18,31,30,37,35,16,16,2,0,0,0,0,16,32,36,35,255   ; PRIMEIRO BONUS  20000 PTS
t_b2: db 35,21,23,37,30,20,31,16,16,18,31,30,37,35,16,16,8,0,0,0,0,16,32,36,35,255   ; SEGUNDO  BONUS  80000 PTS
t_b3: db 21,16,32,17,34,17,16,19,17,20,17,16,16,8,0,0,0,0,16,32,36,35,255   ; E PARA CADA  80000 PTS
t_cr: db 19,34,21,20,25,36,31,16,16,1,255   ; CREDITO  1
t_jog: db 26,31,23,17,20,31,34,16,1,255   ; JOGADOR 1
t_over: db 22,25,29,16,20,21,16,26,31,23,31,255   ; FIM DE JOGO
t_res: db 34,21,35,37,28,36,17,20,31,35,255   ; RESULTADOS
t_disp: db 36,25,34,31,35,16,20,25,35,32,17,34,17,20,31,35,255   ; TIROS DISPARADOS
t_cert: db 36,25,34,31,35,16,19,21,34,36,31,35,255   ; TIROS CERTOS
t_pct: db 46,17,19,21,34,36,31,35,255   ; %ACERTOS
t_ent: db 21,30,36,34,21,16,35,37,17,35,16,25,30,25,19,25,17,25,35,255   ; ENTRE SUAS INICIAIS
t_nome: db 30,31,29,21,255   ; NOME
t_l1: db 17,16,18,16,19,16,20,16,21,16,22,16,23,16,24,16,25,16,26,255   ; A B C D E F G H I J
t_l2: db 27,16,28,16,29,16,30,16,31,16,32,16,33,16,34,16,35,16,36,255   ; K L M N O P Q R S T
t_l3: db 37,16,38,16,39,16,40,16,41,16,42,255   ; U V W X Y Z
t_reg: db 34,21,23,16,16,16,36,21,29,32,31,255   ; REG   TEMPO
t_pronto: db 32,34,31,30,36,31,255   ; PRONTO
t_desf: db 20,21,35,17,22,25,31,255   ; DESAFIO
t_tc: db 36,25,34,31,35,16,19,21,34,36,31,35,16,255   ; TIROS CERTOS 
t_sb: db 35,37,32,21,34,16,18,31,30,37,35,16,1,0,0,0,0,255   ; SUPER BONUS 10000
t_bon: db 18,31,30,37,35,16,255   ; BONUS 
t_benv: db 18,21,30,38,25,30,20,31,16,17,31,16,19,28,37,18,21,255   ; BENVINDO AO CLUBE
t_estg: db 21,35,36,17,23,25,31,16,255   ; ESTAGIO 
t_erafim: db 47,48,16,49,50,51,255   ; ERA FIM (letras pequenas)
