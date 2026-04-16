USE DB_04017C_YGOR_DANTAS;

CREATE TABLE TB_GRUPO_CONTATOS (
id_grupo int auto_increment primary key,
grupo varchar(50)

);

CREATE TABLE TB_CONTATOS (
    id int auto_increment primary key,
    nome varchar(100) not null,
    telefone varchar(20) not null,
    email varchar(100) not null,
    id_grupo int not null,
    foreign key (id_grupo) references TB_GRUPO_CONTATOS(id_grupo)
);


CREATE TABLE TB_TELEFONES (
    telefone varchar(20) primary key,
    id_contato int not null,
    foreign key (id_contato) references TB_CONTATOS(id)
);

-- INSERT de Grupos
INSERT INTO TB_GRUPO_CONTATOS (grupo) VALUES 
('Família'),
('Trabalho'),
('Amigos');

-- INSERT de Contatos
INSERT INTO TB_CONTATOS (nome, telefone, email, id_grupo) VALUES 
('Pedro', '11999990001', 'pedro@email.com', 1),
('Ana', '11999990002', 'ana@email.com', 2),
('Ygor', '11999990003', 'ygor@email.com', 3);

-- INSERT de Telefones
INSERT INTO TB_TELEFONES (telefone, id_contato) VALUES 
('(11) 999990001', 1),
('(11) 999990002', 2),
('(11) 999990003', 3);

-- SELECT de tudo
SELECT * FROM TB_CONTATOS;
SELECT * FROM TB_GRUPO_CONTATOS;
SELECT * FROM TB_TELEFONES;

-- SELECT só o nome
SELECT nome FROM TB_CONTATOS;

-- SELECT onde nome = 'Pedro'
SELECT * FROM TB_CONTATOS 
WHERE nome = 'Pedro';

-- RETORNAR TODOS OS CONTATOS, MENOS ALGUM ESPECIFICO
SELECT * FROM TB_CONTATOS
WHERE nome <> 'Pedro';