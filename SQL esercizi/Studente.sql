-- ============================================================
-- File: Studente.sql
-- Descrizione: Tabella studente con chiave esterna verso corso.
--              Parte dello schema Corso/Studente/Esami.
--              Ogni studente è iscritto a un corso tramite corsoFrequentato.
-- Tabelle: studente (dipende da: corso)
-- Concetti: FOREIGN KEY, PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE studente(
	idStud varchar(5) primary key NOT NULL,
	nome varchar(30) NOT NULL,
	cognome varchar(30) NOT NULL,
    corsoFrequentato varchar(20) NOT NULL,
	foreign key(corsoFrequentato) REFERENCES corso (nomeCorso)
);

INSERT INTO studente(idStud, nome, cognome, corsoFrequentato)
values ('4892', 'mario', 'monti', 'chimica'),
       ('3894', 'carlo', 'magno', 'informatica'),
	   ('4875', 'pino', 'albero', 'falegnameria');

SELECT * FROM studente





