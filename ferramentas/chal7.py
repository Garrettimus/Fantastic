from hyst import hyst
import numpy as np, math
d=np.fromfile('/tmp/ramS_7.bin',dtype=np.uint8).reshape(-1,3328)
sp=d[:,3072+0x40:3072+0x60].reshape(-1,8,4).astype(int)
runs=[]
for s in range(8):
  on=[f for f in range(650,len(d)) if (sp[f,s,3] or sp[f,s,0]) and (sp[f,s,1]&0x3f)!=62]
  st=None;pv=None
  for f in on+[10**9]:
    if pv is None or f-pv>3:
      if st is not None and pv-st>10:
        P=[(sp[g,s,3],sp[g,s,0]) for g in range(st,pv+1)]
        # corta quando para
        k=len(P)
        while k>2 and P[k-1]==P[k-2]: k-=1
        # corta salto grande (identidade trocada)
        for i in range(1,k):
          if abs(P[i][0]-P[i-1][0])+abs(P[i][1]-P[i-1][1])>10: k=i;break
        if k>10: runs.append((st,s,np.array(P[:k],float),[sp[g,s,1]&0x3f for g in range(st,st+k)]))
      st=f
    pv=f
runs.sort(key=lambda r:(r[0],r[1]))
paths=[]
def match(P):
  for i,Q in enumerate(paths):
    m=min(len(P),len(Q))
    for mir in (0,1):
      PP=P[:m].copy()
      if mir: PP[:,1]=240-PP[:,1]
      if np.abs(PP-Q[:m]).max()<=4: return i,mir
  return None
ev=[]
for f0,s,P,c in runs:
  if f0>4600: continue
  m=match(P)
  if m is None: paths.append(P); m=(len(paths)-1,0)
  elif m[1]==0 and len(P)>len(paths[m[0]]): paths[m[0]]=P
  elif m[1]==1 and len(P)>len(paths[m[0]]):
    Q=P.copy(); Q[:,1]=240-Q[:,1]; paths[m[0]]=Q
  ev.append((f0,m[0],m[1],min(c)))
  print(f0,s,len(P),P[0],P[-1],m,min(c))
print([len(p) for p in paths])

# ---- saida: 3 caminhos + leva do desafio 2 (fases 7, 15, ...)
import re
nE=len(re.findall(r'^pathE\d+:',open('waves2.inc').read(),re.M))
used=sorted(set(e[1] for e in ev if e[0]<2400))
def encode(P):
  pts=[(round(8+y),round(x*212/256)) for x,y in P[::2]]
  dd=[(b[0]-a[0],b[1]-a[1]) for a,b in zip(pts,pts[1:])]
  dirs=[]
  for j in range(len(dd)):
    w=dd[max(0,j-2):j+3]; sx=sum(a for a,b in w); sy=sum(b for a,b in w)
    dirs.append(math.degrees(math.atan2(sx,-sy)) if (sx or sy) else None)
  return pts[0],dd,hyst(dirs)
o=open('chal7.inc','w'); o.write('; DESAFIO 2 (fase 7 do arcade, extraido via MAME)\n')
st={}
for k,i in enumerate(used):
  s,dd,dirs=encode(paths[i]); st[i]=(k,s)
  o.write('pathK%d:\n'%k)
  for j in range(0,len(dd),8):
    o.write('        db '+','.join('%d,%d,%d'%(a&255,b&255,q) for (a,b),q in zip(dd[j:j+8],dirs[j:j+8]))+'\n')
  o.write('        db 80h\n')
o.write('cwaves2:\n')
f00=738; grp={738:1,1070:2,2098:3}
n=0
for f0,i,mir,c in ev:
  if f0>2400: continue
  g=max(v for k2,v in grp.items() if f0>=k2)
  k,(x,y)=st[i]
  if mir: x=256-x
  t=1 if c<10 else 0
  o.write('        dw %d\n        db %d,%d,%d,%d,%d,%d,%d\n'%(f0-f00+60,n%11,4+nE+k,255 if mir else 0,g,t,x&255,max(0,y)))
  n+=1
o.write('        dw 0FFFFh\nCTOT2   equ %d\n'%n)
o.close()
print('ids',[4+nE+k for k in range(len(used))],'total',n)
