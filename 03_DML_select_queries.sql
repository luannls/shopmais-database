-- =========================================
-- ShopMais - Sistema de Gestão de E-commerce
-- Script DML: Consultas SELECT
-- Autor: Luan de Lima Silva
-- Data: 28/11/2025
-- =========================================

USE shopmais;

-- =========================================
-- CONSULTA 1: Listar todos os clientes ordenados por nome
-- =========================================
SELECT 
    id_cliente,
    nome,
    email,
    endereco
FROM CLIENTE
ORDER BY nome ASC;

-- =========================================
-- CONSULTA 2: Produtos com estoque baixo (menos de 20 unidades)
-- =========================================
SELECT 
    id_produto,
    nome,
    categoria,
    preco,
    qtd_estoque
FROM PRODUTO
WHERE qtd_estoque < 20
ORDER BY qtd_estoque ASC;

-- =========================================
-- CONSULTA 3: Pedidos realizados nos últimos 7 dias com status
-- =========================================
SELECT 
    p.id_pedido,
    c.nome AS cliente,
    p.data,
    p.status,
    p.valor_total
FROM PEDIDO p
INNER JOIN CLIENTE c ON p.id_cliente = c.id_cliente
WHERE p.data >= DATE_SUB(NOW(), INTERVAL 7 DAY)
ORDER BY p.data DESC;

-- =========================================
-- CONSULTA 4: Detalhamento completo de um pedido específico (JOIN múltiplo)
-- =========================================
SELECT 
    ped.id_pedido,
    cli.nome AS cliente,
    cli.email,
    ped.data,
    ped.status,
    prod.nome AS produto,
    item.quantidade,
    item.preco_unitario,
    (item.quantidade * item.preco_unitario) AS subtotal,
    pag.forma_pagamento,
    pag.confirmacao AS status_pagamento
FROM PEDIDO ped
INNER JOIN CLIENTE cli ON ped.id_cliente = cli.id_cliente
INNER JOIN ITEM_PEDIDO item ON ped.id_pedido = item.id_pedido
INNER JOIN PRODUTO prod ON item.id_produto = prod.id_produto
LEFT JOIN PAGAMENTO pag ON ped.id_pedido = pag.id_pedido
WHERE ped.id_pedido = 1
ORDER BY item.id_item;

-- =========================================
-- CONSULTA 5: Produtos mais vendidos (TOP 5)
-- =========================================
SELECT 
    p.id_produto,
    p.nome,
    p.categoria,
    SUM(ip.quantidade) AS total_vendido,
    SUM(ip.quantidade * ip.preco_unitario) AS receita_total
FROM PRODUTO p
INNER JOIN ITEM_PEDIDO ip ON p.id_produto = ip.id_produto
GROUP BY p.id_produto, p.nome, p.categoria
ORDER BY total_vendido DESC
LIMIT 5;

-- =========================================
-- CONSULTA 6: Relatório de pagamentos por forma de pagamento
-- =========================================
SELECT 
    forma_pagamento,
    COUNT(*) AS total_transacoes,
    SUM(valor) AS valor_total,
    AVG(valor) AS ticket_medio
FROM PAGAMENTO
WHERE confirmacao = 'confirmado'
GROUP BY forma_pagamento
ORDER BY valor_total DESC;

-- =========================================
-- CONSULTA 7: Fornecedores e seus produtos (com preço de custo)
-- =========================================
SELECT 
    f.nome AS fornecedor,
    f.contato,
    p.nome AS produto,
    p.categoria,
    forn.preco_custo,
    p.preco AS preco_venda,
    (p.preco - forn.preco_custo) AS margem_lucro
FROM FORNECEDOR f
INNER JOIN FORNECIMENTO forn ON f.id_fornecedor = forn.id_fornecedor
INNER JOIN PRODUTO p ON forn.id_produto = p.id_produto
ORDER BY f.nome, p.nome;

-- =========================================
-- Fim das consultas SELECT
-- =========================================
