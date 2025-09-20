CREATE DATABASE banco_dados_site;
USE banco_dados_site;

CREATE TABLE alunos(
id INT AUTO_INCREMENT PRIMARY KEY, -- link entre essa chave
nome VARCHAR(100) NOT NULL,
email VARCHAR(90) NOT NULL,
data_nascimento DATE NOT NULL,
avaliação VARCHAR(90) NOT NULL
);

CREATE TABLE profissionais(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(90) NOT NULL,
data_nascimento DATE NOT NULL,
avaliação VARCHAR(90) NOT NULL
);



SELECT * FROM alunos;
SELECT * FROM profissionais;

-- Inserts

-- alunos
INSERT INTO alunos(nome, email, data_nascimento,avaliação)
VALUES
("João Silva","joao@gmail.com","1993-08-12","5"),
("Gabriel Magalhaes","gabriel@gmail.com","2000-09-21","4"),
("José Silva","jose@gmail.com","1998-04-11","3"),
("Arthur Navarro","arthur@gmail.com","2002-07-11","5"),
("Guilherme Maxwell","motomoto@gmail.com","2000-05-23","5"),
("Caio Antunes","caio@gmail.com","1998-10-12","5");

-- profissionais
INSERT INTO profissionais(nome, email, data_nascimento,avaliação)
VALUES
("Vinicius","vini@gmail.com","1998-02-19","5"),
("Herlon Ferreira","herlon@gmail.com","2000-02-27","5"),
("Pedro Trindade","pedro@gmail.com","1978-09-04","4"),
("Felipe Luis","felipe@gmail.com","2004-02-11","2"),
("Denise Maria","Denise@gmail.com","1970-10-23","4"),
("Marcos Aurelio","marcos@gmail.com","1998-10-12","3");


-- MIN
SELECT MIN(data_nascimento) AS "Aluno mais velho"
FROM alunos;

SELECT MIN(id) AS "Menor"
FROM alunos;

SELECT MAX(data_nascimento) AS "Aluno mais novo"
FROM alunos;

SELECT MAX(id) AS "Maior"
FROM alunos;



-- Quantos alunos  existem por ano de nascimento?
SELECT * FROM alunos;
SELECT YEAR(data_nascimento) AS "Ano de Nascimento" , COUNT(*) AS "Quantidade de alunos nascidos por ano"
FROM alunos
GROUP BY YEAR(data_nascimento)
ORDER BY YEAR(data_nascimento);
