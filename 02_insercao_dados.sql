USE minimundo_graunobre;

-- Inserção de dados

-- 1. Cadastro das quatro lojas
INSERT INTO loja (id_loja, nome, CNPJ) VALUES
(1, 'Grau Nobre - Centro', '12345678000190'),
(2, 'Grau Nobre - Norte', '12345678000270'),
(3, 'Grau Nobre - Sul', '12345678000350'),
(4, 'Grau Nobre - Leste', '12345678000430');

-- 2. Cadastro dos fornecedores
INSERT INTO fornecedor (id_fornecedor, nome, CNPJ) VALUES
(1, 'Optica Distribuidora', '23456789000180'),
(2, 'Visao Comercial', '23456789000260'),
(3, 'Mundo das Lentes', '23456789000340');

-- 3. Cadastro dos clientes
INSERT INTO Cliente (id_cliente, nome, CPF) VALUES
(1, 'Ana Silva', '12345678901'),
(2, 'Carlos Souza', '23456789012'),
(3, 'Mariana Oliveira', '34567890123'),
(4, 'Pedro Santos', '45678901234'),
(5, 'Juliana Costa', '56789012345');

-- 4. Cadastro dos produtos
INSERT INTO Produto (id_produto, descricao, categoria, preco) VALUES
(1, 'Armacão RB4383L', 'Armacão', 850.00),
(2, 'Armacão RX5228', 'Armacão', 620.00),
(3, 'Lente Visao Simples', 'Lente', 250.00),
(4, 'Lente Multifocal', 'Lente', 780.00),
(5, 'Armacão Metalico', 'Armacão', 450.00),
(6, 'Armacão Infantil', 'Armacão', 320.00),
(7, 'Lente Antirreflexo', 'Lente', 390.00),
(8, 'Armacão Esportivo', 'Armacão', 540.00);

-- Consultas de conferência dos registros
SELECT * FROM loja;
SELECT * FROM fornecedor;
SELECT * FROM Cliente;
SELECT * FROM Produto;

-- 5. Cadastro de funcionários

INSERT INTO funcionario (id_funcionario, id_loja, nome, cargo) VALUES
(1, 1, 'Roberto Almeida', 'Gerente'),
(2, 2, 'Fernanda Lima', 'Vendedora'),
(3, 3, 'Ricardo Mendes', 'Gerente'),
(4, 4, 'Camila Rocha', 'Vendedora');

-- 6. Cadastro dos estoques por loja

INSERT INTO estoque (id_estoque, id_loja, id_produto, quantidade) VALUES
(1, 1, 1, 15),
(2, 1, 3, 20),
(3, 1, 4, 8),
(4, 2, 1, 12),
(5, 2, 2, 10),
(6, 2, 7, 18),
(7, 3, 1, 8),
(8, 3, 5, 14),
(9, 3, 6, 9),
(10, 4, 2, 16),
(11, 4, 3, 11),
(12, 4, 8, 7);

-- Conferência dos cadastros

SELECT * FROM Funcionario;
SELECT * FROM Estoque;

-- 7. Cadastro de compras

INSERT INTO compra (id_compra, id_loja, id_fornecedor, data) VALUES
(1, 1, 1, '2026-10-05'),
(2, 2, 2, '2026-10-08'),
(3, 3, 3, '2026-10-12'),
(4, 4, 1, '2026-10-15');

-- 8. Cadastro de vendas
INSERT INTO Venda (id_venda, id_loja, id_cliente, id_funcionario, data) VALUES
(1, 1, 1, 1, '2026-10-10'),
(2, 2, 2, 2, '2026-10-11'),
(3, 3, 3, 3, '2026-10-12'),
(4, 4, 4, 4, '2026-10-13'),
(5, 1, 5, 1, '2026-10-16');

-- Conferência dos cadastros

SELECT * FROM Compra;
SELECT * FROM Venda;

-- 9. Cadastro dos itens de compra

INSERT INTO itemdacompra (id_item_compra, id_compra, id_produto, quantidade, custo_unitario) VALUES
(1, 1, 1, 10, 600.00),
(2, 1, 3, 20, 150.00),
(3, 2, 2, 8, 420.00),
(4, 2, 7, 15, 230.00),
(5, 3, 5, 12, 300.00),
(6, 3, 6, 10, 200.00),
(7, 4, 4, 6, 500.00),
(8, 4, 8, 9, 350.00);

-- 10. Cadastro dos itens de venda

INSERT INTO itemdavenda (id_item_venda, id_venda, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 1, 850.00),
(2, 1, 3, 1, 250.00),
(3, 2, 2, 1, 620.00),
(4, 3, 5, 1, 450.00),
(5, 3, 7, 1, 390.00),
(6, 4, 6, 1, 320.00),
(7, 5, 4, 1, 780.00),
(8, 5, 8, 1, 540.00);

-- Conferência dos cadastros

SELECT * FROM ItemDaCompra;
SELECT * FROM ItemDaVenda;

-- 11. Cadastro de transferências entre lojas

INSERT INTO Transferencia (id_transferencia, id_loja_origem, id_loja_destino, id_funcionario, data) VALUES
(1, 1, 2, 1, '2026-10-18'),
(2, 3, 1, 3, '2026-10-19'),
(3, 4, 2, 4, '2026-10-20'),
(4, 2, 3, 2, '2026-10-21');

-- 12. Cadastro dos itens das transferências

INSERT INTO itemdatransferencia (id_item_transferencia, id_transferencia, id_produto, quantidade) VALUES
(1, 1, 1, 3),
(2, 1, 3, 5),
(3, 2, 1, 2),
(4, 2, 5, 4),
(5, 3, 2, 3),
(6, 3, 8, 2),
(7, 4, 6, 3),
(8, 4, 7, 4);

-- Conferência de cadastros

SELECT * FROM transferencia;
SELECT * FROM itemdatransferencia;
