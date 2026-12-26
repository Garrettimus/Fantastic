import numpy as np
from scipy.io import wavfile
CLK=1789772.5
P=lambda f: max(1,round(CLK/(16*f)))
fx={}
# tiro: 2282 -> 1710 Hz em 12 quadros
fx['shot']=[(P(2282-(2282-1710)*i/11), 13-i//3) for i in range(12)]
# entrada: duas descidas em loop (700->520, 475->405)
_enter=[(P(700-180*i/9),10) for i in range(10)]+[(P(475-70*i/9),10) for i in range(10)]
# raio: blip agudo + escada descendente, 15 quadros em loop
fx['beam']=[(P(2024),12)]+[(P(850),12)]*4+[(P(796),12)]*3+[(P(753),12)]*3+[(P(710),12)]*4
# mergulho (para depois): 2280 -> 420 Hz em ~1,8 s, queda exponencial
fx['dive']=[(P(2280*(420/2280)**(i/107)),11) for i in range(108)]
fx['expl']=[(2+i*3 if i<6 else 20, max(0,15-i)) for i in range(16)]   # ruido claro -> grave (medido: abelha amarela)
# acertos medidos no arcade (registradores do AY no MAME, relogio 3,072 MHz -> MSX x0,5826)
# volume com bit 7 = envelope (dente de serra, forma 12) com periodo = bits 0-6
K=1789772.5/3072000
E=lambda e: 0x80|round(e*K)
fx['flyhit']=[(round(96*K),E(17+i)) for i in range(7)]+[(0,0)]*4+[(round(96*K),E(25+i)) for i in range(5)]
fx['beehit']=[(max(1,round((48-8*i)*K)),E(16)) for i in range(7)]+[(0,0)]*4+[(round((64+8*i)*K),E(16)) for i in range(5)]
fx['dead']=[(4+i*27//45, max(0,15-i//3)) for i in range(46)]   # nave destruida: ruido longo

# demais efeitos medidos no arcade (MAME), mesmo fator de relogio
fx['shot']=[(round(p*K),15-i) for i,p in enumerate(range(84,113,4))]
fx['dive']=[(round(p*K),15) for p in (85,90,95,101,107,113,120,127,135,143,151,160,170,180,190,202,214,226,240,254,269,285,302,320,339,360,381,404,428,453) for _ in range(3)]
fx['beam']=[(round(p*K),15) for p in (226,240,254,269,285) for _ in range(3)]
fx['pull']=[(round(p*K),15) for p in (120,127,135,143,151) for _ in range(3)]
fx['bosshit']=[(round(p*K),15) for p in (508,480,453) for _ in range(3)]
fx['bosskill']=[(round(p*K),15) for p in (320,302,285,254,226,202) for _ in range(3)]
fx['dead']=[(round(31*K), 15-(i*16)//166) for i in range(166)]   # ruido com envelope decaindo (~2,7 s)
with open('/home/claude/t2/sfx.inc','w') as f:
  for k,v in fx.items():
    f.write('sfx_%s:  ; periodo (2 bytes), volume\n'%k)
    for j in range(0,len(v),6):
      f.write('        db '+', '.join('%d,%d,%d'%(p&255,p>>8,vol) for p,vol in v[j:j+6])+'\n')
    f.write('        db 0,0,0FFh\n')
import sys
if 'previa' not in sys.argv: sys.exit()
# previa: onda quadrada como no PSG
sr=22050
def synth(tab,loops=1):
  out=[]
  for _ in range(loops):
    for p,vol in tab:
      fq=CLK/(16*p); n=sr//60; t=np.arange(n)/sr
      out.append(np.sign(np.sin(2*np.pi*fq*t+1e-9))*(10**((vol-15)/10*1.5)) )
  return np.concatenate(out)
def clip(fn,t0,t1):
  r,x=wavfile.read(fn); x=x.astype(float); x-=x.mean(); x=x[int(t0*r):int(t1*r)]; return x/ (abs(x).max()+1)
gap=np.zeros(sr//2)
parts=[clip('v2_start.wav',6.40,6.70),gap,synth(fx['shot'])*0.8,gap*2,
       clip('v2_start.wav',8.10,9.00),gap,synth(fx['enter'],3)*0.6,gap*2,
       clip('v2_b2.wav',5.0,6.0),gap,synth(fx['beam'],4)*0.6,gap*2,
       clip('v2_b2.wav',0.55,2.4),gap,synth(fx['dive'])*0.6,gap*2,
       clip('fly.wav',1.55,1.85),gap,synth(fx['flyhit'])*0.7,gap,clip('fly.wav',2.05,2.35),gap,synth(fx['flyhit'])*0.7]
y=np.concatenate(parts); wavfile.write('/home/claude/t2/ent/Fantastic_efeitos_comparacao.wav',sr,(y/abs(y).max()*20000).astype(np.int16))
print({k:len(v) for k,v in fx.items()})
