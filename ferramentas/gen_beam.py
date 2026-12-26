import math,sys
cols=[9,10,11]; y0=float(sys.argv[1]); A=float(sys.argv[2]); W0=int(sys.argv[3])
segs=[]
for y in range(141,187):
  i=y-141
  w=W0+(i*(48-W0))//45; w+=w&1
  x0=128-w//2; x0-=x0&1
  run=None
  for x in range(x0,x0+w,2):
    dx=x+1-128; r=math.hypot(dx/A,y-y0)
    c=cols[(int(r)//3)%3] if (r%3)<2 else 0
    if run and run[2]==c: run[1]+=2
    else:
      if run and run[2]: segs.append(run)
      run=[x,2,c,y]
  if run and run[2]: segs.append(run)
if len(sys.argv)>4:
  print(len(segs))
  for y in range(141,187):
    line=['.']*56
    for x,w,c,yy in segs:
      if yy==y:
        for xx in range(x,x+w): line[xx-100]={9:'G',10:'B',11:'Y'}[c]
    print(''.join(line))
else:
  with open('t2/tabelas.inc','a') as f:
    f.write('NBEAM equ %d\nbeamtab:\n'%len(segs))
    for x,w,c,y in segs: f.write('        db %d,%d,%d,1,%d\n'%(x,y,w,(c<<4)|c))
    f.write('beamclr: db 104,140,48,47,0\n')
