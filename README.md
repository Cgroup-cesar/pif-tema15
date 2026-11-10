# Tema 15 — A função filter em um catálogo de produtos

**Disciplina:** Programação Imperativa e Funcional — CESAR School, 2026.2 — Prof. Roni Maciel
**Equipe:** Predicado
**Integrantes:** Lucas Calixto, Leandro Carvalho, Yasmin Lopes, João Vitor Rodrigues, Sérgio Bione, Miguel Cabral

`filter` recebe um **predicado** (uma função `a -> Bool`) e uma lista, e devolve só os elementos
aprovados. É a versão funcional do laço `for` + `if` do C. Aplicamos o conceito a um catálogo em que
cada produto é a tupla `(nome, categoria, preço, estoque)`.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `Exemplo1.hs` | Exemplo conceitual: predicados, definição recursiva de filter, lambdas, `&&`/`||`/`not`, filter + map |
| `Aplicacao.hs` | As 5 funções obrigatórias + extensão `buscarPorNome` + `main` com o catálogo |
| `Desafio.hs` | Desafio: combinadores de predicados (`ambos`, `algum`, `nao`, `todos`), filter duplo × único, filter × takeWhile |
| `Interacao.hs` | Atividade com a turma: consultas em português → predicados |
| `c/catalogo.c` | Versão imperativa em C (laço + if), para comparação |
| `evidencias/sessao_ghci.md` | Comandos executados no GHCi e saídas obtidas |
| `SINTESE.md` | Síntese das descobertas (modelo do Anexo B) com referências |
| `ROTEIRO.md` | Roteiro da apresentação, perguntas, atividade e respostas |

## Funções implementadas

```haskell
meuFilter     :: (a -> Bool) -> [a] -> [a]                          -- meuFilter even [1..10] == [2,4,6,8,10]
porCategoria  :: String -> [(String,String,Double,Int)] -> [(String,String,Double,Int)]
faixaDePreco  :: Double -> Double -> [(String,String,Double,Int)] -> [(String,String,Double,Int)]
disponiveis   :: [(String,String,Double,Int)] -> [String]           -- disponiveis cat == ["Mouse","Livro"]
separarPor    :: (a -> Bool) -> [a] -> ([a], [a])                   -- separarPor even [1..6] == ([2,4,6],[1,3,5])
buscarPorNome :: String -> [(String,String,Double,Int)] -> [(String,String,Double,Int)]   -- extensão
```

`meuFilter` é recursiva e não usa `filter`; as outras funções usam `meuFilter`, sem recursão explícita.
Só o Prelude é usado: nenhum módulo é importado.

## Como compilar e executar

Requisitos: GHC (instalado pelo [GHCup](https://www.haskell.org/ghcup/)). Testado no GHC 9.4.7; todos os arquivos compilam **sem avisos** com `-Wall`.

```bash
# Linux / macOS
ghc -Wall Exemplo1.hs  -o exemplo1  && ./exemplo1
ghc -Wall Aplicacao.hs -o aplicacao && ./aplicacao
ghc -Wall Desafio.hs   -o desafio   && ./desafio
ghc -Wall Interacao.hs -o interacao && ./interacao

# Sem gerar executável
runghc Aplicacao.hs

# No GHCi
ghci Aplicacao.hs
ghci> porCategoria "papelaria" cat
ghci> disponiveis catalogo

# Versão em C
gcc -Wall -o c/catalogo c/catalogo.c && ./c/catalogo
```

No Windows (PowerShell): `ghc -Wall Aplicacao.hs -o aplicacao.exe` e depois `.\aplicacao.exe`.
