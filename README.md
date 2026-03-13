# Jogo de trunfo (um jogo de baralho) em R

Um jogo de cartas simples implementado em **R**, jogado entre um jogador humano e o computador diretamente no console.
O projeto foi desenvolvido como exercício de programação para praticar:

* lógica de jogo
* manipulação de data frames
* controle de fluxo
* funções em R
* interação com o usuário via console

---

## Regras gerais

O jogo utiliza um baralho padrão de **52 cartas** com quatro naipes:

* Copas
* Ouros
* Espadas
* Paus

Os valores das cartas seguem a ordem:

2 < 3 < 4 < 5 < 6 < 7 < 8 < 9 < 10 < J < Q < K < A

Em cada rodada:

1. Um **naipe de trunfo** é sorteado.
2. Jogador e computador recebem um número de cartas definido pela sequência de rodadas.
3. Ambos fazem um **pedido de vitórias** (quantas mãos acreditam ganhar).
4. As cartas são jogadas uma a uma.
5. O jogador pode declarar **"trunfos na mesa"**, alterando as regras de jogada. O trunfo passa a ser o naipe da carta jogada.
6. O jogador (ou o computador) só podem declarar trunfo se são o primeiro a jogar na rodada.
7. Ao final da rodada, os pontos são ajustados dependendo se o pedido foi cumprido.

---

## Sequência de rodadas

O número de cartas por rodada segue a sequência:

2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 10 →
9 → 8 → 7 → 6 → 5 → 4 → 3 → 2

Total: **17 rodadas**.

---

## Sistema de pontuação

Após cada rodada:

* Se o jogador acertar exatamente o número de vitórias que pediu → **ganha os pontos do pedido**
* Se errar → **perde os pontos do pedido**

O mesmo vale para o computador.

No final do jogo vence quem tiver **mais pontos**.

---

## Tecnologias usadas

* **R**
* Funções base do R (`sample`, `expand.grid`, `factor`, etc.)
* Interação via **console**

Nenhum pacote externo é necessário.

---

## Como executar

1. Abra o projeto no **RStudio**
2. Carregue o script principal
3. Execute o código

Exemplo:

```r
source("jogo_cartas.R")
```

O jogo será executado diretamente no console.

---

## Estrutura do projeto

```
jogo-cartas-r/
│
├── JogoTrunfo.R
└── README.md
```

---

## Objetivos do projeto

Este projeto foi criado principalmente para:

* praticar **programação em R**
* explorar **lógica de jogos**
* trabalhar com **estruturas de dados**
* melhorar a **organização de código em funções**

---

## Estado do projeto

O jogo está funcional, mas ainda em desenvolvimento.

Possíveis melhorias futuras:

* melhorias de **UX no console**
* interface gráfica simples
* inteligência mais sofisticada para o computador
* validação mais robusta das entradas do usuário
* organização modular do código
* escolher quem começa pedindo (computador ou jogador) para tornar o jogo mais imprevisível e desafiador


---

## Licença

Este projeto é livre para uso educacional e experimentação.
