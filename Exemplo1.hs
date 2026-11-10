{- 
  Exemplo1.hs
  Entendendo o que é filter e como ele funciona
  
  O QUE É FILTER?
  Filter é uma função que "filtra" uma lista, deixando só os elementos que você quer.
  É como um filtro de café: só passa o que atende uma condição!
-}

-- PREDICADO: é uma função que responde "sim" ou "não" (True ou False)
-- Exemplo: essa função verifica se um número é par
numeroPar :: Int -> Bool
numeroPar numero = numero `mod` 2 == 0

-- Outro exemplo: verifica se um número é positivo
numeroPositivo :: Int -> Bool
numeroPositivo numero = numero > 0

-- COMO FILTER FUNCIONA POR DENTRO?
-- Vamos criar nossa própria versão para entender!
meuFiltro :: (a -> Bool) -> [a] -> [a]
meuFiltro _ [] = []  -- Se a lista estiver vazia, retorna vazia
meuFiltro funcao (primeiro:resto)
  | funcao primeiro = primeiro : meuFiltro funcao resto  -- Se passou no teste, mantém
  | otherwise = meuFiltro funcao resto                   -- Se não passou, ignora

main :: IO ()
main = do
  putStrLn "=== ENTENDENDO FILTER ==="
  putStrLn ""
  
  putStrLn "1) Filtrando números pares de 1 até 10:"
  print (filter numeroPar [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  
  putStrLn "\n2) Filtrando números positivos:"
  print (filter numeroPositivo [-3, 5, 0, 8, -1])
  
  putStrLn "\n3) Nosso filtro funciona igual:"
  print (meuFiltro numeroPar [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  
  putStrLn "\n=== FUNÇÕES ANÔNIMAS (lambdas) ==="
  putStrLn "Às vezes não queremos criar uma função com nome, só usar uma vez!"
  putStrLn ""
  
  putStrLn "4) Números maiores que 3:"
  print (filter (\numero -> numero > 3) [1, 2, 3, 4, 5, 6])
  
  putStrLn "\n5) Removendo espaços de um texto:"
  print (filter (\letra -> letra /= ' ') "a b c")
  
  putStrLn "\n6) Pegando só letras maiúsculas:"
  print (filter (\letra -> letra >= 'A' && letra <= 'Z') "Programacao Imperativa e Funcional")
  
  putStrLn "\n=== COMBINANDO CONDIÇÕES ==="
  putStrLn ""
  
  putStrLn "7) Pares E maiores que 4 (usa &&):"
  print (filter (\n -> numeroPar n && n > 4) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  
  putStrLn "\n8) Menores que 3 OU maiores que 8 (usa ||):"
  print (filter (\n -> n < 3 || n > 8) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  
  putStrLn "\n9) Números ímpares (usando NOT):"
  print (filter (not . numeroPar) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
  
  putStrLn "\n=== FILTER + MAP: selecionando e transformando ==="
  putStrLn "Primeiro filtra os pares, depois multiplica por 2:"
  print (map (* 2) (filter numeroPar [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]))
  
  putStrLn "\n=== CASOS ESPECIAIS ==="
  putStrLn ""
  
  putStrLn "10) Filtrar lista vazia:"
  print (filter numeroPar [])
  
  putStrLn "\n11) Nenhum elemento passa (todos False):"
  print (filter (const False) [1, 2, 3])
  
  putStrLn "\n12) Todos passam (todos True):"
  print (filter (const True) [1, 2, 3])
