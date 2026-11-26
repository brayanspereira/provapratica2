

-- CREATE TABLE jogadores (
--     id SERIAL PRIMARY KEY,
--     nickname VARCHAR(50) NOT NULL UNIQUE,
--     email VARCHAR(100) NOT NULL UNIQUE,
--     senha TEXT NOT NULL,
--     status VARCHAR(20) NOT NULL DEFAULT 'ativo'
--         CHECK (status IN ('ativo', 'inativo', 'banido'))
-- );

-- CREATE TABLE jogos (
--     id SERIAL PRIMARY KEY,
--     nome VARCHAR(100) NOT NULL UNIQUE,
--     categoria VARCHAR(50) NOT NULL
-- );

-- CREATE TABLE partidas (
--     id SERIAL PRIMARY KEY,
--     titulo VARCHAR(100) NOT NULL,
--     jogador_id INT NOT NULL REFERENCES jogadores(id),
--     jogo_id INT NOT NULL REFERENCES jogos(id),
--     data_agendamento TIMESTAMP NOT NULL,
--     status VARCHAR(30) NOT NULL DEFAULT 'Agendada',
--     data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE historico_partidas (
--     id SERIAL PRIMARY KEY,
--     partida_id INT NOT NULL REFERENCES partidas(id),
--     descricao TEXT NOT NULL,
--     data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );


-- INSERT INTO jogadores (nickname, email, senha, status)
-- VALUES
-- ('Player01', 'player01@email.com', 'senha123', 'ativo'),
-- ('Player02', 'player02@email.com', 'senha456', 'ativo'),
-- ('Player03', 'player03@email.com', 'senha789', 'inativo'),
-- ('Player04', 'player04@email.com', 'senha000', 'banido');




-- INSERT INTO jogos (nome, categoria)
-- VALUES
-- ('Valorant', 'FPS'),
-- ('League of Legends', 'MOBA'),
-- ('Counter-Strike 2', 'FPS');




-- CREATE OR REPLACE FUNCTION fn_validar_partida()
-- RETURNS TRIGGER AS $$
-- DECLARE
--     situacao VARCHAR(20);
-- BEGIN
--     SELECT status INTO situacao
--     FROM jogadores
--     WHERE id = NEW.jogador_id;

--     IF situacao IS NULL THEN
--         RAISE EXCEPTION 'Jogador não encontrado.';
--     END IF;

--     IF situacao <> 'ativo' THEN
--         RAISE EXCEPTION 'O jogador não está ativo.';
--     END IF;

--     NEW.data_criacao := CURRENT_TIMESTAMP;

--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;


 

-- CREATE TRIGGER trg_validar_partida
-- BEFORE INSERT ON partidas
-- FOR EACH ROW
-- EXECUTE FUNCTION fn_validar_partida();



-- CREATE OR REPLACE FUNCTION fn_registrar_historico()
-- RETURNS TRIGGER AS $$
-- BEGIN
--     INSERT INTO historico_partidas (partida_id, descricao)
--     VALUES (
--         NEW.id,
--         'Partida cadastrada no sistema.'
--     );

--     RETURN NEW;
-- END;
-- $$ LANGUAGE plpgsql;



-- CREATE TRIGGER trg_registrar_historico
-- AFTER INSERT ON partidas
-- FOR EACH ROW
-- EXECUTE FUNCTION fn_registrar_historico();




-- INSERT INTO partidas (titulo, jogador_id, jogo_id, data_agendamento, status)
-- VALUES
-- ('Final Valorant', 1, 1, '2026-12-10 18:00:00', 'Agendada'),
-- ('Duelo League of Legends', 2, 2, '2026-12-12 19:00:00', 'Agendada'),
-- ('Campeonato CS2', 1, 3, '2026-12-15 20:00:00', 'Agendada');




-- CREATE OR REPLACE VIEW vw_painel_principal AS
-- SELECT
--     jogadores.nickname,
--     partidas.titulo,
--     jogos.categoria,
--     partidas.data_agendamento,
--     partidas.status
-- FROM partidas
-- INNER JOIN jogadores
--     ON partidas.jogador_id = jogadores.id
-- INNER JOIN jogos
--     ON partidas.jogo_id = jogos.id;



-- CREATE OR REPLACE FUNCTION fn_buscar_jogadores(termo TEXT)
-- RETURNS TABLE (
--     id INT,
--     nickname VARCHAR(50),
--     email VARCHAR(100),
--     status VARCHAR(20)
-- ) AS $$
-- BEGIN
--     RETURN QUERY
--     SELECT
--         jogadores.id,
--         jogadores.nickname,
--         jogadores.email,
--         jogadores.status
--     FROM jogadores
--     WHERE jogadores.nickname ILIKE '%' || termo || '%'
--        OR jogadores.email ILIKE '%' || termo || '%';
-- END;
-- $$ LANGUAGE plpgsql;


-- CREATE OR REPLACE VIEW vw_cronograma_partidas AS
-- SELECT
--     partidas.id,
--     partidas.titulo,
--     jogadores.nickname,
--     jogos.nome AS jogo,
--     partidas.data_agendamento,
--     partidas.status,
--     DATE(partidas.data_agendamento) - CURRENT_DATE
--         AS dias_restantes
-- FROM partidas
-- INNER JOIN jogadores
--     ON partidas.jogador_id = jogadores.id
-- INNER JOIN jogos
--     ON partidas.jogo_id = jogos.id
-- ORDER BY partidas.data_agendamento ASC;


-- -
-- SELECT * FROM vw_painel_principal;


-- SELECT * FROM fn_buscar_jogadores('Player');


-- SELECT * FROM vw_cronograma_partidas;

-- SELECT * FROM historico_partidas;

