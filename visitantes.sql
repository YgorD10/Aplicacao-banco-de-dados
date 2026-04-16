SET SQL_SAFE_UPDATES = 0;

USE DB_04017C_YGOR_DANTAS;

-- CRIAR a tabela de visitantes

CREATE TABLE visitantes (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    cidade     VARCHAR(100),
    idade      INT,
    dia_visita DATE
);

-- INSERIR 6 registros de visitantes

INSERT INTO visitantes (nome, cidade, idade, dia_visita) VALUES
('Ana Paula',     'São Paulo', 25, '2025-04-01'),
('Carlos Silva',  'Campinas',  32, '2025-04-01'),
('Fernanda Lima', 'São Paulo', 19, '2025-04-02'),
('João Pedro',    'Santos',    45, '2025-04-02'),
('Mariana Costa', 'Guarujá',   28, '2025-04-03'),
('Rafael Souza',  'Campinas',  17, '2025-04-03');

-- CONSULTAR todos os visitantes

SELECT * FROM visitantes;

-- CONSULTAR visitantes de uma cidade específica

SELECT * FROM visitantes
WHERE cidade = 'São Paulo';

-- ATUALIZAR a cidade de um visitante

UPDATE visitantes
SET cidade = 'Santos'
WHERE nome = 'Ana Paula';

-- DELETAR o registro de um visitante pela idade

DELETE FROM visitantes
WHERE idade = 17;