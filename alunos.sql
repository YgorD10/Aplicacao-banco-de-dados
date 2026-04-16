-- ACESSANDO O DB
USE DB_04017C_YGOR_DANTAS;

-- CRIANDO TABELA ALUNO
CREATE TABLE TB_ALUNO (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    curso VARCHAR(100) NOT NULL
);

-- CRIANDO TABELA PROFESSOR
CREATE TABLE TB_PROFESSOR (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome_professor VARCHAR(100) NOT NULL,
    curso VARCHAR(100) NOT NULL
);

-- CRIANDO TABELA COMENTARIO
CREATE TABLE TB_COMENTARIO (
    id_comentario INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_professor INT NOT NULL,
    comentario TEXT,
    notadoprofessor DECIMAL(3,1),
    FOREIGN KEY (id_aluno) REFERENCES TB_ALUNO(id_aluno),
    FOREIGN KEY (id_professor) REFERENCES TB_PROFESSOR(id_professor)
);

-- INSERINDO ALUNOS
INSERT INTO TB_ALUNO (nome, sobrenome, curso) VALUES
('Carlos', 'Silva', 'Banco de Dados'),
('Ana', 'Pereira', 'Desenvolvimento Web'),
('Lucas', 'Souza', 'Banco de Dados'),
('Maria', 'Oliveira', 'Redes de Computadores'),
('Pedro', 'Santos', 'Desenvolvimento Web'),
('Juliana', 'Costa', 'Banco de Dados'),
('Rafael', 'Lima', 'Desenvolvimento Web'),
('Beatriz', 'Ferreira', 'Redes de Computadores'),
('Thiago', 'Alves', 'Banco de Dados'),
('Camila', 'Rodrigues', 'Desenvolvimento Web');

-- INSERINDO PROFESSORES
INSERT INTO TB_PROFESSOR (nome_professor, curso) VALUES
('Prof. Ricardo', 'Banco de Dados'),
('Prof. Fernanda', 'Desenvolvimento Web'),
('Prof. Marcos', 'Redes de Computadores');

-- INSERINDO COMENTARIOS
INSERT INTO TB_COMENTARIO (id_aluno, id_professor, comentario, notadoprofessor) VALUES
(6, 1, 'Professor explica rápido demais, difícil acompanhar.', 4.5),
(7, 2, 'As aulas poderiam ser mais organizadas.', 5.0),
(8, 3, 'Bom professor mas falta prática.', 7.5),
(9, 1, 'Não gostei da metodologia, muito confuso.', 3.0),
(10, 2, 'Professor ausente nas dúvidas.', 5.5),
(6, 2, 'Melhorou bastante nas últimas aulas!', 8.0),
(7, 3, 'Conteúdo interessante mas ritmo acelerado.', 6.5),
(8, 1, 'Péssima didática, não recomendo.', 2.5),
(9, 2, 'Aulas cansativas e pouco dinâmicas.', 4.0),
(10, 3, 'Professor dedicado e atencioso.', 9.5);

-- 1. LISTAR TODOS OS ALUNOS E SEUS CURSOS
SELECT * FROM TB_ALUNO;

-- 2. LISTAR TODOS OS PROFESSORES E CURSOS QUE LECIONAM
SELECT * FROM TB_PROFESSOR;

-- 3. LISTAR COMENTARIOS E NOTAS DOS ALUNOS COM NOME DO PROFESSOR
SELECT 
    (SELECT nome FROM TB_ALUNO WHERE id_aluno = c.id_aluno) AS nome_aluno,
    (SELECT nome_professor FROM TB_PROFESSOR WHERE id_professor = c.id_professor) AS nome_professor,
    c.comentario, 
    c.notadoprofessor
FROM TB_COMENTARIO c;

-- 4. LISTAR COMENTARIOS COM NOTA ABAIXO DE 6.0
SELECT 
    (SELECT nome FROM TB_ALUNO WHERE id_aluno = c.id_aluno) AS nome_aluno,
    (SELECT nome_professor FROM TB_PROFESSOR WHERE id_professor = c.id_professor) AS nome_professor,
    c.comentario, 
    c.notadoprofessor
FROM TB_COMENTARIO c
WHERE notadoprofessor < 6.0
ORDER BY notadoprofessor ASC;

-- 5. LISTAR COMENTARIOS COM NOTA ACIMA DE 6.0
SELECT 
    (SELECT nome FROM TB_ALUNO WHERE id_aluno = c.id_aluno) AS nome_aluno,
    (SELECT nome_professor FROM TB_PROFESSOR WHERE id_professor = c.id_professor) AS nome_professor,
    c.comentario, 
    c.notadoprofessor
FROM TB_COMENTARIO c
WHERE notadoprofessor > 6.0
ORDER BY notadoprofessor DESC;