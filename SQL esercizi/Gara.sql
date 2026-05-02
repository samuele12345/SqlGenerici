-- ============================================================
-- File: Gara.sql
-- Descrizione: Tabella Gara per gestire gare sportive con luogo e lunghezza.
--              Dimostra UPDATE con SET condizionale, uso degli alias (AS)
--              e filtraggio con LIKE su pattern per trovare gare italiane.
-- Tabelle: gara
-- Concetti: UPDATE, SET, WHERE, LIKE con pattern, alias AS
-- ============================================================

CREATE TABLE gara (
	nome varchar(30) NOT NULL,
	luogo varchar(30) NOT NULL,
	nazione varchar(30) NOT NULL,
    lunghezza integer NOT NULL
	
);

INSERT INTO gara(nome, luogo, nazione, lunghezza)
values ('gara1', 'como', 'italia', '2000'),
       ('gara2', 'new york', 'stati uniti', '3000'),
	   ('percorso3', 'firenze', 'italia', '1000'),
	   ('gara3', 'barcellona', 'spagna', '3000');
	   
	   
UPDATE gara
	SET nome = 'gara4'
	WHERE nome = 'percorso3';
	
-- SELECT nome AS percorso FROM gara      utilizzo alias 'percorso' introdotto da as (facoltativo)

UPDATE gara
    SET lunghezza = lunghezza * 2
	WHERE nazione = 'italia';

SELECT * FROM gara 
WHERE nazione LIKE '_t%';






