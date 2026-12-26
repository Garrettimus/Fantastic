# gera script.inc: textos codificados e roteiros das telas
def enc(s):
  out=[]
  for ch in s:
    if ch.isdigit(): out.append(int(ch))
    elif ch==' ': out.append(16)
    elif 'A'<=ch<='Z': out.append(17+ord(ch)-65)
    else: out.append({'º':43,'Ã':44,'Ó':45,'%':46}[ch])
  return out+[255]
X=lambda col:16+col*8
strs={}
def S(name,text): strs[name]=text; return name
sc={}
sc['attract']=[('clear',),('wait',30),
 ('type',S('t_fant','FANTASTIC'),X(10),32,7),('wait',120),
 ('bars',X(7)+4,58),('bars',X(17)+4,58),('type',S('t_pont','PONTOS'),X(11),56,7),('wait',100),
 ('icon',80,X(8)-2,76),('type',S('t_p1','50   100'),X(12),80,7),('wait',20),
 ('icon',120,X(8)-2,92),('type',S('t_p2','80   160'),X(12),96,7),('wait',80),
 ('icon',0,27,130),('icon',0,92,130),('icon',0,118,116),('icon',0,147,130),('icon',0,200,130),
 ('icon',120,164,146),('icon',120,182,146),('icon',120,219,146),('wait',80),('demo',),
 ('clear',),('wait',30),
 ('type',S('t_her','OS HEROIS'),X(9),64,7),
 ('type',S('t_5m','5 MELHORES'),X(9),88,7),
 ('type',S('t_tab','MELHORES PLACARES NOME'),X(0),120,3)]
sc['attract']+=[('table',136,12)]
sc['attract']+=[('wait',250),('wait',100),('goto',0)]
sc['credit']=[('clear',),('wait',20),
 ('type',S('t_use','USE SÓ BOTÃO'),X(9),72,7),
 ('type',S('t_1j','1 JOGADOR'),X(10),88,7),
 ('type',S('t_b1','PRIMEIRO BONUS  20000 PTS'),X(1),120,3),
 ('type',S('t_b2','SEGUNDO  BONUS  80000 PTS'),X(1),136,3),
 ('type',S('t_b3','E PARA CADA  80000 PTS'),X(1),152,3),
 ('type',S('t_cr','CREDITO  1'),X(17),204,3),('wait',255),('wait',255),('goto',1)]
sc['intro']=[('clear',),('wait',20),
 ('type',S('t_jog','JOGADOR 1'),92,104,3),('wait',120),('cline',104),
 ('ship',),('stage',),('wait',120),('cline',104),('goto',3)]
sc['stage']=[('wait',90),('stage',),('wait',120),('cline',104),('goto',6)]
sc['over']=[('type',S('t_over','FIM DE JOGO'),84,112,3),('wait',200),('goto',7)]
sc['result']=[('clear',),('wait',30),
 ('type',S('t_res','RESULTADOS'),X(8),96,7),('wait',30),
 ('type',S('t_disp','TIROS DISPARADOS'),X(0),128,3),('stat',0,X(19),128),('wait',30),
 ('type',S('t_cert','TIROS CERTOS'),X(0),152,3),('stat',1,X(19),152),('wait',30),
 ('type',S('t_pct','%ACERTOS'),X(0),176,3),('stat',2,X(19),176),
 ('wait',250),('wait',50),('rank',)]
sc['entry']=[('clear',),
 ('type',S('t_ent','ENTRE SUAS INICIAIS'),X(5),40,7),
 ('type',S('t_nome','NOME'),X(9),53,7),
 ('type',S('t_l1','A B C D E F G H I J'),X(5),73,7),
 ('type',S('t_l2','K L M N O P Q R S T'),X(5),86,7),
 ('type',S('t_l3','U V W X Y Z'),X(5),99,3),
 ('type','t_erafim',X(5)+128,99,3),
 ('type',S('t_reg','REG   TEMPO'),X(6),119,3),
 ('table',139,13),('entry',)]
S('t_pronto','PRONTO')
sc['fin']=[('cline',119),('type','t_benv',X(6),119,3),('wait',150),('goto',0)]
sc['chal']=[('wait',60),('chalres',),('wait',250),('wait',50),('cline',128),('cline',144),('goto',5)]
S('t_desf','DESAFIO'); S('t_tc','TIROS CERTOS '); S('t_sb','SUPER BONUS 10000'); S('t_bon','BONUS ')
OP={'clear':1,'type':2,'icon':3,'bars':4,'wait':5,'ship':6,'goto':7,'cline':8,'stage':9,'stat':10,'rank':11,'table':12,'entry':13,'chalres':14,'demo':15}
S('t_benv','BENVINDO AO CLUBE')
S('t_estg','ESTAGIO ')
with open('script.inc','w') as f:
  f.write('; gerado por gen_txt.py\n')
  for name,steps in sc.items():
    f.write('sc_%s:\n'%name)
    for st in steps:
      op=OP[st[0]]
      if st[0]=='type': f.write('        db %d\n        dw %s\n        db %d,%d,%d\n'%(op,st[1],st[2],st[3],st[4]))
      else: f.write('        db %s\n'%','.join(str(v) for v in (op,)+tuple(st[1:])))
  for n,t in strs.items():
    f.write('%s: db %s   ; %s\n'%(n,','.join(str(v) for v in enc(t)),t))
  f.write('t_erafim: db 47,48,16,49,50,51,255   ; ERA FIM (letras pequenas)\n')
print('ok')
