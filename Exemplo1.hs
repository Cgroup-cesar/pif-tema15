-- Exemplo1.hs
-- Tema 15: A funcao filter
-- Exemplo conceitual: o que e um predicado e como filter funciona por dentro.

-- Um PREDICADO e qualquer funcao que devolve Bool.
ehPar :: Int -> Bool
ehPar n = n `mod` 2 == 0

ehPositivo :: Int -> Bool
ehPositivo n = n > 0

-- Definicao recursiva de filter (igual a do Prelude, com outro nome).
-- Para cada elemento: se o predicado aprova, ele fica; senao, e descartado.
filtrar :: (a -> Bool) -> [a] -> [a]
filtrar _ [] = []
filtrar p (x:xs)
  | p x       = x : filtrar p xs
  | otherwise = filtrar p xs

main :: IO ()
main = do
  putStrLn "== filter recebe um predicado e uma lista =="
  print (filter ehPar [1 .. 10])                    -- [2,4,6,8,10]
  print (filter ehPositivo [-3, 5, 0, 8, -1])       -- [5,8]
  print (filtrar ehPar [1 .. 10])                   -- igual ao filter

  putStrLn "\n== Predicados anonimos (lambdas) e secoes =="
  print (filter (\n -> n > 3) [1 .. 6 :: Int])      -- [4,5,6]
  print (filter (> 3) [1 .. 6 :: Int])              -- mesma coisa, com secao
  print (filter (/= ' ') "a b c")                   -- "abc"  (String e [Char])
  print (filter (\c -> c >= 'A' && c <= 'Z') "Programacao Imperativa e Funcional")  -- "PIF"

  putStrLn "\n== Combinando criterios com &&, || e not =="
  print (filter (\n -> ehPar n && n > 4) [1 .. 10 :: Int])     -- [6,8,10]
  print (filter (\n -> n < 3 || n > 8) [1 .. 10 :: Int])       -- [1,2,9,10]
  print (filter (not . ehPar) [1 .. 10])                        -- [1,3,5,7,9]

  putStrLn "\n== filter + map: selecionar e depois transformar =="
  print (map (* 2) (filter ehPar [1 .. 10]))        -- [4,8,12,16,20]

  putStrLn "\n== Casos limite =="
  print (filter ehPar [])                           -- []
  print (filter (const False) [1, 2, 3 :: Int])     -- []
  print (filter (const True)  [1, 2, 3 :: Int])     -- [1,2,3]
