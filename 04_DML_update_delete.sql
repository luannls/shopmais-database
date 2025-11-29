-- =========================================
-- ShopMais - Sistema de Gestão de E-commerce
-- Script DML: Comandos UPDATE e DELETE
-- Autor: Luan de Lima Silva
-- Data: 28/11/2025
-- =========================================

USE shopmais;

-- =========================================
-- COMANDOS UPDATE
-- =========================================

-- UPDATE 1: Atualizar status de pedido para 'entregue'
UPDATE PEDIDO
SET status = 'entregue'
WHERE id_pedido = 3 AND status = 'enviado';

-- Verificar o resultado
SELECT id_pedido, status, data FROM PEDIDO WHERE id_pedido = 3;

-- UPDATE 2: Aumentar o estoque de produtos da categoria 'Eletronicos' em 10%
UPDATE PRODUTO
SET qtd_estoque = qtd_estoque + (qtd_estoque * 0.10)
WHERE categoria = 'Eletronicos';

-- Verificar o resultado
SELECT nome, categoria, qtd_estoque FROM PRODUTO WHERE categoria = 'Eletronicos';

-- UPDATE 3: Corrigir email de um cliente específico
UPDATE CLIENTE
SET email = 'joao.silva.novo@email.com'
WHERE id_cliente = 1;

-- Verificar o resultado
SELECT id_cliente, nome, email FROM CLIENTE WHERE id_cliente = 1;

-- UPDATE 4: Aplicar desconto de 15% em produtos da categoria 'Livros'
UPDATE PRODUTO
SET preco = preco * 0.85
WHERE categoria = 'Livros';

-- Verificar o resultado
SELECT nome, categoria, preco FROM PRODUTO WHERE categoria = 'Livros';

-- UPDATE 5: Confirmar pagamento pendente
UPDATE PAGAMENTO
SET confirmacao = 'confirmado'
WHERE id_pagamento = 5 AND confirmacao = 'pendente';

-- Verificar o resultado
SELECT id_pagamento, forma_pagamento, confirmacao FROM PAGAMENTO WHERE id_pagamento = 5;

-- =========================================
-- COMANDOS DELETE
-- =========================================

-- DELETE 1: Remover fornecimento de um produto descontinuado
-- (Primeiro verificar se existe)
SELECT * FROM FORNECIMENTO WHERE id_produto = 15 AND id_fornecedor = 4;

DELETE FROM FORNECIMENTO
WHERE id_produto = 15 AND id_fornecedor = 4;

-- Verificar remoção
SELECT * FROM FORNECIMENTO WHERE id_produto = 15;

-- DELETE 2: Excluir itens de pedido cancelado (antes de excluir o pedido)
-- Criar um pedido de teste para exclusão
INSERT INTO PEDIDO (data, status, valor_total, id_cliente) 
VALUES ('2025-11-28 10:00:00', 'cancelado', 0.00, 10);

SET @id_pedido_teste = LAST_INSERT_ID();

DELETE FROM ITEM_PEDIDO
WHERE id_pedido = @id_pedido_teste;

-- Verificar
SELECT * FROM ITEM_PEDIDO WHERE id_pedido = @id_pedido_teste;

-- DELETE 3: Remover cliente sem pedidos (cliente de teste)
INSERT INTO CLIENTE (nome, email, endereco) 
VALUES ('Cliente Teste', 'teste@email.com', 'Rua Teste, 000');

SET @id_cliente_teste = LAST_INSERT_ID();

DELETE FROM CLIENTE
WHERE id_cliente = @id_cliente_teste 
AND id_cliente NOT IN (SELECT DISTINCT id_cliente FROM PEDIDO);

-- Verificar
SELECT * FROM CLIENTE WHERE id_cliente = @id_cliente_teste;

-- DELETE 4: Remover produtos com estoque zerado e sem vendas
DELETE FROM PRODUTO
WHERE qtd_estoque = 0 
AND id_produto NOT IN (SELECT DISTINCT id_produto FROM ITEM_PEDIDO);

-- DELETE 5: Limpar pagamentos recusados antigos (mais de 30 dias)
DELETE FROM PAGAMENTO
WHERE confirmacao = 'recusado' 
AND data_pagamento < DATE_SUB(NOW(), INTERVAL 30 DAY);

-- Verificar
SELECT * FROM PAGAMENTO WHERE confirmacao = 'recusado';

-- =========================================
-- OBSERVAÇÕES SOBRE INTEGRIDADE REFERENCIAL
-- =========================================

/*
IMPORTANTE: Algumas exclusões podem falhar devido às constraints de chave estrangeira.
Isso é esperado e demonstra a integridade referencial do banco de dados.

Exemplos:
1. Não é possível excluir um CLIENTE que possui PEDIDOS (ON DELETE RESTRICT)
2. Não é possível excluir um PRODUTO que possui ITEM_PEDIDO (ON DELETE RESTRICT)
3. Excluir um PEDIDO automaticamente exclui seus ITEM_PEDIDO (ON DELETE CASCADE)
4. Excluir um FORNECEDOR exclui seus registros em FORNECIMENTO (ON DELETE CASCADE)
*/

-- =========================================
-- Fim dos comandos UPDATE e DELETE
-- =========================================
