-- ============================================================
-- File: Autore (con libro).sql
-- Descrizione: Definizione della tabella Autore con chiave primaria
--              composta (Nome, Cognome). Include esempi di INSERT e
--              una query SELECT con filtro LIKE e OR su data di nascita.
-- Tabelle: Autore
-- Concetti: PRIMARY KEY composita, LIKE con pattern, OR
-- ============================================================

CREATE TABLE Autore(
	Nome varchar(30),
	Cognome varchar(30),
	DataNascita date,
	Nazionalità varchar(20),
	primary key(Nome, Cognome)
	
);

INSERT INTO Autore(Nome, Cognome, DataNascita, Nazionalità)
values ('carlo', 'cudiga', NULL, 'italia'),
       ('silvio', 'berlusconi', '29-9-1936', 'italia'),
	   ('claudio', 'bisio', '19-03-1957', 'italia');

select Nome, Cognome FROM Autore
WHERE Nome LIKE '__l%' OR
      DataNascita = '19-03-1957';
      
      





