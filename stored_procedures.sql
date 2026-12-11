-- ============================================================
-- Stored procedures - Gestão de Ocorrências (MariaDB)
-- Apenas os métodos que constam do diagrama de classes.
-- ============================================================
-- USE nome_da_base_de_dados;

DELIMITER $$

-- ------------------------------------------------------------
-- UTILIZADOR
-- ------------------------------------------------------------

-- autenticar(): devolve o utilizador se o email e a palavra-passe estiverem certos
CREATE OR REPLACE PROCEDURE autenticar(
  IN p_email VARCHAR(100),
  IN p_palavraPasse VARCHAR(255)
)
BEGIN
  SELECT idUtilizador, nome, email
  FROM Utilizador
  WHERE email = p_email AND palavraPasse = p_palavraPasse;
END$$

-- registarOcorrencia(): cria uma ocorrência com estado inicial "Aberta"
CREATE OR REPLACE PROCEDURE registarOcorrencia(
  IN p_idUtilizador INT,
  IN p_idLocal INT,
  IN p_tipo VARCHAR(50),
  IN p_data DATE,
  IN p_descricao TEXT,
  IN p_causas TEXT,
  IN p_consequencias TEXT
)
BEGIN
  INSERT INTO Ocorrencia
    (idUtilizador, idLocal, tipo, data, descricao, causasIdentif, consequencias, estado)
  VALUES
    (p_idUtilizador, p_idLocal, p_tipo, p_data, p_descricao, p_causas, p_consequencias, 'Aberta');
END$$

-- consultarOcorrencias(): lista as ocorrências registadas por um utilizador
CREATE OR REPLACE PROCEDURE consultarOcorrencias(IN p_idUtilizador INT)
BEGIN
  SELECT idOcorrencia, tipo, idLocal, data, estado
  FROM Ocorrencia
  WHERE idUtilizador = p_idUtilizador
  ORDER BY data DESC;
END$$

-- ------------------------------------------------------------
-- OCORRENCIA (usadas pelo Gestor em atualizarOcorrencia())
-- ------------------------------------------------------------

-- atualizarDados(): altera os dados de uma ocorrência
CREATE OR REPLACE PROCEDURE atualizarDadosOcorrencia(
  IN p_idOcorrencia INT,
  IN p_tipo VARCHAR(50),
  IN p_data DATE,
  IN p_descricao TEXT,
  IN p_causas TEXT,
  IN p_consequencias TEXT
)
BEGIN
  UPDATE Ocorrencia
  SET tipo = p_tipo, data = p_data, descricao = p_descricao,
      causasIdentif = p_causas, consequencias = p_consequencias
  WHERE idOcorrencia = p_idOcorrencia;
END$$

-- atualizarEstado(): altera o estado de uma ocorrência
CREATE OR REPLACE PROCEDURE atualizarEstadoOcorrencia(
  IN p_idOcorrencia INT,
  IN p_estado VARCHAR(30)
)
BEGIN
  UPDATE Ocorrencia SET estado = p_estado WHERE idOcorrencia = p_idOcorrencia;
END$$

-- ------------------------------------------------------------
-- MEDIDA (usadas pelo Gestor em gerirMedidas())
-- ------------------------------------------------------------

-- criar()
CREATE OR REPLACE PROCEDURE criarMedida(
  IN p_idOcorrencia INT,
  IN p_idGestor INT,
  IN p_descricao TEXT,
  IN p_tipo VARCHAR(50),
  IN p_prazo DATE
)
BEGIN
  INSERT INTO Medida
    (idOcorrencia, idGestor, descricao, tipo, dataRegisto, prazo, estado)
  VALUES
    (p_idOcorrencia, p_idGestor, p_descricao, p_tipo, CURDATE(), p_prazo, 'Pendente');
END$$

-- atualizar()
CREATE OR REPLACE PROCEDURE atualizarMedida(
  IN p_idMedida INT,
  IN p_descricao TEXT,
  IN p_tipo VARCHAR(50),
  IN p_prazo DATE
)
BEGIN
  UPDATE Medida
  SET descricao = p_descricao, tipo = p_tipo, prazo = p_prazo
  WHERE idMedida = p_idMedida;
END$$

-- atualizarEstado()
CREATE OR REPLACE PROCEDURE atualizarEstadoMedida(
  IN p_idMedida INT,
  IN p_estado VARCHAR(30)
)
BEGIN
  UPDATE Medida SET estado = p_estado WHERE idMedida = p_idMedida;
END$$

-- ------------------------------------------------------------
-- GESTOR - gerirTrabalhadores()
-- ------------------------------------------------------------

CREATE OR REPLACE PROCEDURE criarTrabalhador(
  IN p_nome VARCHAR(100),
  IN p_numInterno VARCHAR(20),
  IN p_departamento VARCHAR(100),
  IN p_funcao VARCHAR(100)
)
BEGIN
  INSERT INTO Trabalhador (nome, numInterno, departamento, funcao)
  VALUES (p_nome, p_numInterno, p_departamento, p_funcao);
END$$

CREATE OR REPLACE PROCEDURE atualizarTrabalhador(
  IN p_idTrabalhador INT,
  IN p_nome VARCHAR(100),
  IN p_numInterno VARCHAR(20),
  IN p_departamento VARCHAR(100),
  IN p_funcao VARCHAR(100)
)
BEGIN
  UPDATE Trabalhador
  SET nome = p_nome, numInterno = p_numInterno,
      departamento = p_departamento, funcao = p_funcao
  WHERE idTrabalhador = p_idTrabalhador;
END$$

-- ------------------------------------------------------------
-- GESTOR - gerirLocais()
-- ------------------------------------------------------------

CREATE OR REPLACE PROCEDURE criarLocal(
  IN p_designacao VARCHAR(100),
  IN p_morada VARCHAR(150),
  IN p_tipoLocal VARCHAR(50)
)
BEGIN
  INSERT INTO `Local` (designacao, morada, tipoLocal)
  VALUES (p_designacao, p_morada, p_tipoLocal);
END$$

CREATE OR REPLACE PROCEDURE atualizarLocal(
  IN p_idLocal INT,
  IN p_designacao VARCHAR(100),
  IN p_morada VARCHAR(150),
  IN p_tipoLocal VARCHAR(50)
)
BEGIN
  UPDATE `Local`
  SET designacao = p_designacao, morada = p_morada, tipoLocal = p_tipoLocal
  WHERE idLocal = p_idLocal;
END$$

-- ------------------------------------------------------------
-- OCORRENCIA_TRABALHADOR
-- ------------------------------------------------------------

-- associarTrabalhador()
CREATE OR REPLACE PROCEDURE associarTrabalhador(
  IN p_idOcorrencia INT,
  IN p_idTrabalhador INT
)
BEGIN
  INSERT INTO Ocorrencia_Trabalhador (idOcorrencia, idTrabalhador)
  VALUES (p_idOcorrencia, p_idTrabalhador);
END$$

-- removerTrabalhador()
CREATE OR REPLACE PROCEDURE removerTrabalhador(
  IN p_idOcorrencia INT,
  IN p_idTrabalhador INT
)
BEGIN
  DELETE FROM Ocorrencia_Trabalhador
  WHERE idOcorrencia = p_idOcorrencia AND idTrabalhador = p_idTrabalhador;
END$$

DELIMITER ;
