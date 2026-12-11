-- ============================================================
-- Criação das tabelas - Gestão de Ocorrências (MariaDB)
-- Baseado no diagrama de classes.
-- ============================================================

CREATE DATABASE IF NOT EXISTS gestao_acidentes
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE gestao_acidentes;

-- ------------------------------------------------------------
-- Utilizador
-- ------------------------------------------------------------
CREATE TABLE Utilizador (
  idUtilizador INT AUTO_INCREMENT PRIMARY KEY,
  nome         VARCHAR(100) NOT NULL,
  email        VARCHAR(100) NOT NULL UNIQUE,
  palavraPasse VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Gestor (herda de Utilizador: a chave primária é também FK)
-- ------------------------------------------------------------
CREATE TABLE Gestor (
  idUtilizador INT PRIMARY KEY,
  CONSTRAINT fk_gestor_utilizador
    FOREIGN KEY (idUtilizador) REFERENCES Utilizador (idUtilizador)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Local
-- ------------------------------------------------------------
CREATE TABLE `Local` (
  idLocal     INT AUTO_INCREMENT PRIMARY KEY,
  designacao  VARCHAR(100) NOT NULL,
  morada      VARCHAR(150),
  tipoLocal   VARCHAR(50)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Ocorrencia
-- ------------------------------------------------------------
CREATE TABLE Ocorrencia (
  idOcorrencia  INT AUTO_INCREMENT PRIMARY KEY,
  idUtilizador  INT NOT NULL,
  idLocal       INT NOT NULL,
  tipo          ENUM('Acidente','Quase-acidente','Incidente') NOT NULL,
  data          DATE NOT NULL,
  descricao     TEXT,
  causasIdentif TEXT,
  consequencias TEXT,
  estado        ENUM('Aberta','Em analise','Resolvida') NOT NULL DEFAULT 'Aberta',
  CONSTRAINT fk_ocorrencia_utilizador
    FOREIGN KEY (idUtilizador) REFERENCES Utilizador (idUtilizador),
  CONSTRAINT fk_ocorrencia_local
    FOREIGN KEY (idLocal) REFERENCES `Local` (idLocal)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Medida
-- ------------------------------------------------------------
CREATE TABLE Medida (
  idMedida     INT AUTO_INCREMENT PRIMARY KEY,
  idOcorrencia INT NOT NULL,
  idGestor     INT NOT NULL,
  descricao    TEXT NOT NULL,
  tipo         ENUM('Corretiva','Preventiva') NOT NULL,
  dataRegisto  DATE NOT NULL,
  prazo        DATE,
  estado       ENUM('Pendente','Em curso','Concluida') NOT NULL DEFAULT 'Pendente',
  CONSTRAINT fk_medida_ocorrencia
    FOREIGN KEY (idOcorrencia) REFERENCES Ocorrencia (idOcorrencia),
  CONSTRAINT fk_medida_gestor
    FOREIGN KEY (idGestor) REFERENCES Gestor (idUtilizador)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Trabalhador
-- ------------------------------------------------------------
CREATE TABLE Trabalhador (
  idTrabalhador INT AUTO_INCREMENT PRIMARY KEY,
  nome          VARCHAR(100) NOT NULL,
  numInterno    VARCHAR(20) NOT NULL UNIQUE,
  departamento  VARCHAR(100),
  funcao        VARCHAR(100)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Ocorrencia_Trabalhador (tabela associativa, relação N:N)
-- ------------------------------------------------------------
CREATE TABLE Ocorrencia_Trabalhador (
  idOcorrencia  INT NOT NULL,
  idTrabalhador INT NOT NULL,
  PRIMARY KEY (idOcorrencia, idTrabalhador),
  CONSTRAINT fk_ot_ocorrencia
    FOREIGN KEY (idOcorrencia) REFERENCES Ocorrencia (idOcorrencia)
    ON DELETE CASCADE,
  CONSTRAINT fk_ot_trabalhador
    FOREIGN KEY (idTrabalhador) REFERENCES Trabalhador (idTrabalhador)
    ON DELETE CASCADE
) ENGINE=InnoDB;
