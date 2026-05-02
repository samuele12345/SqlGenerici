-- ============================================================
-- File: Prodotti.sql
-- Descrizione: Tabella prodotti con categorie alimentari (pasta, bevande,
--              formaggi, frutta, verdura). Utilizzata nello schema Vendite.
-- Tabelle: prodotti
-- Concetti: PRIMARY KEY, NOT NULL, INSERT, SELECT
-- ============================================================

CREATE TABLE prodotti(
	sigla integer NOT NULL,
	nome varchar(30) NOT NULL,
	categoria varchar(30) NOT NULL,
	primary key (sigla)
);

insert into Prodotti values('101','Spaghetti','Pasta');
insert into Prodotti values('102','Acqua','Bevanda');
insert into Prodotti values('103','Gorgonzola','Formaggio');
insert into Prodotti values('104','Mela','Frutta');
insert into Prodotti values('105','Pera','Frutta');
insert into Prodotti values('106','Cavolo','Verdura');
insert into Prodotti values('107','Carota','Verdura');

SELECT * FROM Prodotti

