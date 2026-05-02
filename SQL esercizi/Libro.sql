-- ============================================================
-- File: Libro.sql
-- Descrizione: Tabella Libro con chiave esterna verso Autore (chiave
--              primaria composita). Dimostra: valore DEFAULT per lingua,
--              ALTER TABLE per aggiungere una colonna, e una colonna
--              commentata per DROP COLUMN.
-- Tabelle: Libro (dipende da: Autore)
-- Concetti: FOREIGN KEY su PK composita, DEFAULT, ALTER TABLE ADD/DROP COLUMN
-- ============================================================

CREATE TABLE Libro(
	TitoloLibro varchar(20) primary key,
	nomeAutore varchar(30),
	cognomeAutore varchar(30),
	Lingua varchar(30) default 'italiano',
	FOREIGN KEY (nomeAutore, cognomeAutore) REFERENCES Autore (Nome, Cognome)
	    ON UPDATE CASCADE
	    ON DELETE CASCADE 

);

ALTER TABLE Libro ADD COLUMN Anno INTEGER NOT NULL;
INSERT INTO Libro(TitoloLibro, nomeAutore, cognomeAutore, Lingua, Anno)
values ('il sedano', 'carlo', 'cudiga', default, '1742'),
       ('soldoni', 'silvio', 'berlusconi', 'italiano', '2008'),
	   ('zelig', 'claudio', 'bisio', 'italiano', '2019');

-- ALTER TABLE Libro DROP COLUMN Lingua;
	   




SELECT * FROM Libro



