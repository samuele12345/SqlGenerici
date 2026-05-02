-- ============================================================
-- File: Corso(con studente e esami).sql
-- Descrizione: Definizione della tabella Corso, prima parte dello
--              schema Corso/Studente/Esami. Contiene dati di esempio
--              per corsi universitari con ore e crediti (CFU).
-- Tabelle: corso
-- Concetti: PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE corso(
	nomeCorso varchar(20) primary key NOT NULL,
	ore integer,
	CFU integer
	
);

INSERT INTO corso(nomeCorso, ore, CFU)
values ('chimica', '30', '8'),
       ('informatica', '35', '9'),
	   ('falegnameria', '27', '7');
	   
SELECT * FROM corso





