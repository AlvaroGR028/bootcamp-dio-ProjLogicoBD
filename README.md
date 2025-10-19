# Projeto E-commerce - Banco de Dados MySQL

## Descrição
Este projeto consiste em um **banco de dados para um e-commerce**, criado com MySQL. Ele inclui tabelas para gerenciamento de clientes (pessoas físicas e jurídicas), produtos, fornecedores, estoque, pedidos, entregas e pagamentos.  
O objetivo é organizar as informações de forma relacional, permitindo consultas complexas e extração de relatórios relevantes para análise do negócio.

## Estrutura do Banco de Dados

O banco de dados `db_ecommerce` possui as seguintes tabelas:

- **cliente**: Registra os clientes do sistema (pessoa física ou jurídica).  
- **pessoa_fisica**: Armazena dados de clientes pessoas físicas.  
- **pessoa_juridica**: Armazena dados de clientes pessoas jurídicas.  
- **produto**: Informações sobre os produtos disponíveis para venda.  
- **fornecedor**: Informações sobre os fornecedores de produtos.  
- **vendedorTerceiro**: Informações de vendedores terceiros.  
- **disponibilizandoUmProduto**: Relação entre fornecedores e produtos.  
- **estoque**: Localização e identificação dos estoques.  
- **estocarProduto**: Relação entre produtos e estoques, incluindo quantidade.  
- **pedido**: Registro de pedidos realizados pelos clientes.  
- **relacaoProdutoPedido**: Produtos que compõem cada pedido.  
- **entregaDoPedido**: Informações sobre entrega e rastreio dos pedidos.  
- **calculoDoFrete**: Cálculo do valor do frete por pedido.  
- **pagamento**: Informações de pagamentos associados a clientes.

## Scripts

O projeto contém os seguintes scripts:

1. **criar_bd.sql**: Script para criar o banco de dados e todas as tabelas.  
2. **popular_db.sql**: Script para inserir dados de exemplo nas tabelas.  
3. **recuperar_db.sql**: Script com queries de recuperação e análise de dados, incluindo:
   - Consultas simples e filtros (`WHERE`).  
   - Atributos derivados e agregações (`SUM`, `AVG`).  
   - Junções entre tabelas (`JOIN`).  
   - Agrupamentos e filtros em grupo (`GROUP BY`, `HAVING`).  
   - Ordenações (`ORDER BY`).  







