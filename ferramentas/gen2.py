import random
exec(open('match.py').read().split('import sys')[0]+open('match.py').read().split('print(base,res)')[1])
SW={0:0,1:2,2:1,3:3}
def fix(t): return [[SW[v] for v in r] for r in ops(tr(raw(t)),52)]   # orientacao + cores corretas
# padroes de sprite (128 objetos): plano0 -> cor 1 (verm), plano1 -> cor 2 (azul) com CC
def pat(t):
  g=fix(t); out=bytearray()
  for plane in (0,1):
    for half in (0,8):
      for y in range(16):
        v=0
        for x in range(8):
          if (g[y][half+x]>>plane)&1: v|=0x80>>x
        out.append(v)
  return out
allp=b''.join(pat(t) for t in range(128))
open('t2/padroes_v2.bin','wb').write(allp)
# folha da formacao (bitmap SCREEN 5, 16 linhas x 128 bytes)
GRN={2:4,1:8,3:7}; HIT={2:8,1:4,3:7}; ID={1:1,2:2,3:3}; BEE={1:5,2:6,3:7}
cells=[(0x38,GRN),(0x39,GRN),(0x38,HIT),(0x39,HIT),(0x3C,ID),(0x3D,ID),(0x3A,BEE),(0x3B,BEE),(0x37,ID),(0x0E,ID),(0x0F,ID)]
sheet=bytearray(16*128)
for ci,(t,add) in enumerate(cells):
  g=fix(t)
  for y in range(16):
    for x in range(0,16,2):
      a=g[y][x]; b=g[y][x+1]
      a=add.get(a,0); b=add.get(b,0)
      sheet[y*128+ci*10+1+x//2]=(a<<4)|b
open('t2/sheet.bin','wb').write(sheet)
def patg(g):
  out=bytearray()
  for plane in (0,1):
    for half in (0,8):
      for y in range(16):
        v=0
        for x in range(8):
          if (g[y][half+x]>>plane)&1: v|=0x80>>x
        out.append(v)
  return out
MX=lambda g:[r[::-1] for r in g]
FY=lambda g:g[::-1]
def dirs8(b90,b45,b0):
  A,B,C=fix(b90),fix(b45),fix(b0)
  # 0 cima,1 cima-dir,2 dir,3 baixo-dir,4 baixo,5 baixo-esq,6 esq,7 cima-esq
  return [C,MX(B),MX(A),FY(MX(B)),FY(C),FY(B),A,B]
spr=pat(0x37)+pat(0x72)
for g in dirs8(0x4A,0x4C,0x4E)+dirs8(0x4F,0x51,0x53): spr+=patg(g)
for t in (0x79,0x7A,0x7B,0x7C): spr+=pat(t)   # explosao
for g in dirs8(0x45,0x47,0x49): spr+=patg(g)   # chefe (objetos 22-29)
bul=[[0]*16 for _ in range(16)]
for y in range(5,11):
  bul[y][7]=1; bul[y][8]=1
spr+=patg(bul)   # tiro inimigo (objeto 30)
spr+=patg([[1 if v else 0 for v in r] for r in fix(0x37)])   # nave capturada, 1 cor (objeto 31)
open('t2/ship.bin','wb').write(spr)
# desafio: desenhos proprios (troca os das abelhas e moscas durante a fase bonus)
cp=bytearray()
for g in dirs8(0x63,0x65,0x67)+dirs8(0x59,0x5B,0x5D): cp+=patg(g)
open('t2/cpat.bin','wb').write(cp)
# nave capturada girando (4 quadros, 1 cor): cima, direita, baixo, esquerda
red=lambda g:[[1 if v else 0 for v in r] for r in g]
up=fix(0x44); lf=fix(0x40)
cs=bytearray()
for g in (up,[r[::-1] for r in lf],up[::-1],lf): cs+=patg(red(g))
open('t2/cship.bin','wb').write(cs)
# formacao: (x,y,celula)
form=[]
X=lambda c:4+c*18
for c,cell in zip((3,4,5,6),(0,0,0,0)): form.append((X(c),20,cell))
for r in (38,56):
  for c in range(1,9): form.append((X(c),r,4))
for r in (74,92):
  for c in range(10): form.append((X(c),r,6))
random.seed(1987)
import json
stars=[tuple(t) for t in json.load(open('st/starsmsx.json'))]
with open('t2/tabelas.inc','w') as f:
  f.write('NFORM equ %d\nform:\n'%len(form))
  for x,y,c in form: f.write('        db %d,%d,%d\n'%(x,y,c*20))
  f.write('starinit:\n')
  for x,y,c in stars: f.write('        db %d,%d,%d\n'%(x,y,c))
print(len(form))

# raio trator: cone de y=140 a 184, centro x=128; faixas com 1 linha de folga a cada 3
cols=[9,10,11]   # entradas de paleta reservadas (rodam)
beam=[]
for i in range(45):
  if i%3==2: continue
  w=8+(i*40)//44; w+=w&1
  x0=128-w//2; x0-=x0&1
  c=cols[(i//3)%3]
  for sx in range(x0,x0+w,4):   # arco: mesma curva para todas, preservando as folgas
    d=abs(sx+2-128)
    yo=round(3*d*d/576)
    beam.append((sx,143+i-yo,min(4,x0+w-sx),1,(c<<4)|c))
with open('t2/tabelas.inc','a') as f:
  f.write('NBEAM equ %d\nbeamtab:\n'%len(beam))
  for b in beam: f.write('        db %d,%d,%d,%d,%d\n'%b)
  f.write('beamclr: db 104,140,48,51,0\n')
