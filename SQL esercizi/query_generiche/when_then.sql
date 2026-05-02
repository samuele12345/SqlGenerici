-- ============================================================
-- File: when_then.sql
-- Descrizione: Esempio di CASE WHEN THEN in una UPDATE per aggiornare
--              user_id di più ordini in un'unica istruzione basata sull'id.
--              Il commento iniziale spiega la mappatura attesa.
-- Tabelle usate: orders
-- Concetti: UPDATE, CASE WHEN THEN, WHERE IN
-- ============================================================

/*
se id = 1 → user_id = 2
se id = 2 → user_id = 1
se id = 3 → user_id = 4
se id = 4 → user_id = 3
*/

UPDATE orders 
SET
	user_id = CASE id
	WHEN 1 THEN 3
	WHEN 2 THEN 1
	WHEN 3 THEN 2
	WHEN 4 THEN 4
END
WHERE id IN(1,2,3,4);

SELECT * FROM orders;