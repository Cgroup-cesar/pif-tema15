# Roteiro da apresentação — Tema 15 (15–20 min)

Antes de começar: terminal na pasta do repositório, fonte grande, `ghci Aplicacao.hs` carregado em uma aba e outra aba livre para compilar.

| # | Parte | Tempo | Quem | O que mostrar |
|---|---|---|---|---|
| 1 | Introdução | 3 min | Lucas Calixto | Slide da equipe; o que é filter e predicado; problema (selecionar dados sem laço); onde se aplica (buscas, relatórios, e-commerce, consultas SQL `WHERE`) |
| 2 | Investigação técnica | 5 min | [Integrante 2] | Definição recursiva; `:t filter`, `:t (> 3)`; lambdas com tuplas; combinadores `ambos`/`algum`; filter × takeWhile e `[1..]` |
| 3 | Demonstração prática | 7 min | [Integrante 3] | `./exemplo1`; no GHCi, as 5 funções e a extensão (anunciar saídas antes); **consulta pedida pela turma** |
| 4 | Análise crítica | 2 min | Lucas Calixto | `./c/catalogo` × Haskell (tabela); vantagens, dificuldades, limitações |
| 5 | Interação | 3 min | [Integrante 4] + todos | `Interacao.hs` |
| – | Perguntas finais | 2 min | Todos | Cada um responde sobre a função que implementou |

## Entradas e saídas anunciadas (Parte 3)

`cat = [("Mouse","info",80,5),("Teclado","info",150,0),("Livro","papelaria",60,3)]`

| Chamada | Saída esperada |
|---|---|
| `meuFilter even [1..10]` | `[2,4,6,8,10]` |
| `porCategoria "papelaria" cat` | `[("Livro","papelaria",60.0,3)]` |
| `faixaDePreco 70 200 cat` | `[("Mouse","info",80.0,5),("Teclado","info",150.0,0)]` |
| `faixaDePreco 80 80 cat` | `[("Mouse","info",80.0,5)]` (limites inclusivos) |
| `disponiveis cat` | `["Mouse","Livro"]` |
| `separarPor even [1..6]` | `([2,4,6],[1,3,5])` |
| `buscarPorNome "mouse" catalogo` | Mouse e Mouse pad |

## Duas perguntas para a turma (com resposta)

1. **"Qual é a diferença entre `filter (< 10) [1..]` e `takeWhile (< 10) [1..]`?"**
   Resposta: `takeWhile` para no primeiro elemento que falha e devolve `[1..9]`. `filter` testa todos;
   como a lista é infinita, imprime `[1,2,...,9` e nunca termina.

2. **"`filter p (filter q xs)` dá o mesmo resultado que `filter (\x -> q x && p x) xs`? A ordem dos filtros importa?"**
   Resposta: o resultado é sempre o mesmo. A ordem só muda quantos testes são feitos: o critério que
   descarta mais elementos deve vir primeiro (no filtro de dentro).

## Atividade rápida (2–3 min): "do português para o predicado"

Lemos cada consulta; a turma dita a lambda e **prevê** o resultado; depois executamos `./interacao`.
Catálogo no slide: Mouse (info, 80, 5), Teclado (info, 150, 0), Livro (papelaria, 60, 3),
Monitor (info, 899, 2), Caderno (papelaria, 25, 10), Caneta (papelaria, 3.5, 0),
Fone de ouvido (audio, 199, 4), Caixa de som (audio, 350, 0).

| Consulta | Predicado esperado | Resultado |
|---|---|---|
| Papelaria em falta | `\(_, c, _, e) -> c == "papelaria" && e == 0` | `["Caneta"]` |
| Custa menos de 100 **ou** é de áudio | `\(_, c, p, _) -> p < 100 \|\| c == "audio"` | Mouse, Livro, Caderno, Caneta, Fone de ouvido, Caixa de som |
| **Não** é de info e tem estoque | `\(_, c, _, e) -> not (c == "info") && e > 0` | Livro, Caderno, Fone de ouvido |

**Bônus — encontre o erro:** `filter (\(_, _, _, e) -> e >= 1 || e <= 5)` deveria pegar "estoque entre 1 e 5",
mas devolve **todos** os produtos. Por quê? Todo número é `>= 1` **ou** `<= 5`; o certo é `&&`.

## Mensagem para o ponto de controle (comentário particular no Classroom)

> Equipe Predicado — Tema 15. (a) As cinco funções obrigatórias (`meuFilter`, `porCategoria`,
> `faixaDePreco`, `disponiveis`, `separarPor`) estão prontas e compilam com `-Wall` sem avisos.
> (b) Extensão: `buscarPorNome`, que busca produtos por trecho do nome sem diferenciar maiúsculas;
> no desafio, criamos combinadores de predicados (`ambos`, `algum`, `nao`, `todos`).
> (c) Dúvida: podemos usar `type Produto = (String, String, Double, Int)` nos arquivos auxiliares,
> mantendo nas funções obrigatórias as assinaturas exatas do enunciado?
