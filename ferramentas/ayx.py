import collections, sys
def load(fn):
  byf=collections.defaultdict(list)
  for l in open(fn):
    f,c,r,v=map(int,l.split()); byf[f].append((c,r,v))
  return byf
def track(byf,f0,f1,chip=1):
  st={r:0 for r in range(16)}
  # estado antes de f0
  for f in sorted(k for k in byf if k<f0):
    for c,r,v in byf[f]:
      if c==chip: st[r]=v
  rows=[]
  for f in range(f0,f1):
    trig=set()
    for c,r,v in byf.get(f,[]):
      if c==chip:
        if r==13: trig.add('env')
        st[r]=v
    row=[]
    for ch in range(3):
      p=st[2*ch]|((st[2*ch+1]&15)<<8); vol=st[8+ch]&31; on=vol>0 and not (st[7]>>ch)&1
      row.append((p if on else 0, vol))
    rows.append((f,row,('env' in trig),st[11]|(st[12]<<8),st[13]))
  return rows
if __name__=='__main__':
  byf=load(sys.argv[1]); f0,f1=int(sys.argv[2]),int(sys.argv[3])
  prev=None
  for f,row,tr,ep,es in track(byf,f0,f1):
    key=(tuple(row),tr)
    if key!=prev: print(f,row,'T' if tr else '',ep,es); prev=key
