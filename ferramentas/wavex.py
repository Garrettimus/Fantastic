import sys; sys.path.insert(0,'.')
from segx import segs
import numpy as np
def typ(c):
  import collections
  c=collections.Counter(min(2,(x//5)-1) for x in c if 5<=x<20).most_common(1)[0][0]; return {0:2,1:1,2:0}[c]
  c=min(c); return 2 if c<10 else (1 if c<15 else 0)   # 10-14 mosca azul (fileiras de cima), 15-19 abelha amarela
def land(vr,fe,x,y):
  cp=(x-42)/8+4; rp=22-2*((y-120)/16+4.5)
  best=None
  for k in range(-2,6):
    a=vr[fe+k-1]; b=vr[fe+k]
    for r,c in zip(*np.nonzero((b>=224)&(a<224))):
      if (b[r,c]-224)%4: continue
      dd=(r-rp)**2+(c-cp)**2
      if best is None or dd<best[0]: best=(dd,int(r),int(c))
  return best
def slot(t,r,c):
  col=(24-r)//2
  if c<=4: return col-3
  if c<=8: return 4+(c-6)//2*8+(col-1)
  return 20+(c-10)//2*10+col
def stage(n):
  S,d=segs(n,2990)
  vr=d[:,2048:3072].reshape(-1,32,32).astype(int)
  ents=[]
  for g in S:
    p=g['p']
    if all(q[1]==0 for q in p): continue
    x0,y0=p[0]
    if not (x0<=4 or y0<=4 or y0>=236): continue      # mergulho, nao entrada
    fe=g['f0']+len(p)
    t=typ(g['c'])
    ents.append(dict(f0=g['f0'],p=p,t=t,fe=fe))
  ents=ents[:40]
  def occ(f):
    v=vr[f]; return set((int(r),int(c)) for r,c in zip(*np.nonzero((v>=224)&(((v-224)%4)==0))) if c<16)
  used=set()
  for e in sorted(ents,key=lambda e:e['fe']):
    base=occ(e['fe']-3)
    cand=None
    for k in range(-2,10):
      new=[q for q in occ(e['fe']+k)-base if q not in used]
      if new:
        x,y=e['p'][-1]; cp=(x-42)/8+4
        new.sort(key=lambda q:abs(q[1]-cp)); cand=new[0]; break
    e['L']=cand
    if cand: used.add(cand); e['slot']=slot(e['t'],cand[0],cand[1])
    else: e['slot']=None
  return ents
if __name__=='__main__':
  for n in map(int,sys.argv[1:]):
    E=stage(n)
    print('S',n,len(E),'slots',sorted(e['slot'] for e in E if e['slot'] is not None)==list(range(40)))
    for e in E: print('  ',e['f0'],e['p'][0],len(e['p']),e['t'],e['slot'],e['L'])

def fix(E):
  import collections
  c=collections.Counter(e['slot'] for e in E)
  seen=set(); bad=[]
  for e in sorted(E,key=lambda e:e['fe']):
    if e['slot'] is None or e['slot'] in seen or e['slot']<0 or e['slot']>39 or styp(e['slot'])!=e['t']: bad.append(e)
    else: seen.add(e['slot'])
  for e in bad:
    miss=[s for s in range(40) if s not in seen and styp(s)==e['t']]
    if not miss: miss=[s for s in range(40) if s not in seen]
    x,y=e['p'][-1]
    miss.sort(key=lambda s:abs(scol(s)*16+48-y))
    e['slot']=miss[0]; seen.add(miss[0])
  return E
def styp(s): return 2 if s<4 else (1 if s<20 else 0)
def scol(s):
  if s<4: return s+3
  if s<20: return (s-4)%8+1
  return (s-20)%10
def streams(E):
  # agrupa entradas pelo ponto de partida e tempo (membros a cada ~8 quadros)
  st=[]
  for e in sorted(E,key=lambda e:e['f0']):
    p0=e['p'][0]
    for s in st:
      l=s[-1]
      if abs(l['p'][0][0]-p0[0])<=4 and abs(l['p'][0][1]-p0[1])<=4 and 4<=e['f0']-l['f0']<=12: s.append(e); break
    else: st.append([e])
  return st

def prefix(s):
  P=[np.array(e['p'],float) for e in s]
  n=min(len(p) for p in P); L=P[0]; div=n
  for k in range(n):
    if any(np.abs(p[k]-L[k]).max()>3 for p in P[1:]): div=k;break
  return min(div, n-14)
def allstages(ns=(1,2,4,5,6,8,9)):
  R={}
  for n in ns:
    E=fix(stage(n)); R[n]=(E,streams(E))
  return R
