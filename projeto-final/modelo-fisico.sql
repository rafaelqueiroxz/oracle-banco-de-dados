CREATE DATABASE sistema_academico;
USE sistema_academico;

CREATE TABLE aluno (
    cpf_aluno VARCHAR(14) PRIMARY KEY,
    nome_aluno VARCHAR(100) NOT NULL,
    email_aluno VARCHAR(100),
    endereco_aluno VARCHAR(255),
    ra_aluno VARCHAR(20) UNIQUE NOT NULL,
    telefone_aluno VARCHAR(20)
);


CREATE TABLE professor (
    ra_professor VARCHAR(20) PRIMARY KEY,
    nome_professor VARCHAR(100) NOT NULL,
    email_professor VARCHAR(100)
);


CREATE TABLE sala (
    numero_sala INT PRIMARY KEY,
    capacidade_sala INT NOT NULL,
    andar_sala INT NOT NULL
);


CREATE TABLE curso (
    codigo_curso INT PRIMARY KEY,
    vagas_min INT NOT NULL,
    materia VARCHAR(100) NOT NULL,
    vagas_max INT NOT NULL,
    carga_horaria INT NOT NULL,
    data_hora DATETIME,
    local VARCHAR(100),
    data_inicio DATE,
    data_fim DATE,
    vagas_disponiveis INT NOT NULL,
    ra_professor VARCHAR(20) NOT NULL,
    numero_sala INT NOT NULL,
    FOREIGN KEY (ra_professor) REFERENCES professor(ra_professor),
    FOREIGN KEY (numero_sala) REFERENCES sala(numero_sala)
);
