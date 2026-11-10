-- Interacao.hs
-- Atividade rapida com a turma (2-3 min): "traduza a consulta para um predicado".
-- 1) Lemos uma consulta em portugues e a turma dita o predicado (lambda).
-- 2) Antes de executar, a turma PREVE quais produtos aparecem.
-- 3) Rodamos aqui para conferir. As respostas estao no ROTEIRO.md.

type Produto = (String, String, Double, Int)

catalogo :: [Produto]
catalogo =
  [ ("Mouse", "info", 80, 5), ("Teclado", "info", 150, 0)
  , ("Livro", "papelaria", 60, 3), ("Monitor", "info", 899, 2)
  , ("Caderno", "papelaria", 25, 10), ("Caneta", "papelaria", 3.5, 0)
  , ("Fone de ouvido", "audio", 199, 4), ("Caixa de som", "audio", 350, 0) ]

nomes :: [Produto] -> [String]
nomes = map (\(n, _, _, _) -> n)

-- Consulta 1: "produtos de papelaria que estao em falta"
consulta1 :: [Produto] -> [String]
consulta1 = nomes . filter (\(_, c, _, e) -> c == "papelaria" && e == 0)

-- Consulta 2: "tudo que custa menos de 100 OU e de audio"
consulta2 :: [Produto] -> [String]
consulta2 = nomes . filter (\(_, c, p, _) -> p < 100 || c == "audio")

-- Consulta 3 (pegadinha): "produtos que NAO sao de info e tem estoque"
consulta3 :: [Produto] -> [String]
consulta3 = nomes . filter (\(_, c, _, e) -> not (c == "info") && e > 0)

-- Bonus "encontre o erro": a intencao era "estoque entre 1 e 5",
-- mas o predicado usa || em vez de && e aprova TODOS os produtos.
consultaErrada :: [Produto] -> [String]
consultaErrada = nomes . filter (\(_, _, _, e) -> e >= 1 || e <= 5)

main :: IO ()
main = do
  putStrLn "1) papelaria em falta:"
  print (consulta1 catalogo)
  putStrLn "2) menos de 100 ou audio:"
  print (consulta2 catalogo)
  putStrLn "3) nao-info com estoque:"
  print (consulta3 catalogo)
  putStrLn "Bonus) estoque entre 1 e 5 (com bug):"
  print (consultaErrada catalogo)
