# explosao da nave do jogador: 4 fases tiradas de capturas do arcade (MAME), 32x32,
# cores: vermelho (plano A), azul (plano B), branco (A+B); amarelo vira branco
from PIL import Image
import numpy as np
X0,Y0=30,214
out=open('pexpl.inc','w'); out.write('; explosao da nave do jogador (arcade): 4 fases x 8 padroes 16x16\npexpl:\n')
for idx in (6,10,15,20):
  a=np.array(Image.open('/tmp/snapd/%04d.png'%idx).convert('RGB').resize((224,256),Image.NEAREST)).astype(int)
  reg=a[Y0:Y0+32,X0:X0+32]
  r,g,b=reg[...,0]>150,reg[...,1]>150,reg[...,2]>150
  white=r&g
  A=(r&~g)|white; B=(b&~r)|white
  for qy in (0,16):
    for qx in (0,16):
      for P in (A,B):
        q=P[qy:qy+16,qx:qx+16]
        bs=[]
        for half in (0,8):
          for row in range(16):
            v=0
            for c in range(8):
              if q[row,half+c]: v|=0x80>>c
            bs.append(v)
        out.write('        db '+','.join('%d'%v for v in bs)+'\n')
out.close()
