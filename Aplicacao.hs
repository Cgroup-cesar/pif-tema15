-- Aplicacao.hs
-- Tema 15: A funcao filter em um catalogo de produtos
-- Cada produto e uma tupla (nome, categoria, preco, estoque).
-- Regras do tema: meuFilter e recursiva e nao usa filter; as outras quatro
-- funcoes usam filter/meuFilter, sem recursao explicita.

-- Catalogo completo usado na demonstracao: (nome, categoria, preco, estoque).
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

-- Catalogo pequeno usado nos exemplos do enunciado.
cat :: [(String, String, Double, Int)]
cat = [("Mouse","info",80,5),("Teclado","info",150,0),("Livro","papelaria",60,3)]

-- ---------------------------------------------------------------------------
-- Funcoes obrigatorias
-- ---------------------------------------------------------------------------

-- 1. Reimplementacao recursiva de filter.
meuFilter :: (a -> Bool) -> [a] -> [a]
meuFilter _ [] = []
meuFilter p (x:xs)
  | p x       = x : meuFilter p xs
  | otherwise = meuFilter p xs

-- 2. Produtos de uma categoria.
--    Lambda com pattern matching na tupla de 4 elementos: so a categoria importa.
porCategoria :: String -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
porCategoria categoria = meuFilter (\(_, c, _, _) -> c == categoria)

-- 3. Produtos com preco entre minimo e maximo, inclusive.
faixaDePreco :: Double -> Double -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
faixaDePreco minimo maximo = meuFilter (\(_, _, p, _) -> p >= minimo && p <= maximo)

-- 4. Nomes dos produtos com estoque > 0: filter seleciona, map transforma.
disponiveis :: [(String, String, Double, Int)] -> [String]
disponiveis produtos = map (\(n, _, _, _) -> n) (meuFilter (\(_, _, _, e) -> e > 0) produtos)

-- 5. (atendem, nao atendem). O segundo filtro usa o predicado negado.
separarPor :: (a -> Bool) -> [a] -> ([a], [a])
separarPor p xs = (meuFilter p xs, meuFilter (not . p) xs)

-- ---------------------------------------------------------------------------
-- Funcao de extensao (criada pela equipe)
-- ---------------------------------------------------------------------------

-- Busca por trecho do nome, sem diferenciar maiusculas de minusculas.
-- buscarPorNome "mouse" catalogo  ->  Mouse e Mouse pad
buscarPorNome :: String -> [(String, String, Double, Int)] -> [(String, String, Double, Int)]
buscarPorNome trecho = meuFilter (\(n, _, _, _) -> contem (minusculas trecho) (minusculas n))

-- Auxiliar: converte A..Z para a..z sem importar Data.Char
-- (fromEnum/toEnum sao do Prelude; a distancia entre 'A' e 'a' e 32).
minusculas :: String -> String
minusculas = map minuscula
  where
    minuscula c
      | c >= 'A' && c <= 'Z' = toEnum (fromEnum c + 32)
      | otherwise            = c

-- Auxiliar: 'agulha' aparece em algum ponto do 'palheiro'?
-- (Data.List.isInfixOf faria isso, mas mantivemos so o Prelude.)
contem :: String -> String -> Bool
contem agulha palheiro = any comecaCom sufixos
  where
    comecaCom s = take (length agulha) s == agulha
    sufixos     = [ drop i palheiro | i <- [0 .. length palheiro] ]

-- ---------------------------------------------------------------------------
-- Demonstracao
-- ---------------------------------------------------------------------------

mostrar :: [(String, String, Double, Int)] -> IO ()
mostrar [] = putStrLn "  (nenhum produto)"
mostrar ps = mapM_ linha ps
  where
    linha (n, c, p, e) = putStrLn ("  " ++ n ++ " | " ++ c ++ " | R$ " ++ show p ++ " | estoque " ++ show e)

main :: IO ()
main = do
  putStrLn "=== Catalogo de produtos com filter (Tema 15) ==="

  putStrLn "\n-- 1. meuFilter"
  print (meuFilter even [1 .. 10 :: Int])          -- [2,4,6,8,10]
  print (meuFilter even ([] :: [Int]))             -- []
  print (meuFilter (> 100) [1, 2, 3 :: Int])       -- []

  putStrLn "\n-- 2. porCategoria"
  print (porCategoria "papelaria" cat)             -- [("Livro","papelaria",60.0,3)]
  print (porCategoria "brinquedos" cat)            -- []

  putStrLn "\n-- 3. faixaDePreco"
  print (faixaDePreco 70 200 cat)                  -- Mouse e Teclado
  print (faixaDePreco 80 80 cat)                   -- limites inclusivos: Mouse
  print (faixaDePreco 200 70 cat)                  -- minimo > maximo: []

  putStrLn "\n-- 4. disponiveis"
  print (disponiveis cat)                          -- ["Mouse","Livro"]
  print (disponiveis [])                           -- []

  putStrLn "\n-- 5. separarPor"
  print (separarPor even [1 .. 6 :: Int])          -- ([2,4,6],[1,3,5])
  let (comEstoque, semEstoque) = separarPor (\(_, _, _, e) -> e > 0) catalogo
  putStrLn ("  com estoque: " ++ show (length comEstoque) ++ " | sem estoque: " ++ show (length semEstoque))

  putStrLn "\n-- Extensao: buscarPorNome"
  mostrar (buscarPorNome "mouse" catalogo)
  mostrar (buscarPorNome "CAIXA" catalogo)
  mostrar (buscarPorNome "xyz" catalogo)

  putStrLn "\n-- Situacao pratica: 'produtos de info ate R$ 200 que tenho para vender'"
  mostrar (faixaDePreco 0 200 (porCategoria "info" catalogo))
  print (disponiveis (faixaDePreco 0 200 (porCategoria "info" catalogo)))
