-- ============================================================
-- File: Integratori.sql
-- Descrizione: Tabella Integratori collegata a Produttori e PrincipioAttivo
--              tramite chiavi esterne con CASCADE. Contiene query commentate
--              per analisi avanzate (EXISTS, NOT IN, DISTINCT) e una query
--              finale con HAVING ... >= ALL per trovare il produttore con
--              la maggiore varietà di principi attivi.
-- Tabelle: Integratori (dipende da: Produttori, PrincipioAttivo)
-- Concetti: FOREIGN KEY, CASCADE, GROUP BY, HAVING, ALL, EXISTS, NOT IN
-- ============================================================

CREATE TABLE Integratori(
	Codice integer NOT NULL, 
	Nome varchar(30) NOT NULL, 
	PrincipioAttivo integer NOT NULL, 
	Produttore integer NOT NULL, 
	Prezzo integer NOT NULL,
	foreign key(Produttore) references Produttori(CodiceProduttore)
	ON DELETE CASCADE
	ON UPDATE CASCADE,
	foreign key(PrincipioAttivo) references PrincipioAttivo(id)
	ON DELETE CASCADE
	ON UPDATE CASCADE
);

insert into Integratori values('10001','IntegratoreA','101','1003',10);
insert into Integratori values('10002','IntegratoreB','102','1003',11);
insert into Integratori values('10003','IntegratoreC','103','1004',12);
insert into Integratori values('10004','IntegratoreD','103','1004',11);
insert into Integratori values('10005','IntegratoreE','101','1005',11);
insert into Integratori values('10006','IntegratoreF','101','1004',12);
insert into Integratori values('10007','IntegratoreG','101','1002',13);
insert into Integratori values('10008','IntegratoreH','104','1001',11);
insert into Integratori values('10009','IntegratoreI','105','1001',14);
insert into Integratori values('10010','IntegratoreL','105','1002',16);
insert into Integratori values('10011','IntegratoreM','106','1002',20);
insert into Integratori values('10012','IntegratoreN','104','1003',12);
insert into Integratori values('10013','IntegratoreO','102','1001',13);
insert into Integratori values('10014','IntegratoreP','102','1001',11);
insert into Integratori values('10015','IntegratoreQ','103','1001',10);

/*SELECT PrincipioAttivo, count(*) AS numOccorrenze FROM Integratori
GROUP BY PrincipioAttivo
HAVING count(*) > 3*/

/*SELECT nome FROM Integratori as I
WHERE exists(SELECT nome FROM Integratori WHERE 
			I.PrincipioAttivo=PrincipioAttivo and
			I.codice <> codice and I.Produttore <> Produttore ) */


/*SELECT DISTINCT p.nome FROM
Integratori I JOIN Produttori P ON I.Produttore = P.CodiceProduttore WHERE
PrincipioAttivo NOT IN (SELECT DISTINCT PrincipioAttivo FROM Integratori WHERE 
						I.codice <> codice
					    AND I.Produttore <> Produttore)*/

			  
SELECT I.Produttore, P.Nome FROM Integratori I JOIN Produttori P ON 
I.Produttore = P.CodiceProduttore
GROUP BY I.Produttore, P.Nome
HAVING COUNT(DISTINCT I.PrincipioAttivo) >= ALL
(SELECT COUNT(DISTINCT I.PrincipioAttivo) FROM Integratori
 WHERE I.Produttore <> Produttore 
 GROUP BY PrincipioAttivo)























