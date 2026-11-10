{-
  Interacao.hs
  ATIVIDADE INTERATIVA - Traduzindo consultas para código!
  
  COMO FUNCIONA?
  Vamos ler consultas em português e mostrar o código que faz isso.
  É como traduzir o que queremos para a "linguagem do computador"!
-}

-- Definindo como é um Produto: (nome, categoria, preço, estoque)
type Produto = (String, String, Double, Int)

-- NOSSO CATÁLOGO DE TESTE
catalogo :: [Produto]
catalogo =
  [ ("Mouse", "info", 80, 5)
  , ("Teclado", "info", 150, 0)
  , ("Livro", "papelaria", 60, 3)
  , ("Monitor", "info", 899, 2)
  , ("Caderno", "papelaria", 25, 10)
  , ("Caneta", "papelaria", 3.5, 0)
  , ("Fone de ouvido", "audio", 199, 4)
  , ("Caixa de som", "audio", 350, 0)
  ]

-- Função auxiliar: pega só os nomes dos produtos
pegarNomes :: [Produto] -> [String]
pegarNomes = map (\(nome, _, _, _) -> nome)

-- ===========================================================================
-- CONSULTA 1: "Produtos de papelaria que estão em falta"
-- ===========================================================================
-- Queremos: categoria = "papelaria" E estoque = 0
consultaPapelariaEmFalta :: [Produto] -> [String]
consultaPapelariaEmFalta = pegarNomes . filter (\(_, categoria, _, estoque) -> 
  categoria == "papelaria" && estoque == 0)

-- ===========================================================================
-- CONSULTA 2: "Tudo que custa menos de 100 OU é de áudio"
-- ===========================================================================
-- Queremos: preço < 100 OU categoria = "audio"
consultaBaratoOuAudio :: [Produto] -> [String]
consultaBaratoOuAudio = pegarNomes . filter (\(_, categoria, preco, _) -> 
  preco < 100 || categoria == "audio")

-- ===========================================================================
-- CONSULTA 3: "Produtos que NÃO são de informática e têm estoque"
-- ===========================================================================
-- Queremos: NÃO é "info" E estoque > 0
consultaNaoInfoComEstoque :: [Produto] -> [String]
consultaNaoInfoComEstoque = pegarNomes . filter (\(_, categoria, _, estoque) -> 
  not (categoria == "info") && estoque > 0)

-- ===========================================================================
-- BÔNUS - ENCONTRE O ERRO! 🐛
-- ===========================================================================
-- INTENÇÃO: "Produtos com estoque entre 1 e 5"
-- PROBLEMA: Usamos OU (||) em vez de E (&&)
-- RESULTADO: Aceita TODOS os produtos! Por quê?
-- Porque TODO número é >= 1 OU <= 5 (pense nisso!)
consultaERRADA :: [Produto] -> [String]
consultaERRADA = pegarNomes . filter (\(_, _, _, estoque) -> 
  estoque >= 1 || estoque <= 5)  -- 🐛 ERRO AQUI!

-- A versão CORRETA seria:
consultaCORRETA :: [Produto] -> [String]
consultaCORRETA = pegarNomes . filter (\(_, _, _, estoque) -> 
  estoque >= 1 && estoque <= 5)  -- ✅ CORRETO!

main :: IO ()
main = do
  putStrLn "═══════════════════════════════════════════"
  putStrLn "   CONSULTAS AO CATÁLOGO"
  putStrLn "═══════════════════════════════════════════"
  
  putStrLn "\n📋 CONSULTA 1: Papelaria em falta (estoque = 0)"
  print (consultaPapelariaEmFalta catalogo)
  
  putStrLn "\n💰 CONSULTA 2: Produtos baratos (< R$100) OU de áudio"
  print (consultaBaratoOuAudio catalogo)
  
  putStrLn "\n🔍 CONSULTA 3: Não é informática E tem estoque"
  print (consultaNaoInfoComEstoque catalogo)
  
  putStrLn "\n🐛 BÔNUS - CÓDIGO COM ERRO (deveria pegar estoque 1-5, mas pega TUDO!):"
  print (consultaERRADA catalogo)
  
  putStrLn "\n✅ VERSÃO CORRETA (estoque entre 1 e 5):"
  print (consultaCORRETA catalogo)
