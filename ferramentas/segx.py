import numpy as np
def segs(n, fmax=2990):
  d=np.fromfile('/tmp/ramS_%d.bin'%n,dtype=np.uint8).reshape(-1,3328)
  sp=d[:,3072+0x40:3072+0x60].reshape(-1,8,4).astype(int)
  act=[]; done=[]
  for f in range(500,min(fmax,len(d))):
    obs=[]
    for s in range(8):
      y,code,col,x=sp[f,s]
      if (x==0 and y==0) or (code&0x3f)==62 or y==0 and x>0 and False: continue
      obs.append((x,y,code&0x3f,s))
    used=set()
    for t in act:
      (fx,px,py)=t['last']; 
      vx,vy=t.get('v',(0,0))
      gap=f-fx
      ex,ey=px+vx*gap,py+vy*gap
      best=None
      for i,(x,y,c,s) in enumerate(obs):
        if i in used: continue
        dd=abs(x-ex)+abs(y-ey)
        if s==t['s'] and dd<=4+2*gap: best=(-1,i); break
        if dd<=6+2*gap and (best is None or dd<best[0]): best=(dd,i)
      if best:
        i=best[1]; used.add(i); x,y,c,s=obs[i]
        # preenche lacunas por interpolacao
        for k in range(1,gap):
          t['p'].append((px+(x-px)*k/gap, py+(y-py)*k/gap)); t['c'].append(c)
        t['s']=s; t['v']=((x-px)/gap,(y-py)/gap); t['p'].append((x,y)); t['c'].append(c); t['last']=(f,x,y)
    for t in act[:]:
      if f-t['last'][0]>6: act.remove(t); done.append(t)
    for i,(x,y,c,s) in enumerate(obs):
      if i not in used: act.append({'s':s,'f0':f,'p':[(x,y)],'c':[c],'last':(f,x,y)})
  done+=act
  out=[g for g in done if len(g['p'])>10 and not all(q[1]==0 for q in g['p'])]
  for g in out: g['p']=g['p']
  out.sort(key=lambda g:g['f0'])
  return out,d
