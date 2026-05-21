CREATE DATABASE EscolaDB;
USE EscolaDB;

CREATE TABLE Alunos (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    cidade VARCHAR(100),
    idade INT
);

CREATE TABLE Cursos (
    id_curso INT PRIMARY KEY AUTO_INCREMENT,
    nome_curso VARCHAR(100),
    carga_horaria INT
);

CREATE TABLE Matriculas (
    id_matricula INT PRIMARY KEY AUTO_INCREMENT,
    id_aluno INT,
    id_curso INT,
    nota DECIMAL(4,2),
    faltas INT,
FOREIGN KEY (id_aluno)REFERENCES Alunos(id_aluno),
FOREIGN KEY (id_curso)REFERENCES Cursos(id_curso)
);

INSERT INTO Alunos (nome, cidade, idade)VALUES
('Carlos','São Paulo',18),
('Mariana','Curitiba',22),
('João','Florianópolis',19),
('Fernanda','São Paulo',25),
('Lucas','Rio de Janeiro',20),
('Patricia','Curitiba',21),
('Ana','Porto Alegre',23),
('Bruno','São Paulo',24);

INSERT INTO Cursos (nome_curso, carga_horaria)VALUES
('Python',40),
('Banco de Dados',60),
('Java',80),
('Data Science',100);

INSERT INTO Matriculas (id_aluno, id_curso, nota, faltas)VALUES
(1,1,8.5,2),
(1,2,7.0,5),
(2,1,9.5,1),
(2,4,8.0,4),
(3,2,6.5,6),
(3,3,7.5,3),
(4,4,9.0,0),
(5,1,5.5,10),
(5,2,6.0,7),
(6,3,8.5,2),
(7,4,7.0,5),
(8,2,9.5,1);

----atividades----
----inicio das basicas----

--1
select * from Alunos;

--2
select nome from Alunos;

--3
select * from Cursos;

--4
select nome, cidade 
from Alunos
where cidade = 'São Paulo'

--5
select nome, idade 
from Alunos
where (idade>20);

--6
select carga_horaria 
from Cursos
where (carga_horaria>50);

--7
select nome, idade 
from Alunos
where (idade<22) and (idade>18);

--8
select nome, cidade 
from Alunos
where cidade = 'Curitiba'

--9
select nome, idade 
from Alunos
where (idade<21);

--10
select * from Matriculas

----fim das basicas----
----inicio das intermediarias----

--1
select nome, nota 
from Alunos, Matriculas
where (nota>8);

--2
select nome, faltas 
from Alunos, Matriculas
where (faltas>5);

--3
select carga_horaria, nome_curso 
from Cursos
where (carga_horaria=80);

--4
select nome, cidade 
from Alunos
where cidade != 'São Paulo';

--5
select nome 
from Alunos
where nome LIKE'A%';

--6
select nome 
from Alunos
where nome LIKE'%a';

--7
select nome_curso 
from Cursos
where nome_curso LIKE'%dados%';

--8
select nota, id_matricula 
from Matriculas
where (nota>7) and (nota<9);

--9
select nome, idade 
from Alunos
where (idade = 20);

--10
select carga_horaria, nome_curso 
from Cursos
where (carga_horaria <= 60);

----fim das intermediarias----
----inicio do group by----

--1
select cidade ,count (cidade)
from Alunos
GROUP BY cidade;

--2
select avg(idade) 
from Alunos
GROUP BY idade;

--3
select nome_curso, COUNT(nome_curso) as Quant_cursos
from Cursos
JOIN Matriculas
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso;

--4
select nome_curso, AVG(nota) as MediaNota
from Cursos
JOIN Matriculas
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso;

--5
select nome_curso, SUM(faltas) as quant_faltas
from Matriculas
JOIN Cursos
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso;

--6
select nome_curso, Max(nota) as Nota_maior
from Matriculas
JOIN Cursos
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso;

--7
select nome_curso, Min(nota) as Nota_menor
from Matriculas
JOIN Cursos
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso;

--8
select nome, SUM(faltas) as Quant_falta
from Matriculas
JOIN Alunos
ON Alunos.id_aluno = Matriculas.id_aluno
GROUP BY nome;

--9
select nome, AVG(nota) as media
from Matriculas
JOIN Alunos
ON Alunos.id_aluno = Matriculas.id_aluno
GROUP BY nome;

--10
select idade, COUNT(idade) as idade_cada
from Alunos
GROUP BY idade;

----fim do group by----
----inicio do Ordem By/Having----

--1
select cidade,COUNT(cidade) as cidades
from Alunos
GROUP BY cidade
HAVING (cidades>2);

--2
select nome_curso, AVG(nota) as nota_mais_8
from Matriculas
join Cursos
ON Matriculas.id_curso = Cursos.id_curso
GROUP BY nota,nome_curso
HAVING (nota_mais_8 > 8);

--3
select nome_curso, count(nome_curso) as curso
from Matriculas
join Cursos
ON Matriculas.id_curso = Cursos.id_curso
GROUP BY nome_curso
HAVING (curso > 2);

--4
select nome, SUM(faltas) as Quant_falta
from Matriculas
JOIN Alunos
ON Alunos.id_aluno = Matriculas.id_aluno
GROUP BY nome
HAVING (Quant_falta >5);

--5
select nome_curso, Min(nota) as Nota_menor
from Matriculas
JOIN Cursos
ON Cursos.id_curso = Matriculas.id_curso
GROUP BY nome_curso
HAVING (Nota_menor>6);

--6
select nome_curso, carga_horaria
from Cursos
ORDER BY carga_horaria DESC;

--7
select nome, idade
from Alunos
ORDER BY  idade DESC;

--8
SELECT nome_curso, AVG (nota) as media
FROM Cursos
JOIN Matriculas
ON Cursos .id_curso = Matriculas .id_curso
GROUP BY nome_curso
ORDER BY media desc;

--9
select cidade, count(cidade) as quant_aluno
from Alunos
GROUP BY cidade
ORDER BY quant_aluno desc;

--10
SELECT nome, AVG (nota) as media
FROM Alunos
JOIN Matriculas
ON Matriculas.id_aluno = Alunos.id_aluno
GROUP BY nome, nota
HAVING (media>7)
ORDER BY media desc;

----fim do Ordem By/Having----