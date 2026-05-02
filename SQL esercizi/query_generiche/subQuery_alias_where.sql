-- ============================================================
-- File: subQuery_alias_where.sql
-- Descrizione: Esempio di subquery come tabella virtuale (inline view)
--              con alias per poter usare l'alias di colonna (N_stud)
--              nella clausola WHERE esterna. La versione commentata mostra
--              l'approccio diretto con HAVING come alternativa.
-- Tabelle usate: students
-- Concetti: Subquery, alias tabella, COUNT, GROUP BY, WHERE su alias
-- ============================================================

/* senza alias
SELECT city, COUNT(city) AS N_stud FROM students
GROUP BY city
HAVING COUNT(city) >= 3;
*/

/* con alis e sub query */
SELECT * FROM(
	SELECT city, COUNT(city) AS N_stud
	FROM students
	GROUP BY city
) t /* alias per la subquery o tabella virtuale, utile per utilizzare l'alias con where,
in caso contrario sarebbe possibile solo con la clausola GROUP BY*/
WHERE N_stud >= 3;
