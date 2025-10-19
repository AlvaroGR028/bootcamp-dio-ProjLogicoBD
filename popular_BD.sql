-- ==============================================
-- SCRIPT DE POPULAÇÃO DO BANCO DE DADOS
-- Projeto: E-commerce
-- Banco: db_ecommerce
-- Descrição: Insere dados de exemplo nas tabelas
-- ==============================================

USE `db_ecommerce`;

-- -----------------------------------------------------
-- Clientes (IDs 1 a 20 para pessoas físicas, 21 a 40 para pessoas jurídicas)
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`cliente` (`idCliente`) VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40);

-- -----------------------------------------------------
-- Pessoas Físicas
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`pessoa_fisica` 
(`idPessoa_Fisica`, `PNome`, `NomeDoMeio`, `Sobrenome`, `CPF`, `Endereço`, `datadenascimento`, `Cliente_idCliente`) VALUES
(1, 'João', 'A', 'Silva', '12345678901', 'Rua 1', '1990-01-01', 1),
(2, 'Maria', 'B', 'Souza', '23456789012', 'Rua 2', '1985-02-02', 2),
(3, 'Carlos', 'C', 'Oliveira', '34567890123', 'Rua 3', '1978-03-03', 3),
(4, 'Ana', 'D', 'Costa', '45678901234', 'Rua 4', '1992-04-04', 4),
(5, 'Pedro', 'E', 'Santos', '56789012345', 'Rua 5', '1980-05-05', 5),
(6, 'Fernanda', 'F', 'Ribeiro', '67890123456', 'Rua 6', '1995-06-06', 6),
(7, 'Lucas', 'G', 'Martins', '78901234567', 'Rua 7', '1988-07-07', 7),
(8, 'Juliana', 'H', 'Barros', '89012345678', 'Rua 8', '1993-08-08', 8),
(9, 'Rafael', 'I', 'Pereira', '90123456789', 'Rua 9', '1982-09-09', 9),
(10, 'Patrícia', 'J', 'Almeida', '01234567890', 'Rua 10', '1991-10-10', 10);

-- -----------------------------------------------------
-- Pessoas Jurídicas
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`pessoa_juridica` 
(`idPessoa_Juridica`, `Nome`, `CNPJ`, `Endereço`, `Cliente_idCliente`) VALUES
(1, 'Empresa A', '12345678000101', 'Av. 1', 21),
(2, 'Empresa B', '22345678000102', 'Av. 2', 22),
(3, 'Empresa C', '32345678000103', 'Av. 3', 23),
(4, 'Empresa D', '42345678000104', 'Av. 4', 24),
(5, 'Empresa E', '52345678000105', 'Av. 5', 25),
(6, 'Empresa F', '62345678000106', 'Av. 6', 26),
(7, 'Empresa G', '72345678000107', 'Av. 7', 27),
(8, 'Empresa H', '82345678000108', 'Av. 8', 28),
(9, 'Empresa I', '92345678000109', 'Av. 9', 29),
(10, 'Empresa J', '10345678000110', 'Av. 10', 30);

-- -----------------------------------------------------
-- Produtos
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`produto` (`idProduto`, `Categoria`, `Descrição`, `Valor`) VALUES
(1, 'Alimentação', 'Arroz 1kg', 7),
(2, 'Alimentação', 'Feijão 1kg', 8),
(3, 'Alimentação', 'Macarrão 500g', 5),
(4, 'Alimentação', 'Óleo de soja 900ml', 9),
(5, 'Alimentação', 'Açúcar 1kg', 6),
(6, 'Alimentação', 'Sal 1kg', 3),
(7, 'Alimentação', 'Farinha de trigo 1kg', 7),
(8, 'Alimentação', 'Café 500g', 15),
(9, 'Alimentação', 'Leite 1L', 6),
(10, 'Alimentação', 'Biscoito 400g', 4);

-- -----------------------------------------------------
-- Fornecedores
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`fornecedor` (`idFornecedor`, `RazaoSocial`, `CNPJ`) VALUES
(1, 'Fornecedor A', '11111111000101'),
(2, 'Fornecedor B', '22222222000102'),
(3, 'Fornecedor C', '33333333000103'),
(4, 'Fornecedor D', '44444444000104'),
(5, 'Fornecedor E', '55555555000105');

-- -----------------------------------------------------
-- Estoque
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`estoque` (`idEstoque`, `Local`) VALUES
(1, 'Depósito 1'), (2, 'Depósito 2'), (3, 'Depósito 3'), (4, 'Depósito 4'), (5, 'Depósito 5');

-- -----------------------------------------------------
-- Estocar produtos
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`estocarproduto` (`Produto_idProduto`, `Estoque_idEstoque`, `Quantidade`) VALUES
(1, 1, 10),
(2, 2, 15),
(3, 3, 20),
(4, 4, 12),
(5, 5, 8);

-- -----------------------------------------------------
-- Disponibilizar produtos por fornecedor
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`disponibilizandoUmProduto` (`Fornecedor_idFornecedor`, `Produto_idProduto`) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7),
(4, 8),
(5, 9),
(5, 10);

-- -----------------------------------------------------
-- Pedidos
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`pedido` (`idPedido`, `Status_do_pedido`, `Descrição`, `Cliente_idCliente`) VALUES
(1, 'Em andamento', 'Pedido de arroz e feijão', 1),
(2, 'Processando', 'Pedido de café e leite', 2),
(3, 'Enviado', 'Pedido de biscoito e açúcar', 3),
(4, 'Entregue', 'Pedido de óleo e farinha', 4),
(5, 'Em andamento', 'Pedido de presunto e queijo', 5);

-- -----------------------------------------------------
-- Relação Produto x Pedido
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`relacaoProdutoPedido` (`Produto_idProduto`, `Pedido_idPedido`, `Quantidade`) VALUES
(1, 1, 2),
(2, 1, 3),
(8, 2, 1),
(9, 2, 2),
(10, 3, 5);

-- -----------------------------------------------------
-- Vendedor Terceiro
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`vendedorTerceiro` (`idVendedorTerceiro`, `RazaoSocial`, `Local`, `CNPJ`) VALUES
(1, 'Vendedor A', 'Cidade A', '11111111000101'),
(2, 'Vendedor B', 'Cidade B', '22222222000102');

-- -----------------------------------------------------
-- Produtos por Vendedor
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`vendaPorTerceiro` (`Produto_idProduto`, `Vendedor-Terceiro_idVendedor-Terceiro`, `Quantidade`) VALUES
(1, 1, 10),
(2, 1, 20),
(3, 2, 15),
(4, 2, 12);

-- -----------------------------------------------------
-- Pagamentos (exemplo)
-- -----------------------------------------------------
INSERT INTO `db_ecommerce`.`pagamento` (`idPagamento`, `Cartão`, `Pix`, `Pessoa Juridica_idPessoa Juridica`, `Pessoa Física_idPessoa Física`) VALUES
(1, '1234-5678-9012-3456', 'joao@pix.com', 1, 1),
(2, '2345-6789-0123-4567', 'maria@pix.com', 2, 2);
