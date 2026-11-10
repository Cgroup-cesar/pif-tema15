{-
  Aplicacao.hs
  CATÁLOGO DE PRODUTOS usando filter
  
  O QUE ESSE PROGRAMA FAZ?
  Imagine uma loja que tem vários produtos. Cada produto tem:
  - Nome (exemplo: "Mouse")
  - Categoria (exemplo: "info")  
  - Preço (exemplo: 80.0)
  - Estoque (exemplo: 5 unidades)
  
  Vamos aprender a FILTRAR esses produtos de várias formas!
-}

-- CATÁLOGO COMPLETO: nossa "loja virtual"
-- Cada produto é: (nome, categoria, preço, estoque)
catalogo :: [(String, String, Double, Int)]
catalogo =
  [ ("Mouse",          "info",      80,   5)
  , ("Teclado",        "info",      150,  0)
  , ("Livro",          "papelaria", 60,   3)
  , ("Monitor",        "info",      899,  2)
  , ("Caderno",        "papelaria", 25,   10)
  , ("Caneta",         "papelaria", 3.5,  0)
  , ("Fone de ouvido", "audio",     199,  4)
  , ("Caixa de som",   "audio",     350,  0)
  , ("Mouse pad",      "info",      40,   7)
  ]

-- Catálogo pequeno para testes simples
cat :: [(String, String, Double, Int)]
cat = [("Mouse","info",80,5),("Teclado","info",150,0),("Livro","papelaria",60,3)]

-- ===========================================================================
-- FUNÇÕES PRINCIPAIS
-- ===========================================================================

-- 1. NOSSO PRÓPRIO FILTER (feito do zero!)
-- Entrada: uma função de teste e uma lista
-- Saída: nova lista só com elementos que passaram no teste
meuFilter :: (a -> Bool) -> [a] -> [a]
meuFilter _ [] = []  -- Lista vazia? Retorna vazia
meuFilter funcaoTeste (primeiro:resto)
  | funcaoTeste primeiro = primeiro : meuFilter funcaoTeste resto  -- Passou? Mantém!
  | otherwise = meuFilter funcaoTeste resto                        -- Não passou? Ignora!

-- 2. BUSCAR PRODUTOS POR CATEGORIA
-- Exemplo: porCategoria "papelaria" cat
-- Retorna só os produtos que são da categoria especificada
porCategoria :: String -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
porCategoria categoria = meuFilter (\(_, cat, _, _) -> cat == categoria)
-- Explicação: (_, cat, _, _) pega só a categoria e ignora o resto!

-- 3. BUSCAR PRODUTOS POR FAIXA DE PREÇO
-- Exemplo: faixaDePreco 50 100 cat
-- Retorna produtos que custam entre 50 e 100 reais
faixaDePreco :: Double -> Double -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
faixaDePreco minimo maximo = meuFilter (\(_, _, preco, _) -> preco >= minimo && preco <= maximo)
-- Explicação: (_, _, preco, _) pega só o preço!

-- 4. PRODUTOS DISPONÍVEIS (com estoque)
-- Retorna só os NOMES dos produtos que têm estoque maior que zero
disponiveis :: [(String, String, Double, Int)] -> [String]
disponiveis produtos = map pegaNome (meuFilter temEstoque produtos)
  where
    temEstoque (_, _, _, estoque) = estoque > 0
    pegaNome (nome, _, _, _) = nome

-- 5. SEPARAR EM DOIS GRUPOS
-- Separa uma lista em dois grupos: os que passam no teste e os que não passam
-- Exemplo: separarPor even [1,2,3,4,5,6] dá ([2,4,6], [1,3,5])
separarPor :: (a -> Bool) -> [a] -> ([a], [a])
separarPor teste lista = (passaram, naoPassaram)
  where
    passaram = meuFilter teste lista
    naoPassaram = meuFilter (not . teste) lista

-- ===========================================================================
-- FUNÇÃO EXTRA: BUSCA POR NOME
-- ===========================================================================

-- BUSCAR PRODUTOS POR PARTE DO NOME
-- Exemplo: buscarPorNome "mouse" catalogo encontra "Mouse" e "Mouse pad"
-- Não diferencia maiúsculas de minúsculas!
buscarPorNome :: String -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
buscarPorNome trecho = meuFilter (\(nome, _, _, _) -> contem (deixarMinusculo trecho) (deixarMinusculo nome))

-- Converte um texto todo para minúsculas
-- Exemplo: deixarMinusculo "MOUSE" = "mouse"
deixarMinusculo :: String -> String
deixarMinusculo = map converteLetra
  where
    converteLetra letra
      | letra >= 'A' && letra <= 'Z' = toEnum (fromEnum letra + 32)  -- A-Z vira a-z
      | otherwise = letra

-- Verifica se um texto está contido em outro
-- Exemplo: contem "mou" "mouse" = True
contem :: String -> String -> Bool
contem pedaco texto = any comecaCom pedacos
  where
    comecaCom parte = take (length pedaco) parte == pedaco
    pedacos = [ drop i texto | i <- [0 .. length texto] ]

-- ===========================================================================
-- FUNÇÃO PARA MOSTRAR PRODUTOS BONITO NA TELA
-- ===========================================================================
mostrar :: [(String, String, Double, Int)] -> IO ()
mostrar [] = putStrLn "  (nenhum produto encontrado)"
mostrar produtos = mapM_ mostrarLinha produtos
  where
    mostrarLinha (nome, categoria, preco, estoque) = 
      putStrLn ("  " ++ nome ++ " | " ++ categoria ++ " | R$ " ++ show preco ++ " | estoque: " ++ show estoque)

-- ===========================================================================
-- PROGRAMA PRINCIPAL - TESTANDO TUDO!
-- ===========================================================================
main :: IO ()
main = do
  putStrLn "╔═══════════════════════════════════════════════════════════════╗"
  putStrLn "║        CATÁLOGO DE PRODUTOS - Aprendendo Filter!             ║"
  putStrLn "╚═══════════════════════════════════════════════════════════════╝"

  putStrLn "\n📦 TESTE 1: meuFilter - Nosso filtro caseiro"
  putStrLn "Números pares de 1 a 10:"
  print (meuFilter even [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  putStrLn "Lista vazia:"
  print (meuFilter even ([] :: [Int]))
  putStrLn "Nenhum número maior que 100:"
  print (meuFilter (> 100) [1, 2, 3 :: Int])

  putStrLn "\n📂 TESTE 2: porCategoria - Buscando por categoria"
  putStrLn "Produtos de papelaria:"
  print (porCategoria "papelaria" cat)
  putStrLn "Produtos de brinquedos (não existe):"
  print (porCategoria "brinquedos" cat)

  putStrLn "\n💰 TESTE 3: faixaDePreco - Buscando por preço"
  putStrLn "Produtos entre R$ 70 e R$ 200:"
  print (faixaDePreco 70 200 cat)
  putStrLn "Produtos que custam exatamente R$ 80:"
  print (faixaDePreco 80 80 cat)
  putStrLn "Preço mínimo maior que máximo (lista vazia):"
  print (faixaDePreco 200 70 cat)

  putStrLn "\n✅ TESTE 4: disponiveis - Produtos com estoque"
  putStrLn "Nomes dos produtos disponíveis:"
  print (disponiveis cat)
  putStrLn "Lista vazia:"
  print (disponiveis [])

  putStrLn "\n🔀 TESTE 5: separarPor - Dividindo em dois grupos"
  putStrLn "Separar números pares e ímpares de 1 a 6:"
  print (separarPor even [1, 2, 3, 4, 5, 6 :: Int])
  let (comEstoque, semEstoque) = separarPor (\(_, _, _, estoque) -> estoque > 0) catalogo
  putStrLn ("Com estoque: " ++ show (length comEstoque) ++ " produtos | Sem estoque: " ++ show (length semEstoque) ++ " produtos")

  putStrLn "\n🔍 TESTE 6: buscarPorNome - Busca inteligente (EXTRA!)"
  putStrLn "Buscando 'mouse' (encontra Mouse e Mouse pad):"
  mostrar (buscarPorNome "mouse" catalogo)
  putStrLn "\nBuscando 'CAIXA' (não diferencia maiúsculas):"
  mostrar (buscarPorNome "CAIXA" catalogo)
  putStrLn "\nBuscando 'xyz' (não existe):"
  mostrar (buscarPorNome "xyz" catalogo)

  putStrLn "\n🎯 SITUAÇÃO REAL: Quero produtos de informática até R$ 200 que estão disponíveis"
  mostrar (faixaDePreco 0 200 (porCategoria "info" catalogo))
  putStrLn "Só os nomes:"
  print (disponiveis (faixaDePreco 0 200 (porCategoria "info" catalogo)))
  
  putStrLn "\n✨ Fim dos testes! ✨"
