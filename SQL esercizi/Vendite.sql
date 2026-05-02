-- ============================================================
-- File: Vendite.sql
-- Descrizione: Tabella Vendite collegata a prodotti tramite FK.
--              Contiene molte query commentate che mostrano diversi approcci:
--              JOIN con filtro, SUM per categoria, LEFT JOIN, UNION, EXCEPT.
--              La query attiva usa UNION e EXCEPT per trovare date in cui
--              frutta o verdura hanno venduto >= 10 unità, escludendo i formaggi.
-- Tabelle: Vendite (dipende da: prodotti)
-- Concetti: FOREIGN KEY, JOIN, GROUP BY, HAVING, UNION, EXCEPT, SUM, AVG
-- ============================================================

CREATE TABLE Vendite(
	siglaProd integer NOT NULL,
	dataProd date NOT NULL,
	Quality integer NOT NULL,
	FOREIGN KEY (siglaProd) references prodotti(sigla)
);

insert into Vendite values('101','2017-10-18',10);
insert into Vendite values('101','2017-10-19',30);
insert into Vendite values('102','2017-10-19',25);
insert into Vendite values('103','2017-10-18',35);
insert into Vendite values('104','2017-10-19',15);
insert into Vendite values('106','2017-10-18',10);
insert into Vendite values('105','2017-10-18',15);
insert into Vendite values('106','2017-10-19',20);
insert into Vendite values('105','2017-10-19',50);

/*SELECT sigla, nome, dataProd FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE Quality > 25
GROUP BY sigla, nome, dataProd*/

/*SELECT Categoria, SUM(Quality) as NumTotProdotti FROM Prodotti JOIN Vendite ON sigla = siglaProd
GROUP BY Categoria
ORDER BY NumTotProdotti DESC*/

/*select sigla, nome, avg(Quality) as quantitamedia
from prodotti left join vendite on sigla=siglaprod
group by sigla, nome
order by sigla ASC*/

/*select nome
from prodotti join vendite on sigla=siglaprod
where (categoria = 'Frutta' OR categoria = 'Verdura') AND
Quality >=20
GROUP BY nome*/

/*SELECT nome FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE (categoria = 'Frutta' OR categoria = 'Verdura' OR categoria = 'Bevanda') 
AND Quality >= 20
GROUP BY nome*/

/*SELECT sigla, nome FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE Quality < 30 AND (dataProd = '19-10-2017' OR dataProd = '20-10-2017')*/

SELECT dataProd FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE categoria = 'Frutta'
GROUP BY dataProd, Quality
HAVING sum(Quality) >= 10
UNION
SELECT dataProd FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE categoria = 'Verdura'
GROUP BY dataProd, Quality
HAVING sum(Quality) >= 10
EXCEPT
SELECT dataProd FROM Prodotti JOIN Vendite ON sigla = siglaProd
WHERE categoria = 'Formaggio'
GROUP BY dataProd, Quality
HAVING sum(Quality) > 0












