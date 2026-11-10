# Sessão no GHCi: evidências do desafio investigativo

GHC 9.4.7 (o enunciado usa o 9.14; pode haver pequenas diferenças em tempo e memória).
Para reproduzir: `ghci Aplicacao.hs` e digitar os comandos abaixo.

## 1. Tipos: o que é um predicado

```haskell
ghci> :t filter
filter :: (a -> Bool) -> [a] -> [a]
ghci> :t meuFilter
meuFilter :: (a -> Bool) -> [a] -> [a]
ghci> :t even
even :: Integral a => a -> Bool
ghci> :t (> 3)
(> 3) :: (Ord a, Num a) => a -> Bool
ghci> :t meuFilter even                -- aplicação parcial: um "filtro de pares"
meuFilter even :: Integral a => [a] -> [a]
ghci> :t porCategoria "info"
porCategoria "info"
  :: [(String, String, Double, Int)]
     -> [(String, String, Double, Int)]
ghci> :t \(_, c, _, _) -> c == "info"
\(_, c, _, _) -> c == "info" :: (a, String, c, d) -> Bool
```

A lambda com pattern matching na quádrupla é polimórfica nos campos que ela ignora (`a`, `c`, `d`).

## 2. Combinar critérios (Desafio.hs)

```haskell
ghci> :l Desafio.hs
ghci> :t ambos
ambos :: (a -> Bool) -> (a -> Bool) -> a -> Bool
ghci> map nome (filter (daCategoria "info" `ambos` precoAte 200) catalogo)
["Mouse","Teclado"]
```

## 3. filter × takeWhile

```haskell
ghci> filter (< 10) [1..20]
[1,2,3,4,5,6,7,8,9]
ghci> takeWhile (< 10) [1..20]
[1,2,3,4,5,6,7,8,9]
ghci> takeWhile (< 10) [1..]
[1,2,3,4,5,6,7,8,9]                  -- termina
ghci> take 3 (filter even [1..])
[2,4,6]                              -- termina: a avaliação preguiçosa só pede 3
ghci> filter (< 10) [1..]
[1,2,3,4,5,6,7,8,9                   -- NÃO termina: falta o "]"
^C  (interrompido; no teste automatizado, `timeout 3` encerrou o processo)
```

## 4. Dois filters × um filter (custo)

```haskell
ghci> :set +s
ghci> length (filter even (filter (> 10) [1..3000000]))
1499995
(0.35 secs, 636,069,392 bytes)
ghci> length (filter (\x -> x > 10 && even x) [1..3000000])
1499995
(0.89 secs, 1,308,067,784 bytes)
```

Repetimos em ordem invertida e o padrão se manteve (0,88 s × 0,35 s). No GHCi o código é
interpretado sem otimizações: a lambda é executada como bytecode a cada elemento, enquanto
`even` e `(> 10)` são código já compilado da biblioteca. **Compilado com `ghc -O2`** (30 milhões
de elementos, tipo `Int`), as duas versões ficaram empatadas: 0,04 s × 0,06 s. O resultado é
sempre o mesmo; a diferença de desempenho depende do ambiente, não do conceito.
