USE minimundo_graunobre;

-- 1. tabela Loja
CREATE TABLE Loja (
	id_loja INT PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	CNPJ CHAR(14) NOT NULL
);

-- 2. tabela do Fornecedor
CREATE TABLE Fornecedor (
	id_fornecedor INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    CNPJ CHAR(14) NOT NULL
);
    
-- 3. tabela Cliente
CREATE TABLE Cliente (
	id_cliente INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) NOT NULL
);

-- 4. tabela Produto
CREATE TABLE Produto (
	id_produto INT PRIMARY KEY,
    descricao VARCHAR(150) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL
);

-- 5. tabela Funcionario
CREATE TABLE Funcionario (
	id_funcionario INT PRIMARY KEY,
    id_loja INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    FOREIGN KEY (id_loja) REFERENCES loja(id_loja)
);
    
 -- 6. tabela Estoque
 CREATE TABLE Estoque (
	id_estoque INT PRIMARY KEY,
    id_loja INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade  INT NOT NULL,
    FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

-- 7. tabela Compra
CREATE TABLE Compra (
	id_compra INT PRIMARY KEY,
    id_loja INT NOT NULL,
    id_fornecedor INT NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

-- 8. tabela Venda
CREATE TABLE Venda (
	id_venda INT PRIMARY KEY,
    id_loja INT NOT NULL,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

-- 9. tabela Item da Venda
CREATE TABLE ItemDaVenda (
	id_item_venda INT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

-- 10. tabela ItemDaCompra
CREATE TABLE ItemDaCompra (
	id_item_compra INT PRIMARY KEY,
    id_compra INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    custo_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_compra) REFERENCES compra(id_compra),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

-- 11. tabela Transferencia
CREATE TABLE Transferencia (
	id_transferencia INT NOT NULL,
    id_loja_origem INT NOT NULL,
    id_loja_destino INT NOT NULL,
    id_funcionario INT NOT NULL,
    data DATE NOT NULL,
    FOREIGN KEY (id_loja_origem) REFERENCES loja(id_loja),
    FOREIGN KEY (id_loja_destino) REFERENCES loja(id_loja),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

-- correcao da id_transferencia em chave primaria
ALTER TABLE transferencia
ADD PRIMARY KEY (id_transferencia);

-- 12. tabela ItemDaTransferencia
CREATE TABLE ItemDaTransferencia (
	id_item_transferencia INT PRIMARY KEY,
    id_transferencia INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_transferencia) REFERENCES transferencia(id_transferencia),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

