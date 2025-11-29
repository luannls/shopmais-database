-- =========================================
-- ShopMais - Sistema de Gestão de E-commerce
-- Script DDL: Criação das Tabelas
-- Autor: Luan de Lima Silva
-- Data: 28/11/2025
-- SGBD: MySQL 8.0
-- =========================================

-- Criar o banco de dados
DROP DATABASE IF EXISTS shopmais;
CREATE DATABASE shopmais CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shopmais;

-- =========================================
-- Tabela: CLIENTE
-- Descrição: Cadastro de clientes da loja
-- =========================================
CREATE TABLE CLIENTE (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    endereco VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =========================================
-- Tabela: PRODUTO
-- Descrição: Catálogo de produtos
-- =========================================
CREATE TABLE PRODUTO (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL CHECK (preco >= 0),
    qtd_estoque INT NOT NULL DEFAULT 0 CHECK (qtd_estoque >= 0),
    categoria VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =========================================
-- Tabela: FORNECEDOR
-- Descrição: Cadastro de fornecedores
-- =========================================
CREATE TABLE FORNECEDOR (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    contato VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =========================================
-- Tabela: FORNECIMENTO
-- Descrição: Relacionamento N:N entre Produto e Fornecedor
-- =========================================
CREATE TABLE FORNECIMENTO (
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,
    preco_custo DECIMAL(10, 2),
    PRIMARY KEY (id_fornecedor, id_produto),
    FOREIGN KEY (id_fornecedor) REFERENCES FORNECEDOR(id_fornecedor) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES PRODUTO(id_produto) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================
-- Tabela: PEDIDO
-- Descrição: Registro dos pedidos realizados
-- =========================================
CREATE TABLE PEDIDO (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    valor_total DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (valor_total >= 0),
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente) ON DELETE RESTRICT,
    CHECK (status IN ('pendente', 'confirmado', 'enviado', 'entregue', 'cancelado'))
) ENGINE=InnoDB;

-- =========================================
-- Tabela: ITEM_PEDIDO
-- Descrição: Itens que compõem cada pedido
-- =========================================
CREATE TABLE ITEM_PEDIDO (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10, 2) NOT NULL CHECK (preco_unitario >= 0),
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES PRODUTO(id_produto) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================================
-- Tabela: PAGAMENTO
-- Descrição: Informações de pagamento dos pedidos
-- =========================================
CREATE TABLE PAGAMENTO (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    forma_pagamento VARCHAR(30) NOT NULL,
    valor DECIMAL(10, 2) NOT NULL CHECK (valor >= 0),
    data_pagamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    confirmacao VARCHAR(20) NOT NULL DEFAULT 'pendente',
    id_pedido INT NOT NULL UNIQUE,
    FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido) ON DELETE RESTRICT,
    CHECK (forma_pagamento IN ('cartao_credito', 'cartao_debito', 'pix', 'boleto')),
    CHECK (confirmacao IN ('confirmado', 'pendente', 'recusado'))
) ENGINE=InnoDB;

-- =========================================
-- Índices para otimização de consultas
-- =========================================
CREATE INDEX idx_cliente_email ON CLIENTE(email);
CREATE INDEX idx_produto_categoria ON PRODUTO(categoria);
CREATE INDEX idx_pedido_status ON PEDIDO(status);
CREATE INDEX idx_pedido_cliente ON PEDIDO(id_cliente);
CREATE INDEX idx_item_pedido ON ITEM_PEDIDO(id_pedido);
CREATE INDEX idx_item_produto ON ITEM_PEDIDO(id_produto);

-- =========================================
-- Fim do script DDL
-- =========================================
