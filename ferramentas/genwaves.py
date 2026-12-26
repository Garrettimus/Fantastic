# Levas das fases normais extraidas do arcade (MAME): trajetorias de entrada, ordem, tipos e lugares
from hyst import hyst
import sys, math, numpy as np
sys.path.insert(0,'.')
import wavex
NS=(1,2,4,5,6)
R=wavex.allstages(NS)
paths=[]
def match(P):
  for i,Q in enumerate(paths):
    m=min(len(P),len(Q))
    if m<40: continue
    for mir in (0,1):
      PP=P[:m].copy()
      if mir: PP[:,1]=240-PP[:,1]
      if np.abs(PP-Q[:m]).max()<=3: return i,mir
  return None
plan={}
for n in NS:
  E,S=R[n]; ev=[]
  for s in S:
    k=wavex.prefix(s); P=np.array(s[0]['p'][:k],float)
    m=match(P)
    if m is None: paths.append(P); m=(len(paths)-1,0)
    elif m[1]==0 and len(P)>len(paths[m[0]]): paths[m[0]]=P
    for e in s: ev.append((e['f0'],m[0],m[1],e['slot'],wavex.styp(e['slot']),len(e['p'])))
  plan[n]=sorted(ev)
def msx(P): return [(8+y, x*212/256) for x,y in P]
def encode(P):
  pts=[(round(x),round(y)) for x,y in msx(P[::2])]
  dd=[(b[0]-a[0],b[1]-a[1]) for a,b in zip(pts,pts[1:])]
  dirs=[]
  for j in range(len(dd)):
    w=dd[max(0,j-2):j+3]; sx=sum(a for a,b in w); sy=sum(b for a,b in w)
    dirs.append(math.degrees(math.atan2(sx,-sy)) if (sx or sy) else None)
  return pts[0],dd,hyst(dirs)
out=open('waves2.inc','w')
out.write('; gerado por genwaves.py a partir do arcade (MAME)\n')
starts=[]
for i,P in enumerate(paths):
  st,dd,dirs=encode(P); starts.append(st)
  out.write('pathE%d:\n'%i)
  for j in range(0,len(dd),8):
    out.write('        db '+','.join('%d,%d,%d'%(a&255,b&255,q) for (a,b),q in zip(dd[j:j+8],dirs[j:j+8]))+'\n')
  out.write('        db 80h\n')
out.write('ptab:   dw pathA,pathB,pathH,pathG'+''.join(',pathE%d'%i for i in range(len(paths)))+',pathK0,pathK1,pathK2\n')
for n in NS:
  ev=plan[n]; f00=ev[0][0]; busy=[-1]*11
  out.write('wv%d:\n'%n)
  for f0,p,mir,slot,t,L in ev:
    tt=f0-f00+60
    idx=min(range(11),key=lambda i:busy[i])
    if busy[idx]>tt: print('aviso: sobreposicao fase',n,tt,busy[idx]-tt)
    busy[idx]=tt+L+40
    x,y=starts[p]
    if mir: x=256-x
    out.write('        dw %d\n        db %d,%d,%d,%d,%d,%d,%d\n'%(tt,idx,p+4,255 if mir else 0,slot,t,x&255,max(0,min(255,y))))
  out.write('        dw 0FFFFh\n')
out.write('wavend: dw 0FFFFh\n')
out.write('; padrao por fase normal (1a, 2a, ...): ciclo\nwvtab:  dw wv1,wv2,wv4,wv5,wv6,wv1,wv2,wv5\n')
out.close()
print('paths',len(paths),sum(len(p)//2*3+1 for p in paths),'bytes')
