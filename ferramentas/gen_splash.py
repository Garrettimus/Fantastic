# gera splash.inc: tela de abertura do cartucho (moldura + marquee), compactada
import numpy as np, sys
sys.path.insert(0,'/home/claude/prev')
import lz
d=np.load('/home/claude/prev/bg.npy').astype(np.uint8)
d[68:170,26:230]=0                      # janela ("tela") preta
# selo TAITO desenhado a mao (24x16) no centro da fita de baixo
X0,Y0=116,189
d[Y0-1:Y0+17,X0-1:X0+25]=0
B=[[0]*24 for _ in range(16)]
for x in range(2,22): B[0][x]=B[15][x]=3
B[1][1]=B[1][22]=B[14][1]=B[14][22]=3
for y in range(2,14): B[y][0]=B[y][23]=3
F3={'T':['###','.#.','.#.','.#.','.#.'],'A':['.#.','#.#','###','#.#','#.#'],
    'I':['###','.#.','.#.','.#.','###'],'O':['###','#.#','#.#','#.#','###']}
x=3
for ch in 'TAITO':
  for r,row in enumerate(F3[ch]):
    for k,c in enumerate(row):
      if c=='#': B[4+r][x+k]=3
  x+=4
for x in range(4,20,2): B[11][x]=3
for y in range(16):
  for x in range(24): d[Y0+y,X0+x]=B[y][x]
np.save('/home/claude/prev/bg2.npy',d)
pal=[(0,0,0),(152,22,58),(80,0,30),(255,255,255),(70,90,95),(248,226,0),(94,100,82),(205,98,60),(130,84,122),(0,96,170),(255,40,40),(80,200,255)]
def q(v): return min(7,int(round(v/255*7)))
pb=[]
for r,g,b in pal+[(0,0,0)]*(16-len(pal)): pb+=[q(r)<<4|q(b),q(g)]
b=(d[:,0::2]<<4|d[:,1::2]).astype(np.uint8).tobytes()
o=['; tela de abertura: gerado por gen_splash.py','splpal: db '+','.join('%d'%v for v in pb)]
tot=0
for s in range(4):
  c=lz.comp(b[s*6784:(s+1)*6784]); tot+=len(c)
  o.append('splz%d:'%s if s==0 else '; faixa %d'%s)
  for j in range(0,len(c),24): o.append('        db '+','.join('%d'%v for v in c[j:j+24]))
def enc(s):
  m={'Ã':44,'É':52,'Ç':53,'-':54,'.':55,',':56,' ':16}
  out=[]
  for ch in s:
    if ch.isdigit(): out.append(int(ch))
    elif 'A'<=ch<='Z': out.append(17+ord(ch)-65)
    else: out.append(m[ch])
  return out
YEL,WHT,RED,CYA=5,3,10,11
lines=[('FANTASTIC MSX',YEL),('2026 - GARRETTIMUS E I.A.',WHT),None,
 ('FANTASTIC É UMA VERSÃO DE',CYA),('GALAGA, DA TAITO DO',CYA),('BRASIL, CRIADA COM BASE',CYA),
 ('NA PLACA DA GALAXIAN.',CYA),None,('APERTE ESPAÇO PARA',RED),('CONTINUAR...',RED)]
y=79; o.append('; textos: cor, x, y, codigos, FFh; 0 = fim')
blink=None
for l in lines:
  if l:
    if l[0].startswith('APERTE') and blink is None: blink=len([1 for x in o if x.startswith('spt')])
    s,c=l; x=128-len(s)*4
    lab='splt%d'%len([1 for x2 in o if x2.startswith('splt')])
    o.append('%s: db %d,%d,%d,%s,0FFh'%(lab,c,x,y,','.join(map(str,enc(s)))))
  y+=9
o.append('        db 0')
open('/home/claude/t2/splash.inc','w').write('\n'.join(o)+'\n')
print('dados',tot,'+ textos')
# glifos novos (52 E agudo, 53 C cedilha, 54 hifen, 55 ponto, 56 virgula)
f=bytearray(open('/home/claude/t2/font1.bin','rb').read()[:52*8])
def p(rows): return [int(r.replace('.','0').replace('#','1'),2) for r in rows]
E_=list(f[21*8:21*8+8]); C_=list(f[19*8:19*8+8])
f+=bytes(p(['....##..'])+E_[:7])
f+=bytes(C_[:7]+p(['....##..']))
f+=bytes(p(['........','........','........','.######.','........','........','........','........']))
f+=bytes(p(['........','........','........','........','........','..##....','..##....','........']))
f+=bytes(p(['........','........','........','........','........','..##....','..##....','.##.....']))
open('/home/claude/t2/font1.bin','wb').write(f)
print(len(f)//8,'glifos')
