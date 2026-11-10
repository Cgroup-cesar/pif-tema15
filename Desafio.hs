{-
  Desafio.hs
  DESAFIOS AVANÇADOS COM FILTER
  
  VAMOS APRENDER:
  a) Como juntar vários critérios de forma inteligente
  b) Diferença entre fazer dois filters ou um filter só
  c) Diferença entre filter e takeWhile
-}

-- Definindo como é um Produto
type Produto = (String, String, Double, Int)

catalogo :: [Produto]
catalogo =
  [ ("Mouse", "info", 80, 5)
  , ("Teclado", "info", 150, 0)
  , ("Livro", "papelaria", 60, 3)
  , ("Monitor", "info", 899, 2)
  , ("Caderno", "papelaria", 25, 10)
  , ("Fone de ouvido", "audio", 199, 4)
  ]

-- ===========================================================================
-- PARTE A: FUNÇÕES QUE CRIAM OUTRAS FUNÇÕES! 🤯
-- ===========================================================================
-- Em vez de criar uma função nova para cada combinação,
-- vamos criar "fábricas de funções"!

-- Verifica se um produto é de determinada categoria
daCategoria :: String -> Produto -> Bool
daCategoria categoriaDesejada (_, categoria, _, _) = categoria == categoriaDesejada

-- Verifica se o preço é até um valor máximo
precoAte :: Double -> Produto -> Bool
precoAte maximo (_, _, preco, _) = preco <= maximo

-- Verifica se tem estoque
temEstoque :: Produto -> Bool
temEstoque (_, _, _, estoque) = estoque > 0

-- ===========================================================================
-- COMBINADORES: Juntando critérios!
-- ===========================================================================

-- AMBOS: As DUAS condições precisam ser verdadeiras (E lógico)
-- Exemplo: ambos (ser par) (ser maior que 5) -> só números pares E maiores que 5
ambos :: (a -> Bool) -> (a -> Bool) -> (a -> Bool)
ambos criterio1 criterio2 = \item -> criterio1 item && criterio2 item

-- ALGUM: Pelo menos UMA condição precisa ser verdadeira (OU lógico)
-- Exemplo: algum (ser par) (ser maior que 10) -> números pares OU maiores que 10
algum :: (a -> Bool) -> (a -> Bool) -> (a -> Bool)
algum criterio1 criterio2 = \item -> criterio1 item || criterio2 item

-- NAO: Inverte o critério (NÃO lógico)
-- Exemplo: nao (ser par) -> números ímpares
nao :: (a -> Bool) -> (a -> Bool)
nao criterio = \item -> not (criterio item)

-- TODOS: TODAS as condições de uma lista precisam ser verdadeiras
-- Exemplo: todos [ser par, ser positivo, ser menor que 100]
todos :: [a -> Bool] -> (a -> Bool)
todos criterios = \item -> and [ criterio item | criterio <- criterios ]

-- Função auxiliar: pega só o nome do produto
pegarNome :: Produto -> String
pegarNome (nome, _, _, _) = nome

main :: IO ()
main = do
  putStrLn "═══════════════════════════════════════════════════════════"
  putStrLn "   DESAFIOS AVANÇADOS COM FILTER"
  putStrLn "═══════════════════════════════════════════════════════════"
  
  putStrLn "\n🔹 PARTE A: Combinando critérios de forma inteligente"
  putStrLn "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  
  putStrLn "\n1) Produtos de 'info' E preço até R$200:"
  print (map pegarNome (filter (daCategoria "info" `ambos` precoAte 200) catalogo))
  
  putStrLn "\n2) Produtos de 'audio' OU 'papelaria':"
  print (map pegarNome (filter (daCategoria "audio" `algum` daCategoria "papelaria") catalogo))
  
  putStrLn "\n3) Produtos SEM estoque (usando NAO):"
  print (map pegarNome (filter (nao temEstoque) catalogo))
  
  putStrLn "\n4) Produtos de 'info' E até R$1000 E com estoque (usando TODOS):"
  print (map pegarNome (filter (todos [daCategoria "info", precoAte 1000, temEstoque]) catalogo))
  
  putStrLn "\n5) A mesma coisa, mas escrito diretamente com lambda:"
  print (map pegarNome (filter (\(_, cat, preco, _) -> cat == "info" && preco <= 200) catalogo))
  
  putStrLn "\n\n🔹 PARTE B: Dois filters seguidos = um filter só?"
  putStrLn "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  
  let numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]
      doisFilters = filter (> 10) (filter even numeros)
      umFilterSo = filter (\x -> even x && x > 10) numeros
  
  putStrLn "\nUsando DOIS filters (primeiro pega pares, depois > 10):"
  print doisFilters
  
  putStrLn "\nUsando UM filter só (pega se é par E > 10):"
  print umFilterSo
  
  putStrLn "\nOs resultados são iguais?"
  print (doisFilters == umFilterSo)
  
  putStrLn "\n💡 Conclusão: Dá o mesmo resultado! Escolha o mais legível."
  
  putStrLn "\n\n🔹 PARTE C: filter vs takeWhile - Qual a diferença?"
  putStrLn "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  
  let listaOrdenada = [1, 2, 4, 6, 8, 10]
      listaDesordenada = [1, 3, 5, 7, 9, 2, 4]
  
  putStrLn "\nLista ordenada: [1, 2, 4, 6, 8, 10]"
  putStrLn "Pegando números < 6 com FILTER:"
  print (filter (< 6) listaOrdenada)
  putStrLn "Pegando números < 6 com TAKEWHILE:"
  print (takeWhile (< 6) listaOrdenada)
  putStrLn "➜ Iguais! Em lista ordenada, ambos funcionam igual."
  
  putStrLn "\nLista desordenada: [1, 3, 5, 7, 9, 2, 4]"
  putStrLn "Pegando números < 6 com FILTER (olha TODOS):"
  print (filter (< 6) listaDesordenada)
  putStrLn "Pegando números < 6 com TAKEWHILE (para no primeiro False):"
  print (takeWhile (< 6) listaDesordenada)
  putStrLn "➜ Diferentes! takeWhile parou no 7 e não viu o 2 e 4."
  
  putStrLn "\nCom lista INFINITA [1, 2, 3, ...]:"
  putStrLn "takeWhile (< 10) [1..] termina?"
  print (takeWhile (< 10) [1..] :: [Int])
  putStrLn "➜ SIM! Retorna [1,2,3,4,5,6,7,8,9]"
  
  putStrLn "\ntake 5 (filter even [1..]) termina?"
  print (take 5 (filter even [1..]) :: [Int])
  putStrLn "➜ SIM! Retorna [2,4,6,8,10] porque pedimos só 5"
  
  putStrLn "\n⚠️  filter (< 10) [1..] NUNCA termina!"
  putStrLn "    Porque ele testa 10, 11, 12... para sempre"
  putStrLn "    (não execute isso sem o 'take'!)"
