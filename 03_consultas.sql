USE minimundo_graunobre;

-- 1. Consulta de vendas com dados dos clientes, lojas e funcionários
SELECT
	v.id_venda,
    v.data,
    c.nome AS cliente,
    l.nome AS loja,
    f.nome AS funcionario
FROM Venda v
INNER JOIN Cliente c ON v.id_cliente = c.id_cliente
INNER JOIN Loja l ON v.id_loja = l.id_loja
INNER JOIN funcionario f ON v.id_funcionario = f.id_funcionario
WHERE v.data >= '2026-10-10'
ORDER BY v.data DESC
LIMIT 10;

-- 2. Consulta de produtos com estoque baixo em cada loja
SELECT
	l.nome AS loja,
    p.descricao AS produto,
    e.quantidade
FROM estoque e
INNER JOIN Loja l ON e.id_loja = l.id_loja
INNER JOIN Produto p ON e.id_produto = p.id_produto
WHERE e.quantidade <= 10
ORDER BY e.quantidade ASC
LIMIT 10;

-- 3. Consulta de compras com fornecedores e produtos adquiridos
SELECT
	co.id_compra,
    co.data,
    l.nome AS loja,
    f.nome AS fornecedor,
    p.descricao AS produto,
    ic.quantidade,
    ic.custo_unitario
FROM Compra co
INNER JOIN Loja l ON co.id_loja = l.id_loja
INNER JOIN Fornecedor f ON co.id_fornecedor = f.id_fornecedor
INNER JOIN itemdacompra ic ON co.id_compra = ic.id_compra
INNER JOIN Produto p ON ic.id_produto = p.id_produto
WHERE co.data >= '2026-10-05'
ORDER BY co.data DESC
LIMIT 10;

-- 4. Consulta de transferências entre lojas e produtos movimentados
SELECT
	t.id_transferencia,
    t.data,
    lo.nome AS loja_origem,
    ld.nome AS loja_destino,
    f.nome AS funcionario,
    p.descricao AS produto,
    it.quantidade
FROM transferencia t
INNER JOIN Loja lo ON t.id_loja_origem = lo.id_loja
INNER JOIN loja ld ON t.id_loja_destino = ld.id_loja
INNER JOIN Funcionario f ON t.id_funcionario = f.id_funcionario
INNER JOIN itemdatransferencia it ON t.id_transferencia = it.id_transferencia
INNER JOIN produto p ON it.id_produto = p.id_produto
WHERE t.data >= '2026-10-18'
ORDER BY t.data DESC
LIMIT 10;
