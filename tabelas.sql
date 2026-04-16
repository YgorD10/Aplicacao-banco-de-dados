USE DB_04017C_YGOR_DANTAS;

CREATE TABLE TB_CONTATOS (
id int auto_increment primary key,
nome varchar(100),
telefone varchar(20) not null,
email varchar(100) not null,
data_nasc date not null
);

insert into TB_CONTATOS (nome, telefone, email, data_nasc) values 
('Tatiana', '(11) 9874-1234', 'tatiana@email.com', '2001-06-09'),
('Aline', '(12) 9854-3234', 'alibne@email.com', '1999-06-09');

select * FROM TB_CONTATOS;

-- ALTERANDO A ESTRUTURA DE UMA TABELA
ALTER TABLE TB_CONTATOS
ADD COLUMN ATIVO BOOLEAN DEFAULT TRUE;

-- CONSULTANDO A TABELA DE CONTATOS APOS A INCLUSAO DE UM NOVO CAMPO
select * FROM TB_CONTATOS;

-- MODIFICANDO UM CAMPO JA EXISTENTE
ALTER TABLE TB_CONTATOS
MODIFY COLUMN email varchar(120) not null;

-- RENOMEAR O NOME DE UMA COLUNA
ALTER TABLE TB_CONTATOS
CHANGE COLUMN telefone celular varchar(20) not null;

-- APELIDOS DE CAMPO
select
id as ID,
nome as NOME,
celular as CELULAR,
email as EMAIL,
data_nasc as DATA_NASC
FROM TB_CONTATOS;

-- ELIMINAR UMA COLUNA DA TABELA
ALTER TABLE TB_CONTATOS
DROP COLUMN ativo;















