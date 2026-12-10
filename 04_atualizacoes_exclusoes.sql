USE minimundo_graunobre;

-- 1. Atualiza o preço de um produto
UPDATE produto
SET preco = 550.00
WHERE id_produto = 8;

-- 2. Atualiza o cargo de um funcionário
UPDATE funcionario
SET cargo = 'vendedora senior'
WHERE id_funcionario = 2;

-- 3. Atualiza a quantidade de um produto no estoque
UPDATE estoque
SET quantidade = 9
WHERE id_estoque = 12;

-- Conferência das atualizações
SELECT * FROM Produto WHERE id_produto = 8;
SELECT * FROM funcionario WHERE id_funcionario = 2;
SELECT * FROM estoque WHERE id_estoque = 12;

-- 4. Exclui um item específico de venda
DELETE FROM itemdavenda
WHERE id_item_venda = 8;

-- 5. Exclui um item específico de compra
DELETE FROM itemdacompra
WHERE id_item_compra = 8;

-- 6. Exclui um item específico de transferência
DELETE FROM itemdatransferencia
WHERE id_item_transferencia = 8;

-- Conferência das exclusões
SELECT * FROM itemdavenda WHERE id_item_venda = 8;
SELECT * FROM itemdacompra WHERE id_item_compra = 8;
SELECT * FROM itemdatransferencia WHERE id_item_transferencia = 8;
