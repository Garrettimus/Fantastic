import json
T=json.load(open('tracks.json'))
def conv(p):
  return [(16+x*224/354, (y+22)*212/360) for k,x,y in p]
def smooth(P,n=2):
  out=[]
  for i in range(len(P)):
    a=P[max(0,i-n):i+n+1]; out.append((sum(q[0] for q in a)/len(a),sum(q[1] for q in a)/len(a)))
  return out
def encode(P,lead):
  # lead: passos retos de entrada (dx,dy,n) antes do 1o ponto
  pts=[(round(x),round(y)) for x,y in P]
  d=[]
  for (x0,y0),(x1,y1) in zip(pts,pts[1:]): d.append((x1-x0,y1-y0))
  return pts[0],d
paths={}
# A: entra por cima e faz o laco a direita (track 0); B: vem de baixo-esq. com circulo (track 7)
for name,i in (('A',0),('B',7)):
  P=smooth(conv(T[i]))
  start,d=encode(P,None)
  if name=='A':
    d=[(1,2)]*10+d; start=(start[0]-10,start[1]-20)
  paths[name]=(start,d)
  print(name,start,len(d),max(abs(a) for a,b in d),max(abs(b) for a,b in d))
json.dump(paths,open('paths.json','w'))
with open('/home/claude/t2/paths.inc','w') as f:
  for name,(start,d) in paths.items():
    f.write('path%s:  ; inicio x=%d y=%d\n'%(name,start[0],start[1]))
    import math
    dirs=[]
    for j in range(len(d)):
      w=d[max(0,j-3):j+4]; sx=sum(a for a,b in w); sy=sum(b for a,b in w)
      dirs.append(round(math.degrees(math.atan2(sx,-sy))/45)%8 if (sx or sy) else 0)
    for j in range(0,len(d),6):
      f.write('        db '+','.join('%d,%d,%d'%(a&255,b&255,q) for (a,b),q in zip(d[j:j+6],dirs[j:j+6]))+'\n')
    f.write('        db 80h\n')
