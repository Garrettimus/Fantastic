import numpy as np, sys, json
from scipy.io import wavfile
sr,x=wavfile.read(sys.argv[1]); x=x.astype(float); x-=x.mean()
t0,t1=float(sys.argv[2]),float(sys.argv[3]); x=x[int(t0*sr):int(t1*sr)]
hop=int(sr/60); N=4096; win=np.hanning(N)
frames=[]
for i in range(0,len(x)-N//2,hop):
  seg=x[max(0,i-N//2):i+N//2]
  if len(seg)<N: seg=np.pad(seg,(N-len(seg),0))
  X=np.abs(np.fft.rfft(seg*win)); f=np.fft.rfftfreq(N,1/sr)
  m=(f>200)&(f<3000); X=X*m; thr=X.max()*0.2; pk=[]
  for j in range(2,len(X)-2):
    if X[j]>thr and X[j]==X[j-2:j+3].max():
      # interpolacao parabolica
      a,b,c=X[j-1],X[j],X[j+1]; p=0.5*(a-c)/(a-2*b+c) if (a-2*b+c)!=0 else 0
      pk.append((X[j],(j+p)*sr/N))
  pk.sort(reverse=True); notes=[]
  for amp,fr in pk[:10]:
    m_=69+12*np.log2(fr/440)
    if any(abs((m_-n)-19.02)<0.5 or abs((m_-n)-27.9)<0.5 or abs((m_-n)-12)<0.4 for n,_ in notes): continue
    if any(abs(m_-n)<0.6 for n,_ in notes): continue
    notes.append((m_,amp))
  frames.append([(round(n),round(float(a))) for n,a in notes[:3]])
json.dump(frames,open(sys.argv[4],'w'))
# imprime piano-roll textual
lo,hi=60,96
for n in range(hi,lo-1,-1):
  row=''.join('#' if any(nn==n for nn,_ in fr) else '.' for fr in frames)
  if '#' in row: print('%3d %s'%(n,row))
