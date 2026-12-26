# direcao do desenho (0-7) com histerese: so troca quando o angulo passa ~12 graus
# da fronteira entre dois desenhos (evita o "vibrar" em voos diagonais)
def hyst(angs, margem=12):
  out=[]; cur=None
  for a in angs:
    if a is None:
      out.append(cur if cur is not None else 0); continue
    alvo=round(a/45)%8
    if cur is None: cur=alvo
    else:
      d=(a-cur*45+180)%360-180
      if abs(d)>22.5+margem: cur=alvo
    out.append(cur)
  return out
