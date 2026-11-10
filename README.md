# 📦 Catálogo de Produtos - Aprendendo Filter em Haskell

**Disciplina:** Programação Imperativa e Funcional — CESAR School, 2026.2 — Prof. Roni Maciel  
**Equipe:** Predicado  
**Integrantes:** Lucas Calixto, Leandro Carvalho, Yasmin Lopes, João Vitor Rodrigues, Sérgio Bione, Miguel Cabral

## 🎯 O que é este projeto?

Este projeto ensina a usar **filter** em Haskell de um jeito simples e prático!

**O que é filter?** 🤔  
Imagine que você tem uma caixa cheia de produtos e quer pegar só alguns deles:
- Só os que custam menos de R$ 100
- Só os que são de papelaria
- Só os que têm estoque disponível

`filter` faz exatamente isso! Ele "filtra" uma lista e deixa só o que você quer.

**Como funciona?**  
Cada produto no nosso catálogo tem 4 informações:
```haskell
("Mouse", "info", 80.0, 5)
  ^         ^      ^    ^
  |         |      |    └─ Estoque (5 unidades)
  |         |      └────── Preço (R$ 80)
  |         └──────────── Categoria (informática)
  └─────────────────────── Nome
```

## 📚 Arquivos do Projeto

| Arquivo | O que faz? |
|---|---|
| `Exemplo1.hs` | **Comece aqui!** Explica o básico: o que é predicado, como filter funciona, exemplos simples |
| `Aplicacao.hs` | O programa principal com o catálogo completo e todas as funções |
| `Desafio.hs` | Conceitos mais avançados: combinar filtros, diferenças entre filter e takeWhile |
| `Interacao.hs` | Atividade: traduzir consultas em português para código |
| `c/catalogo.c` | Mesma coisa feita em C, para você comparar |
| `sessao_ghci.md` | Comandos testados no terminal interativo do Haskell |
| `SINTESE.md` | Resumo de tudo que aprendemos |
| `ROTEIRO.md` | Roteiro para apresentação |

## 🎓 Funções que Implementamos

```haskell
-- 1. Nosso próprio filter feito do zero!
meuFilter :: (a -> Bool) -> [a] -> [a]

-- 2. Buscar produtos de uma categoria
porCategoria :: String -> [Produto] -> [Produto]
-- Exemplo: porCategoria "papelaria" catalogo

-- 3. Buscar produtos por faixa de preço
faixaDePreco :: Double -> Double -> [Produto] -> [Produto]
-- Exemplo: faixaDePreco 50 100 catalogo

-- 4. Listar nomes dos produtos disponíveis (com estoque)
disponiveis :: [Produto] -> [String]
-- Exemplo: disponiveis catalogo

-- 5. Separar em dois grupos (passaram e não passaram no teste)
separarPor :: (a -> Bool) -> [a] -> ([a], [a])
-- Exemplo: separarPor even [1,2,3,4,5,6]  dá  ([2,4,6], [1,3,5])

-- 6. BÔNUS! Buscar produto por parte do nome
buscarPorNome :: String -> [Produto] -> [Produto]
-- Exemplo: buscarPorNome "mouse" catalogo  encontra "Mouse" e "Mouse pad"
```

## 🚀 Como rodar este projeto?

**O que você precisa:**
- GHC (compilador de Haskell) - instale pelo [GHCup](https://www.haskell.org/ghcup/)

**Comandos básicos:**

```bash
# Compilar e executar cada arquivo:
ghc Exemplo1.hs -o exemplo1 && ./exemplo1
ghc Aplicacao.hs -o aplicacao && ./aplicacao  
ghc Desafio.hs -o desafio && ./desafio
ghc Interacao.hs -o interacao && ./interacao

# Ou rodar direto sem compilar:
runghc Exemplo1.hs
runghc Aplicacao.hs

# Modo interativo (para testar as funções):
ghci Aplicacao.hs
```

**No GHCi (modo interativo), você pode testar:**
```haskell
ghci> porCategoria "papelaria" cat
ghci> disponiveis catalogo
ghci> faixaDePreco 50 100 cat
ghci> buscarPorNome "mouse" catalogo
```

**Versão em C (para comparar):**
```bash
gcc catalogo.c -o catalogo && ./catalogo
```

## 💡 Por onde começar?

1. **Iniciante total?** Comece pelo `Exemplo1.hs` - ele explica tudo do básico!
2. **Já entendeu filter?** Vá para o `Aplicacao.hs` - tem o catálogo completo
3. **Quer desafio?** Tente o `Desafio.hs` - conceitos mais avançados
4. **Quer praticar?** Abra o `Interacao.hs` e tente fazer as consultas!

## 🆘 Dúvidas Comuns

**"O que é lambda?"**  
É uma função sem nome, escrita com `\`. Exemplo:
```haskell
\numero -> numero > 10  -- função que verifica se número é maior que 10
```

**"O que significa (_, _, preco, _)?"**  
É um jeito de pegar só o que interessa de uma tupla. O `_` significa "isso aqui eu não quero".

**"Por que (nome, categoria, preco, estoque) e não usar um tipo mais bonito?"**  
É para aprender o básico primeiro! Depois você vai ver tipos mais avançados.

## 🎮 Experimente Modificar!

Tente fazer essas modificações no código:
1. Adicione mais produtos no catálogo
2. Crie uma função que busca produtos mais caros que um valor
3. Modifique `buscarPorNome` para buscar também pela categoria
4. Crie uma consulta que combina 3 condições diferentes

## 📖 Comparação: Haskell vs C

**Em C você precisa:**
- Criar um loop `for`
- Gerenciar índices manualmente  
- Criar um array de saída
- Contar quantos itens pegou
- Se preocupar com o tamanho do array

**Em Haskell:**
```haskell
filter (\(_, cat, _, _) -> cat == "papelaria") catalogo
```
Pronto! Simples assim. 😊

## 📝 Licença

Projeto acadêmico para CESAR School - use à vontade para aprender!
