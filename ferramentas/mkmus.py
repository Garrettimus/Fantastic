# musicas do arcade (registros do AY 1 no MAME) -> formato do MSX2:
# por canal (periodo MSX, quadros); cada disparo do envelope abre nota nova
import ayx
K=1789772.5/3072000
def song(fn,f0,f1,name,endpad=30):
  byf=ayx.load(fn); rows=ayx.track(byf,f0,f1+endpad)
  env=rows[0][3]
  chans=[[] for _ in range(3)]
  for ch in range(3):
    cur=None
    for f,row,tr,ep,es in rows:
      p,v=row[ch]
      key=p if v else 0
      if cur is None or key!=cur[0] or (tr and key):
        if cur: chans[ch].append(cur)
        cur=[key,1,(not tr) and key!=0 and cur is not None]
      else: cur[1]+=1
    chans[ch].append(cur)
    # tira pausa final
    while chans[ch] and chans[ch][-1][0]==0: chans[ch].pop()
    if chans[ch] and chans[ch][0][2]: chans[ch][0][2]=False
  eps=set(r[3] for r in rows if any(v==16 for p,v in r[1]))
  envp=round(max(eps)*K) if eps else 0
  o=['; %s: arcade (MAME, AY 1, quadros %d-%d), envelope %s'%(name,f0,f1,sorted(eps))]
  for ch in range(3):
    items=[((round(p*K)|(0x4000 if nt else 0)) if p else 0,n) for p,n,nt in chans[ch]]
    # junta trechos > 255 quadros
    out=[]
    for p,n in items:
      while n>255: out.append((p,255)); n-=255; p=p|(0x4000 if p else 0)
      out.append((p,n))
    o.append('%s_%d:'%(name,ch))
    for j in range(0,len(out),8):
      o.append('        dw '+', '.join('%d,%d'%x for x in out[j:j+8]))
    o.append('        dw 0FFFFh')
  o.append('%s: dw %s_0,%s_1,%s_2, %d   ; (ultimo: periodo do envelope)'%(name,name,name,name,envp))
  open('/home/claude/t2/%s.inc'%name,'w').write('\n'.join(o)+'\n')
  print(name,[len(c) for c in chans],sorted(eps),envp)
song('/tmp/ay.txt',403,619,'mus_inicio')
song('/tmp/ay.txt',5579,5783,'mus_captura')
song('/tmp/ay2.txt',520,684,'mus_desafio_ini')
song('/tmp/ay2.txt',2254,2470,'mus_desafio',endpad=20)
song('/tmp/ayI.txt',6422,6638,'mus_iniciais',endpad=0)
song('/tmp/ayX.txt',2598,2624,'mus_vida',endpad=0)
