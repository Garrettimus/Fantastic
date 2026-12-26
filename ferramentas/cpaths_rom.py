# Trajetorias do DESAFIO extraidas do arcade (sprites no MAME): P1 = pathH, P2 = pathG
from hyst import hyst
import numpy as np, math
d=np.fromfile('/tmp/ram2.bin',dtype=np.uint8).reshape(-1,3328)
sp=d[:,3072+0x40:3072+0x60].reshape(-1,8,4).astype(int)
def track(slot,f0,n):
  return [(8+sp[f,slot,0], sp[f,slot,3]*212/256) for f in range(f0,f0+n,2)]   # 1 passo a cada 2 quadros   # MSX x, y
def encode(P):
  pts=[(round(x),round(y)) for x,y in P]
  dd=[(b[0]-a[0],b[1]-a[1]) for a,b in zip(pts,pts[1:])]
  dirs=[]
  for j in range(len(dd)):
    w=dd[max(0,j-3):j+4]; sx=sum(a for a,b in w); sy=sum(b for a,b in w)
    dirs.append(math.degrees(math.atan2(sx,-sy)) if (sx or sy) else None)
  return pts[0],dd,hyst(dirs)
out=open('cpaths.inc','w')
starts={}
for name,slot,f0,n in (('H',0,738,216),('G',0,1070,210)):
  st,dd,dirs=encode(track(slot,f0,n)); starts[name]=st
  out.write('path%s:  ; arcade (ROM via MAME): inicio x=%d y=%d\n'%(name,st[0],st[1]))
  for j in range(0,len(dd),6):
    out.write('        db '+','.join('%d,%d,%d'%(a&255,b&255,q) for (a,b),q in zip(dd[j:j+6],dirs[j:j+6]))+'\n')
  out.write('        db 80h\n')
out.close()
print(starts)
# levas: (tempo, caminho, espelho, grupo, tipos)
ev=[]
def grp(t0,path,mir,g,n=8,step=8,types=None,pairs=False):
  for i in range(n):
    ev.append((t0+step*i, path, mir if not pairs else 0, g, types[i] if types else 0))
    if pairs: ev.append((t0+step*i, path, 255, g, types[i] if types else 0))
grp(60,2,0,1,n=4,pairs=True)                    # G1: 4 pares, esquerda e direita
grp(392,3,0,2,types=[1,0]*4)                    # G2: P2 vindo da esquerda, especies alternadas
grp(756,3,255,3)                  # G3: espelho de G2
grp(1120,2,0,4)                                 # G4: P1 pela esquerda
grp(1484,2,255,5)                               # G5: P1 pela direita
ev.sort(key=lambda e:e[0])
w=open('cwaves.inc','w')
w.write('; DESAFIO: trajetorias e ordem tiradas do arcade (MAME); "lugar" = grupo\ncwaves:\n')
idx=0
for t,p,m,g,ty in ev:
  x,y=starts['H' if p==2 else 'G']
  if m: x=256-x
  w.write('        dw %d\n        db %d,%d,%d,%d,%d,%d,%d\n'%(t,idx,p,m,g,ty,x&255,max(0,y)))
  idx=(idx+1)%11
w.write('        dw 0FFFFh\n'); w.close()
