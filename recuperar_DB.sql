USE `db_ecommerce`;

-- =========================
-- Consultas Simples
-- =========================
SELECT Categoria, Descrição FROM db_ecommerce.produto;

SELECT PNome AS Nome, Sobrenome FROM db_ecommerce.pessoa_fisica;

-- =========================
-- Filtros com WHERE
-- =========================
SELECT Categoria, Descrição, Valor FROM db_ecommerce.produto WHERE Categoria ='Alimentação';

SELECT Categoria, Descrição, Valor FROM db_ecommerce.produto WHERE Valor >= 5;

-- =========================
-- Atributos derivados (Valor total do estoque de cada produto)
-- =========================
SELECT p.idProduto, p.Descrição, e.Quantidade, (p.Valor * e.Quantidade) AS ValorTotalEstoque
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto;

-- =========================
-- Valor total do estoque agrupado por categoria
-- =========================
SELECT p.Categoria, SUM(p.Valor * e.Quantidade) AS ValorTotalPorCategoria
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto
GROUP BY p.Categoria;

-- =========================
-- Valor total do estoque para produtos com valor unitário acima de 10
-- =========================
SELECT p.idProduto, p.Descrição, e.Quantidade, (p.Valor * e.Quantidade) AS ValorTotalEstoque
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto
WHERE p.Valor > 10;

-- =========================
-- Ordenação dos dados
-- =========================
SELECT Categoria, Descrição, Valor FROM db_ecommerce.produto ORDER BY Valor DESC;

SELECT Categoria, Descrição, Valor FROM db_ecommerce.produto ORDER BY Descrição ASC;

SELECT PNome, Sobrenome, datadenascimento FROM db_ecommerce.pessoa_fisica ORDER BY datadenascimento DESC;

-- =========================
-- Filtros com HAVING
-- =========================
SELECT p.idProduto, p.Descrição, SUM(e.Quantidade) AS EstoqueTotal
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto
GROUP BY p.idProduto, p.Descrição
HAVING SUM(e.Quantidade) > 10;

SELECT p.Categoria, SUM(p.Valor * e.Quantidade) AS ValorTotalEstoque
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto
GROUP BY p.Categoria
HAVING SUM(p.Valor * e.Quantidade) > 100;

SELECT p.idProduto, p.Descrição, AVG(e.Quantidade) AS MediaEstoque
FROM db_ecommerce.produto p
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto
GROUP BY p.idProduto, p.Descrição
HAVING AVG(e.Quantidade) > 10;

-- =========================
-- Junções entre tabelas
-- =========================
-- Pedidos com nome do cliente pessoa física
SELECT ped.idPedido, ped.Descrição, cli.idCliente, pf.PNome AS NomeCliente
FROM db_ecommerce.pedido ped
JOIN db_ecommerce.cliente cli ON ped.Cliente_idCliente = cli.idCliente
LEFT JOIN db_ecommerce.pessoa_fisica pf ON cli.idCliente = pf.Cliente_idCliente;

-- Pedidos com nome do cliente pessoa jurídica
SELECT ped.idPedido, ped.Descrição, cli.idCliente, pj.Nome AS NomeCliente
FROM db_ecommerce.pedido ped
JOIN db_ecommerce.cliente cli ON ped.Cliente_idCliente = cli.idCliente
LEFT JOIN db_ecommerce.pessoa_juridica pj ON cli.idCliente = pj.Cliente_idCliente;

-- Pedidos, nome do cliente e status do pedido
SELECT ped.idPedido, ped.Descrição, ped.Status_do_pedido, cli.idCliente, pf.PNome AS NomeCliente
FROM db_ecommerce.pedido ped
JOIN db_ecommerce.cliente cli ON ped.Cliente_idCliente = cli.idCliente
LEFT JOIN db_ecommerce.pessoa_fisica pf ON cli.idCliente = pf.Cliente_idCliente;

-- Produto, fornecedor e estoque
SELECT p.Descrição AS Produto, f.RazaoSocial AS Fornecedor, e.Quantidade AS Estoque
FROM db_ecommerce.produto p
JOIN db_ecommerce.disponibilizandoUmProduto dp ON p.idProduto = dp.Produto_idProduto
JOIN db_ecommerce.fornecedor f ON dp.Fornecedor_idFornecedor = f.idFornecedor
JOIN db_ecommerce.estocarProduto e ON p.idProduto = e.Produto_idProduto;

-- =========================
-- Perguntas úteis
-- =========================
-- Quantos pedidos cada cliente pessoa física fez?
SELECT cli.idCliente, pf.PNome AS NomeCliente, COUNT(ped.idPedido) AS TotalPedidos
FROM db_ecommerce.cliente cli
LEFT JOIN db_ecommerce.pedido ped ON cli.idCliente = ped.Cliente_idCliente
LEFT JOIN db_ecommerce.pessoa_fisica pf ON cli.idCliente = pf.Cliente_idCliente
GROUP BY cli.idCliente, pf.PNome;

-- Quantos pedidos cada cliente pessoa jurídica fez?
SELECT cli.idCliente, pj.Nome AS NomeCliente, COUNT(ped.idPedido) AS TotalPedidos
FROM db_ecommerce.cliente cli
LEFT JOIN db_ecommerce.pedido ped ON cli.idCliente = ped.Cliente_idCliente
LEFT JOIN db_ecommerce.pessoa_juridica pj ON cli.idCliente = pj.Cliente_idCliente
GROUP BY cli.idCliente, pj.Nome;

-- Algum vendedor também é fornecedor?
SELECT v.idVendedorTerceiro, v.RazaoSocial
FROM db_ecommerce.vendedorTerceiro v
INNER JOIN db_ecommerce.fornecedor f ON v.CNPJ = f.CNPJ;

-- Relação completa: produtos, fornecedores e estoques
SELECT p.idProduto, p.Descrição, f.idFornecedor, f.RazaoSocial, e.idEstoque, e.Local, ep.Quantidade
FROM db_ecommerce.produto p
JOIN db_ecommerce.disponibilizandoUmProduto dp ON p.idProduto = dp.Produto_idProduto
JOIN db_ecommerce.fornecedor f ON dp.Fornecedor_idFornecedor = f.idFornecedor
JOIN db_ecommerce.estocarProduto ep ON p.idProduto = ep.Produto_idProduto
JOIN db_ecommerce.estoque e ON ep.Estoque_idEstoque = e.idEstoque;

-- Relação de nomes dos fornecedores e produtos
SELECT f.RazaoSocial AS NomeFornecedor, p.Descrição AS NomeProduto
FROM db_ecommerce.fornecedor f
JOIN db_ecommerce.disponibilizandoUmProduto dp ON f.idFornecedor = dp.Fornecedor_idFornecedor
JOIN db_ecommerce.produto p ON dp.Produto_idProduto = p.idProduto;
