USE DB_04017C_YGOR_DANTAS

CREATE TABLE TB_CLIENTE (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    telefone VARCHAR(20), NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE TB_AUTOMOVEL (
    id_automovel INT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    tipo VARCHAR(50) NOT NULL
);

CREATE TABLE TB_DATALOCACAO (
    id_datalocacao INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_automovel INT NOT NULL,
    datainiciolocacao DATE NOT NULL,
    datafinallocacao DATE,
    FOREIGN KEY (id_cliente) REFERENCES TB_CLIENTE(id_cliente),
    FOREIGN KEY (id_automovel) REFERENCES TB_AUTOMOVEL(id_automovel)
);
    
    INSERT INTO TB_CLIENTE (nome, sobrenome, telefone, email) values 
    ('RICARDO', 'SOUZA', '13998465713', 'ricardosouza@hotmail.com'),
	('MARIA', 'SILVA', '11987654321', 'maria.silva@gmail.com'),
    ('JOAO', 'OLIVEIRA', '21912345678', 'joao.oliveira@yahoo.com'),
    ('ANA', 'PEREIRA', '11976543210', 'anapereira@gmail.com'),
    ('CARLOS', 'MENDES', '13991234567', 'carlosmendes@hotmail.com');
    
    INSERT INTO TB_AUTOMOVEL (marca, modelo, tipo) VALUES
    ('TOYOTA', 'COROLLA', 'SEDAN'),
    ('HONDA', 'CIVIC', 'SEDAN'),
    ('CHEVROLET', 'ONIX', 'HATCH'),
    ('FORD', 'RANGER', 'PICKUP'),
    ('JEEP', 'COMPASS', 'SUV');
    
    INSERT INTO TB_DATALOCACAO (id_cliente, id_automovel, datainiciolocacao, datafinallocacao) VALUES
    (1, 1, '2024-01-10', '2024-01-15'),
    (2, 2, '2024-02-05', '2024-02-10'),
    (3, 3, '2024-03-01', '2024-03-07'),
    (4, 4, '2024-04-12', '2024-04-18'),
    (5, 5, '2024-05-20', '2024-05-25');
    
    SELECT * FROM TB_CLIENTE;
    SELECT * FROM TB_AUTOMOVEL;
    SELECT * FROM TB_DATALOCACAO;
    
    -- TB_CLIENTE
ALTER TABLE TB_CLIENTE
MODIFY COLUMN nome VARCHAR(50) NOT NULL,
MODIFY COLUMN sobrenome VARCHAR(50) NOT NULL,

-- TB_AUTOMOVEL
ALTER TABLE TB_AUTOMOVEL
MODIFY COLUMN marca VARCHAR(50) NOT NULL,
MODIFY COLUMN modelo VARCHAR(50) NOT NULL,
MODIFY COLUMN tipo VARCHAR(50) NOT NULL;

-- TB_DATALOCACAO
ALTER TABLE TB_DATALOCACAO
MODIFY COLUMN id_cliente INT NOT NULL,
MODIFY COLUMN id_automovel INT NOT NULL,
MODIFY COLUMN datainiciolocacao DATE NOT NULL;
    
    