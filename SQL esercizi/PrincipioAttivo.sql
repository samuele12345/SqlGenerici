-- ============================================================
-- File: PrincipioAttivo.sql
-- Descrizione: Tabella PrincipioAttivo, parte dello schema Integratori.
--              Contiene le categorie di principi attivi usati negli integratori.
-- Tabelle: PrincipioAttivo
-- Concetti: PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE PrincipioAttivo(
	Id integer NOT NULL primary key, 
	Nome varchar(30) NOT NULL, 
	Categoria varchar(30) NOT NULL
);

insert into PrincipioAttivo values('101','A','c1');
insert into PrincipioAttivo values('102','B','c1');
insert into PrincipioAttivo values('103','C','c1');
insert into PrincipioAttivo values('104','D','c2');
insert into PrincipioAttivo values('105','E','c3');
insert into PrincipioAttivo values('106','F','c3');

SELECT * FROM PrincipioAttivo
