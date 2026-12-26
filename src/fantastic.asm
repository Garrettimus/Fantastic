; Fantastic - tela de teste 2 para MSX2 (cartucho 32 KB, 4000h-BFFFh)
; SCREEN 5: formacao desenhada no bitmap (copias HMMM do VDP a partir
; de uma folha na pagina 1 da VRAM), batendo as asas; fundo de estrelas
; por software; nave do jogador e tiro como sprites de 2 planos (cor OU).
; Controles: cursores ou joystick 1; ESPACO ou botao 1 atira.

CHGMOD  equ 005Fh
WRTVDP  equ 0047h
FILVRM  equ 0056h
LDIRVM  equ 005Ch
GTSTCK  equ 00D5h
GTTRIG  equ 00D8h
SNSMAT  equ 0141h
GRPPRT  equ 008Dh
RG1SAV  equ 0F3E0h
FORCLR  equ 0F3E9h
BAKCLR  equ 0F3EBh
LOGOPR  equ 0FB02h
GRPACX  equ 0FCB7h
GRPACY  equ 0FCB9h

SPRCOL  equ 7400h
SPRATR  equ 7600h
SPRPAT  equ 7800h
NSTAR   equ 126            ; processadas em 3 partes de 42
SHIPY   equ 186

; variaveis (RAM da pagina 3)
attr    equ 0C400h      ; 31 sprites x 4 bytes
enemy   equ 0C300h      ; 12 inimigos x 16 bytes (9 = chefe atingido)
colbuf  equ 0C4C0h      ; cores dos sprites de inimigos (2 por inimigo)
present equ 0C4E0h      ; 40: 0 vazio, 1 ocupado, 2 chefe ja atingido (azul)
wtime   equ 0C210h      ; relogio das levas (16 bits)
wnext   equ 0C212h
sndA    equ 0C214h      ; ponteiros dos efeitos: A tiro, B entrada, C raio
sndB    equ 0C216h
sndC    equ 0C218h
WRTPSG  equ 0093h
sndX    equ 0C21Ah      ; efeito de explosao (ruido, canal A)
expt    equ 0C21Ch      ; explosao: quadros restantes (0 = nenhuma)
expx    equ 0C21Dh
expy    equ 0C21Eh
score   equ 0C220h      ; 3 bytes BCD
scorep  equ 0C223h      ; placar mudou
fcell   equ 0C224h      ; 5 bytes: apagar celula da formacao
ptmp    equ 0C250h      ; 12 bytes: caixa de um caractere + texto de 1 letra
hiscore equ 0C22Eh      ; 3 bytes BCD
nbuf    equ 0C2D0h      ; ate 12 caracteres para imprimir
divet   equ 0C238h      ; contagem para o proximo mergulho
divesnd equ 0C239h
hittype equ 0C23Ah      ; 1 = mosca azul (som proprio)
gstate  equ 0C23Ch      ; 0 atracao, 1 credito, 2 abertura, 3 jogo
sptr    equ 0C23Dh      ; roteiro da tela atual
swait   equ 0C23Fh      ; espera do roteiro (quadros)
tptr    equ 0C240h      ; maquina de escrever: texto, x, y, cor
tx      equ 0C242h
ty      equ 0C243h
tcol    equ 0C244h
shipvis equ 0C245h      ; nave visivel
keyp    equ 0C246h      ; ESPACO no quadro anterior
icon3   equ 0C247h      ; 3 bytes: x, y, celula
nicons  equ 0C24Ah      ; icones desenhados na tela atual
icount  equ 0C24Bh
musp    equ 0C2A0h      ; musica: 3 ponteiros
musc    equ 0C2A6h      ; 3 contadores (quadros)
diconi  equ 0C3DAh      ; demonstracao: icone que vai mergulhar
nextb   equ 0C3DBh      ; proxima vida extra (x10000)
hitpri  equ 0C3D9h      ; som de acerto tocando no canal A (tiro nao corta)
muson   equ 0C2A9h      ; musica tocando
dmir    equ 0C2AAh      ; lado do mergulho atual
grp     equ 0C2ABh      ; 2 bytes: chefe do grupo (0 = sem grupo)
lcount  equ 0C2ADh      ; contagem de mergulhos (1 em 3 e de chefe)
popt    equ 0C2AEh      ; pontos flutuantes: tempo, x, y
popx    equ 0C2AFh
popy    equ 0C2B0h
eb      equ 0C2B2h      ; 2 tiros inimigos x (y, x, dx); y=0 livre
lives   equ 0C2B8h      ; vidas restantes (incluindo a nave em jogo)
deadt   equ 0C2B9h      ; contagem apos a nave ser destruida
capst   equ 0C2BAh      ; captura: 0 nada,1 descendo,2 raio,3 puxando,4 presa,6 caindo
capboss equ 0C2BBh      ; 2 bytes: chefe que leva a nave
capx    equ 0C2BDh
capy    equ 0C2BEh
dual    equ 0C2BFh      ; nave dupla
beamt   equ 0C2C0h      ; (redefinido: tempo do raio do chefe)
beamx   equ 0C2C1h      ; deslocamento x do raio
stage   equ 0C2C2h      ; fase atual (1..)
shots   equ 0C2C4h      ; tiros disparados (16 bits)
hits    equ 0C2C6h      ; tiros certos (16 bits)
pncol   equ 0C2C8h      ; cor de printnum
newrank equ 0C2C9h      ; posicao do novo recorde (FFh = nenhuma)
entact  equ 0C2CAh      ; entrada de iniciais ativa
curpos  equ 0C2CBh
namelen equ 0C2CCh
etimer  equ 0C2CDh
esec    equ 0C2CEh
eprev   equ 0C2CFh      ; direcao/botao anteriores (bits)
erep    equ 0C2DCh
chal    equ 0C2DDh      ; fase de desafio em andamento
chits   equ 0C2DEh      ; acertos no desafio
wlast   equ 0C3C0h      ; tempo da ultima leva
pext    equ 0C3CDh      ; explosao grande da nave do jogador (quadros)
pexx    equ 0C3CEh
pexy    equ 0C3CFh
qslot   equ 0C3CAh      ; fila de redesenho da formacao (VDP em paralelo)
qcnt    equ 0C3CBh
qdx     equ 0C3CCh
iconon  equ 0C3E0h      ; 16: icone ainda na tela (1) ou ja saiu (0)
dclock  equ 0C3D2h      ; demonstracao: relogio, roteiro, alvo da nave
dptr    equ 0C3D4h
dtarg   equ 0C3D6h
musenv  equ 0C3D0h      ; periodo do envelope da musica (0 = volume fixo)
fshow   equ 0C3C6h      ; bandeiras ja mostradas no inicio da fase
ftot    equ 0C3C7h
ftim    equ 0C3C8h
flimit  equ 0C3C9h
deadk   equ 0C3C5h      ; 1 = pausa apos a captura (JOGADOR 1 / PRONTO)
capslot equ 0C3C4h      ; lugar na formacao do chefe que capturou a nave
capspin equ 0C3C3h      ; nave capturada girando ao voltar com o chefe
apfase  equ 0C3C2h      ; demonstracao: 0 = nave indo ate a borda direita
formy   equ 0C2E0h      ; deslocamento vertical da formacao (demonstracao)
dtime   equ 0C2DFh      ; demonstracao: tempo restante (x4 quadros)
ghits   equ 0C2D0h-5    ; acertos por grupo (5)
hs      equ 0C300h-30   ; 5 x (placar BCD 3 + nome 3)
beamt0  equ 0C0FFh
icons   equ 0C260h      ; ate 16 x (x, y, celula)      ; canal B tocando o som de mergulho      ; ponteiro para o proximo evento
NENEMY  equ 11
stars   equ 0C020h      ; 126 x (x,y,cor)
frame   equ 0C200h
flap    equ 0C201h
shipx   equ 0C202h
shoty   equ 0C203h
shotx   equ 0C204h
firep   equ 0C205h
sway    equ 0C206h      ; deslocamento do bloco de cima (0..64)
olds    equ 0C207h
swdir   equ 0C208h
dxo     equ 0C209h
beamto  equ 0C20Ah
beamon  equ 0C20Bh
beamph  equ 0C20Ch
redraw  equ 0C20Dh

        org 4000h
        db "AB"
        dw start
        ds 12,0

start:
        call 0138h              ; RSLREG: liga a pagina 2 (8000h) no slot do cartucho
        rrca
        rrca
        and 3
        ld c,a
        ld b,0
        ld hl,0FCC1h            ; EXPTBL
        add hl,bc
        ld a,(hl)
        and 80h
        or c
        ld c,a
        inc hl
        inc hl
        inc hl
        inc hl
        ld a,(hl)               ; SLTTBL
        and 0Ch
        or c
        ld h,80h
        call 0024h              ; ENASLT
        xor a                   ; fundo cor 0 (CHGMOD limpa a tela com BAKCLR)
        ld (BAKCLR),a
        ld a,5
        call CHGMOD
        ld a,(RG1SAV)           ; sprites 16x16
        and 0FCh
        or 2
        ld b,a
        ld c,1
        call WRTVDP

        di
        call vdpwait            ; limpa a pagina 0 com a cor 0 (HMMV)
        ld a,36
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld hl,clrcmd
        ld bc,11*256+9Bh
        otir
        call vdpwait
        xor a                   ; paleta: 0-7 jogo, 8-15 estrelas
        out (99h),a
        ld a,90h
        out (99h),a
        ld hl,pal
        ld bc,32*256+9Ah
        otir

        ld hl,8000h             ; folha da formacao -> VRAM 8000h (y=256)
        call setw
        ld hl,sheet
        ld de,16*128
        call outblk
        ld hl,pdig              ; algarismos pequenos dos pontos -> VRAM y=480/488
        ld de,0F000h
        call pdrows
        ld de,0F400h
        call pdrows
        ld hl,SPRPAT            ; padroes: nave (0,4) e tiro (8,12)
        call setw
        ld hl,shippat
        ld de,2048
        call outblk
        ei

        ld hl,SPRCOL            ; cores dos 20 sprites (plano 0 / plano 1 + CC)
        ld de,colt
        ld b,32
colp:   push bc
        push de
        push hl
        ld a,(de)
        ld bc,16
        call FILVRM
        pop hl
        ld de,16
        add hl,de
        pop de
        inc de
        pop bc
        djnz colp

        di                      ; interrupcao propria (IM 2): so reconhece o VDP;
        ld hl,0C600h            ; sem a varredura de teclado da BIOS (mais rapido)
        ld de,0C601h
        ld bc,256
        ld (hl),0C7h
        ldir
        ld a,0C3h               ; 0C7C7h: jp isr
        ld (0C7C7h),a
        ld hl,isr
        ld (0C7C8h),hl
        ld a,0C6h
        ld i,a
        im 2
        ei

        ld hl,starinit          ; variaveis
        ld de,stars
        ld bc,NSTAR*3
        ldir
        xor a
        ld (frame),a
        ld (flap),a
        ld (shoty),a
        ld (firep),a
        ld (sway),a
        ld (olds),a
        ld (beamon),a
        inc a
        ld (redraw),a           ; 1o desenho de todas as estrelas
        dec a
        dec a
        ld (beamt),a            ; raio liga logo no inicio
        inc a
        ld (beamph),a
        call wreset
        ld hl,fcelli
        ld de,fcell
        ld bc,5
        ldir
        ld a,02h                ; recorde inicial 020000 (BCD)
        ld (hiscore),a
        xor a
        ld (hiscore+1),a
        ld (hiscore+2),a
        ld hl,0
        ld (sndX),hl
        ld (score),hl
        ld (score+1),hl
        xor a
        ld (expt),a
        inc a
        ld (scorep),a
        ld (divet),a
        dec a
        ld (divesnd),a          ; (nenhum som de mergulho pendente)
        ld (hitpri),a
        ld (sndA),hl
        ld (sndB),hl
        ld (sndC),hl
        ld a,7                  ; mixer: tom nos 3 canais, sem ruido
        ld e,0B8h
        call psgw
        ld a,2
        ld (swdir),a
        ld a,120
        ld (shipx),a

        di
        call fontup             ; fonte do arcade -> VRAM (pagina 1, y=272)
        call splash             ; tela de abertura do cartucho
        call hudinit
        ei
prtn:
        ld hl,hs                ; tabela de recordes: 5 x 20000, sem nome
        ld b,5
ht1:    ld (hl),02h
        inc hl
        ld (hl),0
        inc hl
        ld (hl),0
        inc hl
        ld (hl),16
        inc hl
        ld (hl),16
        inc hl
        ld (hl),16
        inc hl
        djnz ht1
        ld a,0FFh
        ld (newrank),a
        xor a
        ld (entact),a
        ld (formy),a
        call setstate           ; comeca na atracao

;------------------------------------------------------------ laco principal
main:
        ei
        halt
        di
        call putattr
        ld a,(frame)            ; a cada 8 quadros o bloco de cima anda 2 px.
        and 7                   ; Trabalho dividido em 8 quadros: 5 lugares da
        call dostars            ; formacao e 16 estrelas por quadro
        ld a,(frame)
        and 7
        jr z,ph0
        ld b,a                  ; lugar inicial = fase*5 (5 lugares por quadro)
        add a,a
        add a,a
        add a,b
        ld b,5
        call drawpart
        jr noflap
ph0:
        ld a,(gstate)           ; (so no jogo)
        cp 3
        jr nz,nofl
        ld a,(frame)            ; a cada 16: bate as asas
        and 15
        jr nz,nofl
        ld a,(flap)
        xor 20
        ld (flap),a
nofl:   ld a,(gstate)           ; nas telas o bloco nao balanca
        cp 3
        jr z,nofl2
        ld a,(sway)
        ld (olds),a
        jr swok
nofl2:  ld a,(deadk)            ; (parado apos a captura / resgate)
        cp 2
        jr z,nofl4
        cp 5
        jr nz,nofl3
nofl4:
        ld a,(sway)
        ld (olds),a
        jr swok
nofl3:  ld a,(swdir)
        ld b,a
        ld a,(sway)
        ld (olds),a
        add a,b
        ld (sway),a
        or a
        jr z,swflip
        cp 64
        jr nz,swok
swflip: ld a,b
        neg
        ld (swdir),a
swok:   xor a
        ld b,5
        call drawpart
noflap: ld a,(gstate)
        cp 3
        jr z,nf0
        cp 11                   ; demonstracao da atracao: o proprio jogo
        jr nz,nf1
        call demotick
nf0:    ld a,(deadk)            ; parada apos a captura: so a nave presa e o relogio
        cp 2
        jr z,nf0p
        cp 5                    ; (e durante o resgate)
        jr nz,nf0g
nf0p:
        call capfollow
        call death
        jp nf2
nf0g:   call enemies            ; jogo
        call beamrot
        call capfollow
        call collide
        ld a,(dual)             ; nave dupla: 2o tiro 16 px a direita
        or a
        jr z,nd1
        ld a,(shotx)
        push af
        add a,16
        ld (shotx),a
        call collide
        pop af
        ld (shotx),a
nd1:
        call popdo
        call ebullets
        call shiphit
        call death
        jr nf2
nf1:    call script             ; telas: roteiro e maquina de escrever
nf2:    ld a,(scorep)
        or a
        call nz,drawscore
        ei
        ld hl,frame
        inc (hl)
        ld a,(gstate)
        cp 11
        jr nz,in00
        call autopil
        jr in01
in00:   cp 3
        jr nz,in0
        ld a,(deadk)            ; (resgate: a nave anda sozinha)
        cp 5
        jr z,in0
        ld a,(shipvis)
        or a
        call nz,input
in0:
        call flagtick
        call sound
in01:   call keys
        call buildattr
        di
        call fkick
        jp main

;------------------------------------------------------------ telas
setstate:                       ; A = estado; carrega o roteiro
        push af
        xor a
        ld (qcnt),a             ; (cancela a fila de redesenho)
        pop af
        cp 10
        jr nz,ss6
        ld (gstate),a           ; 10: resultado do desafio
        ld hl,shippat+128       ; devolve os desenhos normais
        call patswap
        xor a
        ld (chal),a
        ld hl,sc_chal
        jp st1
ss6:    cp 6
        jr nz,ss5
        ld a,3                  ; 6: proxima fase (continua o jogo)
        ld (gstate),a
        call chalset
        call wreset
        jp drawfoot
chalodd:                        ; NZ se for o 1o, 3o, 5o... desafio
        ld a,(stage)
        inc a
        srl a
        srl a
        and 1
        ret
chalset:                        ; fases 3, 7, 11...: desafio
        ld a,(stage)
        and 3
        cp 3
        ld a,0
        jr nz,cs1
        inc a
cs1:    ld (chal),a
        or a
        ld hl,cpat              ; desafio: desenhos proprios no lugar de abelhas/moscas
        call nz,patswap
        xor a
        ld (chits),a
        ld hl,ghits
        ld b,5
cs2:    ld (hl),a
        inc hl
        djnz cs2
        ret
ss5:    cp 7
        jr c,ss5b
        ld (gstate),a
        push af
        call wreset             ; telas finais: sem inimigos
        xor a
        ld (capst),a
        ld (dual),a
        ld (eb),a
        ld (shoty),a
        pop af
        ld hl,sc_result
        jr z,ss5a
        ld hl,sc_entry
        cp 8
        jr z,ss5a
        ld hl,sc_fin
ss5a:   jp st1
ss5b:   cp 5
        jr nz,ss4
        ld (gstate),a           ; 5: "ESTAGIO N" entre fases
        ld hl,sc_stage
        jp st1
ss4:    ld (gstate),a
        or a
        jr nz,ss0
        ld hl,shippat+128       ; (desenhos normais)
        call patswap
        call wreset             ; atracao: some com inimigos e tiros
        xor a
        ld (capst),a
        ld (dual),a
        ld (beamon),a
        ld (shoty),a
        ld (eb),a
        ld (eb+3),a
        ld (deadt),a
ss0:    ld a,(gstate)
        ld hl,sc_attract
        or a
        jp z,st1
        dec a
        jr nz,ss0b
        ld hl,mus_credito       ; som do credito (arcade)
        call musstart
        ld hl,sc_credit
        jr st1
ss0b:
        cp 3                    ; (A = estado-1) 4 = fim de jogo
        jr nz,st00
        ld hl,sc_over
        jr st1
st00:   ld hl,sc_intro
        dec a
        jr nz,st0
        ld a,1
        ld (stage),a
        ld hl,mus_inicio
        call musstart
        ld hl,sc_intro
        jr st1
st0:
        ld hl,0                 ; 3: jogo
        call wreset
        xor a
        ld (score),a
        ld (score+1),a
        ld (score+2),a
        inc a
        ld (scorep),a
        ld (shipvis),a
        ld a,3
        ld (lives),a
        ld a,2
        ld (nextb),a
        ld a,1
        ld (stage),a
        xor a
        ld (chal),a
        ld hl,0
        ld (shots),hl
        ld (hits),hl
        xor a
        ld (capst),a
        ld (capspin),a
        ld (deadk),a
        ld (dual),a
        ld (beamon),a
        ld (deadt),a
        ld (lcount),a
        ld (eb),a
        ld (eb+3),a
        call drawfoot
        ld hl,0
st1:    ld (sptr),hl
        xor a
        ld (swait),a
        ld hl,0
        ld (tptr),hl
        ret

keys:   ld a,8                  ; ESPACO (borda): atracao -> credito -> abertura
        call SNSMAT
        cpl
        and 1
        ld b,a
        ld a,(keyp)
        ld c,a
        ld a,b
        ld (keyp),a
        or a
        ret z
        ld a,c
        or a
        ret nz
        ld a,(gstate)
        cp 11
        jr nz,ky1
        di                      ; comandos do VDP sem interrupcao no meio
        call demoend
        ld a,1
        call setstate
        ei
        ret
ky1:    cp 2
        ret nc
        inc a
        jp setstate

script: ld a,(entact)            ; entrada de iniciais em andamento
        or a
        jp nz,entryloop
        call animicons
scr0:   ld hl,(tptr)            ; texto: escreve a frase toda neste quadro
        ld a,h
        or l
        jr z,sc0
        ld a,(hl)               ; (a frase aparece inteira de uma vez)
        cp 0FFh
        jr z,sc_td
        ld (ptmp+10),a          ; texto de 1 letra
        ld a,0FFh
        ld (ptmp+11),a
        inc hl
        ld (tptr),hl
        ld hl,ptmp+10
        ld a,(tx)
        ld d,a
        add a,8
        ld (tx),a
        ld a,(ty)
        ld e,a
        ld a,(tcol)
        call print
        jr scr0
sc_td:  ld hl,0
        ld (tptr),hl
        ret
sc0:    ld a,(swait)
        or a
        jr z,sc1
        dec a
        ld (swait),a
        ret
sc1:    ld hl,(sptr)
        ld a,(hl)
        inc hl
        dec a
        jp z,op_clear
        dec a
        jp z,op_type
        dec a
        jp z,op_icon
        dec a
        jp z,op_bars
        dec a
        jp z,op_wait
        dec a
        jp z,op_ship
        dec a
        jp z,op_goto
        dec a
        jp z,op_cline0
        dec a
        jp z,op_stage
        dec a
        jp z,op_stat
        dec a
        jp z,op_rank
        dec a
        jp z,op_table
        dec a
        jp z,op_entry
        dec a
        jp z,op_chalres
        jp op_demo
op_cline0:
op_cline:                       ; 8: apaga uma linha de texto
        ld a,(hl)
        inc hl
        ld (sptr),hl
        ld (ptmp+1),a
        xor a
        ld (ptmp),a
        ld (ptmp+4),a
        ld a,128
        ld (ptmp+2),a
        ld a,8
        ld (ptmp+3),a
        ld hl,ptmp
        ld b,1
        call fillist
        ld a,128
        ld (ptmp),a
        ld hl,ptmp
        ld b,1
        jp fillist
; --------- fim de jogo: estatisticas, recordes, iniciais
op_stat:                        ; 10: tipo (0 disparados,1 certos,2 %), x, y
        ld a,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld e,(hl)
        inc hl
        ld (sptr),hl
        push de
        or a
        ld hl,(shots)
        jr z,ost2
        ld hl,(hits)
        dec a
        jr z,ost2
        ld de,(shots)           ; % = certos*100/disparados
        ld a,d
        or e
        jr z,ost2               ; (HL = acertos = 0 se nao atirou)
        push de
        ld b,h
        ld c,l
        ld hl,0
        ld a,100
ost1:   add hl,bc
        dec a
        jr nz,ost1
        pop de
        call div16              ; HL = HL / DE
ost2:   pop de
        ld a,3
        ld (pncol),a
        jp printdec

; HL = HL / DE (16 bits, sem sinal)
div16:  ld a,h
        ld c,l
        ld hl,0
        ld b,16
dv_1:   sla c
        rla
        adc hl,hl
        sbc hl,de
        jr nc,dv_2
        add hl,de
        jr dv_3
dv_2:   inc c
dv_3:   djnz dv_1
        ld h,a
        ld l,c
        ret

; HL (binario) em 5 digitos alinhados a direita, em D,E, cor (pncol)
printdec:
        push de
        ld de,nbuf
        ld bc,10000
        call pd1
        ld bc,1000
        call pd1
        ld bc,100
        call pd1
        ld bc,10
        call pd1
        ld a,l
        ld (de),a
        inc de
        ld a,0FFh
        ld (de),a
        ld hl,nbuf              ; zeros a esquerda -> espaco
        ld b,4
pd3:    ld a,(hl)
        or a
        jr nz,pd4
        ld (hl),16
        inc hl
        djnz pd3
pd4:    pop de
        ld hl,nbuf
        ld a,(pncol)
        jp print
pd1:    xor a
pd2:    or a
        sbc hl,bc
        jr c,pd2a
        inc a
        jr pd2
pd2a:   add hl,bc
        ld (de),a
        inc de
        ret

op_rank:                        ; 11: entra na tabela?
        ld (sptr),hl
        ld ix,hs
        ld c,0
ork1:   ld hl,score             ; placar > recorde da posicao C?
        ld a,(ix+0)
        cp (hl)
        jr c,ork3
        jr nz,ork2
        inc hl
        ld a,(ix+1)
        cp (hl)
        jr c,ork3
        jr nz,ork2
        inc hl
        ld a,(ix+2)
        cp (hl)
        jr c,ork3
ork2:   ld de,6
        add ix,de
        inc c
        ld a,c
        cp 5
        jr c,ork1
        ld a,0FFh               ; nao entrou: volta a atracao
        ld (newrank),a
        xor a
        jp setstate
ork3:   ld a,c                  ; entra na posicao C: desloca os de baixo
        ld (newrank),a
        ld a,4
        sub c
        jr z,ork4
        ld b,a                  ; B linhas para descer (6 bytes cada)
        ld hl,hs+23             ; fim da 4a linha
        ld de,hs+29             ; fim da 5a linha
ork3a:  push bc
        ld bc,6
        lddr
        pop bc
        djnz ork3a
ork4:   ld hl,score             ; grava placar e nome vazio
        ld de,0
        ld e,(ix+0)             ; (so para manter IX)
        push ix
        pop de
        ld bc,3
        ldir
        ld a,16
        ld (de),a
        inc de
        ld (de),a
        inc de
        ld (de),a
        ld hl,hs                ; recorde do placar = primeiro da tabela
        ld de,hiscore
        ld bc,3
        ldir
        ld a,3
        ld (pncol),a
        ld hl,hiscore
        ld de,104*256+8
        call printnum
        ld a,8
        jp setstate

op_table:                       ; 12: y inicial, passo
        ld a,(hl)
        ld (ptmp+6),a
        inc hl
        ld a,(hl)
        ld (ptmp+7),a
        inc hl
        ld (sptr),hl
        ld c,0
otb1:   push bc
        call tabrow
        pop bc
        inc c
        ld a,c
        cp 5
        jr c,otb1
        ret

; linha C da tabela (posicao, placar, nome); vermelha se for o novo recorde
tabrow: ld a,(newrank)
        cp c
        ld a,3
        jr nz,tr1
        ld a,1
tr1:    ld (pncol),a
        ld a,(ptmp+7)           ; y = y0 + C*passo
        ld b,c
        ld e,a
        ld a,(ptmp+6)
        inc b
        jr tr3
tr2:    add a,e
tr3:    djnz tr2
        ld e,a
        push de
        ld a,c                  ; "Nº"
        inc a
        ld (nbuf+8),a
        ld a,43
        ld (nbuf+9),a
        ld a,0FFh
        ld (nbuf+10),a
        push bc
        ld hl,nbuf+8
        ld d,40
        ld a,(pncol)
        call print
        pop bc
        pop de
        push de
        ld a,c                  ; placar
        add a,a
        add a,c
        add a,a
        ld l,a
        ld h,0
        push bc
        ld bc,hs
        add hl,bc
        push hl
        ld d,88
        call printnum
        pop hl
        pop bc
        pop de
        inc hl                  ; nome
        inc hl
        inc hl
        ld a,(hl)
        ld (nbuf+8),a
        inc hl
        ld a,(hl)
        ld (nbuf+9),a
        inc hl
        ld a,(hl)
        ld (nbuf+10),a
        ld a,0FFh
        ld (nbuf+11),a
        ld hl,nbuf+8
        ld d,160
        ld a,(pncol)
        jp print

; --------- demonstracao: o grupo da tela ganha vida e a nave joga sozinha
op_demo:                        ; 15: demonstracao (sempre igual, como no arcade):
        ld (sptr),hl            ; o grupo desenhado ataca e a nave o abate
        call wreset
        ld hl,wavend            ; sem levas nem mergulhos do jogo
        ld (wnext),hl
        xor a
        ld (formy),a
        ld (capst),a
        ld (dual),a
        ld (chal),a
        ld (shoty),a
        ld hl,0
        ld (dclock),hl
        ld hl,demoscr
        ld (dptr),hl
        ld a,29                 ; nave sob o chefe da esquerda
        ld (shipx),a
        ld (dtarg),a
        ld a,1
        ld (shipvis),a
        ld (stage),a
        ld a,11
        ld (gstate),a
        ld b,3                  ; silencio
dm1:    push bc
        ld a,b
        add a,7
        ld e,0
        call psgw
        pop bc
        djnz dm1
        ret

; roteiro (quadros desde o inicio; tirado do arcade no MAME):
; 1 = alvo da nave (x); 2 = mergulho (icone, n. de escoltas, icones das escoltas);
; 3 = chefe parado vira alvo (icone); 4 = fim
demoscr:
        dw 0
        db 1,202                ; vai para baixo do chefe da direita
        dw 185
        db 2,6,2,8,9            ; chefe da direita + 2 abelhas
        dw 260
        db 1,149
        dw 365
        db 2,5,1,7              ; chefe + 1 abelha
        dw 425
        db 1,94
        dw 545
        db 2,3,0                ; chefe sozinho
        dw 605
        db 1,29
        dw 745
        db 3,2                  ; chefe da esquerda, parado
        dw 855
        db 4

; tira o icone I da tela (apaga e para de animar); IX = inimigo novo nele
dicon:  ld (diconi),a
        push af
        ld e,a                  ; deixa de animar este icone
        ld d,0
        ld hl,iconon
        add hl,de
        ld (hl),0
        pop af
        ld l,a
        add a,a
        add a,l
        ld e,a
        ld d,0
        ld hl,icons
        add hl,de               ; HL -> x, y, celula
        push hl
        ld a,(hl)               ; apaga 20x16
        ld (ptmp),a
        inc hl
        ld a,(hl)
        ld (ptmp+1),a
        ld a,20
        ld (ptmp+2),a
        ld a,16
        ld (ptmp+3),a
        xor a
        ld (ptmp+4),a
        ld hl,ptmp
        ld b,1
        call fillist
        call fslot              ; IX = estrutura livre
        pop hl
        ld a,(hl)
        add a,2
        ld (ix+3),a
        inc hl
        ld a,(hl)
        ld (ix+4),a
        inc hl
        ld a,(hl)               ; celula: 0 chefe, 80 mosca, 120 abelha
        ld b,2
        or a
        jr z,di1
        ld b,1
        cp 80
        jr z,di1
        ld b,0
di1:    ld (ix+7),b
        ld (ix+0),1             ; mergulho com a curva do arcade
        ld hl,pathDm
        ld (ix+1),l
        ld (ix+2),h
        ld (ix+5),0
        ld (ix+8),1
        ld (ix+14),0
        ld (ix+15),3
        xor a
        ld (ix+9),a
        ld (ix+10),a
        ld (ix+6),a
        ld (ix+11),a
        ld (ix+12),a
        ld a,(diconi)           ; (para voltar ao lugar depois)
        inc a
        ld (ix+13),a
        ret
; desenha de novo o icone A (inimigo da demonstracao que voltou ao lugar)
reicon: push ix
        push iy
        ld e,a
        ld d,0
        ld hl,iconon
        add hl,de
        ld (hl),1
        ld l,a
        add a,a
        add a,l
        ld e,a
        ld hl,icons
        add hl,de
        ld de,icon3
        ld bc,3
        ldir
        xor a
        ld (dxo),a
        ld hl,icon3
        ld iy,one
        ld b,1
        call df1
        pop iy
        pop ix
        ret
; mergulho da demonstracao (arcade): sobe para a direita, curva e desce em diagonal
pathDm: db 3,-3 & 255,1, 3,-3 & 255,1, 3,-3 & 255,1
        db 5,1,2, 4,1,2, 5,0,2
        db 1,3,3, 1,3,3, 1,4,3
        db -2 & 255,2,5, -2 & 255,2,5, -3 & 255,3,5
        db -2 & 255,2,5, -2 & 255,2,5, -3 & 255,3,5
        db -2 & 255,2,5, -2 & 255,2,5, -3 & 255,3,5
        db -2 & 255,2,5, -2 & 255,2,5, -1 & 255,3,5
        db 0,3,4, 0,3,4, 0,4,4
        db 80h
fslot:  ld ix,enemy             ; 1a estrutura livre
        ld de,16
fs1:    ld a,(ix+0)
        or a
        ret z
        add ix,de
        jr fs1

demotick:                       ; roteiro da demonstracao
        call animicons
        ld hl,(dclock)
        inc hl
        ld (dclock),hl
dmk0:    ld hl,(dptr)
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        push hl
        ld hl,(dclock)
        or a
        sbc hl,de
        pop hl
        ret c                   ; ainda nao chegou a hora
        ld a,(hl)
        inc hl
        dec a
        jr nz,dmk2
        ld a,(hl)               ; 1: alvo da nave
        inc hl
        ld (dtarg),a
        ld (dptr),hl
        jr dmk0
dmk2:    dec a
        jr nz,dmk3
        ld a,(hl)               ; 2: mergulho
        inc hl
        ld c,(hl)               ; escoltas
        inc hl
        push bc
        push hl
        call dicon
        pop hl
        pop bc
        ld (ix+10),c            ; (1600 / 800 / 400 conforme as escoltas)
        ld b,c
        inc b
        dec b
        jr z,dmk2c
dmk2b:   push bc
        ld a,(hl)
        inc hl
        push hl
        call dicon
        pop hl
        pop bc
        djnz dmk2b
dmk2c:   ld (dptr),hl
        jp dmk0
dmk3:    dec a
        jr nz,demoend
        ld a,(hl)               ; 3: chefe parado (formacao: 150)
        inc hl
        ld (dptr),hl
        call dicon
        ld (ix+0),7
        jp dmk0
demoend:
        xor a
        ld (formy),a
        call wreset
        ld hl,democlr2          ; limpa a formacao da demonstracao
        ld b,2
        call fillist
        xor a
        ld (capst),a
        ld (dual),a
        ld (shoty),a
        ld (eb),a
        ld (shipvis),a
        ld (beamon),a
        ld (gstate),a           ; volta ao roteiro da atracao
        ld (swait),a
        ld (divesnd),a          ; sons pendentes da demonstracao nao tocam depois
        ld (hitpri),a
        ld hl,0
        ld (sndA),hl
        ld (sndB),hl
        ld (sndC),hl
        ld (sndX),hl
        ret
democlr2: db 0,16,128,180,0, 128,16,128,180,0

autopil:                        ; nave da demonstracao: vai ao alvo e atira
        ld a,(shoty)            ; tiro em voo
        or a
        jr z,apxs
        sub 6
        cp 8
        jr nc,apxs0
        xor a
apxs0:  ld (shoty),a
apxs:   ld a,(shipvis)
        or a
        ret z
        ld a,(dtarg)
        ld d,a
        ld a,(shipx)
        cp d
        jr z,apxf
        jr c,apxr
        sub 2
        cp d
        jr nc,apxw
        ld a,d
        jr apxw
apxr:    add a,2
        cp d
        jr c,apxw
        ld a,d
apxw:    ld (shipx),a
apxf:    ld a,(shoty)            ; atira se algum inimigo estiver na coluna
        or a
        ret nz
        ld ix,enemy
        ld b,NENEMY
        ld de,16
apx1:    ld a,(ix+0)
        or a
        jr z,apx2
        ld a,(ix+7)             ; (como no arcade: so mira os chefes)
        cp 2
        jr nz,apx2
        ld a,(ix+0)             ; mergulhando: so atira no fim da curva
        cp 7
        ld a,(ix+4)
        jr z,apx3
        cp 150
        jr c,apx2
apx3:   cp SHIPY-8              ; (acima da nave)
        jr nc,apx2
        ld a,(shipx)
        sub (ix+3)
        add a,4
        cp 9
        jr c,apxfire
apx2:    add ix,de
        djnz apx1
        ret
apxfire: ld a,SHIPY-12
        ld (shoty),a
        ld a,(shipx)
        ld (shotx),a
        ret

op_chalres:                     ; 14: "TIROS CERTOS N" e bonus
        ld (sptr),hl
        ld hl,mus_desafio
        call musstart
        ld hl,t_tc
        ld de,40*256+128
        ld a,3
        call print
        ld a,(chits)
        ld l,a
        ld h,0
        ld de,168*256+128
        ld a,3
        ld (pncol),a
        call printdec
        call chalodd            ; total do desafio: 40 ou 24
        ld b,40
        jr nz,ocr0
        ld b,CTOT2
ocr0:   ld a,(chits)
        cp b
        jr nz,ocr1
        ld hl,t_sb              ; 40: SUPER BONUS 10000
        ld de,40*256+144
        ld a,2
        call print
        ld a,(score)            ; +10000 (BCD: 01 no byte mais alto)
        add a,01h
        daa
        ld (score),a
        jr ocr2
ocr1:   ld hl,t_bon             ; senao: BONUS N*100
        ld de,72*256+144
        ld a,2
        call print
        ld a,(chits)            ; N*100 em BCD: N -> dezenas/unidades no byte do meio
        ld b,0
ocr3:   cp 10
        jr c,ocr4
        sub 10
        inc b
        jr ocr3
ocr4:   ld c,a
        ld a,b
        rlca
        rlca
        rlca
        rlca
        or c                    ; A = N em BCD
        push af
        ld (nbuf+20-20),a
        pop af
        ld b,a
        ld a,(score+1)
        add a,b
        daa
        ld (score+1),a
        ld a,(score)
        adc a,0
        daa
        ld (score),a
        ld a,(chits)
        ld l,a
        ld h,0
        ld b,h
        ld c,l
        add hl,hl               ; *100 = *64+*32+*4
        add hl,hl
        push hl
        add hl,hl
        add hl,hl
        add hl,hl
        push hl
        add hl,hl
        pop de
        add hl,de
        pop de
        add hl,de
        ld de,120*256+144
        ld a,2
        ld (pncol),a
        call printdec
ocr2:   ld a,1
        ld (scorep),a
        jp bonchk               ; (o bonus do desafio tambem pode dar vida)

op_entry:                       ; 13: comeca a escolha das letras
        ld (sptr),hl
        ld hl,mus_iniciais
        call musstart
        ld a,1
        ld (entact),a
        xor a
        ld (curpos),a
        ld (namelen),a
        ld (eprev),a
        ld a,30
        ld (etimer),a
        ld a,60
        ld (esec),a
        call drawtimer
        ld a,2
        jp drawcur

entryloop:
        ld a,(muson)            ; musica das iniciais em repeticao
        or a
        ld hl,mus_iniciais
        call z,musstart
        ld hl,esec              ; relogio: 30 s
        dec (hl)
        jr nz,el1
        ld (hl),60
        ld hl,etimer
        dec (hl)
        jp z,entfin
        call drawtimer
el1:    call stick              ; joystick/cursores
        push af
        ld a,8                  ; bit 4 = ESPACO, bit 5 = botao 1 (bordas separadas)
        call SNSMAT
        di
        cpl
        and 1
        rlca
        rlca
        rlca
        rlca
        ld c,a
        call trig1
        and 20h
        or c
        ld c,a
        pop af
        or c                    ; bits 0-3 = direcao
        ld d,a
        ld a,(eprev)
        ld e,a
        ld a,d
        ld (eprev),a
        cp e                    ; mudou?
        jr nz,el4
        ld hl,erep              ; repeticao ao segurar a direcao
        dec (hl)
        ret nz
        ld (hl),8
        ld a,d
        and 0Fh
        ret z
        jr el5
el4:    ld a,20
        ld (erep),a
        ld a,e                  ; botao acabou de ser apertado?
        cpl
        and d
        and 30h
        jr nz,elsel
el5:    ld a,d
        and 0Fh
        ret z
        push af
        xor a                   ; apaga o cursor
        call drawcur
        pop af
        ld hl,curpos
        cp 3
        jr z,eright
        cp 7
        jr z,eleft
        cp 1
        jr z,eup
        cp 5
        jr z,edown
        jr ecur
eright: ld a,(hl)
        inc a
        cp 26
        jr nz,er1
        ld a,28
er1:    cp 30
        jr c,er2
        xor a
er2:    ld (hl),a
        jr ecur
eleft:  ld a,(hl)
        or a
        jr nz,ef1x
        ld a,30
ef1x:   dec a
        cp 27
        jr nz,el6
        ld a,25
el6:    ld (hl),a
        jr ecur
eup:    ld a,(hl)
        sub 10
        jr c,ecur
        cp 16
        jr c,eu1x
        cp 18
        jr nc,eu1x
        ld a,19
eu1x:   ld (hl),a
        jr ecur
edown:  ld a,(hl)
        add a,10
        cp 30
        jr nc,ecur
        cp 26
        jr c,ed1
        cp 28
        jr nc,ed1
        ld a,28
ed1:    ld (hl),a
ecur:   ld a,2
        jp drawcur

elsel:  ld a,(curpos)           ; escolhe
        cp 29
        jp z,entfin
        cp 28
        jr z,eera
        ld b,a
        ld a,(namelen)
        cp 3
        ret nc
        ld c,a
        inc a
        ld (namelen),a
        ld a,b
        add a,17                ; letra
        call setname
        ld a,(namelen)
        cp 3
        ret nz
        xor a                   ; 3 letras: cursor vai para FIM
        call drawcur
        ld a,29
        ld (curpos),a
        ld a,2
        jp drawcur
eera:   ld a,(namelen)
        or a
        ret z
        dec a
        ld (namelen),a
        ld c,a
        ld a,16
setname:                        ; C = posicao, A = codigo; redesenha nome e linha
        push af
        ld a,(newrank)
        ld b,a
        add a,a
        add a,b
        add a,a
        add a,3
        add a,c
        ld e,a
        ld d,0
        ld hl,hs
        add hl,de
        pop af
        ld (hl),a
        ld a,(newrank)          ; nome ao lado de "NOME"
        ld b,a
        add a,a
        add a,b
        add a,a
        add a,3
        ld e,a
        ld d,0
        ld hl,hs
        add hl,de
        ld de,nbuf
        ld bc,3
        ldir
        ld a,0FFh
        ld (de),a
        ld hl,nbuf
        ld de,128*256+53
        ld a,7
        call print
        ld a,139                ; linha da tabela
        ld (ptmp+6),a
        ld a,13
        ld (ptmp+7),a
        ld a,(newrank)
        ld c,a
        jp tabrow

entfin: xor a
        ld (entact),a
        ld (muson),a
        ld b,3                  ; (silencia os 3 canais na proxima passada do som)
        ld (newrank),a
        dec a
        ld (newrank),a
        ld a,9
        jp setstate

drawtimer:                      ; 2 digitos em x=160
        ld a,(etimer)
        ld b,0
dt1:    cp 10
        jr c,dt2
        sub 10
        inc b
        jr dt1
dt2:    ld (nbuf+1),a
        ld a,b
        ld (nbuf),a
        ld a,0FFh
        ld (nbuf+2),a
        ld hl,nbuf
        ld de,160*256+119
        ld a,3
        jp print

; cursor: A = cor (2 azul, 0 apaga); caixa em volta da opcao atual
drawcur:
        ld (ptmp+4),a
        rlca
        rlca
        rlca
        rlca
        ld b,a
        ld a,(ptmp+4)
        or b
        ld (ptmp+4),a
        ld a,(curpos)
        ld c,a
        ld b,0                  ; linha
dc1:    cp 10
        jr c,dc2
        sub 10
        inc b
        jr dc1
dc2:    add a,a                 ; x = 56 + 16*coluna - 2
        add a,a
        add a,a
        add a,a
        add a,54
        ld d,a
        ld a,b                  ; y = 73 + 13*linha - 2
        ld e,71
        or a
        jr z,dc4
dc3:    ld a,e
        add a,13
        ld e,a
        djnz dc3
dc4:    ld h,12                 ; largura
        ld a,c
        cp 28
        jr c,dc5
        ld h,20                 ; ERA / FIM sao mais largos
        ld d,182
        cp 29
        jr nz,dc5
        ld d,206
        ld h,28
dc5:    ld a,d                  ; topo
        ld (ptmp),a
        ld a,e
        ld (ptmp+1),a
        ld a,h
        ld (ptmp+2),a
        ld a,1
        ld (ptmp+3),a
        push de
        push hl
        call dcbox
        pop hl
        pop de
        ld a,e                  ; base
        add a,11
        ld (ptmp+1),a
        push de
        push hl
        call dcbox
        pop hl
        pop de
        ld a,e                  ; lados (2 px)
        ld (ptmp+1),a
        ld a,2
        ld (ptmp+2),a
        ld a,12
        ld (ptmp+3),a
        push de
        push hl
        call dcbox
        pop hl
        pop de
        ld a,d
        add a,h
        sub 2
        ld (ptmp),a
dcbox:  ld hl,ptmp
        ld b,1
        jp fillist

op_stage:                       ; 9: "ESTAGIO N" (ou "DESAFIO") no centro
        ld (sptr),hl
        ld a,(stage)            ; bandeiras: revela uma a uma
        ld b,0
osf0:   cp 5
        jr c,osf1
        sub 5
        inc b
        jr osf0
osf1:   add a,b
        ld (ftot),a
        xor a
        ld (fshow),a
        ld a,1
        ld (ftim),a
        ld hl,footclr+5         ; apaga as bandeiras
        ld b,1
        call fillist
        ld hl,(sptr)
        ld a,(stage)
        and 3
        cp 3
        jr nz,osg0
        ld hl,mus_desafio_ini   ; musica de abertura do desafio (arcade)
        call musstart
        ld hl,t_desf
        ld de,100*256+104
        ld a,3
        jp print
osg0:
        ld hl,t_estg
        ld de,nbuf
        ld bc,8
        ldir
        ld a,(stage)
        ld b,0                  ; dezenas
osg1:   cp 10
        jr c,osg2
        sub 10
        inc b
        jr osg1
osg2:   ld c,a
        ld a,b
        or a
        jr z,osg3
        ld (de),a
        inc de
osg3:   ld a,c
        ld (de),a
        inc de
        ld a,0FFh
        ld (de),a
        ld hl,nbuf
        ld de,88*256+104
        ld a,3
        jp print

op_clear:                       ; 1: limpa a area de jogo (abaixo do placar)
        ld (sptr),hl
        xor a
        ld (nicons),a
        ld (shipvis),a
        ld hl,clrfield
        ld b,2
        call fillist
        ld a,1
        ld (redraw),a
        ret
op_type:                        ; 2: texto, x, y, cor
        ld e,(hl)
        inc hl
        ld d,(hl)
        inc hl
        ld (tptr),de
        ld a,(hl)
        ld (tx),a
        inc hl
        ld a,(hl)
        ld (ty),a
        inc hl
        ld a,(hl)
        ld (tcol),a
        inc hl
        ld (sptr),hl
        ret
op_icon:                        ; 3: celula, x, y (copia da folha)
        ld a,(hl)
        ld (icon3+2),a
        inc hl
        ld a,(hl)
        ld (icon3),a
        inc hl
        ld a,(hl)
        ld (icon3+1),a
        inc hl
        ld (sptr),hl
        ld a,(nicons)           ; guarda na lista (para animar)
        ld c,a
        add a,a
        add a,c
        ld e,a
        ld d,0
        ld hl,icons
        add hl,de
        ex de,hl
        ld hl,icon3
        ld bc,3
        ldir
        ld hl,nicons
        ld e,(hl)
        inc (hl)
        ld d,0
        ld hl,iconon
        add hl,de
        ld (hl),1
        xor a
        ld (dxo),a
        ld hl,icon3
        ld iy,one
        ld b,1
        jp df1
op_bars:                        ; 4: enfeite de 3 faixas (vermelha, amarela, azul)
        ld a,(hl)
        ld (ptmp),a
        inc hl
        ld a,(hl)
        ld (ptmp+1),a
        inc hl
        ld (sptr),hl
        ld a,16
        ld (ptmp+2),a
        ld a,1
        ld (ptmp+3),a
        ld c,11h
        call bar1
        ld c,77h
        call bar1
        ld c,22h
bar1:   ld a,c
        ld (ptmp+4),a
        ld hl,ptmp
        ld b,1
        call fillist
        ld a,(ptmp+1)
        add a,2
        ld (ptmp+1),a
        ret
op_wait:                        ; 5: espera N quadros
        ld a,(hl)
        inc hl
        ld (sptr),hl
        ld (swait),a
        ret
op_ship:                        ; 6: mostra a nave
        ld (sptr),hl
        ld a,1
        ld (shipvis),a
        ret
op_goto:                        ; 7: vai para o estado N
        ld a,(hl)
        jp setstate

clrfield: db 0,16,128,196,0, 128,16,128,196,0

        include "script.inc"
        include "cwaves.inc"


;------------------------------------------------------------ entrada
input:
        call stick
in1:    ld b,a
        ld a,(shipx)
        ld c,a
        ld a,b
        cp 2
        jr c,in3
        cp 5
        jr nc,in2
        ld a,(dual)             ; direita (2,3,4): ate encostar na borda
        or a
        ld a,243                ; (desenho da nave: x-2 .. x+12)
        jr z,in2b
        ld a,227                ; (nave dupla: a 2a fica 16 px a direita)
in2b:   cp c
        jr z,in3
        jr c,in3
        ld b,a
        ld a,c
        add a,2
        cp b
        jr c,in2c
        ld a,b
in2c:   ld (shipx),a
        jr in3
in2:    cp 6
        jr c,in3
        ld a,c                  ; esquerda (6,7,8)
        cp 4
        jr c,in3
        sub 2
        ld (shipx),a
in3:
        ld a,(shoty)            ; tiro em voo
        or a
        jr z,in4
        sub 6
        cp 8
        jr nc,in35
        xor a
in35:   ld (shoty),a
in4:
        ld a,8                  ; ESPACO: linha 8, bit 0 da matriz do teclado
        call SNSMAT
        cpl
        and 1
        neg                     ; 0 ou 0FFh
        push af
        call trig1
        pop bc
        inc a                   ; so conta 0FFh (pressionado)
        jr nz,in5
        ld b,0FFh
in5:
        ld a,(firep)
        ld c,a
        ld a,b
        ld (firep),a
        or a
        ret z
        ld a,c
        or a
        ret nz
        ld a,(shoty)
        or a
        ret nz
        ld a,(hitpri)           ; (nao corta o som do acerto)
        or a
        jr nz,$+8
        ld hl,sfx_shot          ; som do tiro
        ld (sndA),hl
        ld hl,(shots)
        inc hl
        ld (shots),hl
        ld a,SHIPY-12
        ld (shoty),a
        ld a,(shipx)
        ld (shotx),a
        ret

buildattr:
        ld ix,attr
        ld a,(shipx)
        ld b,a
        ld a,(shipvis)
        or a
        ld a,212
        jr z,bav
        ld a,SHIPY-1
bav:    ld (ix+0),a
        ld (ix+1),b
        ld (ix+2),0
        ld (ix+3),0
        ld (ix+4),a
        ld (ix+5),b
        ld (ix+6),4
        ld (ix+7),0
        ld a,(shoty)
        or a
        jr nz,ba1
        ld a,212                ; fora da tela
        jr ba2
ba1:    dec a
ba2:    ld b,a
        ld a,(shotx)
        ld (ix+8),b
        ld (ix+9),a
        ld (ix+10),8
        ld (ix+11),0
        ld (ix+12),b
        ld (ix+13),a
        ld (ix+14),12
        ld (ix+15),0
        ld de,16
        add ix,de
        ld a,(frame)            ; rodizio: a ordem muda a cada quadro, para que
        and 7                   ; o 9o sprite da linha alterne (pisca, nao some)
        add a,a
        add a,a
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld iy,enemy             ; inimigos: sprites 4..19
        add iy,de
        ld hl,colbuf
        ld b,NENEMY
ba3:    ld a,(iy+0)
        or a
        ld a,212                ; inativo: fora da tela
        jr z,ba4
        ld a,(iy+0)
        cp 6
        jr nz,ba3b
        ld a,(iy+13)            ; chefe fora da tela (acima)
        or a
        ld a,212
        jr nz,ba4
ba3b:   ld a,(iy+4)
        dec a
ba4:    ld (ix+0),a
        ld (ix+4),a
        ld a,(iy+3)
        ld (ix+1),a
        ld (ix+5),a
        ld a,(iy+8)             ; padrao: abelha 16+8d, mosca 80+8d
        add a,a
        add a,a
        add a,a
        ld c,a
        ld a,(iy+7)             ; tipo -> padrao e cores
        or a
        jr nz,bt1
        ld (hl),5               ; abelha: 5 / 6 -> 7 amarelo
        inc hl
        ld (hl),46h
        ld a,16
        jr ba5
bt1:    dec a
        jr nz,bt2
        ld (hl),1               ; mosca: 1 / 2 -> 3 branco
        inc hl
        ld (hl),42h
        ld a,80
        jr ba5
bt2:    ld a,(iy+9)             ; chefe: olhos 8 azul, corpo 4 verde -> 12 amarelo
        or a                    ; (atingido: olhos verdes, corpo azul)
        ld (hl),8
        inc hl
        ld (hl),44h
        jr z,bt3
        ld (hl),48h
        dec hl
        ld (hl),4
        inc hl
bt3:    ld a,176
ba5:    inc hl
        add a,c
        ld (ix+2),a
        add a,4
        ld (ix+6),a
        xor a
        ld (ix+3),a
        ld (ix+7),a
        ld de,8
        add ix,de
        ld de,16
        add iy,de
        push hl
        push iy
        pop hl
        ld a,l
        pop hl
        cp low (enemy+NENEMY*16)
        jr nz,ba7
        ld iy,enemy
ba7:    dec b
        jp nz,ba3
        ld a,(dual)             ; nave dupla: sprites 26,27
        or a
        ld a,212
        jr z,bd1
        ld a,(shipvis)
        or a
        ld a,212
        jr z,bd1
        ld a,SHIPY-1
bd1:    ld (ix+0),a
        ld (ix+4),a
        ld a,(shipx)
        add a,16
        ld (ix+1),a
        ld (ix+5),a
        ld (ix+2),0
        ld (ix+6),4
        xor a
        ld (ix+3),a
        ld (ix+7),a
        ld de,8
        add ix,de
        ld a,(expt)             ; explosao: sprites 28,29
        or a
        ld a,212
        jr z,ba8
        ld a,(expy)
        dec a
ba8:    ld (ix+0),a
        ld (ix+4),a
        ld a,(expx)
        ld (ix+1),a
        ld (ix+5),a
        ld a,(expt)             ; quadro 0-3 conforme o tempo restante
        dec a
        rrca
        rrca
        and 3
        xor 3
        add a,a
        add a,a
        add a,a
        add a,144
        ld (ix+2),a
        add a,4
        ld (ix+6),a
        xor a
        ld (ix+3),a
        ld (ix+7),a
        ld a,(eb)               ; tiro inimigo: sprite 30
        or a
        ld a,212
        jr z,bb2
        ld a,(eb)
bb2:    ld (ix+8),a
        ld a,(eb+1)
        ld (ix+9),a
        ld (ix+10),240
        ld (ix+11),0
        ld a,(capst)            ; sprite 31: nave capturada (vermelha)
        or a
        jr z,bc2
        cp 1
        jr z,bc2
        cp 2
        jr z,bc2
        ld a,(capy)
        dec a
        ld (ix+12),a
        ld a,(capx)
        ld (ix+13),a
        ld a,(capspin)          ; chegando com o chefe: gira
        or a
        jr nz,bcsp
        ld a,(capst)            ; subindo: gira (4 quadros); presa: desenho fixo
        cp 3
        ld a,248
        jr nz,bc1
bcsp:   ld a,(frame)
        rrca
        rrca
        and 3
        add a,a
        add a,a
        add a,a
        add a,144
bc1:    ld (ix+14),a
        jr bc4
bc2:    ld a,(dual)             ; ... ou o 2o tiro da nave dupla
        or a
        jr z,bc3
        ld a,(shoty)
        or a
        jr z,bc3
        dec a
        ld (ix+12),a
        ld a,(shotx)
        add a,16
        ld (ix+13),a
        ld (ix+14),8
        jr bc4
bc3:    ld (ix+12),212
bc4:    ld (ix+15),0
        call pexdo
        ld a,(expt)
        or a
        ret z
        dec a
        ld (expt),a
        ret

; explosao da nave: 4 fases de 15 quadros nos sprites 0-3 e 26-29
pexdo:  ld a,(pext)
        or a
        ret z
        dec a
        ld (pext),a
        jr z,pxend
        ld hl,pexpl+256         ; troca de fase aos 45, 30 e 15
        cp 45
        jr z,pxph
        ld hl,pexpl+512
        cp 30
        jr z,pxph
        ld hl,pexpl+768
        cp 15
        jr nz,pxat
pxph:   ld de,SPRPAT+1152
        ld bc,256
        call patcopy
pxat:   ld hl,attr              ; sprites 0,1 (sup. esq.), 2,3 (sup. dir.)
        ld a,(pexy)
        dec a
        ld d,a
        ld a,(pexx)
        ld e,a
        ld c,144
        call pxq
        ld a,e
        add a,16
        ld e,a
        call pxq
        ld hl,attr+26*4         ; 26,27 (inf. esq.), 28,29 (inf. dir.)
        ld a,d
        add a,16
        ld d,a
        ld a,(pexx)
        ld e,a
        call pxq
        ld a,e
        add a,16
        ld e,a
pxq:    ld b,2                  ; 2 planos (vermelho / azul+CC)
pxq1:   ld (hl),d
        inc hl
        ld (hl),e
        inc hl
        ld (hl),c
        inc hl
        ld (hl),0
        inc hl
        ld a,c
        add a,4
        ld c,a
        djnz pxq1
        ret
pxend:  ld hl,shippat+1152      ; acabou: devolve os padroes
        ld de,SPRPAT+1152
        ld bc,256
        jp patcopy

putattr:
        ld hl,SPRATR
        call setw
        ld hl,attr
        ld de,128
        call outblk
        ld hl,SPRCOL+64         ; cores dos sprites 4..19, na ordem do rodizio
        call setw
        ld hl,colbuf
        ld c,22
pa1:    ld a,(hl)
        rept 16
        out (98h),a
        endm
        inc hl
        dec c
        jp nz,pa1
        ret

;------------------------------------------------------------ VRAM direta
; setw/setr: HL = endereco (ate 0FFFFh); usar com interrupcoes desligadas
; interrupcao (IM 2): reconhece o VDP e volta
isr:    push af
        in a,(99h)
        pop af
        ei
        reti

; teclado (linha 8) + joystick 1, sem BIOS: A = 0, 1 cima, 3 direita, 5 baixo, 7 esquerda
stick:  in a,(0AAh)
        and 0F0h
        or 8
        out (0AAh),a
        in a,(0A9h)
        cpl
        ld b,a                  ; 4 esq, 5 cima, 6 baixo, 7 dir
        bit 5,b                 ; teclado primeiro
        jr nz,stu
        bit 7,b
        jr nz,str
        bit 6,b
        jr nz,std
        bit 4,b
        jr nz,stl
        call joyrd
        ld c,a                  ; 0 cima, 1 baixo, 2 esq, 3 dir, 4 botao
        and 3                   ; cima+baixo ou esq+dir juntos: nao e
        cp 3                    ; joystick (mouse, porta vazia...): ignora
        jr z,stnz
        ld a,c
        and 0Ch
        cp 0Ch
        jr z,stnz
        bit 0,c
        jr nz,stu
        bit 3,c
        jr nz,str
        bit 1,c
        jr nz,std
        bit 2,c
        jr nz,stl
stnz:    xor a
        ret
stu:    ld a,1
        ret
str:    ld a,3
        ret
std:    ld a,5
        ret
stl:    ld a,7
        ret
trig1:  call joyrd              ; botao 1 do joystick: 0FFh se apertado
        and 10h
        ret z
        ld a,0FFh
        ret
joyrd:  ld a,15                 ; porta 1 do joystick; A = bits ativos em 1
        out (0A0h),a
        in a,(0A2h)
        and 0BFh
        out (0A1h),a
        ld a,14
        out (0A0h),a
        in a,(0A2h)
        cpl
        ret

setc31: push af                  ; cor do sprite 31 (nave capturada / solta)
        ld hl,SPRCOL+31*16
        call setw
        pop af
        ld b,16
sc31:   out (98h),a
        djnz sc31
        ret

animicons:                      ; a cada ~0,7 s os icones trocam de quadro
        ld hl,icount
        inc (hl)
        ld a,(hl)
        cp 40
        ret c
        ld (hl),0
        ld a,(flap)
        xor 20
        ld (flap),a
        ld a,(nicons)
        or a
        ret z
        ld b,a
        xor a
        ld (dxo),a
        ld hl,icons
        ld iy,iconon
        jp df1

psgw:   out (0A0h),a            ; registrador A do PSG = E
        ld a,e
        out (0A1h),a
        ret

setw:   ld a,h
        rlca
        rlca
        and 3
        out (99h),a
        ld a,8Eh
        out (99h),a
        ld a,l
        out (99h),a
        ld a,h
        and 3Fh
        or 40h
        out (99h),a
        ret
setr:   ld a,h
        rlca
        rlca
        and 3
        out (99h),a
        ld a,8Eh
        out (99h),a
        ld a,l
        out (99h),a
        ld a,h
        and 3Fh
        out (99h),a
        ret
outblk: ld b,e                  ; HL fonte, DE tamanho
        ld c,98h
        ld a,e
        or a
        jr z,ob1
        inc d
ob1:    outi
        jp nz,ob1
        dec d
        jr nz,ob1
        ret

;------------------------------------------------------------ formacao
drawform:
        xor a
        ld (qcnt),a
        ld b,NFORM
        jr drawnow

; fila: pede B lugares a partir de A; o VDP desenha um por vez,
; enquanto a CPU faz o resto (fkick e chamado em varios pontos)
drawpart:
        ld c,a
        ld a,(sway)
        ld (qdx),a
        ld a,(qcnt)             ; fila ainda com lugares: so estende (circular)
        or a
        jr z,fl1
        add a,b
        cp NFORM+1
        jr c,fl0
        ld a,NFORM
fl0:    ld (qcnt),a
        jp fkick
fl1:    ld a,c
        ld (qslot),a
        ld a,b
        ld (qcnt),a
        jp fkick

fkick:  ld a,(qcnt)
        or a
        ret z
        ld a,2                  ; VDP ocupado? entao depois
        out (99h),a
        ld a,8Fh
        out (99h),a
        in a,(99h)
        ld c,a
        xor a
        out (99h),a
        ld a,8Fh
        out (99h),a
        bit 0,c
        ret nz
        push iy
fk1:    ld a,(qslot)
        ld e,a
        ld d,0
        ld hl,present
        add hl,de
        inc a
        cp NFORM
        jr c,fk0
        xor a
fk0:    ld (qslot),a
        ld a,(hl)
        or a
        jr nz,fk2
        ld hl,qcnt              ; lugar vazio: proximo
        dec (hl)
        jr nz,fk1
        pop iy
        ret
fk2:    ld hl,qcnt
        dec (hl)
        ld iy,present
        add iy,de
        ld hl,form
        add hl,de
        add hl,de
        add hl,de
        ld a,(qdx)
        ld (dxo),a
        ld b,1
        call df1
        pop iy
        ret

drawnow:                        ; A = 1o lugar, B = quantos (desenha ja)
        push bc
        ld c,a
        ld b,0
        ld iy,present
        add iy,bc
        ld hl,form
        add hl,bc
        add hl,bc
        add hl,bc
        pop bc
        ld a,(sway)
        ld (dxo),a
        jr df1
drawboss:
        xor a
        ld (dxo),a
        ld hl,bosst
        ld iy,one
        ld b,1
df1:    push bc
        ld a,(iy+0)             ; lugar vazio: pula
        inc iy
        or a
        jr nz,df2
        inc hl
        inc hl
        inc hl
        jr df3
df2:    ld d,a              ; 2 = chefe atingido (celula +40)
        call vdpwait
        ld a,32                 ; R#17 = 32, auto-incremento
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld a,d
        cp 2
        ld a,(flap)             ; SX = celula + quadro (+40 se chefe azul)
        jr nz,df2b
        add a,40
df2b:   ld c,a
        inc hl
        inc hl
        ld a,(hl)
        add a,c
        dec hl
        dec hl
        out (9Bh),a
        xor a
        out (9Bh),a
        out (9Bh),a             ; SY = 256
        inc a
        out (9Bh),a
        ld a,(dxo)              ; DX = x + deslocamento
        add a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(formy)            ; DY
        add a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        inc hl
        ld a,20                 ; NX (16 + margens de 2 px que apagam o rastro)
        out (9Bh),a
        xor a
        out (9Bh),a
        ld a,16                 ; NY
        out (9Bh),a
        xor a
        out (9Bh),a
        out (9Bh),a             ; CLR
        out (9Bh),a             ; ARG
        ld a,0D0h               ; HMMM
        out (9Bh),a
df3:    pop bc
        djnz df1
        ret                     ; (o ultimo comando segue no VDP enquanto a CPU trabalha)
vdpwait:
        ld a,2
        out (99h),a
        ld a,8Fh
        out (99h),a
vw1:    in a,(99h)
        rrca
        jr c,vw1
        xor a
        out (99h),a
        ld a,8Fh
        out (99h),a
        ret

;------------------------------------------------------------ raio trator
; liga/desliga a cada 128 quadros; as faixas usam as cores 9, 10 e 11,
; que trocam de valor entre si a cada 6 quadros (rotacao de paleta)
beam:   ld hl,beamt
        inc (hl)
        ld a,(hl)
        or a
        jr nz,bm1
        ld a,1
        ld (beamon),a
        ld hl,beamtab
        ld b,NBEAM
        jr fillist
bm1:    cp 128
        jr nz,bm2
        xor a
        ld (beamon),a
        inc a
        ld (redraw),a
        ld hl,beamclr
        ld b,1
        jr fillist
bm2:    ld a,(beamon)
        or a
        ret z
        ld a,(beamt)
        ld c,6
bm3:    sub c
        jr nc,bm3
        add a,c
        ret nz
brot:   ld a,(beamph)
        dec a
        jp p,bm4
        ld a,2
bm4:    ld (beamph),a
        ld e,a
        ld c,9
        call setpal
        ld c,10
        call setpal
        ld c,11
setpal: ld a,c
        out (99h),a
        ld a,90h
        out (99h),a
        ld a,e
        add a,a
        ld hl,beamcols
        add a,l
        ld l,a
        jr nc,sp1
        inc h
sp1:    ld a,(hl)
        out (9Ah),a
        inc hl
        ld a,(hl)
        out (9Ah),a
        inc e
        ld a,e
        cp 3
        ret c
        ld e,0
        ret

; lista de preenchimentos HMMV: x, y, largura, altura, cor
fillist:
        push bc
        call vdpwait
        ld a,36
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)
        out (9Bh),a
        inc hl
        xor a
        out (9Bh),a
        ld a,0C0h
        out (9Bh),a
        pop bc
        djnz fillist
        jp vdpwait

beamcols: db 00h,7, 07h,0, 70h,7  ; verde, azul, amarelo
bosst:  db 118,122,0              ; chefe verde parado acima do raio

;------------------------------------------------------------ inimigos
; inimigo (8 bytes): 0 modo (0 livre, 1 trajetoria, 2 indo ao lugar),
; 1-2 ponteiro da trajetoria, 3 x, 4 y, 5 espelho (0/FFh), 6 lugar, 7 tipo
wreset: ld hl,present           ; formacao vazia, levas do inicio
        ld b,NFORM
wr1:    ld (hl),0
        inc hl
        djnz wr1
        ld hl,enemy
        ld b,NENEMY*16
wr2:    ld (hl),0
        inc hl
        djnz wr2
        ld hl,0
        ld (wtime),hl
        ld a,(stage)            ; fase normal k = fase - desafios anteriores
        ld b,a
        inc a
        srl a
        srl a
        neg
        add a,b                 ; k (1..)
        dec a
        and 7                   ; ciclo de 8 padroes
        add a,a
        ld e,a
        ld d,0
        ld hl,wvtab
        add hl,de
        ld a,(hl)
        inc hl
        ld h,(hl)
        ld l,a
        ld a,(chal)
        or a
        jr z,wr3
        call chalodd
        ld hl,cwaves            ; desafios 1, 3, 5...: fase 3; 2, 4...: fase 7
        jr nz,wr3
        ld hl,cwaves2
wr3:    ld (wnext),hl
        ret

enemies:
        ld hl,(wtime)           ; relogio
        inc hl
        ld (wtime),hl
        ex de,hl
        ld hl,(wnext)           ; dispara os eventos cujo tempo chegou
en0:    ld a,(hl)
        inc hl
        ld c,(hl)
        dec hl
        ld b,a                  ; marca de fim (FFFFh): nunca dispara, mesmo
        and c                   ;  se o relogio chegar a 65535 (fase longa)
        inc a
        jr z,en1
        ld a,b
        cp e
        jr nz,en1
        ld a,c
        cp d
        jr nz,en1
        inc hl                  ; evento de fim (inimigo FFh)? recomeca
        inc hl
        ld a,(hl)
        dec hl
        dec hl
        inc a
        jr z,enrst
        call spawn
        ld (wnext),hl
        ld de,(wtime)           ; (spawn usa DE) varios eventos no mesmo tempo
        ld (wlast),de
        jr en0
en1:    ld a,(frame)            ; move a cada 2 quadros
        and 1
        ret nz
        ld a,(frame)            ; a cada 32 quadros: fase acabou?
        and 31
        call z,stagechk
        call launch
        ld ix,enemy
        ld b,NENEMY
en2:    push bc
        ld a,(ix+0)
        dec a
        jr z,enpath
        dec a
        jp z,enhome
        dec a
        jp z,enbeam1
        dec a
        jp z,enbeam2
        dec a
        jp z,enexit
        dec a
        jp z,enrise
        dec a                   ; 7: parado (demonstracao)
        jp z,en9
        dec a
        jp z,enret
en9:    call fkick
        ld de,16
        add ix,de
        pop bc
        djnz en2
        ret
enrst:  ld hl,clrform           ; limpa a formacao e recomeca
        ld b,2
        call fillist
        call wreset
        ld a,1
        ld (redraw),a
        ret

enpath: ld l,(ix+1)
        ld h,(ix+2)
        ld a,(hl)
        cp 80h
        jr nz,ep1
        ld a,(ix+4)             ; saiu por baixo (mergulho)? reaparece no alto
        cp 150
        jr c,ep0
        ld (ix+4),0
ep0:    ld a,(chal)             ; desafio: segue reto ate sair da tela
        or a
        jr nz,ep0c
        ld a,(gstate)           ; (demonstracao tambem)
        cp 11
        jr nz,ep0b
ep0c:
        ld (ix+0),5
        jp en9
ep0b:   ld (ix+0),2             ; fim da curva: vai para o lugar
        jp en9
ep1:    xor (ix+5)              ; espelho: dx negativo
        bit 7,(ix+5)
        jr z,ep2
        inc a
ep2:    ld (ix+14),a            ; (ultimo dx, para a saida)
        add a,(ix+3)
        ld (ix+3),a
        inc hl
        ld a,(hl)
        ld (ix+15),a            ; (ultimo dy)
        add a,(ix+4)
        ld (ix+4),a
        inc hl
        ld a,(hl)               ; direcao 0-7 (0 = cima, sentido horario)
        bit 7,(ix+5)
        jr z,ep3
        neg                     ; espelho: 8-d
        add a,8
        and 7
ep3:    ld (ix+8),a
        inc hl
        ld (ix+1),l
        push hl
        call efire
        pop hl
        ld (ix+2),h
        jp en9

enhome: ld a,(ix+6)             ; alvo = lugar na formacao (+2 da margem, +balanco)
        ld l,a
        add a,a
        add a,l
        ld l,a
        ld h,0
        ld de,form
        add hl,de
        ld a,(sway)
        add a,(hl)
        add a,2
        ld d,a                  ; alvo x
        inc hl
        ld a,(formy)            ; alvo y
        add a,(hl)
        ld e,a
        call homedir
        ld a,(ix+3)
        call approach
        ld (ix+3),a
        ld c,a
        ld a,(ix+4)
        ld d,e
        call approach
        ld (ix+4),a
        cp e
        jp nz,en9
        ld a,(ix+3)             ; chegou?
        ld d,a
        ld a,(ix+6)
        ld l,a
        add a,a
        add a,l
        ld l,a
        ld h,0
        ld bc,form
        add hl,bc
        ld a,(sway)
        add a,(hl)
        add a,2
        cp d
        jp nz,en9
        ld (ix+0),0             ; sim: vira parte do bitmap
        ld a,(ix+6)
        ld e,a
        ld d,0
        ld hl,present
        add hl,de
        ld a,(ix+9)             ; chefe ja atingido chega azul
        inc a
        ld (hl),a
        push ix
        ld a,(sway)             ; desenha so esta celula
        ld (dxo),a
        ld a,e
        add a,a
        add a,e
        ld e,a
        ld hl,form
        add hl,de
        ld iy,one
        ld b,1
        call df1
        pop ix
        jp en9

homedir:                        ; direcao rumo ao alvo (D,E)
        ld c,1                  ; c: coluna 0 esq,1 parado,2 dir
        ld a,(ix+3)
        cp d
        jr z,hd1
        ld c,0
        jr nc,hd1
        ld c,2
hd1:    ld b,3                  ; b: linha 0 cima,3 parado,6 baixo
        ld a,(ix+4)
        cp e
        jr z,hd2
        ld b,0
        jr nc,hd2
        ld b,6
hd2:    ld a,b
        add a,c
        push hl
        ld hl,dirtab
        add a,l
        ld l,a
        jr nc,hd3
        inc h
hd3:    ld a,(hl)
        pop hl
        ld (ix+8),a
        ret
dirtab: db 7,0,1, 6,0,2, 5,4,3

; mergulho: depois das levas, a cada ~1,5 s um inimigo da formacao sai
launch: ld a,(chal)
        or a
        ret nz
        ld a,(gstate)           ; (demonstracao: so o roteiro)
        cp 11
        ret z
        ld a,(deadk)            ; apos captura/morte: ninguem mergulha ate o "PRONTO"
        or a
        jr z,la00
        cp 3
        ret nz
la00:
        ld hl,(wnext)           ; so depois que todas as levas entraram
        ld a,(hl)
        inc hl
        and (hl)
        inc a
        ret nz
        ld hl,(wtime)           ; e ~2 s depois da ultima
        ld de,(wlast)
        or a
        sbc hl,de
        ld a,h
        or a
        jr nz,la0
        ld a,l
        cp 120
        ret c
la0:    ld a,(stage)            ; intervalo entre mergulhos: 45 - 4*(fase-1), min 13
        dec a
        add a,a
        add a,a
        ld b,a
        ld a,45
        sub b
        jr c,la0b
        cp 13
        jr nc,la0c
la0b:   ld a,13
la0c:   ld b,a
        ld hl,divet
        inc (hl)
        ld a,(hl)
        cp b
        ret c
        ld (hl),0
        ld ix,enemy             ; inimigo livre?
        ld b,NENEMY
        ld de,16
la1:    ld a,(ix+0)
        or a
        jr z,la2
        add ix,de
        djnz la1
        ret
la2:    ld hl,lcount            ; 2o: chefe tenta capturar; 3o: chefe com escolta
        inc (hl)
        ld a,(hl)
        cp 2
        jr nz,la2c
        call capdive
        ret nz
        call freeen
        ret z
        jr la2a
la2c:   cp 3
        jr c,la2a
        ld (hl),0
        call bossgroup
        ret nz
        call freeen
        ret z
la2a:   ld a,r                  ; lugar inicial "aleatorio"
        and 63
        cp NFORM
        jr c,la3
        sub NFORM
la3:    ld c,a
        ld b,NFORM
la4:    push bc                 ; procura um lugar ocupado de abelha ou mosca
        ld e,c
        ld d,0
        ld hl,present
        add hl,de
        ld a,(hl)
        or a
        jr z,la5
        ld hl,form+2
        add hl,de
        add hl,de
        add hl,de
        ld a,(hl)
        cp 80
        jr nc,la6
la5:    pop bc
        inc c
        ld a,c
        cp NFORM
        jr c,la4a
        ld c,0
la4a:   djnz la4
        ret
la6:    pop bc                  ; C = lugar; A = celula (80 mosca, 120 abelha)
        push af
        ld a,r                  ; lado do mergulho
        and 1
        neg
        ld (dmir),a
        ld hl,0
        ld (grp),hl
        pop af
        ; segue em dive1

; IX = inimigo livre, C = lugar, A = celula; usa (dmir) e (grp)
dive1:  ld (ix+7),2             ; tipo pela celula: <80 chefe, 80 mosca, 120 abelha
        cp 80
        jr c,dv1
        ld (ix+7),0
        cp 120
        jr z,dv1
        ld (ix+7),1
dv1:    ld (ix+6),c
        ld hl,present
        ld e,c
        ld d,0
        add hl,de
        ld a,(hl)               ; 2 = chefe azul
        dec a
        ld (ix+9),a
        ld (hl),0
        ld hl,form              ; posicao atual do lugar
        add hl,de
        add hl,de
        add hl,de
        ld a,(sway)
        add a,(hl)
        ld (fcell),a            ; apaga a celula do fundo
        add a,2
        ld (ix+3),a
        inc hl
        ld a,(formy)
        add a,(hl)
        ld (fcell+1),a
        ld (ix+4),a
        push ix
        ld hl,fcell
        ld b,1
        call fillist
        pop ix
        ld hl,pathD
        ld (ix+1),l
        ld (ix+2),h
        ld a,(dmir)
        ld (ix+5),a
        ld hl,(grp)             ; grupo: aponta o chefe (escoltas) e zera abates
        ld (ix+11),l
        ld (ix+12),h
        ld (ix+10),0
        ld (ix+0),1
        ld a,(divesnd)          ; som de mergulho no canal B (como no arcade:
        or a                    ; nao recomeca se ainda estiver tocando)
        ret nz
        ld hl,sfx_dive
        ld (sndB),hl
        ld a,1
        ld (divesnd),a
        ret

; chefe + 2 abelhas de escolta; Z = nao conseguiu
bossgroup:
        ld c,0                  ; procura um chefe na formacao (lugares 0-3)
bg1:    ld hl,present
        ld e,c
        ld d,0
        add hl,de
        ld a,(hl)
        or a
        jr nz,bg2
        inc c
        ld a,c
        cp 4
        jr c,bg1
        xor a                   ; nenhum
        ret
bg2:    call freeen             ; IX = inimigo livre (ou Z)
        ret z
        ld a,r
        and 1
        neg
        ld (dmir),a
        ld hl,0
        ld (grp),hl
        xor a                   ; celula do chefe
        push ix
        call dive1
        pop hl
        ld (grp),hl             ; as escoltas apontam para o chefe
        ld a,c                  ; escoltas: as moscas logo abaixo do chefe
        add a,5                 ; (lugares chefe+5 e chefe+7 na fila de baixo)
        call escort
        ld a,(ix+6)             ; (IX ainda = chefe; C foi preservado no lugar)
        add a,7
        call escort
        or 1                    ; NZ = feito
        ret

escort: ld c,a                  ; A = lugar candidato
        ld hl,present
        ld e,a
        ld d,0
        add hl,de
        ld a,(hl)
        or a
        ret z
        push ix
        push bc
        call freeen
        pop bc
        jr z,es1
        ld a,80
        call dive1
es1:    pop ix
        ret

beamrot:                        ; faixas do raio: troca de cores a cada 8 quadros
        ld a,(beamon)
        or a
        ret z
        ld a,(frame)
        and 7
        ret nz
        jp brot

; HL = 16 objetos (1 KB) -> padroes de sprite 2-17; respeita o estado das interrupcoes
patswap:
        ld de,SPRPAT+128
        ld bc,1024
; HL = origem, DE = destino na VRAM, BC = bytes; respeita o estado das interrupcoes
patcopy:
        ld a,i                  ; P/V = interrupcoes ligadas?
        push af
        di
        push hl
        push bc
        ex de,hl
        call setw
        pop de
        pop hl
        call outblk
        pop af
        ret po
        ei
        ret

; chefe desce para capturar: so sem captura em andamento e com nave simples
capdive:
        ld a,(gstate)           ; (nao na demonstracao)
        cp 11
        jr z,cd0
        ld a,(capst)
        or a
        jr nz,cd0
        ld a,(dual)
        or a
        jr nz,cd0
        ld a,(shipvis)
        or a
        jr z,cd0
        ld hl,enemy             ; (outro chefe ja descendo ou com o raio: nao)
        ld de,16
        ld b,NENEMY
cdq:    ld a,(hl)
        cp 3
        jr z,cd0
        cp 4
        jr z,cd0
        add hl,de
        djnz cdq
        ld c,0
cd1:    ld hl,present
        ld e,c
        ld d,0
        add hl,de
        ld a,(hl)
        or a
        jr nz,cd2
        inc c
        ld a,c
        cp 4
        jr c,cd1
cd0:    xor a
        ret
cd2:    call freeen
        ret z
        xor a
        ld (dmir),a
        ld hl,0
        ld (grp),hl
        call dive1              ; (celula 0 = chefe)
        push ix
        pop hl
        ld (capboss),hl
        ld (ix+0),3
        ld a,(shipx)            ; desce sobre a posicao atual da nave
        and 0FEh
        cp 16                   ; (o raio inteiro dentro da tela: x 16..224)
        jr nc,cdx1
        ld a,16
cdx1:   cp 225
        jr c,cdx2
        ld a,224
cdx2:   ld (ix+13),a
        ld a,1
        ld (capst),a
        or a
        ret

freeen: ld ix,enemy             ; IX = inimigo livre; Z se nenhum
        ld b,NENEMY
        ld de,16
fe1:    ld a,(ix+0)
        or a
        jr z,fe2
        add ix,de
        djnz fe1
        xor a
        ret
fe2:    or 1
        ret

stagechk:                       ; todas as levas ja entraram e ninguem sobrou?
        ld a,(gstate)
        cp 11
        ret z
        ld hl,(wnext)
        ld a,(hl)
        inc hl
        and (hl)
        inc a
        ret nz
        ld ix,enemy
        ld b,NENEMY
        ld de,16
sk1:    ld a,(ix+0)
        or a
        ret nz
        add ix,de
        djnz sk1
        ld hl,present
        ld b,NFORM
sk2:    ld a,(hl)
        or a
        ret nz
        inc hl
        djnz sk2
        ld a,(capst)            ; (nave capturada sem chefe some)
        cp 6
        ret z
        xor a
        ld (capst),a
        ld hl,stage
        inc (hl)
        ld a,(chal)
        or a
        ld a,5
        jr z,sk3
        ld a,10                 ; fim do desafio: resultado
sk3:    pop hl                  ; (sai de enemies)
        jp setstate

approach:                       ; A = atual, D = alvo -> A anda ate 2 px
        cp d
        ret z
        jr c,ap1
        dec a
        cp d
        ret z
        dec a
        ret
ap1:    inc a
        cp d
        ret z
        inc a
        ret

spawn:  ; HL -> evento: tempo(2), inimigo, trajetoria, espelho, lugar, tipo, x, y
        inc hl
        inc hl
        ld a,(hl)               ; inimigo -> IX (16 bytes cada)
        add a,a
        add a,a
        add a,a
        add a,a
        ld e,a
        ld d,0
        ld ix,enemy
        add ix,de
        inc hl
        ld a,(hl)               ; trajetoria: indice em ptab
        inc hl
        push hl
        add a,a
        ld e,a
        ld d,0
        ld hl,ptab
        add hl,de
        ld e,(hl)
        inc hl
        ld d,(hl)
        pop hl
        ld (ix+1),e
        ld (ix+2),d
        ld a,(hl)
        ld (ix+5),a             ; espelho
        inc hl
        ld a,(hl)
        ld (ix+6),a             ; lugar
        inc hl
        ld a,(hl)
        ld (ix+7),a             ; tipo
        inc hl
        ld a,(hl)
        ld (ix+3),a             ; x
        inc hl
        ld a,(hl)
        ld (ix+4),a             ; y
        inc hl
        ld (ix+9),0
        ld (ix+0),1
        ret

one:    db 1
one1:   db 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1  ; (todos presentes)
colt:   db 1,42h,1,42h                     ; nave, tiro
        db 1,42h,1,42h, 1,42h,1,42h        ; inimigos 0-3: moscas (verm/azul -> branco)
        db 5,46h,5,46h, 5,46h,5,46h        ; inimigos 4-7: abelhas (verm/azul -> amarelo)
        db 1,42h,1,42h, 1,42h              ; inimigos 8-10
        db 1,42h                           ; nave dupla (sprites 26,27)
        db 1,42h                           ; explosao (sprites 28,29)
        db 13,1                            ; tiro inimigo (30); nave capturada / 2o tiro (31)
clrform: db 0,18,128,96,0, 128,18,128,96,0  ; apaga a faixa da formacao

        include "waves2.inc"
        include "chal7.inc"
        include "paths.inc"
        include "dive.inc"
        include "cpaths.inc"

;------------------------------------------------------------ colisao
; ponto do tiro: (shotx+8, shoty+3); testa inimigos voando e a formacao
collide:
        ld a,(shoty)
        or a
        ret z
        add a,3
        ld e,a                  ; E = y do tiro
        ld a,(shotx)
        add a,8
        ld d,a                  ; D = x do tiro
        call capshot
        ld a,(shoty)
        or a
        ret z
        ld ix,enemy             ; 1) inimigos voando (modo 1 ou 2)
        ld b,NENEMY
co1:    ld a,(ix+0)
        or a
        jp z,co2
        cp 6
        jr nz,co1h
        ld a,(ix+13)            ; fora da tela
        or a
        jp nz,co2
co1h:
        ld a,(ix+3)             ; |ex+8 - x| < 7 ?
        add a,8
        sub d
        jp p,co1a
        neg
co1a:   cp 7
        jp nc,co2
        ld a,(ix+4)
        add a,8
        sub e
        jp p,co1b
        neg
co1b:   cp 8
        jp nc,co2
        ld a,(ix+7)             ; chefe verde: 1o tiro so o deixa azul
        cp 2
        jp nz,co1x
        ld a,(ix+9)
        or a
        jr nz,co1y
        ld (ix+9),1
        jp bosshit1
co1y:   push ix                 ; e o chefe da captura?
        pop hl
        ld bc,(capboss)
        or a
        sbc hl,bc
        jr nz,co1w
        ld a,(capst)
        cp 3
        jr nc,co1v
        or a
        jr z,co1w
        cp 2                    ; abatido descendo ou com o raio ligado
        call z,beamoff
        xor a
        ld (capst),a
        jr co1w
co1v:   cp 4                    ; levava a nave? ela se solta e cai
        jr nz,co1w
        push ix
        pop hl
        ld bc,(capboss)
        or a
        sbc hl,bc
        jr nz,co1w
        ld a,6                  ; a nave presa se solta: gira parada e depois desce
        ld (capst),a            ; para formar a nave dupla
        push ix
        ld hl,cship
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
        ld a,60
        ld (capspin),a
        ld a,3                  ; volta a ser branca (nave do jogador)
        call setc31
        ld a,(deadk)            ; (abatido ainda subindo com ela: segue a parada)
        cp 1
        jr nz,co1r
        call cfstop
        jr co1s
co1r:   ld a,(shipvis)          ; resgate: tudo para, musica, ela desce ate a nave
        or a
        jr z,co1s
        ld a,5
        ld (deadk),a
        ld hl,mus_resgate
        call musstart
co1s:   pop ix
co1w:   ld a,(ix+0)             ; (parado na demonstracao: como na formacao, 150)
        cp 7
        jr z,co1f
        ld (ix+0),0             ; chefe em voo: 400 / 800 / 1600 (escoltas abatidas)
        ld a,2
        ld (hittype),a
        ld a,(ix+10)
        jr co1g
co1f:   ld (ix+0),0
        ld a,2
        ld (hittype),a
        ld hl,0150h
        ld de,s150
        jr cb1
co1g:
        ld hl,0400h
        ld de,s400
        or a
        jr z,cb1
        ld hl,0800h
        ld de,s800
        dec a
        jr z,cb1
        ld hl,1600h
        ld de,s1600
        ld a,1                  ; (1600 BCD: soma 0016h no byte alto)
cb1:    push de
        ld a,(ix+3)
        ld c,(ix+4)
        push af
        push bc
        ld a,h                  ; 1600: 16 no byte do meio
        cp 16h
        jr nz,cb2
        ld hl,1600h
cb2:    pop bc
        pop af
        call hit
        call popkill            ; (apaga os pontos anteriores, se ainda na tela)
        pop hl                  ; pontos flutuantes em vermelho
        ld a,(expx)
        cp 224
        jr c,cb3
        ld a,224
cb3:    ld (popx),a
        ld d,a
        ld a,(expy)
        cp 196
        jr c,cb4
        ld a,196
cb4:    cp 16
        jr nc,cb5
        ld a,16
cb5:    ld (popy),a
        ld e,a
        ld a,60
        ld (popt),a
        ld a,1
        jp popprt
co1x:   ld l,(ix+11)            ; escolta abatida: conta para o chefe
        ld h,(ix+12)
        ld a,h
        or l
        jr z,co1z
        push hl
        pop iy
        inc (iy+10)
co1z:   ld a,(chal)
        or a
        jr z,co1q
        ld (ix+0),0             ; desafio: 100 cada; grupo inteiro: +1000
        ld hl,chits
        inc (hl)
        ld a,(ix+6)
        dec a
        ld e,a
        ld d,0
        ld hl,ghits
        add hl,de
        inc (hl)
        ld a,(hl)
        cp 8
        ld a,(ix+3)
        ld c,(ix+4)
        ld hl,0100h
        jp nz,hit
        ld a,2
        ld (hittype),a
        ld a,(ix+3)
        ld hl,1100h             ; 100 + 1000 do grupo
        call hit
        call popkill
        ld hl,s1000
        ld a,(expx)
        cp 224
        jr c,cq1
        ld a,224
cq1:    ld (popx),a
        ld d,a
        ld a,(expy)
        cp 196
        jr c,cq2
        ld a,196
cq2:    ld (popy),a
        ld e,a
        ld a,60
        ld (popt),a
        ld a,7
        jp popprt
co1q:   ld (ix+0),0             ; acertou em voo: pontos dobrados
        ld a,(ix+3)
        ld c,(ix+4)
        ld b,(ix+7)
        ld a,b
        ld (hittype),a
        ld a,(ix+3)
        inc b
        ld hl,0100h             ; mosca azul 100
        djnz co1c
        ld hl,0160h             ; abelha amarela 160
co1c:   jp hit
co2:    push de
        ld de,16
        add ix,de
        pop de
        dec b
        jp nz,co1
        ld a,(formy)            ; 2) formacao: so se o tiro estiver na faixa
        ld b,a
        ld a,e
        sub b
        cp 20
        ret c
        cp 108
        ret nc
        ld hl,form
        ld iy,present
        ld b,NFORM
co3:    ld a,(iy+0)
        or a
        jp z,co4
        ld a,(sway)             ; x da figura = x + balanco + 2
        add a,(hl)
        add a,2
        ld c,a
        ld a,d
        sub c
        cp 16
        jp nc,co4
        inc hl
        ld a,(formy)
        add a,(hl)
        ld c,a
        ld a,e
        sub c
        dec hl
        cp 16
        jp nc,co4
        inc hl                  ; chefe (celula < 80) ainda verde?
        inc hl
        ld a,(hl)
        dec hl
        dec hl
        cp 80
        jp nc,co3c
        ld a,(iy+0)
        cp 1
        jp nz,co3c
        ld (iy+0),2             ; fica azul: redesenha so esta celula
        ld a,(sway)
        ld (dxo),a
        ld b,1                  ; (HL e IY ja apontam este lugar)
        call df1
        jp bosshit1
co3c:   ld (iy+0),0             ; acertou na formacao
        push hl                 ; apaga a celula (20x16 com as margens)
        ld a,(sway)
        add a,(hl)
        ld (fcell),a
        inc hl
        ld a,(formy)
        add a,(hl)
        ld (fcell+1),a
        ld hl,fcell
        ld b,1
        call fillist
        pop hl
        ld a,(fcell)
        add a,2
        ld c,(hl)               ; (y)
        inc hl
        ld c,(hl)
        inc hl
        ld b,(hl)               ; celula: 0-1 chefe, 4 mosca, 6 abelha (x20)
        push af
        ld a,b
        ld hl,0
        ld (hittype),hl         ; (zera hittype e o byte seguinte, livre)
        ld hl,0080h             ; abelha amarela 80
        cp 120
        jr z,co3b
        ld hl,hittype
        inc (hl)
        ld hl,0050h             ; mosca azul 50
        cp 80
        jr z,co3b
        ld hl,hittype
        inc (hl)                ; chefe: 2
        ld hl,0150h             ; chefe 150
co3b:   pop af
        jr hit
co4:    inc hl
        inc hl
        inc hl
        inc iy
        dec b
        jp nz,co3
        ret

; A = x, C = y da explosao; HL = pontos (BCD, 4 digitos)
hit:    push hl
        ld hl,(hits)
        inc hl
        ld (hits),hl
        pop hl
        ld (expx),a
        ld a,c
        ld (expy),a
        ld a,16
        ld (expt),a
        xor a
        ld (shoty),a            ; o tiro some
        push hl
        ld a,(hittype)          ; som do acerto (medido no arcade)
        ld hl,sfx_beehit        ; 0 abelha amarela
        or a
        jr z,hi1
        ld hl,sfx_flyhit        ; 1 mosca azul
        dec a
        jr z,hi1
        ld hl,sfx_bosskill      ; 2 chefe
hi1:    ld (sndA),hl
        ld a,1
        ld (hitpri),a
hi2:    pop hl
        ld a,(gstate)           ; (na demonstracao nao pontua)
        cp 11
        ret z
        ld a,(score+2)          ; soma BCD (3 bytes, menos significativo no fim)
        add a,l
        daa
        ld (score+2),a
        ld a,(score+1)
        adc a,h
        daa
        ld (score+1),a
        ld a,(score)
        adc a,0
        daa
        ld (score),a
        ld a,1
        ld (scorep),a
bonchk: ld a,(score)            ; vida extra? (dezenas de milhar em binario)
        ld b,a
        and 0F0h
        rrca
        ld c,a
        rrca
        rrca
        add a,c
        ld c,a
        ld a,b
        and 0Fh
        add a,c
        ld hl,nextb
        cp (hl)
        ret c
        ld a,(hl)               ; vida extra
        cp 2
        ld a,8
        jr z,bn1
        ld a,(hl)
        add a,8
bn1:    ld (hl),a
        ld hl,lives
        inc (hl)
        ld a,(muson)
        or a
        ld hl,mus_vida
        call z,musstart
        jp drawfoot

s150:   db 1,5,0,0FFh
s400:   db 4,0,0,0FFh
s800:   db 8,0,0,0FFh
s1600:  db 1,6,0,0,0FFh
s1000:  db 1,0,0,0,0FFh

pdrows: ld b,7                  ; 7 linhas de 20 bytes: HL fonte, DE VRAM
pdr1:   push bc
        push de
        ex de,hl
        call setw
        ex de,hl
        ld bc,20*256+98h
        otir
        pop de
        push hl
        ld hl,128
        add hl,de
        ex de,hl
        pop hl
        pop bc
        djnz pdr1
        ret

; pontos flutuantes pequenos: HL = algarismos (0FFh fim), D = x, E = y, A = cor (1 ou 7)
popprt: ld c,224                ; SY baixo: 480 (vermelho) ou 488 (amarelo)
        cp 1
        jr z,pp0
        ld c,232
pp0:    ld a,(hl)
        cp 0FFh
        ret z
        push hl
        push de
        push bc
        add a,a                 ; SX = algarismo*4
        add a,a
        ld b,a
        call vdpwait
        ld a,32
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld a,b
        out (9Bh),a
        xor a
        out (9Bh),a
        ld a,c                  ; SY = 256 + c
        out (9Bh),a
        ld a,1
        out (9Bh),a
        ld a,d
        out (9Bh),a
        xor a
        out (9Bh),a
        ld a,e
        out (9Bh),a
        xor a
        out (9Bh),a
        ld a,4                  ; 4 x 7
        out (9Bh),a
        xor a
        out (9Bh),a
        ld a,7
        out (9Bh),a
        xor a
        out (9Bh),a
        out (9Bh),a
        out (9Bh),a
        ld a,98h                ; LMMM, transparente
        out (9Bh),a
        pop bc
        pop de
        pop hl
        inc hl
        ld a,d                  ; proximo algarismo 5 px adiante
        add a,5
        ld d,a
        jr pp0

popkill: ld a,(popt)            ; apaga ja os pontos que estiverem na tela
        or a
        ret z
        xor a
        ld (popt),a
        jr popera
popdo:  ld a,(popt)             ; apaga os pontos flutuantes depois de 1 s
        or a
        ret z
        dec a
        ld (popt),a
        ret nz
popera: ld a,(popx)
        ld (ptmp),a
        ld a,(popy)
        ld (ptmp+1),a
        ld a,32
        ld (ptmp+2),a
        ld a,8
        ld (ptmp+3),a
        xor a
        ld (ptmp+4),a
        ld hl,ptmp
        ld b,1
        jp fillist

;------------------------------------------------------------ tiros inimigos e morte
; inimigo em mergulho/entrada atira ao cruzar a altura 64 (metade das vezes)
efire:  ld a,(chal)
        or a
        ret nz
        ld a,(gstate)           ; (demonstracao: sem tiros inimigos)
        cp 11
        ret z
        ld a,(ix+4)
        cp 64
        ret c
        cp 66
        ret nc
        ld a,r                  ; chance de atirar: 1/2, e 3/4 da fase 3 em diante
        and 3
        ld b,a
        ld a,(stage)
        cp 3
        ld a,b
        jr nc,ef0
        cp 2
        ret c
        jr ef0b
ef0:    or a
        ret z
ef0b:   ld iy,eb
        ld a,(iy+0)
        or a
        ret nz
ef1:    ld a,(ix+4)
        add a,8
        ld (iy+0),a
        ld a,(ix+3)
        ld (iy+1),a
        ld c,0                  ; dx: rumo a nave
        ld b,a
        ld a,(shipx)
        cp b
        jr z,ef2
        ld c,1
        jr nc,ef2
        ld c,0FFh
ef2:    ld (iy+2),c
        ret

ebullets:
        ld iy,eb
        ld b,1
eu1:    ld a,(iy+0)
        or a
        jr z,eu3
        add a,4
        cp 210
        jr c,eu2
        xor a
eu2:    ld (iy+0),a
        ld a,(frame)            ; desvio lateral a cada 2 quadros
        and 1
        jr nz,eu3
        ld a,(iy+1)
        add a,(iy+2)
        ld (iy+1),a
eu3:    inc iy
        inc iy
        inc iy
        djnz eu1
        ret

shiphit:                        ; tiros e inimigos contra a nave
        ld a,(gstate)           ; (a nave da demonstracao nao morre)
        cp 11
        ret z
        ld a,(shipvis)
        or a
        ret z
        ld iy,eb
        ld b,1
sh1:    ld a,(iy+0)
        or a
        jr z,sh2
        sub SHIPY
        cp 12                   ; y do tiro (topo do sprite+5) na nave
        jr nc,sh2
        ld a,(shipx)
        sub (iy+1)
        add a,6
        cp 13
        jr nc,sh2
        ld (iy+0),0
        jr killship
sh2:    inc iy
        inc iy
        inc iy
        djnz sh1
        ld ix,enemy             ; colisao com inimigo
        ld b,NENEMY
sh3:    ld a,(ix+0)
        or a
        jr z,sh4
        ld a,(ix+4)
        sub SHIPY-10
        cp 20
        jr nc,sh4
        ld a,(shipx)
        sub (ix+3)
        add a,10
        cp 21
        jr nc,sh4
        ld (ix+0),0             ; o inimigo tambem se vai
        jr killship
sh4:    ld de,16
        add ix,de
        djnz sh3
        ret

killship:
        ld a,(gstate)
        cp 11
        jp z,demoend
        ld a,(dual)             ; nave dupla: perde so uma
        or a
        jr z,ks0
        xor a
        ld (dual),a
        ld a,(shipx)
        add a,16
        ld (expx),a
        ld a,SHIPY
        ld (expy),a
        ld a,16
        ld (expt),a
        ld hl,sfx_dead
        ld (sndX),hl
        ret
ks0:    ld a,(deadk)            ; morreu ainda com "PRONTO" na tela: apaga
        cp 3                    ;  os textos e segue a morte normal
        jr nz,ks0b
        xor a
        ld (deadk),a
        ld hl,dkclr
        ld b,1
        call fillist
ks0b:   xor a
        ld (shipvis),a
        ld (shoty),a
        ld a,(shipx)            ; explosao 32x32 do arcade, centrada na nave
        sub 8
        jr nc,ks1
        xor a
ks1:    cp 225
        jr c,ks2
        ld a,224
ks2:    ld (pexx),a
        ld a,SHIPY-8
        ld (pexy),a
        ld a,60
        ld (pext),a
        ld hl,pexpl             ; 1a fase nos padroes 144-175
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
        ld hl,sfx_dead
        ld (sndX),hl
        ld a,200
        ld (deadt),a
        ld hl,lives
        dec (hl)
        jp drawfoot

death:  ld a,(deadk)            ; (pausa da captura sem nave presa: segue
        cp 1                    ;  como morte normal, nunca fica parada)
        jr nz,dthw
        ld a,(capst)
        cp 4
        jr z,dthw
        ld a,4
        ld (deadk),a
dthw:   ld a,(deadk)            ; 4: esperando ninguem mais voar
        cp 4
        jr nz,dth0
        ld ix,enemy
        ld b,NENEMY
        ld de,16
dw0:    ld a,(ix+0)
        or a
        ret nz
        add ix,de
        djnz dw0
        jp cfstop               ; "JOGADOR 1", parada, "PRONTO"
dth0:   ld a,(deadt)
        or a
        ret z
        dec a
        ld (deadt),a
        ld b,a
        ld a,(deadk)
        or a
        ld a,b
        jr z,denor
        ld a,(deadk)            ; apos a captura
        cp 2
        jr nz,dk2
        ld a,b
        or a
        ret nz
        ld a,3                  ; fim da parada: "PRONTO" e a nave volta
        ld (deadk),a
        ld a,60
        ld (deadt),a
        ld a,120
        ld (shipx),a
        ld a,1
        ld (shipvis),a
        ld hl,t_pronto
        ld de,104*256+127
        ld a,3
        jp print
dk2:    ld a,b                  ; 3: apaga os textos
        or a
        ret nz
        ld (deadk),a
        ld hl,dkclr
        ld b,1
        jp fillist
dkclr:  db 88,112,80,24,0
denor:  cp 100                  ; explosao terminou: espera os inimigos voltarem
        ret nz                  ; e entra na mesma rotina da captura
        xor a                   ; (inclusive a ultima: "FIM DE JOGO" so com todos
        ld (deadt),a            ;  de volta a formacao, como no arcade)
        ld a,4
        ld (deadk),a
        ret

; rodape: naves de reserva a esquerda, bandeira da fase a direita
; bandeiras aparecem uma a uma, cada uma com o seu som (como no arcade)
flagtick:
        ld a,(ftot)
        ld b,a
        ld a,(fshow)
        cp b
        ret nc
        ld hl,ftim
        dec (hl)
        ret nz
        ld (hl),9
        inc a
        ld (fshow),a
        ld (flimit),a
        ld a,i
        push af
        di
        call drawfootn
        pop af
        jp po,ft1
        ei
ft1:    ld a,(muson)            ; (se nao houver musica tocando)
        or a
        ret nz
        ld hl,mus_flag
        jp musstart

drawfoot:
        ld a,255                ; tudo, e encerra a revelacao
        ld (fshow),a
        ld (flimit),a
drawfootn:
        ld hl,footclr
        ld b,2
        call fillist
        ld a,(stage)            ; bandeiras: insignia "5" a cada 5 fases + 1 por fase
        ld b,0
fg0:    cp 5
        jr c,fg0b
        sub 5
        inc b
        jr fg0
fg0b:   ld c,240                ; x, da direita para a esquerda
        ld e,a                  ; E = bandeirinhas
        or a
        jr z,fg2
fg1:    call fgchk
        jr z,fl2
        push bc                 ; bandeirinha 8x8
        push de
        ld hl,rflag
        call copyrect
        pop de
        pop bc
        ld a,c
        sub 8
        ld c,a
        dec e
        jr nz,fg1
fg2:    ld a,b
        or a
        jr z,fl2
fg3:    call fgchk
        jr z,fl2
        push bc                 ; insignia "5" 8x14
        ld hl,rbadge
        call copyrect
        pop bc
        ld a,c
        sub 8
        ld c,a
        djnz fg3
fl2:                            ; vidas: naves em miniatura 8x8 no canto
        ld a,(lives)            ;  (abaixo da nave do jogador, sem confundir)
        dec a
        ret z
        ret m
        cp 11
        jr c,fl3
        ld a,10
fl3:    ld b,a
        ld c,0                  ; C = byte na linha (4 bytes = 8 pixels)
lv1:    push bc
        ld hl,204*128
        ld e,c
        ld d,0
        add hl,de
        ld de,minis
        ld b,8
lv2:    push bc
        push hl
        call setw
        ex de,hl
        ld bc,4*256+98h
        otir
        ex de,hl
        pop hl
        ld bc,128
        add hl,bc
        pop bc
        djnz lv2
        pop bc
        ld a,c
        add a,4
        ld c,a
        djnz lv1
        ret
minis:  db 0,3,0,0,0,51,48,0,16,50,48,16,48,51,48,48,51,51,51,48,51,19,19,48,48,16,16,48,48,0,0,48   ; vida em miniatura 8x8
fgchk:  ld a,(flimit)           ; Z = limite atingido
        or a
        ret z
        dec a
        ld (flimit),a
        or 0FFh
        ret
footclr: db 0,196,128,16,0, 128,196,128,16,0
; retangulos da folha: SX, SY(-256), NX, NY, DY ; DX = C
rflag:  db 202,0,8,8,204
rbadge: db 210,2,8,14,198

copyrect:                       ; HL -> retangulo, C = x destino (HMMM)
        call vdpwait
        ld a,32
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld a,(hl)               ; SX
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)               ; SY = 256 + n
        out (9Bh),a
        ld a,1
        out (9Bh),a
        ld a,c                  ; DX
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        inc hl
        inc hl
        ld a,(hl)               ; DY
        out (9Bh),a
        xor a
        out (9Bh),a
        dec hl
        dec hl
        ld a,(hl)               ; NX
        out (9Bh),a
        xor a
        out (9Bh),a
        inc hl
        ld a,(hl)               ; NY
        out (9Bh),a
        xor a
        out (9Bh),a
        out (9Bh),a
        out (9Bh),a
        ld a,0D0h
        out (9Bh),a
        jp vdpwait

;------------------------------------------------------------ captura
; modo 3: chefe desce ate (alvo, 122); modo 4: raio trator
enbeam1:
        ld d,(ix+13)
        ld e,122
        call homedir
        ld a,(ix+3)
        call approach
        ld (ix+3),a
        ld a,(ix+4)
        ld d,e
        call approach
        ld (ix+4),a
        cp 122
        jp nz,en9
        ld a,(ix+3)
        cp (ix+13)
        jp nz,en9
        ld (ix+0),4             ; chegou: liga o raio
        ld (ix+8),4             ; virado para baixo
        ld a,80
        ld (beamt),a            ; ~2,7 s (passos de 2 quadros)
        ld a,(ix+3)             ; deslocamento do raio (tabela centrada em 128)
        sub 120
        ld (beamx),a
        ld a,2
        ld (capst),a
        ld hl,beamtab
        ld b,NBEAM
        call beamlist
        ld a,1
        ld (beamon),a
        jp en9

enbeam2:
        ld a,(capst)
        cp 3
        jr z,eb_pull
        cp 2
        jp nz,eb_end
        ld a,(shipvis)          ; nave embaixo do raio?
        or a
        jp z,eb_t
        ld a,(shipx)
        sub (ix+3)
        add a,20
        cp 41
        jp nc,eb_t
        ld hl,cship             ; nave girando: usa os desenhos da explosao
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
        ld a,3                  ; capturada: comeca a subir
        ld (capst),a
        ld a,(shipx)
        ld (capx),a
        ld a,SHIPY
        ld (capy),a
        xor a
        ld (shipvis),a
        ld (shoty),a
        ld (dual),a
        push ix
        pop hl
        ld (capboss),hl
        ld a,(ix+6)
        ld (capslot),a
        jp en9
eb_pull:
        ld a,(capx)             ; nave sobe e centraliza no chefe
        ld d,(ix+3)
        call approach
        ld (capx),a
        ld a,(ix+4)
        add a,16                ; (presa por baixo do chefe)
        ld d,a
        ld a,(capy)
        call approach
        ld (capy),a
        cp d
        jp nz,en9
        ld hl,shippat+1152      ; devolve os desenhos da explosao
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
        ld a,4                  ; presa
        ld (capst),a
        ld hl,mus_captura       ; musica da captura
        call musstart
        ld hl,lives             ; conta como vida perdida
        dec (hl)
        call drawfoot
        ld a,1                  ; 1: chefe sobe com a nave e volta ao lugar;
        ld (deadk),a            ; 2: jogo parado com "JOGADOR 1" (~4 s);
        xor a                   ; 3: "PRONTO", tudo volta a andar
        ld (deadt),a
        ld hl,beamtab           ; apaga o raio; o chefe sobe com a nave e sai por cima
        ld b,NBEAM
        xor a
        ld (beamon),a
        call beamclear
        ld (ix+0),6
        ld (ix+8),0             ; virado para cima
        ld (ix+13),0
        jp en9
eb_t:   ld hl,beamt
        dec (hl)
        jp nz,en9
eb_end: xor a                   ; tempo esgotado: sem captura
        ld (capst),a
eb_off: ld hl,beamtab           ; apaga o raio e volta para a formacao
        ld b,NBEAM
        xor a
        ld (beamon),a
        call beamclear
        ld (ix+0),2
        jp en9

enrise: ld a,(ix+13)            ; modo 6: chefe com a nave capturada sobe e some
        or a
        jr nz,er_w
        ld a,(ix+4)
        sub 3
        jr c,er_top
        cp 3
        jr c,er_top
        ld (ix+4),a
        jp en9
er_top: ld (ix+4),0             ; saiu por cima: espera ~1 s fora da tela
        ld (ix+13),30
        jp en9
er_w:   dec (ix+13)
        jp nz,en9
        ld a,(ix+6)             ; reaparece em cima, ja na coluna do seu lugar
        ld l,a                  ; (desce reto ate ele)
        add a,a
        add a,l
        ld l,a
        ld h,0
        ld de,form
        add hl,de
        ld a,(sway)
        add a,(hl)
        add a,2
        ld (ix+3),a
        ld (ix+0),2             ; volta descendo para o lugar na formacao
        ld a,(capst)
        cp 4
        jp nz,en9
        ld hl,cship             ; a nave volta girando
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
        ld a,60
        ld (capspin),a
        jp en9

enexit: ld a,(ix+3)             ; modo 5: segue reto ate sair
        add a,(ix+14)
        ld (ix+3),a
        cp 248
        jr nc,exo
        ld a,(ix+4)
        add a,(ix+15)
        ld (ix+4),a
        cp 212
        jp c,en9
exo:    ld a,(gstate)           ; demonstracao: reaparece em cima e
        cp 11                   ; desce de volta ao lugar (como no arcade)
        jr nz,exo0
        ld a,(ix+13)
        or a
        jr z,exo0
        ld (ix+4),0
        ld (ix+0),8
        jp en9
exo0:   ld (ix+0),0
        jp en9

enret:  ld a,(ix+13)            ; modo 8: desce ate o lugar do icone
        dec a
        ld c,a
        add a,a
        add a,c
        ld e,a
        ld d,0
        ld hl,icons
        add hl,de
        ld a,(hl)
        add a,2
        ld (ix+3),a
        inc hl
        ld a,(ix+4)
        add a,3
        ld (ix+4),a
        cp (hl)
        jp c,en9
        ld (ix+0),0             ; chegou: volta a ser icone
        ld a,c
        call reicon
        jp en9

; desenha a tabela do raio deslocada por (beamx)
beamlist:
        push bc
        ld a,(beamx)
        add a,(hl)
        ld (ptmp),a
        inc hl
        ld a,(hl)
        ld (ptmp+1),a
        inc hl
        ld a,(hl)
        ld (ptmp+2),a
        inc hl
        ld a,(hl)
        ld (ptmp+3),a
        inc hl
        ld a,(hl)
        ld (ptmp+4),a
        inc hl
        push hl
        ld hl,ptmp
        ld b,1
        call fillist
        pop hl
        pop bc
        djnz beamlist
        ret
beamoff:
        xor a
        ld (beamon),a
beamclear:
        ld a,(beamx)
        add a,104
        ld (ptmp),a
        ld a,137
        ld (ptmp+1),a
        ld a,48
        ld (ptmp+2),a
        ld a,51
        ld (ptmp+3),a
        xor a
        ld (ptmp+4),a
        ld hl,ptmp
        ld b,1
        call fillist
        ld a,1
        ld (redraw),a
        ret

; nave capturada acompanha o chefe; caindo, junta-se a do jogador
capfollow:
        ld a,(capspin)          ; giro da nave capturada
        or a
        jr z,cfa
        ld b,a
        ld a,(capst)
        cp 4
        jr z,cfs
        cp 6
        jr nz,cfr               ; (chefe abatido etc.)
cfs:
        dec b
        ld a,b
        ld (capspin),a
        jr nz,cfa
cfr:    xor a
        ld (capspin),a
        ld hl,shippat+1152      ; devolve os desenhos da explosao
        ld de,SPRPAT+1152
        ld bc,256
        call patcopy
cfa:    ld a,(capst)
        cp 4
        jp z,cf1
        cp 6
        ret nz
        ld a,(capspin)          ; ainda girando no lugar
        or a
        ret nz
        ld a,(deadk)            ; resgate: desce reto; a nave do jogador se alinha
        cp 5
        jr nz,cfn
        ld a,(capy)
        cp SHIPY
        jr nc,cfr1
        inc a
        ld (capy),a
cfr1:   ld a,(capx)             ; a nave do jogador vai para capx-16
        sub 16
        jr nc,cfr2
        xor a
cfr2:   cp 4
        jr nc,cfr3
        ld a,4
cfr3:   cp 228
        jr c,cfr4
        ld a,227
cfr4:   ld d,a
        ld a,(shipx)
        call approach
        ld (shipx),a
        cp d
        ret nz
        ld a,(capy)
        cp SHIPY
        ret c
        xor a                   ; encaixou: nave dupla, o jogo segue
        ld (capst),a
        ld (deadk),a
        inc a
        ld (dual),a
        ld a,1
        jp setc31
cfn:    ld a,(shipvis)          ; caindo para formar a dupla
        or a
        ret z
        ld a,(capx)
        ld b,a
        ld a,(shipx)
        add a,16
        ld d,a
        ld a,b
        call approach
        ld (capx),a
        ld a,(capy)
        ld d,SHIPY
        call approach
        call approach
        ld (capy),a
        cp SHIPY
        ret nz
        ld a,(capx)
        ld b,a
        ld a,(shipx)
        add a,16
        cp b
        ret nz
        xor a
        ld (capst),a
        inc a
        ld (dual),a
        ld a,1
        jp setc31
cf1:    ld ix,enemy             ; o chefe da captura esta voando? (lugar e tipo conferem)
        ld b,NENEMY
        ld de,16
        ld a,(capslot)
        ld c,a
cf0:    ld a,(ix+0)
        or a
        jr z,cf0n
        ld a,(ix+7)
        cp 2
        jr nz,cf0n
        ld a,(ix+6)
        cp c
        jr z,cf0f
cf0n:   add ix,de
        djnz cf0
        jr cf2                  ; nao: esta na formacao
cf0f:   ld (capboss),ix
        ld a,(ix+0)
        cp 6
        jr nz,cf1r
        ld a,(ix+3)             ; subindo: nave por baixo do chefe
        ld (capx),a
        ld a,(ix+13)
        or a
        ld a,213                ; fora da tela
        jr nz,cf1s
        ld a,(ix+4)
        add a,16
cf1s:   ld (capy),a
        ret
cf1r:   ld a,(ix+3)             ; voltando: nave por cima do chefe
        ld (capx),a
        ld a,(ix+4)
        sub 16
        jr nc,cf1b
        xor a
cf1b:   ld (capy),a
        ret
cf2:    ld a,(deadk)            ; chefe de volta ao lugar: o jogo para
        cp 1
        jr nz,cf2a
        ld a,4                  ; espera quem estiver voando pousar
        ld (deadk),a
        jr cf2a
cfstop: ld a,(lives)
        or a
        jr nz,cf2j
        xor a
        ld (deadk),a
        ld a,4                  ; sem naves: fim de jogo
        jp setstate
cf2j:   ld a,2
        ld (deadk),a
        ld a,240                ; ~4 s
        ld (deadt),a
        ld hl,t_jog
        ld de,92*256+112
        ld a,3
        jp print
cf2a:   ld a,(capslot)          ; chefe na formacao
        ld e,a
        ld d,0
        ld hl,present
        add hl,de
        ld a,(hl)
        or a
        jr z,cfgone             ; chefe ja nao existe: a nave some
        ld hl,form
        add hl,de
        add hl,de
        add hl,de
        ld a,(sway)
        add a,(hl)
        add a,2
        ld (capx),a
        inc hl
        ld a,(formy)
        add a,(hl)
        sub 16
        jr nc,cf2b
        xor a
cf2b:   ld (capy),a
        ret
cfgone: xor a
        ld (capst),a
        ret

; tiro x nave capturada (ela e destruida); chamado de collide
capshot:
        ld a,(capst)
        cp 4
        ret nz
        ld a,(capx)
        add a,8
        sub d
        add a,7
        cp 14
        ret nc
        ld a,(capy)
        add a,8
        sub e
        add a,8
        cp 16
        ret nc
        xor a
        ld (capst),a
        ld (shoty),a
        ld a,(capx)
        ld (expx),a
        ld a,(capy)
        ld (expy),a
        ld a,16
        ld (expt),a
        ld hl,sfx_expl
        ld (sndX),hl
        ret

bosshit1:                       ; chefe atingido a 1a vez
        ld hl,(hits)
        inc hl
        ld (hits),hl
        xor a
        ld (shoty),a
        ld hl,sfx_bosshit
        ld (sndA),hl
        ld a,1
        ld (hitpri),a
        ret

fcelli: db 0,0,20,16,0          ; x, y, largura, altura, cor (preto)

; ---------------------------------------------------------- texto (fonte do arcade)
; codigos: 0-9 digitos, 10-15 A-F (hex), 16 espaco, 17-42 A-Z; FFh = fim
hudinit:
        ld a,3
        ld (pncol),a
        ld hl,s_1up
        ld de,24*256+0
        ld a,3
        call print
        ld hl,s_rec
        ld de,96*256+0
        ld a,3
        call print
        ld hl,hiscore
        ld de,104*256+8
        call printnum
drawscore:                      ; placar (e recorde, se foi superado)
        ld a,3
        ld (pncol),a
        xor a
        ld (scorep),a
        ld hl,score
        ld de,24*256+8
        call printnum
        ld hl,score             ; score > recorde? (BCD, mais significativo primeiro)
        ld de,hiscore
        ld b,3
dsc1:   ld a,(de)
        cp (hl)
        jr c,dsc2               ; recorde < placar
        ret nz                  ; recorde > placar
        inc hl
        inc de
        djnz dsc1
        ret
dsc2:   ld hl,score
        ld de,hiscore
        ld bc,3
        ldir
        ld hl,hiscore
        ld de,104*256+8
        ; segue em printnum

; numero BCD de 3 bytes em HL, 6 digitos sem zeros a esquerda (minimo "00")
printnum:
        push de
        ld de,nbuf
        ld b,3
pn1:    ld a,(hl)
        rrca
        rrca
        rrca
        rrca
        and 0Fh
        ld (de),a
        inc de
        ld a,(hl)
        and 0Fh
        ld (de),a
        inc de
        inc hl
        djnz pn1
        ld a,0FFh
        ld (de),a
        ld hl,nbuf              ; zeros a esquerda -> espaco (16), menos os 2 ultimos
        ld b,4
pn2:    ld a,(hl)
        or a
        jr nz,pn3
        ld (hl),16
        inc hl
        djnz pn2
pn3:    pop de
        ld hl,nbuf
        ld a,(pncol)
        ; segue em print

; HL = texto, D = x, E = y (pixels), A = cor (0-15)
print:  ld c,a
        rlca
        rlca
        rlca
        rlca
        or c
        ld (ptmp+4),a           ; cor do fundo da caixa = cor do texto
pr1:    ld a,(hl)
        cp 0FFh
        ret z
        push hl
        push de
        ld c,a
        ld a,d                  ; 1) caixa 8x8 na cor do texto (HMMV)
        ld (ptmp),a
        ld a,e
        ld (ptmp+1),a
        ld a,8
        ld (ptmp+2),a
        ld (ptmp+3),a
        push bc
        ld hl,ptmp
        ld b,1
        call fillist
        pop bc
        pop de
        push de
        ld a,32                 ; 2) LMMM com AND: a letra (15) mantem a cor,
        out (99h),a             ;    o fundo (0) vira preto
        ld a,80h+17
        out (99h),a
        ld a,c
        and 31
        add a,a
        add a,a
        add a,a
        out (9Bh),a             ; SX
        xor a
        out (9Bh),a
        ld a,c
        and 32
        rrca
        rrca
        add a,16                ; SY = 272 + (codigo/32)*8
        out (9Bh),a
        ld a,1
        out (9Bh),a
        ld a,d
        out (9Bh),a             ; DX
        xor a
        out (9Bh),a
        ld a,e
        out (9Bh),a             ; DY
        xor a
        out (9Bh),a
        ld a,8
        out (9Bh),a             ; NX
        xor a
        out (9Bh),a
        ld a,8
        out (9Bh),a             ; NY
        xor a
        out (9Bh),a
        out (9Bh),a             ; CLR
        out (9Bh),a             ; ARG
        ld a,91h                ; LMMM, operacao AND
        out (9Bh),a
        call vdpwait
        pop de
        pop hl
        ld a,d
        add a,8
        ld d,a
        inc hl
        jr pr1

; expande a fonte de 1 bit (43 caracteres) para VRAM 8800h (y=272-287, cor 15)
fontup: ld hl,8800h
        call setw
        ld c,0                  ; linha 0-15
fu1:    ld a,c
        and 8
        add a,a
        add a,a
        ld e,a                  ; 1o caractere desta faixa (0 ou 32)
        ld b,32
fu2:    push bc
        ld a,e
        cp 57
        ld a,0
        jr nc,fu3
        ld l,e
        ld h,0
        add hl,hl
        add hl,hl
        add hl,hl
        ld a,c
        and 7
        add a,l
        ld l,a
        jr nc,fu2a
        inc h
fu2a:   push de
        ld de,font1
        add hl,de
        pop de
        ld a,(hl)
fu3:    ld d,4
fu4:    ld b,0
        rla
        jr nc,fu5
        ld b,0F0h
fu5:    rla
        jr nc,fu6
        ld l,a
        ld a,b
        or 0Fh
        ld b,a
        ld a,l
fu6:    ld l,a
        ld a,b
        out (98h),a
        ld a,l
        dec d
        jr nz,fu4
        inc e
        pop bc
        djnz fu2
        inc c
        ld a,c
        cp 16
        jr nz,fu1
        ret

s_1up:  db 1,37,32,0FFh                     ; 1UP
s_rec:  db 34,21,19,31,34,20,21,0FFh        ; RECORDE
font1:  incbin "font1.bin"
cpat:   incbin "cpat.bin"
cship:  incbin "cship.bin"

;------------------------------------------------------------ som (PSG)
; cada efeito: periodo (2 bytes) e volume por quadro; volume FFh = fim
sound:  ld a,(muson)             ; musica ocupa os 3 canais
        or a
        jp nz,music
        ld hl,(sndX)            ; explosao tem prioridade no canal A (ruido)
        ld a,h
        or l
        jr z,sx0
        ld a,(hl)               ; periodo do ruido
        inc hl
        inc hl
        ld c,(hl)               ; volume
        inc c
        jr z,sxend
        dec c
        inc hl
        ld (sndX),hl
        ld e,a
        ld a,6
        call psgw
        ld a,7                  ; A: so ruido
        ld e,0B1h
        call psgw
        ld a,8
        ld e,c
        call psgw
        jr so1a
sxend:  ld hl,0
        ld (sndX),hl
        ld a,7
        ld e,0B8h
        call psgw
        ld a,8
        ld e,0
        call psgw
sx0:    ld hl,(sndA)            ; canal A: tiro (toca uma vez)
        ld b,0
        call sfxch
        jr nc,so1
        ld hl,0
        xor a
        ld (hitpri),a
so1:    ld (sndA),hl
so1a:
        ld a,(divesnd)          ; canal B: som de mergulho (uma vez)
        or a
        jr z,so1b
        ld hl,(sndB)
        ld a,h
        or l
        jr nz,so1c
        ld (divesnd),a          ; (sem efeito: libera)
        jr so1b
so1c:
        ld b,1
        call sfxch
        ld (sndB),hl
        jr nc,so5x
        xor a
        ld (divesnd),a
        ld hl,0
        ld (sndB),hl
        jr so5x
so1b:   ld hl,0                 ; canal B: silencio (o arcade nao tem som nas levas)
        ld b,1
        call sfxch
so5:    ld (sndB),hl
so5x:
        ld a,(capst)            ; canal C: nave sendo puxada
        cp 3
        jr nz,sob0
        ld de,sfx_pull
        jr sob1
sob0:   ld a,(beamon)           ; canal C: raio trator
        or a
        ld hl,0
        jr z,so6
        ld de,sfx_beam
sob1:   ld hl,(sndC)
        ld a,h
        or l
        jr nz,so6
        ex de,hl
so6:    push de
        ld b,2
        call sfxch
        pop de
        jr nc,so7
        ex de,hl                ; loop
so7:    ld (sndC),hl
        ret

; HL = ponteiro (0 = silencio), B = canal; devolve HL avancado, carry = fim
sfxch:  ld a,h
        or l
        jr z,sfmute
        inc hl
        inc hl
        ld a,(hl)
        dec hl
        dec hl
        inc a
        jr z,sfend
        ld a,b                  ; periodo
        add a,a
        ld e,(hl)
        push hl
        push bc
        push af
        call psgw
        pop af
        pop bc
        pop hl
        inc hl
        inc a
        ld e,(hl)
        push hl
        push bc
        call psgw
        pop bc
        pop hl
        inc hl
        ld e,(hl)               ; volume (bit 7 = envelope, periodo nos bits 0-6)
        bit 7,e
        jr z,sfv
        push hl
        push bc
        ld a,e
        and 7Fh
        ld e,a
        ld a,11
        call psgw
        ld a,12
        ld e,0
        call psgw
        ld a,13
        ld e,12
        call psgw
        pop bc
        pop hl
        ld e,16
sfv:    ld a,b
        add a,8
        push hl
        call psgw
        pop hl
        inc hl
        or a                    ; sem carry
        ret
sfend:  call sfmute
        scf
        ret
sfmute: ld a,b
        add a,8
        ld e,0
        push hl
        call psgw
        pop hl
        or a
        ret

        include "sfx.inc"

;------------------------------------------------------------ musica
; cada canal: lista de (periodo, quadros); periodo 0 = pausa; 0FFFFh = fim
musstart:                       ; HL = 3 ponteiros + periodo do envelope (0 = volume fixo)
        ld de,musp
        ld bc,6
        ldir
        ld e,(hl)
        inc hl
        ld d,(hl)
        ld (musenv),de
        ld a,d
        or e
        jr z,msn
        ld a,11                 ; envelope (forma 0: decai), como no arcade
        call psgw
        ld a,12
        ld de,(musenv)
        ld e,d
        call psgw
msn:
        ld a,1
        ld (musc),a
        ld (musc+1),a
        ld (musc+2),a
        ld (muson),a
        ret                     ; (mixer ja esta em B8h; sem BIOS aqui: pode estar em DI)

music:  ld bc,0                 ; C = canal, B = canais ainda tocando
mu1:    push bc
        ld hl,musc
        ld e,c
        ld d,0
        add hl,de
        dec (hl)
        jr nz,mucont            ; nota continua
        push hl                 ; [contador]
        ld hl,musp
        add hl,de
        add hl,de
        push hl                 ; [ponteiro]
        ld e,(hl)
        inc hl
        ld d,(hl)
        ex de,hl                ; HL = dados
        ld e,(hl)
        inc hl
        ld d,(hl)               ; DE = periodo (0FFFFh = fim)
        inc hl
        ld a,e
        and d
        inc a
        jr z,muend
        ld a,(hl)               ; duracao
        inc hl
        inc hl
        ex (sp),hl              ; HL = endereco do ponteiro
        pop bc                  ; BC = proxima nota
        ld (hl),c
        inc hl
        ld (hl),b
        pop hl
        ld (hl),a               ; contador = duracao
        pop bc
        push bc
        push de
        ld a,c                  ; tom: registros 2C e 2C+1
        add a,a
        call psgw
        pop de
        push de
        ld a,c
        add a,a
        inc a
        ld e,d
        call psgw
        pop de
        ld a,d                  ; volume (0 na pausa)
        or e
        jr z,mu2
        ld hl,(musenv)
        ld a,h
        or l
        ld a,11
        jr z,mu2
        bit 6,d                 ; (4000h: troca o tom sem redisparar)
        ld a,16
        jr nz,mu2
        ld a,13                 ; nota nova: redispara o envelope
        ld e,0
        call psgw
        ld a,16
mu2:    ld e,a
        ld a,c
        add a,8
        call psgw
        pop bc
        inc b
        jr munext
muend:  pop hl
        pop hl
        ld (hl),1               ; canal acabou: fica em silencio
        pop bc
        push bc
        ld a,c
        add a,8
        ld e,0
        call psgw
        pop bc
        jr munext
mucont: pop bc
        inc b
munext: inc c
        ld a,c
        cp 3
        jp nz,mu1
        ld a,b
        or a
        ret nz
        ld (muson),a
        ret

        include "mus_inicio.inc"
        include "mus_captura.inc"
        include "mus_desafio.inc"
        include "mus_desafio_ini.inc"
        include "mus_credito.inc"
        include "mus_flag.inc"
        include "mus_resgate.inc"
        include "pexpl.inc"
        include "pdig.inc"
        include "mus_iniciais.inc"
        include "mus_vida.inc"

;------------------------------------------------------------ estrelas
; cada estrela: apaga (so se o pixel for cor de estrela, >= 8),
; anda (so as de cima), e redesenha (so se o pixel estiver vazio); metade
; das estrelas pisca a cada 16 quadros.
dostars:                        ; A = parte 0-7 (16 estrelas; a ultima 14)
        ld c,a
        ld de,16*3
        ld ix,stars
        or a
        jr z,dsp1
dsp0:   add ix,de
        dec c
        jr nz,dsp0
dsp1:   ld b,16
        cp 7
        jr nz,ds1
        ld b,NSTAR-7*16
ds1:    push bc
        ld e,(ix+1)             ; so processa o que muda:
        ld a,(redraw)           ; redesenho geral,
        or a
        jr nz,dsgo
        ld a,e                  ; faixa que anda,
        sub 16
        cp 96 
        jr c,dsgo
        ld a,(ix+2)             ; ou estrela que pisca (a cada 16 quadros)
        and 80h
        jp z,ds_nx
        ld a,(frame)            ; (piscam a cada 16 quadros)
        and 8
        jp nz,ds_nx
dsgo:   ld d,(ix+0)
        ld e,(ix+1)
        ld a,e                  ; faixa que anda: linhas 16-111 (logo abaixo da ultima fileira)
        sub 16
        cp 96 
        jr nc,ds0
        ld a,(olds)
        add a,d
        ld d,a
ds0:    call staddr
        call setr
        in a,(98h)
        ld c,a
        bit 0,d
        jr nz,ds_odd
        cp 0C0h                 ; estrelas usam as cores 12-15
        jr c,ds_mv
        and 0Fh
        jr ds_w
ds_odd: and 0Fh
        cp 12
        jr c,ds_mv
        ld a,c
        and 0F0h
ds_w:   ld c,a
        call setw
        ld a,c
        out (98h),a
ds_mv:  ld d,(ix+0)              ; nova posicao: as de cima andam com o bloco
        ld a,e
        sub 16
        cp 96 
        jr nc,ds2
        ld a,(sway)
        add a,d
        ld d,a
ds2:
        ld a,(ix+2)             ; pisca so se bit 7; bit 6 = fase
        bit 7,a
        jr z,dsdr
        rlca
        rlca
        ld c,a
        ld a,(frame)
        rrca
        rrca
        rrca
        rrca
        xor c
        and 1
        jr z,ds_nx
dsdr:
        call staddr
        call setr
        in a,(98h)
        ld c,a
        bit 0,d
        jr nz,ds_o2
        and 0F0h
        jr nz,ds_nx
        ld a,(ix+2)
        and 0Fh
        rlca
        rlca
        rlca
        rlca
        or c
        jr ds_w2
ds_o2:  and 0Fh
        jr nz,ds_nx
        ld a,(ix+2)
        and 0Fh
        or c
ds_w2:  ld c,a
        call setw
        ld a,c
        out (98h),a
ds_nx:  call fkick
        ld de,3
        add ix,de
        pop bc
        dec b
        jp nz,ds1
        ld a,(frame)            ; ultima parte: desliga o redesenho geral
        and 7
        cp 5
        ret nz
        xor a
        ld (redraw),a
        ret
staddr: ld h,e                  ; HL = y*128 + x/2
        ld l,0
        srl h
        rr l
        ld a,d
        srl a
        or l
        ld l,a
        ret

;------------------------------------------------------------ dados
;------------------------------------------------------------ abertura do cartucho
; marquee + moldura (compactados em 4 faixas de 53 linhas) e creditos;
; espera ESPACO (ou o botao do joystick)
splash: ld hl,SPRATR            ; sem sprites
        call setw
        ld a,216
        out (98h),a
        xor a                   ; paleta da abertura
        out (99h),a
        ld a,90h
        out (99h),a
        ld hl,splpal
        ld bc,32*256+9Ah
        otir
        ld hl,splz0
        ld de,0                 ; endereco na VRAM (pagina 0)
        ld b,4
spf:    push bc
        push de
        ld de,0C800h
        call unlz
        ex (sp),hl              ; HL = VRAM, [pilha] = proxima faixa
        push hl
        call setw
        ld hl,0C800h
        ld de,6784
        call outblk
        pop hl
        ld de,6784
        add hl,de
        ex de,hl
        pop hl
        pop bc
        djnz spf
        ld hl,splt0             ; textos
spt:    ld a,(hl)
        or a
        jr z,spw
        inc hl
        call prt1
        inc hl
        jr spt
spw:    xor a
        ld (dclock),a
spl:    ei
        halt
        di
        ld hl,dclock            ; "APERTE ESPACO" pisca
        inc (hl)
        ld a,(hl)
        and 31
        jr nz,spk
        ld a,(hl)
        and 32
        ld a,10
        jr z,spb
        xor a
spb:    push af
        ld hl,splt6+1
        call prt1
        pop af
        ld hl,splt7+1
        call prt1
spk:    call spkey
        jr z,spl
spr:    ei                      ; espera soltar
        halt
        di
        call spkey
        jr nz,spr
        call vdpwait            ; limpa a pagina 0 e volta a paleta do jogo
        ld a,36
        out (99h),a
        ld a,80h+17
        out (99h),a
        ld hl,splclr            ; (so 212 linhas: preserva as tabelas de sprites)
        ld bc,11*256+9Bh
        otir
        call vdpwait
        xor a
        out (99h),a
        ld a,90h
        out (99h),a
        ld hl,pal
        ld bc,32*256+9Ah
        otir
        ret
spkey:  ld a,8                  ; NZ = ESPACO ou botao apertado
        call SNSMAT
        di                      ; (a BIOS pode ter ligado as interrupcoes)
        cpl
        and 1
        ret nz
        call trig1
        or a
        ret
prt1:   ld d,(hl)               ; A = cor, HL -> x, y, texto
        inc hl
        ld e,(hl)
        inc hl
        jp print

; descompacta (formato de gen_splash.py/lz.py): HL origem, DE destino
unlz:   ld a,(hl)
        inc hl
        cp 7Fh
        ret z
        jr nc,ulm
        ld c,a                  ; 00-7E: A+1 literais
        ld b,0
        inc bc
        ldir
        jr unlz
ulm:    cp 0C0h
        jr nc,ull
        and 3Fh                 ; 80-BF: (A&3F)+2 bytes, deslocamento de 1 byte (0 = 256)
        add a,2
        ld c,a
        ld a,(hl)
        inc hl
        push hl
        ld l,a
        ld h,0
        or a
        jr nz,ulc
        inc h
        jr ulc
ull:    and 3Fh                 ; C0-FF: (A&3F)+3 bytes, deslocamento de 2 bytes
        add a,3
        ld c,a
        ld a,(hl)
        inc hl
        ld b,(hl)
        inc hl
        push hl
        ld l,a
        ld h,b
ulc:    ld a,e                  ; origem = destino - deslocamento
        sub l
        ld l,a
        ld a,d
        sbc a,h
        ld h,a
        ld b,0
        ldir
        pop hl
        jr unlz

        include "splash.inc"
splclr: db 0,0,0,0, 0,1, 212,0, 0,0,0C0h  ; HMMV 256x212 cor 0

clrcmd: db 0,0,0,0, 0,1, 0,1, 0,0,0C0h   ; DX DY NX=256 NY=256 CLR ARG HMMV
txt:    db "1UP",0

pal:    db 00h,0, 70h,0, 07h,0, 77h,7     ; 0 preto 1 verm 2 azul 3 branco
        db 00h,7, 70h,0, 07h,0, 70h,7     ; 4 verde 5 verm 6 azul 7 amarelo
        db 07h,0, 00h,7, 07h,0, 70h,7     ; 8 azul (chefe), 9-11 raio
        db 70h,7, 77h,7, 70h,0, 27h,2     ; 12 amarelo (chefe/estrela), 13 branco, 14 verm, 15 azul

        include "tabelas.inc"
shippat: incbin "ship.bin"
sheet:   incbin "sheet.bin"
        ds 0C000h-$,0FFh
