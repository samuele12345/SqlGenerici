-- ============================================================
-- File: esami.sql
-- Descrizione: Tabella Esami con chiavi esterne verso Corso e Studente.
--              Dimostra l'uso di CASCADE su DELETE/UPDATE e una query
--              con EXCEPT per trovare studenti che non hanno mai preso
--              un voto inferiore a 18.
-- Tabelle: esami (dipende da: corso, studente)
-- Concetti: FOREIGN KEY, CASCADE, JOIN, EXCEPT, GROUP BY
-- ============================================================

CREATE TABLE esami(
	nomCorso varchar(20),
	IDstudIscritto varchar(5),
    voto integer,
	foreign key (nomCorso) REFERENCES corso(nomeCorso)
	ON DELETE CASCADE
	ON UPDATE CASCADE,
	foreign key (IDstudIscritto) REFERENCES studente (idStud)
	ON DELETE CASCADE
	ON UPDATE CASCADE

);


INSERT INTO esami(nomCorso, IDstudIscritto, voto)
values ('chimica', '4892', 23),
       ('informatica', '3894', 26),
	   ('falegnameria', '4875', 30),
	   ('chimica', '3894', 25),
       ('falegnameria', '4892', 17),
	   ('informatica', '4875', 18);
	   
SELECT idStud, nome, cognome FROM Studente 
EXCEPT
SELECT idStud, nome, cognome FROM Studente JOIN esami ON idStud = IDstudIscritto
WHERE voto < 18
GROUP BY idStud, nome, cognome





