import numpy as np
from PIL import Image
F=open('/home/claude/t2/font1.bin','rb').read()
def g(c): return [F[c*8+i] for i in range(8)]
def p(rows): return [int(r.replace('.','0').replace('#','1'),2) for r in rows]
G={}
for i in range(10): G[str(i)]=g(i)
G[' ']=g(16)
for i in range(26): G[chr(65+i)]=g(17+i)
G['Ã']=g(44); G['Ó']=g(45)
E_=g(21); G['É']=[p(['....##..'])[0]]+E_[:7]
G['Í']=p(['....##..','........','..######','....##..','....##..','....##..','..######','........'])
C=g(19); G['Ç']=C[:7]+[p(['....##..'])[0]]
G['-']=p(['........','........','........','.######.','........','........','........','........'])
G['.']=p(['........','........','........','........','........','..##....','..##....','........'])
G[',']=p(['........','........','........','........','........','..##....','..##....','.##.....'])
def q(v): return min(7,int(round(v/255*7)))
def c9(r,g,b): return (q(r)*255//7,q(g)*255//7,q(b)*255//7)
W,H=256,212
out=np.zeros((H,W,3),np.uint8)
# marquee: painel preto interno -> 256x48
mq=np.asarray(Image.open('/mnt/user-data/uploads/f1c4048b-image.png').convert('RGB'))
k=6614/2576; mq=mq[int(20*k):int(577*k),int(20*k):int(2556*k)]
MQ=mq
# moldura: mapeamento por trechos (bordas finas, janela grande)
fr=Image.open('/mnt/user-data/uploads/b08e1051-image.png').convert('RGB'); fr=np.asarray(fr.resize((2142,1736),Image.BOX)).astype(float)
def seg(segs,n):
  src=np.zeros(n+1)
  for (s0,s1),(d0,d1) in segs:
    for d in range(d0,d1+1): src[d]=s0+(s1-s0)*(d-d0)/(d1-d0)
  return src
xs=seg([((60,388),(0,26)),((388,1754),(26,230)),((1754,2082),(230,256))],256)
ys=seg([((70,424),(0,20)),((424,1278),(20,122)),((1278,1680),(122,164))],164)

# janela da "tela": preta
win=(48+20,48+122,26,230)
# quantiza para paleta de 16 cores (RGB 3-3-2 do V9938: 3 bits por canal)
pal=[c9(0,0,0),c9(152,22,58),c9(80,0,30),c9(255,255,255),c9(70,90,95),
     c9(248,226,0),c9(94,100,82),c9(205,98,60),c9(130,84,122),c9(0,96,170),
     c9(255,40,40),c9(80,200,255)]
P=np.array(pal,float)
def qi(a):
  a=a.astype(np.float32); best=None
  dd=np.stack([((a-P[k])**2).sum(2) for k in range(len(P))],2)
  return dd.argmin(2)
def mode(ix,ys,xs,H2,W2):
  r=np.zeros((H2,W2),int)
  for y in range(H2):
    for x in range(W2):
      blk=ix[int(ys[y]):max(int(ys[y])+1,int(ys[y+1])), int(xs[x]):max(int(xs[x])+1,int(xs[x+1]))]
      r[y,x]=np.bincount(blk.ravel(),minlength=16).argmax()
  return r
mqi=qi(MQ)
H0,W0=mqi.shape
d=np.zeros((212,256),int)
d[0:48]=mode(mqi,np.linspace(0,H0,49),np.linspace(0,W0,257),48,256)
fri=qi(fr)
d[48:212]=mode(fri,ys,xs,164,256)
img=P[d].astype(np.uint8)
img[win[0]:win[1],win[2]:win[3]]=0
YEL,WHT,RED,CYA=c9(248,226,0),c9(255,255,255),c9(255,40,40),c9(80,200,255)
def txt(s,y,col,x=None):
  if x is None: x=128-len(s)*4
  for i,ch in enumerate(s):
    for r,b in enumerate(G[ch]):
      for k in range(8):
        if b&(0x80>>k): img[y+r,x+i*8+k]=col
lines=[('FANTASTIC MSX',YEL),('2026 - GARRETTIMUS E I.A.',WHT),None,
 ('FANTASTIC É UMA VERSÃO DE',CYA),('GALAGA, DA TAITO DO',CYA),('BRASIL, CRIADA COM BASE',CYA),
 ('NA PLACA DA GALAXIAN.',CYA),None,('APERTE ESPAÇO PARA',RED),('CONTINUAR',RED)]
y=win[0]+11
np.save('/home/claude/prev/bg.npy',d); bgimg=img.copy()
for l in lines:
  if l: txt(l[0],y,l[1])
  y+=9
im=Image.fromarray(img)
im.save('/home/claude/prev/abertura_256x212.png')
im.resize((256*4*11//10//1,212*4),Image.NEAREST).save('/home/claude/prev/Fantastic_abertura_previa.png')
print(len(set(map(tuple,img.reshape(-1,3)))),'cores')
