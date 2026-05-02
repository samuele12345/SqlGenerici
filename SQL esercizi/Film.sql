-- ============================================================
-- File: Film.sql
-- Descrizione: Tabella Film autonoma (senza relazioni con Attori).
--              Contiene un catalogo di film classici con anno, nazione,
--              regista e stile. La query finale filtra i film degli anni '60
--              ordinati per anno decrescente.
-- Tabelle: Film
-- Concetti: SELECT, WHERE con range, ORDER BY DESC
-- ============================================================

CREATE TABLE Film(
	anno integer,
	nazione varchar(50),
	regista varchar(50),
	stile varchar(50)
);


insert into Film values(1,'The Good, the Bad and the Ugly',1966,'USA','Sergio Leone','Western');
insert into Film values(2,'Once Upon a Time in the West',1968,'USA','Sergio Leone','Western');
insert into Film values(3,'Django Unchained',2012,'USA','Quentin Tarantino','Western');
insert into Film values(4,'For a Few Dollars More',1965,'USA','Sergio Leone','Western');
insert into Film values(5,'The Treasure of the Sierra Madre',1948,'USA','John Huston','Western');
insert into Film values(6,'Unforgiven',1992,'USA','Clint Eastwood','Western');
insert into Film values(7,'The General',1926,'Italy','Buster Keaton','Western');
insert into Film values(8,'Butch Cassidy and the Sundance Kid',1969,'USA','George Roy Hill','Western');
insert into Film values(9,'The Man Who Shot Liberty Valance',1962,'USA','John Ford','Western');
insert into Film values(10,'Revenant - Redivivo',2015,'USA','Alejandro Gonzalez Inarritu','Western');
insert into Film values(11,'Dances with Wolves',1990,'USA','Kevin Costner','Western');
insert into Film values(12,'A Fistful of Dollars',1964,'USA','Sergio Leone','Western');
insert into Film values(13,'The Shawshank Redemption',1994,'USA','Frank Darabont','Drama');
insert into Film values(14,'The Godfather',1972,'USA','Francis Ford Coppola','Crime');
insert into Film values(15,'The Godfather: Part II',1974,'USA','Francis Ford Coppola','Crime');
insert into Film values(16,'The Dark Knight',2008,'USA','Christopher Nolan','Action');
insert into Film values(17,'Angry Men',1957,'USA','Sidney Lumet','Crime');

SELECT titolo, nazione, anno FROM Film 
WHERE (1965 < anno) AND (anno < 1970)
ORDER BY anno DESC




