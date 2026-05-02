-- ============================================================
-- File: Produttori.sql
-- Descrizione: Tabella Produttori con nazione di provenienza.
--              Parte dello schema Integratori.
-- Tabelle: Produttori
-- Concetti: PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE Produttori(
	CodiceProduttore integer NOT NULL primary key, 
	Nome varchar(30) NOT NULL,
	Nazione varchar(30) NOT NULL
);

insert into Produttori values('1001','ProduttoreA','Italia');
insert into Produttori values('1002','ProduttoreB','Svizzera');
insert into Produttori values('1003','ProduttoreC','Francia');
insert into Produttori values('1004','ProduttoreD','Francia');
insert into Produttori values('1005','ProduttoreE','Italia');

SELECT * FROM Produttori

