import json, sys, numpy as np
from scipy.io import wavfile
fr=json.load(open(sys.argv[1])); name=sys.argv[2]
active={}; ev=[]
for k,ns in enumerate(fr+[[]]*4):
  cur={n for n,_ in ns if 55<=n<=96}
  for n in list(active):
    if n in cur: active[n][1]=k
    elif k-active[n][1]>2:
      s,e=active[n]
      if e-s>=3: ev.append((s,e+1,n))
      del active[n]
  for n in cur:
    if n not in active: active[n]=[k,k]
ev.sort()
ch=[[],[],[]]
for s,e,n in ev:
  for c in ch:
    if not c or c[-1][1]<=s: c.append((s,e,n)); break
  else: print('sobrou',s,e,n)
names='C C# D D# E F F# G G# A A# B'.split()
for i,c in enumerate(ch): print(i,' '.join('%s%d@%d+%d'%(names[n%12],n//12-1,s,e-s) for s,e,n in c))
CLK=1789772.5
def per(n): return round(CLK/(16*440*2**((n-69)/12)))
# tabela MSX: por canal, (periodo, quadros); periodo 0 = pausa; fim 0FFFFh
with open('/home/claude/t2/mus_%s.inc'%name,'w') as f:
  for i,c in enumerate(ch):
    f.write('mus_%s_%d:\n'%(name,i)); t=0; items=[]
    for s,e,n in c:
      if s>t: items.append((0,s-t))
      items.append((per(n),e-s)); t=e
    for j in range(0,len(items),6):
      f.write('        dw '+', '.join('%d,%d'%(p,d) for p,d in items[j:j+6])+'\n')
    f.write('        dw 0FFFFh\n')
# previa
sr=22050; L=int((max(e for c in ch for s,e,n in c)+10)*sr/60); y=np.zeros(L)
for c in ch:
  for s,e,n in c:
    fq=CLK/(16*per(n)); a=int(s*sr/60); b=int(e*sr/60); t=np.arange(b-a)/sr
    y[a:b]+=np.sign(np.sin(2*np.pi*fq*t))*0.25
r,x=wavfile.read(sys.argv[3]); x=x.astype(float); x-=x.mean(); x=x[int(float(sys.argv[4])*r):int(float(sys.argv[5])*r)]; x/=abs(x).max()
out=np.concatenate([x*0.8,np.zeros(sr),y*0.8]); wavfile.write(sys.argv[6],sr,(out*20000).astype(np.int16))
