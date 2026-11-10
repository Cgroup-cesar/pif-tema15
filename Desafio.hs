-- Desafio.hs
-- Tema 15: desafio investigativo
--  (a) Como combinar dois criterios sem escrever uma funcao nova para cada
--      combinacao?  -> funcoes que recebem predicados e devolvem predicados.
--  (b) filter p (filter q xs)  x  um unico filter.
--  (c) filter x takeWhile, em lista ordenada e em [1..].

type Produto = (String, String, Double, Int)

catalogo :: [Produto]
catalogo =
  [ ("Mouse", "info", 80, 5), ("Teclado", "info", 150, 0)
  , ("Livro", "papelaria", 60, 3), ("Monitor", "info", 899, 2)
  , ("Caderno", "papelaria", 25, 10), ("Fone de ouvido", "audio", 199, 4) ]

-- Predicados "de fabrica": recebem um parametro e DEVOLVEM um predicado.
daCategoria :: String -> Produto -> Bool
daCategoria c (_, c', _, _) = c' == c

precoAte :: Double -> Produto -> Bool
precoAte m (_, _, p, _) = p <= m

temEstoque :: Produto -> Bool
temEstoque (_, _, _, e) = e > 0

-- (a) Combinadores de predicados: dois predicados viram um so.
ambos :: (a -> Bool) -> (a -> Bool) -> (a -> Bool)
ambos p q = \x -> p x && q x

algum :: (a -> Bool) -> (a -> Bool) -> (a -> Bool)
algum p q = \x -> p x || q x

nao :: (a -> Bool) -> (a -> Bool)
nao p = \x -> not (p x)

-- Generalizacao: uma lista qualquer de criterios, todos obrigatorios.
todos :: [a -> Bool] -> (a -> Bool)
todos ps = \x -> and [ p x | p <- ps ]

nome :: Produto -> String
nome (n, _, _, _) = n

main :: IO ()
main = do
  putStrLn "== (a) Combinando criterios =="
  print (map nome (filter (daCategoria "info" `ambos` precoAte 200) catalogo))
  print (map nome (filter (daCategoria "audio" `algum` daCategoria "papelaria") catalogo))
  print (map nome (filter (nao temEstoque) catalogo))
  print (map nome (filter (todos [daCategoria "info", precoAte 1000, temEstoque]) catalogo))
  -- O mesmo com lambda direto, sem combinador:
  print (map nome (filter (\(_, c, p, _) -> c == "info" && p <= 200) catalogo))

  putStrLn "\n== (b) Dois filters encadeados x um filter so =="
  let xs = [1 .. 30] :: [Int]
      doisFilters = filter (> 10) (filter even xs)
      umFilter    = filter (\x -> even x && x > 10) xs
  print doisFilters
  print umFilter
  print (doisFilters == umFilter)                       -- True
  -- A ordem muda o numero de testes, nao o resultado:
  putStrLn ("testes com even primeiro: " ++ show (length xs + length (filter even xs)))
  putStrLn ("testes com (>10) primeiro: " ++ show (length xs + length (filter (> 10) xs)))

  putStrLn "\n== (c) filter x takeWhile =="
  let ordenada    = [1, 2, 4, 6, 8, 10] :: [Int]
      desordenada = [1, 3, 5, 7, 9, 2, 4] :: [Int]
  print (filter    (< 6) ordenada)                      -- [1,2,4]  iguais em lista
  print (takeWhile (< 6) ordenada)                      -- [1,2,4]  ordenada
  print (filter    (< 6) desordenada)                   -- [1,3,5,2,4] olha TODOS
  print (takeWhile (< 6) desordenada)                   -- [1,3,5]  para no 1o False
  print (takeWhile (< 10) [1 ..] :: [Int])              -- termina: [1..9]
  print (take 5 (filter even [1 ..]) :: [Int])          -- termina: so pede 5 itens
  -- print (filter (< 10) [1 ..])  -- NAO termina: imprime [1..9] e fica testando
  --                                  10, 11, 12, ... para sempre (ver SINTESE.md)
