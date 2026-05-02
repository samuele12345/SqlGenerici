-- ============================================================
-- File: postgre.sql
-- Descrizione: Script SQL di setup per il progetto Node/Express.
--              Contiene (commentati) la creazione della tabella tableprova
--              e alcuni insert di dati di test.
--              Da eseguire su PostgreSQL prima di avviare main.js.
-- Tabelle: tableprova
-- Concetti: CREATE TABLE, PRIMARY KEY, VARCHAR, INT, INSERT
-- ============================================================

/*
CREATE TABLE tableprova( // creazione tabella
	id INT PRIMARY KEY,
	nome VARCHAR(50),
	eta INT
)

// inserimento dati nella tabella
INSERT INTO tableprova(id, nome, eta) VALUES(1, 'Samuele', 23),
											(2, 'Marco', 25),
											(3, 'Franco', 27)
*/