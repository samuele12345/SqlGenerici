-- ============================================================
-- File: desc_asc.sql
-- Descrizione: Esempi di ordinamento con ORDER BY. Le prime due query
--              (commentate) mostrano ordinamento per prezzo DESC e ASC.
--              La query attiva ordina per id DESC e poi per prezzo ASC.
-- Tabelle usate: products
-- Concetti: ORDER BY DESC, ORDER BY ASC, ordinamento multiplo
-- ============================================================

/*SELECT * FROM products ORDER BY price DESC;*/
/*SELECT * FROM products ORDER BY price ASC;*/

SELECT * FROM products ORDER BY id DESC, price ASC;