-- ============================================================
-- File: esami2.sql
-- Descrizione: Variante della tabella Esami (Esami2) collegata a Studenti2.
--              Contiene più query commentate che mostrano diverse tecniche:
--              conteggio esami superati, media voti, raggruppamento per corso.
--              La query attiva mostra studenti promossi e voto medio per corso.
-- Tabelle: Esami2 (dipende da: Studenti2)
-- Concetti: JOIN, GROUP BY, HAVING, COUNT, AVG, WHERE
-- ============================================================

CREATE TABLE Esami2(
	CodiceCorso integer NOT NULL,
	Studente integer NOT NULL,
	Data date  NOT NULL,
	Voto integer NOT NULL,
	foreign key(Studente) references Studenti2(matricola)
);


insert into Esami2 values(1,1234,'10/10/2015',24);
insert into Esami2 values(2,2345,'12/10/2015',26);
insert into Esami2 values(2,3456,'11/10/2015',29);
insert into Esami2 values(1,4567,'10/10/2015',30);
insert into Esami2 values(1,5678,'10/10/2015',28);
insert into Esami2 values(2,1234,'12/10/2015',28);
insert into Esami2 values(1,1234,'10/10/2014',15);
insert into Esami2 values(2,3456,'11/10/2014',14);
insert into Esami2 values(1,4567,'10/10/2014',16);
insert into Esami2 values(1,5678,'10/10/2014',15);
insert into Esami2 values(1,7890,'10/10/2014',18);
insert into Esami2 values(3,5678,'10/10/2014',15);
insert into Esami2 values(3,7890,'10/10/2014',15);
insert into Esami2 values(3,2345,'10/10/2014',15);
insert into Esami2 values(1,2345,'10/10/2014',18);


/*SELECT matricola, cognome, nome, count(*) as NumEsPassati, avg(Voto) as MediaVoti 
FROM studenti2 JOIN esami2 ON matricola=studente
where voto > 18
GROUP BY matricola, cognome, nome
HAVING avg(Voto)> 27 */

/*SELECT matricola, nome, cognome, count(*) as numBocc
FROM studenti2 JOIN esami2 ON Matricola=Studente
where voto < 18
group by matricola, nome, cognome
order by matricola, cognome, nome */

/*SELECT matricola, cognome, nome, count(*)
FROM studenti2 JOIN esami2 ON matricola=studente
where voto >= 18
GROUP BY matricola, cognome, nome
HAVING count(*) >=2*/

SELECT CodiceCorso, count(*) as numStudPromossi, avg(voto) as votoMedio FROM Esami2
WHERE voto >=18
GROUP BY  CodiceCorso














