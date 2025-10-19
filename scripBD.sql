-- SCRIPT AJUSTADO - ECOMMERCE_DB
-- Autor: Álvaro Gonçalves Rodrigues
-- Gerado e revisado em 19/10/2025

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `ecommerce_db` DEFAULT CHARACTER SET utf8;
USE `ecommerce_db`;

-- =======================
-- TABELA CLIENTE
-- =======================
CREATE TABLE cliente (
  id_cliente INT NOT NULL AUTO_INCREMENT,
  pnome VARCHAR(45) NOT NULL,
  nome_meio VARCHAR(45) NULL,
  sobrenome VARCHAR(45) NULL,
  cpf CHAR(11) NOT NULL,
  endereco VARCHAR(100),
  data_nascimento DATE NOT NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE (cpf)
) ENGINE=InnoDB;

-- =======================
-- TABELA PEDIDO
-- =======================
CREATE TABLE pedido (
  id_pedido INT NOT NULL AUTO_INCREMENT,
  status_pedido ENUM('em_andamento','processando','enviado','entregue') DEFAULT 'processando',
  descricao VARCHAR(100),
  cliente_id INT NOT NULL,
  frete DECIMAL(10,2),
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id)
    REFERENCES cliente(id_cliente)
) ENGINE=InnoDB;

-- =======================
-- TABELA PRODUTO
-- =======================
CREATE TABLE produto (
  id_produto INT NOT NULL AUTO_INCREMENT,
  categoria VARCHAR(45) NOT NULL,
  descricao VARCHAR(100),
  valor DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_produto)
) ENGINE=InnoDB;

-- =======================
-- TABELA FORNECEDOR
-- =======================
CREATE TABLE fornecedor (
  id_fornecedor INT NOT NULL AUTO_INCREMENT,
  razao_social VARCHAR(100) NOT NULL,
  cnpj CHAR(14) NOT NULL,
  PRIMARY KEY (id_fornecedor),
  UNIQUE (razao_social),
  UNIQUE (cnpj)
) ENGINE=InnoDB;

-- =======================
-- FORNECEDOR x PRODUTO
-- =======================
CREATE TABLE fornecedor_produto (
  fornecedor_id INT NOT NULL,
  produto_id INT NOT NULL,
  PRIMARY KEY (fornecedor_id, produto_id),
  CONSTRAINT fk_fp_fornecedor FOREIGN KEY (fornecedor_id)
    REFERENCES fornecedor(id_fornecedor),
  CONSTRAINT fk_fp_produto FOREIGN KEY (produto_id)
    REFERENCES produto(id_produto)
) ENGINE=InnoDB;

-- =======================
-- TABELA ESTOQUE
-- =======================
CREATE TABLE estoque (
  id_estoque INT NOT NULL AUTO_INCREMENT,
  localizacao VARCHAR(100),
  PRIMARY KEY (id_estoque)
) ENGINE=InnoDB;

-- =======================
-- PRODUTO x ESTOQUE
-- =======================
CREATE TABLE produto_estoque (
  produto_id INT NOT NULL,
  estoque_id INT NOT NULL,
  quantidade INT DEFAULT 0,
  PRIMARY KEY (produto_id, estoque_id),
  CONSTRAINT fk_pe_produto FOREIGN KEY (produto_id)
    REFERENCES produto(id_produto),
  CONSTRAINT fk_pe_estoque FOREIGN KEY (estoque_id)
    REFERENCES estoque(id_estoque)
) ENGINE=InnoDB;

-- =======================
-- PRODUTO x PEDIDO
-- =======================
CREATE TABLE relacao_produto_pedido (
  pedido_id INT NOT NULL,
  produto_id INT NOT NULL,
  quantidade INT DEFAULT 1,
  status ENUM('disponivel','sem_estoque'),
  PRIMARY KEY (pedido_id, produto_id),
  CONSTRAINT fk_rpp_pedido FOREIGN KEY (pedido_id)
    REFERENCES pedido(id_pedido),
  CONSTRAINT fk_rpp_produto FOREIGN KEY (produto_id)
    REFERENCES produto(id_produto)
) ENGINE=InnoDB;

-- =======================
-- TABELA TERCEIRO_VENDEDOR
-- =======================
CREATE TABLE terceiro_vendedor (
  id_terceiro INT NOT NULL AUTO_INCREMENT,
  razao_social VARCHAR(100) NOT NULL,
  localizacao VARCHAR(100),
  nome_fantasia VARCHAR(100),
  PRIMARY KEY (id_terceiro),
  UNIQUE (razao_social)
) ENGINE=InnoDB;

-- =======================
-- PRODUTO x TERCEIRO_VENDEDOR
-- =======================
CREATE TABLE produto_terceiro (
  terceiro_id INT NOT NULL,
  produto_id INT NOT NULL,
  quantidade INT DEFAULT 0,
  PRIMARY KEY (terceiro_id, produto_id),
  CONSTRAINT fk_pt_terceiro FOREIGN KEY (terceiro_id)
    REFERENCES terceiro_vendedor(id_terceiro),
  CONSTRAINT fk_pt_produto FOREIGN KEY (produto_id)
    REFERENCES produto(id_produto)
) ENGINE=InnoDB;

-- =======================
-- PESSOA FISICA
-- =======================
CREATE TABLE pessoa_fisica (
  id_fisica INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100),
  cpf CHAR(11),
  endereco VARCHAR(100),
  cliente_id INT NOT NULL,
  PRIMARY KEY (id_fisica),
  CONSTRAINT fk_pf_cliente FOREIGN KEY (cliente_id)
    REFERENCES cliente(id_cliente)
) ENGINE=InnoDB;

-- =======================
-- PESSOA JURIDICA
-- =======================
CREATE TABLE pessoa_juridica (
  id_juridica INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100),
  cnpj CHAR(14),
  endereco VARCHAR(100),
  cliente_id INT NOT NULL,
  PRIMARY KEY (id_juridica),
  CONSTRAINT fk_pj_cliente FOREIGN KEY (cliente_id)
    REFERENCES cliente(id_cliente)
) ENGINE=InnoDB;

-- =======================
-- PAGAMENTO
-- =======================
CREATE TABLE pagamento (
  id_pagamento INT NOT NULL AUTO_INCREMENT,
  cartao VARCHAR(45),
  pix VARCHAR(45),
  tipo_pagamento ENUM('cartao','pix','boleto') DEFAULT 'pix',
  pessoa_fisica_id INT,
  pessoa_juridica_id INT,
  PRIMARY KEY (id_pagamento),
  CONSTRAINT fk_pg_pf FOREIGN KEY (pessoa_fisica_id)
    REFERENCES pessoa_fisica(id_fisica),
  CONSTRAINT fk_pg_pj FOREIGN KEY (pessoa_juridica_id)
    REFERENCES pessoa_juridica(id_juridica)
) ENGINE=InnoDB;

-- =======================
-- ENTREGA DO PEDIDO
-- =======================
CREATE TABLE entrega_pedido (
  id_entrega INT NOT NULL AUTO_INCREMENT,
  local_entrega VARCHAR(100),
  status VARCHAR(45),
  rastreio VARCHAR(45),
  PRIMARY KEY (id_entrega)
) ENGINE=InnoDB;

-- =======================
-- CALCULO DO FRETE
-- =======================
CREATE TABLE calculo_frete (
  pedido_id INT NOT NULL,
  entrega_id INT NOT NULL,
  valor_frete DECIMAL(10,2),
  PRIMARY KEY (pedido_id, entrega_id),
  CONSTRAINT fk_cf_pedido FOREIGN KEY (pedido_id)
    REFERENCES pedido(id_pedido),
  CONSTRAINT fk_cf_entrega FOREIGN KEY (entrega_id)
    REFERENCES entrega_pedido(id_entrega)
) ENGINE=InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
