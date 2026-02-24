-- create
CREATE TABLE usuario (
  id INT PRIMARY KEY,
  cpf CHAR(14) NOT NULL,
  name VARCHAR(254) NOT NULL,
  data_nasc DATE NOT NULL,
  email VARCHAR(254) NOT NULL
);

-- insert
INSERT INTO usuario (id, cpf, name, data_nasc, email) VALUES
(1,'000.000.000-00', 'Jose', '2012/12/12', 'jose@gmail.com'),
(2,'000.000.000-01', 'Pedro', '2012/12/21', 'pedro@gmail.com'),
(3, '000.000.000-02', 'Joao', '2013/05/04', 'joao@gmail.com'),
(4, '000.000.000-03', 'Paulo', '2013/04/05', 'paulo@gmail.com'),
(5, '000.000.000-04', 'Paula', '2013/04/05', 'paula@gmail.com'),
(6, '000.000.000-05', 'Ana', '2013/04/05', 'ana@gmail.com'),
(7, '000.000.000-06', 'Amanda', '2013/04/05', 'amanda@gmail.com'),
(8, '000.000.000-07', 'Cida', '2013/04/05', 'cida@gmail.com'),
(9, '000.000.000-08', 'Maria', '2013/04/05', 'maria@gmail.com'),
(10, '000.000.000-09', 'Josefa', '2013/04/05', 'josefa@gmail.com'),
(11, '000.000.000-10', 'Marcos', '2013/04/05', 'marcos@gmail.com'),
(12, '000.000.000-11', 'Josi', '2013/04/05', 'josi@gmail.com');
-- fetch 
SELECT * FROM usuario;

CREATE TABLE endereco (
  id INT,
  user_id INT,
  bairro VARCHAR(250) NOT NULL,
  cep CHAR(14) NOT NULL,
  numero_casa CHAR(14) NOT NULL,
  PRIMARY KEY (id),
  foreign Key (user_id) references usuario(id)
);

INSERT INTO endereco VALUES (1,1, 'Canabrava', '410000-000', '412');
INSERT INTO endereco VALUES (2,2, 'Itapua', '41152-650', '212');
INSERT INTO endereco VALUES (3,3, 'Stela Mares', '40000-444', '350');
INSERT INTO endereco VALUES (4,4, 'Nordeste de Amaralina', '41533-555', '111');

select * from endereco;
