# Fantastic MSX2

Conversão para MSX2 do arcade **Fantastic**, a versão do Galaga feita pela Taito do Brasil com base na placa do Galaxian.

2026 - Garrettimus e I.A.

## Telas

| | |
|:---:|:---:|
| ![Tela de abertura](telas/abertura.png) | ![Demonstração](telas/demonstracao.png) |
| Tela de abertura do cartucho | Demonstração (modo de atração) |
| ![Ondas de entrada](telas/entrada.png) | ![Ataque](telas/ataque.png) |
| Ondas de entrada | Formação e mergulhos |

## O jogo

- Cartucho de 32 KB, sem mapper, para MSX2 (SCREEN 5, 60 quadros por segundo).
- Comportamento fiel ao arcade: ondas de entrada, mergulhos, captura da nave pelo chefe, resgate e nave dupla, fases de desafio, bandeirinhas de fase, recordes com iniciais e modo de demonstração.
- Gráficos, efeitos sonoros, músicas e trajetórias tirados da ROM original pelo MAME.
- Vidas extras como no arcade: 20.000, 80.000 e depois a cada 80.000 pontos.
- Tela de abertura do cartucho com marquee, moldura e créditos.

## Para jogar

A ROM pronta está em [`rom/Fantastic_MSX2.rom`](rom/Fantastic_MSX2.rom). Basta carregá-la como cartucho num MSX2 ou num emulador (openMSX, WebMSX, blueMSX).

## Controles

| Ação | Teclado | Joystick |
|---|---|---|
| Mover | setas esquerda/direita | porta 1 |
| Atirar / ficha / começar | ESPAÇO | botão 1 |
| Escolher letras do recorde | setas e ESPAÇO | direções e botão 1 |

## Como montar

O código é para o montador [Pasmo](https://pasmo.speccy.org/):

```
cd src
pasmo fantastic.asm fantastic.rom
```

O resultado é uma ROM de 32 KB que roda em qualquer MSX2 (ou emulador, como openMSX e WebMSX) como cartucho.

## Organização

- `src/fantastic.asm` — programa principal (Z80).
- `src/*.inc`, `src/*.bin` — dados gerados: padrões dos sprites, folha de gráficos, fonte, trajetórias, ondas, músicas, efeitos e tela de abertura.
- `ferramentas/` — scripts em Python usados para extrair e converter os dados do arcade (registros do MAME, capturas de tela, música do AY-3-8910). **Não são necessários para montar o jogo.** Eles trazem os caminhos da máquina em que foram usados e dependem de gravações do MAME e da ROM original, que não estão neste repositório.

## Aviso

Projeto de fã, sem fins comerciais. Fantastic, Galaga, Galaxian e TAITO são marcas e obras de seus respectivos donos. A ROM original do arcade não faz parte deste repositório.

Se algum detentor de direitos pedir a remoção, o conteúdo será retirado imediatamente.
