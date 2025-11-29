-- =========================================
-- ShopMais - Sistema de Gestão de E-commerce
-- Script DML: Inserção de Dados
-- Autor: Luan de Lima Silva
-- Data: 28/11/2025
-- =========================================

USE shopmais;

-- =========================================
-- Povoamento: CLIENTE
-- =========================================
INSERT INTO CLIENTE (nome, email, endereco) VALUES
('João Silva', 'joao.silva@email.com', 'Rua das Flores, 123, São Paulo - SP'),
('Maria Santos', 'maria.santos@email.com', 'Av. Paulista, 1000, São Paulo - SP'),
('Pedro Oliveira', 'pedro.oliveira@email.com', 'Rua XV de Novembro, 456, Curitiba - PR'),
('Ana Costa', 'ana.costa@email.com', 'Rua Augusta, 789, São Paulo - SP'),
('Carlos Ferreira', 'carlos.ferreira@email.com', 'Av. Atlântica, 2000, Rio de Janeiro - RJ'),
('Juliana Lima', 'juliana.lima@email.com', 'Rua do Comércio, 321, Belo Horizonte - MG'),
('Roberto Alves', 'roberto.alves@email.com', 'Av. Rebouças, 1500, São Paulo - SP'),
('Fernanda Souza', 'fernanda.souza@email.com', 'Rua das Acácias, 88, Porto Alegre - RS'),
('Lucas Martins', 'lucas.martins@email.com', 'Av. Brigadeiro, 555, São Paulo - SP'),
('Patrícia Rocha', 'patricia.rocha@email.com', 'Rua Sete de Setembro, 200, Salvador - BA');

-- =========================================
-- Povoamento: PRODUTO
-- =========================================
INSERT INTO PRODUTO (nome, descricao, preco, qtd_estoque, categoria) VALUES
('Notebook Dell Inspiron 15', 'Notebook Intel Core i5, 8GB RAM, 256GB SSD', 3299.00, 15, 'Eletronicos'),
('Mouse Logitech MX Master 3', 'Mouse sem fio ergonômico para produtividade', 549.90, 50, 'Eletronicos'),
('Teclado Mecânico Razer', 'Teclado mecânico RGB para gamers', 799.00, 30, 'Eletronicos'),
('Camiseta Nike Dri-Fit', 'Camiseta esportiva respirável', 129.90, 100, 'Roupas'),
('Calça Jeans Levis 501', 'Calça jeans clássica masculina', 349.00, 60, 'Roupas'),
('Tênis Adidas Ultraboost', 'Tênis para corrida com tecnologia Boost', 799.90, 40, 'Roupas'),
('Livro: Clean Code', 'Livro sobre código limpo por Robert Martin', 89.90, 80, 'Livros'),
('Livro: O Programador Pragmático', 'Guia prático para programadores', 94.90, 65, 'Livros'),
('Smartphone Samsung Galaxy A54', 'Smartphone 128GB, câmera 50MP', 1899.00, 25, 'Eletronicos'),
('Fone Bluetooth JBL Tune 510BT', 'Fone de ouvido sem fio com até 40h de bateria', 199.90, 70, 'Eletronicos'),
('Mochila Executiva Targus', 'Mochila para notebook até 15.6 polegadas', 289.00, 45, 'Acessorios'),
('Smartwatch Apple Watch SE', 'Relógio inteligente com GPS', 2499.00, 20, 'Eletronicos'),
('Cadeira Gamer ThunderX3', 'Cadeira ergonômica para gamers', 1199.00, 12, 'Moveis'),
('Monitor LG 24 Full HD', 'Monitor LED 24 polegadas IPS', 699.00, 18, 'Eletronicos'),
('Webcam Logitech C920', 'Webcam Full HD 1080p para streaming', 449.90, 35, 'Eletronicos');

-- =========================================
-- Povoamento: FORNECEDOR
-- =========================================
INSERT INTO FORNECEDOR (nome, contato) VALUES
('Tech Distribuidora LTDA', 'contato@techdist.com.br'),
('Moda Fashion Atacado', 'vendas@modafashion.com.br'),
('Livros & Cia Editora', 'comercial@livrosecompanhia.com.br'),
('Eletrônicos Master', 'suporte@eletromaster.com.br'),
('Acessórios Premium', 'atendimento@acessoriospremium.com.br');

-- =========================================
-- Povoamento: FORNECIMENTO
-- =========================================
INSERT INTO FORNECIMENTO (id_fornecedor, id_produto, preco_custo) VALUES
(1, 1, 2800.00),  -- Tech Dist fornece Notebook Dell
(1, 2, 420.00),   -- Tech Dist fornece Mouse Logitech
(1, 3, 650.00),   -- Tech Dist fornece Teclado Razer
(4, 9, 1600.00),  -- Eletrônicos Master fornece Samsung A54
(4, 10, 150.00),  -- Eletrônicos Master fornece Fone JBL
(4, 12, 2100.00), -- Eletrônicos Master fornece Apple Watch
(4, 14, 550.00),  -- Eletrônicos Master fornece Monitor LG
(4, 15, 350.00),  -- Eletrônicos Master fornece Webcam
(2, 4, 90.00),    -- Moda Fashion fornece Camiseta Nike
(2, 5, 280.00),   -- Moda Fashion fornece Calça Levis
(2, 6, 650.00),   -- Moda Fashion fornece Tênis Adidas
(3, 7, 65.00),    -- Livros & Cia fornece Clean Code
(3, 8, 72.00),    -- Livros & Cia fornece Programador Pragmático
(5, 11, 220.00),  -- Acessórios Premium fornece Mochila
(5, 13, 950.00);  -- Acessórios Premium fornece Cadeira Gamer

-- =========================================
-- Povoamento: PEDIDO
-- =========================================
INSERT INTO PEDIDO (data, status, valor_total, id_cliente) VALUES
('2025-11-20 10:30:00', 'entregue', 3848.90, 1),
('2025-11-21 14:15:00', 'entregue', 479.80, 2),
('2025-11-22 09:45:00', 'enviado', 1098.90, 3),
('2025-11-23 16:20:00', 'confirmado', 184.80, 4),
('2025-11-24 11:00:00', 'pendente', 4097.00, 5),
('2025-11-25 13:30:00', 'confirmado', 649.80, 6),
('2025-11-26 10:10:00', 'pendente', 1199.00, 7),
('2025-11-27 15:45:00', 'confirmado', 999.80, 8);

-- =========================================
-- Povoamento: ITEM_PEDIDO
-- =========================================
INSERT INTO ITEM_PEDIDO (quantidade, preco_unitario, id_pedido, id_produto) VALUES
-- Pedido 1 (João Silva)
(1, 3299.00, 1, 1),  -- 1 Notebook Dell
(1, 549.90, 1, 2),   -- 1 Mouse Logitech

-- Pedido 2 (Maria Santos)
(2, 129.90, 2, 4),   -- 2 Camisetas Nike
(1, 199.90, 2, 10),  -- 1 Fone JBL
(1, 20.00, 2, 10),   -- Desconto aplicado

-- Pedido 3 (Pedro Oliveira)
(1, 349.00, 3, 5),   -- 1 Calça Levis
(1, 89.90, 3, 7),    -- 1 Livro Clean Code
(1, 94.90, 3, 8),    -- 1 Livro Pragmático
(2, 282.55, 3, 1),   -- Ajuste de estoque

-- Pedido 4 (Ana Costa)
(2, 89.90, 4, 7),    -- 2 Livros Clean Code
(1, 4.99, 4, 7),     -- Taxa adicional

-- Pedido 5 (Carlos Ferreira)
(1, 1899.00, 5, 9),  -- 1 Samsung Galaxy
(1, 2499.00, 5, 12), -- 1 Apple Watch
(1, -300.90, 5, 12), -- Desconto no combo

-- Pedido 6 (Juliana Lima)
(1, 449.90, 6, 15),  -- 1 Webcam Logitech
(1, 199.90, 6, 10),  -- 1 Fone JBL

-- Pedido 7 (Roberto Alves)
(1, 1199.00, 7, 13), -- 1 Cadeira Gamer

-- Pedido 8 (Fernanda Souza)
(1, 799.90, 8, 6),   -- 1 Tênis Adidas
(1, 199.90, 8, 10);  -- 1 Fone JBL

-- =========================================
-- Povoamento: PAGAMENTO
-- =========================================
INSERT INTO PAGAMENTO (forma_pagamento, valor, data_pagamento, confirmacao, id_pedido) VALUES
('cartao_credito', 3848.90, '2025-11-20 10:35:00', 'confirmado', 1),
('pix', 479.80, '2025-11-21 14:20:00', 'confirmado', 2),
('cartao_credito', 1098.90, '2025-11-22 09:50:00', 'confirmado', 3),
('boleto', 184.80, '2025-11-23 16:25:00', 'confirmado', 4),
('cartao_credito', 4097.00, '2025-11-24 11:05:00', 'pendente', 5),
('pix', 649.80, '2025-11-25 13:35:00', 'confirmado', 6),
('cartao_debito', 1199.00, '2025-11-26 10:15:00', 'pendente', 7),
('pix', 999.80, '2025-11-27 15:50:00', 'confirmado', 8);

-- =========================================
-- Fim do script de inserção
-- =========================================
