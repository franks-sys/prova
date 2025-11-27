DROP DATABASE IF EXISTS salasEstudo;
CREATE DATABASE salasEstudo;
USE salasEstudo;

CREATE TABLE Aluno (
    id_aluno INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    turma VARCHAR(100) NOT NULL
);

CREATE TABLE Sala (
    id_sala INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    capacidade INTEGER NOT NULL
);

CREATE TABLE Reservas (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_sala INTEGER NOT NULL,
    id_aluno INTEGER NOT NULL,
    horario VARCHAR(100) NOT NULL,
    data_reserva DATE NOT NULL,
    FOREIGN KEY (id_sala) REFERENCES Sala(id_sala),
    FOREIGN KEY (id_aluno) REFERENCES Aluno(id_aluno)
);

USE salasEstudo;

INSERT INTO Aluno (nome, turma) VALUES
("J Miguel", "1A"),
("Jose Bezerra", "2B");


INSERT INTO Sala (nome, capacidade) VALUES
("Sala de Robótica", 35),
("Sala de Química", 40);

INSERT INTO Reservas (id_sala, id_aluno, horario, data_reserva) VALUES
(1, 1, "08:22", NOW()), 
(2, 2, "09:25", NOW())


SELECT 
COUNT(Reservas.id) AS Total_Reservas_Sala
FROM Sala
INNER JOIN Reservas ON Sala.id_sala = Reservas.id_sala


SELECT 
COUNT(Reservas.id) AS Total_Reservas_Aluno
FROM Aluno
INNER JOIN Reservas ON Aluno.id_aluno = Reservas.id_aluno

