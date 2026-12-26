# compressor LZ simples (formato proprio):
#  t=00..7E: t+1 literais;  t=7F: fim;  t=80..FF: copia (t&7F)+3 bytes de (destino - deslocamento), deslocamento em 2 bytes
import collections
def comp(data):
  n=len(data); INF=1<<30
  chains=collections.defaultdict(list)
  matches=[[] for _ in range(n)]
  for i in range(n):
    if i+2<=n:
      k=data[i:i+2]
      best=0
      for j in reversed(chains[k][-400:]):
        l=0
        while i+l<n and l<66 and data[j+l]==data[i+l]: l+=1
        if l>best:
          best=l; matches[i].append((l,i-j))
        if best==66: break
      chains[k].append(i)
  cost=[INF]*(n+1); cost[n]=0; ch=[None]*(n+1)
  for i in range(n-1,-1,-1):
    # literais
    for L in range(1,128):
      if i+L>n: break
      c=1+L+cost[i+L]
      if c<cost[i]: cost[i]=c; ch[i]=('L',L)
    for l,off in matches[i]:
      if off<=256:
        for L in range(2,min(l,65)+1):
          c=2+cost[i+L]
          if c<cost[i]: cost[i]=c; ch[i]=('m',L,off)
      for L in range(3,min(l,66)+1):
        c=3+cost[i+L]
        if c<cost[i]: cost[i]=c; ch[i]=('M',L,off)
  out=bytearray(); i=0
  while i<n:
    c=ch[i]
    if c[0]=='L':
      L=c[1]; out.append(L-1); out+=data[i:i+L]; i+=L
    elif c[0]=='m':
      L,off=c[1],c[2]; out.append(0x80|(L-2)); out.append(off&255); i+=L
    else:
      L,off=c[1],c[2]; out.append(0xC0|(L-3)); out+=bytes((off&255,off>>8)); i+=L
  out.append(0x7F)
  return bytes(out)
def dec(b):
  o=bytearray(); i=0
  while True:
    t=b[i]; i+=1
    if t==0x7F: return bytes(o)
    if t<0x7F: o+=b[i:i+t+1]; i+=t+1
    elif t<0xC0:
      L=(t&0x3F)+2; off=b[i] or 256; i+=1
      for k in range(L): o.append(o[-off])
    else:
      L=(t&0x3F)+3; off=b[i]|b[i+1]<<8; i+=2
      for k in range(L): o.append(o[-off])
