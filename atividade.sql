USE DB_04017C_YGOR_DANTAS;

-- CRIAR a tabela de produtos

CREATE TABLE produtos (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    preco      DECIMAL(10, 2) NOT NULL,
    categoria  VARCHAR(50),
    estoque    INT DEFAULT 0
    );

-- INSERIR pelo menos 4 registros na tabela de produtos

INSERT INTO produtos (nome, preco, categoria, estoque) VALUES
('Pão Francês', 0.75, 'Pães', 100),
('Bolo de Chocolate', 25.90, 'Bolos', 10),
('Croissant', 5.50, 'Pães', 30),
('Coxinha', 4.00, 'Salgados', 50);

-- ATUALIZAR pelo menos 1 desses registros

UPDATE produtos
SET preco = 0.90, estoque = 120
WHERE id = 1;

-- EXCLUIR 1 desses registros

DELETE FROM produtos
WHERE id = '4';

-- CONSULTAR a tabela

SELECT * FROM produtos;