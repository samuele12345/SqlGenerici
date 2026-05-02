-- ============================================================
-- File: studenti 2.sql
-- Descrizione: Variante della tabella studenti (Studenti2) usata insieme
--              a Esami2. Contiene matricola, dati anagrafici ed età.
-- Tabelle: Studenti2
-- Concetti: PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE Studenti2(
	matricola integer NOT NULL,
	cognome varchar(30) NOT NULL,
	nome varchar(30) NOT NULL,
	età integer NOT NULL,
	PRIMARY KEY(matricola)
);

insert into Studenti2 values(1234,'Rossi','Mario',20);
insert into Studenti2 values(2345,'Verdi','Luca',21);
insert into Studenti2 values(3456,'Bianchi','Maria',19);
insert into Studenti2 values(4567,'Neri','Lucia',20);
insert into Studenti2 values(5678,'Rossini','Laura',20);
insert into Studenti2 values(6789,'Neri','Luca',20);
insert into Studenti2 values(7890,'Rossi','Paolo',20);


SELECT * FROM Studenti2