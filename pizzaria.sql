USE DB_04017C_YGOR_DANTAS;

-- =============================================
-- CRIAR AS TABELAS
-- =============================================

CREATE TABLE clientes (
    id        INT PRIMARY KEY,
    nome      VARCHAR(100),
    telefone  VARCHAR(20)
);

CREATE TABLE produtos (
    id    INT PRIMARY KEY,
    nome  VARCHAR(100),
    preco DECIMAL(5,2)
);

CREATE TABLE pedidos (
    id          INT PRIMARY KEY,
    id_cliente  INT,
    id_produto  INT,
    data_pedido DATE
);

-- =============================================
-- INSERIR DADOS COM ERROS (base bagunçada)
-- =============================================

INSERT INTO clientes VALUES
(1, 'Ana Paula',    '11999999999'),
(2, 'Lucas Santos', '11988888888'),
(3, 'Ana Paula',    '11999999999'),  -- duplicado
(4, 'Carlos',       NULL),           -- sem telefone
(5, 'MARIA jose',   '11912345678');  -- nome mal formatado

INSERT INTO produtos VALUES
(1, 'Pizza Calabresa',   35.00),
(2, 'Pizza Mussarela',   99.99),  -- preço absurdo
(3, 'Pizza Marguerita',  -5.00),  -- preço negativo
(4, 'PIZZA BACON',       40.00),
(5, 'Pizza Portuguesa',   0.00); -- preço zero

INSERT INTO pedidos VALUES
(1, 2, 1, '2024-10-10'),
(2, 4, 3, '2024-10-12'),
(3, 7, 2, '2024-10-13'); -- id_cliente 7 não existe

-- =============================================
-- CORREÇÕES
-- =============================================

-- 1. Deletar o cliente duplicado (manter só um Ana Paula)
DELETE FROM clientes
WHERE id = 3;

-- 2. Corrigir o nome 'MARIA jose' para 'Maria Jose'
UPDATE clientes
SET nome = 'Maria Jose'
WHERE id = 5;

-- 3. Atualizar o telefone do Carlos
UPDATE clientes
SET telefone = '11911112222'
WHERE id = 4;

-- 4. Corrigir os preços
UPDATE produtos SET preco = 32.00 WHERE id = 2; -- Mussarela
UPDATE produtos SET preco = 36.00 WHERE id = 3; -- Marguerita
UPDATE produtos SET preco = 38.00 WHERE id = 5; -- Portuguesa

-- 5. Deletar o pedido com id_cliente = 7 (não existe na tabela de clientes)
DELETE FROM pedidos
WHERE id_cliente = 7;

-- =============================================
-- CONSULTAR AS TABELAS CORRIGIDAS
-- =============================================

SELECT * FROM clientes;
SELECT * FROM produtos;
SELECT * FROM pedidos;