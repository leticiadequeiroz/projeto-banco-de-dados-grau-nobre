# Projeto Grau Nobre — Banco de Dados SQL

## Sobre o projeto

Projeto acadêmico desenvolvido durante a graduação em Análise e Desenvolvimento de Sistemas, na disciplina de Modelagem de Banco de Dados.

O projeto tem como cenário uma rede fictícia de quatro lojas de óptica, denominada Grau Nobre. O objetivo é desenvolver e implementar um banco de dados relacional para organizar informações e apoiar o controle de clientes, funcionários, fornecedores, produtos, estoques, compras, vendas e transferências entre lojas.

## Objetivos

- Aplicar conceitos de modelagem conceitual e lógica de banco de dados.
- Desenvolver um modelo relacional normalizado.
- Implementar tabelas e relacionamentos utilizando SQL.
- Inserir e consultar registros no banco de dados.
- Realizar atualizações e exclusões de dados com condições específicas.
- Aplicar conceitos de chaves primárias, chaves estrangeiras e integridade referencial.

## Tecnologias e ferramentas

- **MySQL:** sistema gerenciador de banco de dados.
- **MySQL Workbench:** ferramenta utilizada para criação e execução dos scripts SQL.
- **SQL:** linguagem utilizada para definição, consulta e manipulação dos dados.
- **BRModelo Web:** ferramenta utilizada na elaboração dos modelos de dados.

## Estrutura do banco de dados

O banco de dados foi organizado em 12 tabelas:

- Loja
- Fornecedor
- Cliente
- Produto
- Funcionario
- Estoque
- Compra
- ItemDaCompra
- Venda
- ItemDaVenda
- Transferencia
- ItemDaTransferencia

A estrutura contempla relacionamentos entre as entidades, utilizando chaves primárias e estrangeiras para manter a integridade dos dados.

## Implementação SQL

Durante a implementação, foram desenvolvidos scripts para:

**1. Criação das tabelas**

Utilização de `CREATE TABLE` para estruturar o banco de dados e definir os relacionamentos.

**2. Inserção de dados**

Utilização de `INSERT` para cadastrar dados fictícios nas tabelas.

**3. Consultas**

Elaboração de consultas com `SELECT`, `WHERE`, `ORDER BY`, `LIMIT` e `INNER JOIN`, permitindo recuperar informações relacionadas a vendas, compras, estoques e transferências.

**4. Atualização e exclusão**

Utilização de `UPDATE` e `DELETE`, com condições definidas por `WHERE`, para modificar e excluir registros específicos.

## Organização dos arquivos

- `01_criacao_tabelas.sql` — criação da estrutura do banco de dados.
- `02_insercao_dados.sql` — inserção dos registros.
- `03_consultas.sql` — consultas para recuperação de informações.
- `04_atualizacoes_exclusoes.sql` — atualização e exclusão de registros.

## Como executar o projeto

### Pré-requisitos

- MySQL Server instalado e em funcionamento.
- MySQL Workbench ou ferramenta compatível.
- Banco de dados `minimundo_graunobre`.

### Ordem de execução

### Ordem de execução

1. Criar o banco de dados e selecioná-lo para uso, executando os comandos:

```sql
CREATE DATABASE IF NOT EXISTS minimundo_graunobre;
USE minimundo_graunobre;
```

2. Executar o arquivo `01_criacao_tabelas.sql`.
3. Executar o arquivo `02_insercao_dados.sql`.
4. Executar o arquivo `03_consultas.sql` para visualizar os resultados.
5. Executar o arquivo `04_atualizacoes_exclusoes.sql` para testar as operações de modificação.

**Atenção:** o último script contém comandos de atualização e exclusão. Recomenda-se executá-lo somente após a criação, inserção e verificação dos dados.

Para retornar à situação inicial, é necessário recriar a estrutura e executar novamente os scripts de criação e inserção.

## Aprendizados

O desenvolvimento deste projeto proporcionou experiência prática com modelagem de dados relacionais, normalização, implementação de tabelas e manipulação de dados utilizando SQL.

Também contribuiu para compreender a importância dos relacionamentos entre tabelas, da integridade referencial e da organização das informações para apoiar processos de negócio.

## Observação

Projeto desenvolvido para fins acadêmicos, utilizando dados fictícios.

## Autoria

Desenvolvido por **Letícia Puga de Queiróz**.

Estudante de Análise e Desenvolvimento de Sistemas.

[GitHub](https://github.com/leticiadequeiroz) | [LinkedIn](https://linkedin.com/in/leticiadequeiroz)
