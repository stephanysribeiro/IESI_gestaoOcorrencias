-- Exemplos de utilização das stored procedures mais importantes
-- Os ids (1) têm de existir nas tabelas; ajuste-os se for preciso.
-- Execute pela ordem em que estão.

-- Utilizador
CALL autenticar('ana@empresa.pt', 'palavra-passe');
CALL registarOcorrencia(1, 1, 'Quase-acidente', CURDATE(), 'Piso escorregadio junto à entrada', 'Piso molhado', 'Sem feridos');
CALL consultarOcorrencias(1);

-- Gestor
CALL atualizarEstadoOcorrencia(1, 'Em analise');
CALL criarMedida(1, 1, 'Sinalizar e secar a zona de passagem', 'Corretiva', DATE_ADD(CURDATE(), INTERVAL 7 DAY));
CALL associarTrabalhador(1, 1);

-- Verificação
CALL consultarOcorrencias(1);
SELECT * FROM Medida;
SELECT * FROM Ocorrencia_Trabalhador;
