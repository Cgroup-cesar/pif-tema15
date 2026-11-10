# SÍNTESE DAS DESCOBERTAS

**Tema:** 15 — A função filter em um catálogo de produtos
**Equipe:** Predicado
**Integrantes:** Lucas Calixto, [Integrante 2], [Integrante 3], [Integrante 4]

## 1. O conceito em poucas palavras

`filter :: (a -> Bool) -> [a] -> [a]` é uma função de ordem superior: recebe outra função, o
**predicado**, e uma lista, e devolve uma **nova** lista só com os elementos para os quais o
predicado deu `True`, na mesma ordem. A lista original não muda (imutabilidade). Por dentro, é uma
recursão simples: lista vazia dá lista vazia; em `(x:xs)`, se `p x` então `x` fica e o resto é
filtrado, senão `x` é descartado. Em C, a mesma ideia exige um laço `for`, um índice, um contador,
um vetor de saída com tamanho pré-definido e um `if`. Em Haskell, o "como" fica escondido dentro de
`filter`; o programador só escreve o "o quê" — o critério de seleção.

## 2. Resposta ao desafio investigativo

**a) Como combinar dois critérios sem uma função nova para cada combinação?**
Funções são valores, então dá para escrever funções que recebem predicados e **devolvem** um
predicado (`Desafio.hs`):

```haskell
ambos :: (a -> Bool) -> (a -> Bool) -> (a -> Bool)
ambos p q = \x -> p x && q x
```

```
ghci> map nome (filter (daCategoria "info" `ambos` precoAte 200) catalogo)
["Mouse","Teclado"]
```

Com `ambos`, `algum` (`||`), `nao` (`not`) e `todos :: [a -> Bool] -> (a -> Bool)` qualquer consulta
é montada combinando peças prontas, sem escrever `infoAte200`, `papelariaComEstoque` etc. Também
dá para usar uma lambda direta: `filter (\(_, c, p, _) -> c == "info" && p <= 200)`.

**b) `filter p (filter q xs)` × um único `filter`.** O resultado é sempre igual a
`filter (\x -> q x && p x) xs` (testado: `True`). Graças à avaliação preguiçosa, o filtro de fora
consome os elementos à medida que o de dentro os produz; a lista intermediária não precisa existir
inteira na memória. A ordem dos filtros altera o número de testes (em `[1..30]`: 45 testes com `even`
primeiro, 50 com `(> 10)` primeiro), então o critério mais seletivo deve vir primeiro. Medindo com
`:set +s` no GHCi (3 milhões de elementos), a versão com dois filters foi mais rápida (0,35 s × 0,89 s),
porque no GHCi a lambda é interpretada a cada elemento. Compilado com `ghc -O2`, empataram (0,04 s ×
0,06 s para 30 milhões): o otimizador funde os filtros. Conclusão: escolha a forma mais legível.

**c) `filter` × `takeWhile`.** `filter` testa **todos** os elementos; `takeWhile` **para no primeiro
`False`**. Em lista ordenada os resultados coincidem (`[1,2,4]`); em lista desordenada não:
`filter (< 6) [1,3,5,7,9,2,4]` dá `[1,3,5,2,4]`, e `takeWhile` dá `[1,3,5]`. Em `[1..]`:
`takeWhile (< 10) [1..]` termina; `filter (< 10) [1..]` imprime `[1,2,...,9` e **nunca termina**,
porque `filter` não sabe que os números só crescem e continua testando 10, 11, 12... para sempre.
`take 3 (filter even [1..])` termina, pois a avaliação preguiçosa só calcula o que foi pedido.

## 3. Principais descobertas

1. **Predicado é só uma função que devolve `Bool`**: `even`, `(> 3)`, `not . even` e lambdas como
   `\(_, _, _, e) -> e > 0` servem igualmente (`:t (> 3)` → `a -> Bool`).
2. **Pattern matching em lambda**: `\(_, c, _, _) -> c == "info"` extrai só o campo necessário;
   `:t` mostra que a lambda é polimórfica nos campos ignorados (`(a, String, c, d) -> Bool`).
3. **Aplicação parcial gera consultas reutilizáveis**: `porCategoria "info"` já é uma função
   `[Produto] -> [Produto]`, e as consultas se encadeiam:
   `disponiveis (faixaDePreco 0 200 (porCategoria "info" catalogo))` → `["Mouse","Mouse pad"]`.
4. **filter + map** é o par "seleciona e transforma" (`disponiveis` filtra por estoque e depois
   extrai o nome).
5. **Erro clássico de lógica**: `e >= 1 || e <= 5` aprova tudo; o certo é `&&`. O compilador não
   acusa — o tipo está certo, a lógica não. Testar casos limite é indispensável.

## 4. Comparação com a abordagem imperativa

| Aspecto | C (`c/catalogo.c`) | Haskell (`Aplicacao.hs`) |
|---|---|---|
| Seleção | `for` + índice `i` + `if` + contador `k` | `meuFilter (\(_, c, _, _) -> c == categoria)` |
| Saída | vetor alocado pelo chamador, tamanho máximo fixo | nova lista, do tamanho exato |
| Variáveis mutáveis | `i`, `k`, vetor `out` | nenhuma |
| Riscos | estourar o vetor de saída, esquecer `k++`, erro de `<=` no laço | praticamente nenhum (sem índices) |
| Filtro genérico | ponteiro para função, só para `Produto` | `filter` funciona para **qualquer** tipo `a` |
| `porCategoria` (sem comentários) | 10 linhas | 2 linhas (assinatura + definição) |

O C é mais explícito sobre memória e pode ser mais eficiente; o Haskell é mais curto, sem
estado mutável, reutilizável para qualquer tipo e lê como a especificação ("produtos cuja categoria é X").

## 5. Dificuldades e limitações

- **Assinaturas longas**: `[(String, String, Double, Int)]` se repete muito; no `Desafio.hs` usamos
  `type Produto` para ler melhor (nas funções obrigatórias mantivemos as assinaturas do enunciado).
- **Tuplas de 4 campos** obrigam a lembrar a posição de cada campo; um `data` com nomes resolveria,
  mas está fora do escopo da disciplina.
- **Sem `Data.List`**: a extensão `buscarPorNome` precisou de uma função `contem` própria
  (o `isInfixOf` faria isso).
- **Listas infinitas**: `filter` nunca para sozinho; é preciso `take` ou `takeWhile`.
- **Avisos do `-Wall`**: um parâmetro chamado `e` sombreava a função `e`; renomeamos para `ambos`/`algum`.

## 6. Quadro de contribuições

| Integrante | Funções implementadas | Pesquisa | Parte da apresentação |
|---|---|---|---|
| Lucas Calixto | `meuFilter`, `separarPor` | Definição recursiva de filter; comparação com C (`c/catalogo.c`) | Parte 1 (Introdução) e Parte 4 (Análise crítica) |
| [Integrante 2] | `porCategoria`, `faixaDePreco` | Combinadores de predicados (`Desafio.hs`, item a) | Parte 2 (Investigação técnica) |
| [Integrante 3] | `disponiveis`, `buscarPorNome` (extensão) | filter × takeWhile, listas infinitas, desempenho | Parte 3 (Demonstração prática) |
| [Integrante 4] | `Exemplo1.hs`, `Interacao.hs` | Lambdas e pattern matching em tuplas | Parte 5 (Interação com a turma) |

## 7. Referências

- HASKELL.ORG. *Documentation*. Disponível em: https://www.haskell.org/documentation/ .
- HASKELL. *Documentação do módulo Prelude* (`filter`, `takeWhile`, `map`, `even`). Disponível em: https://hackage.haskell.org/package/base/docs/Prelude.html .
- HASKELL. *Haskell 2010 Language Report*, cap. 9 (Standard Prelude, definição de `filter`). Disponível em: https://www.haskell.org/onlinereport/haskell2010/ .
- HUTTON, G. *Programming in Haskell*. 2. ed. Cambridge: Cambridge University Press, 2016. Cap. 7 (Higher-order functions).
- LIPOVAČA, M. *Learn You a Haskell for Great Good!* San Francisco: No Starch Press, 2011. Cap. "Higher Order Functions" (seções "Maps and filters" e "Lambdas"). Disponível em: http://learnyouahaskell.com/ .
- BIRD, R. *Thinking Functionally with Haskell*. Cambridge: Cambridge University Press, 2014. Cap. 4 (Lists).
- GHC. *GHC User's Guide* (GHCi, `:set +s`, `-Wall`, otimização `-O2`). Disponível em: https://downloads.haskell.org/ghc/latest/docs/users_guide/ .
- HOOGLE. Busca por tipo `(a -> Bool) -> [a] -> [a]`. Disponível em: https://hoogle.haskell.org/ .
