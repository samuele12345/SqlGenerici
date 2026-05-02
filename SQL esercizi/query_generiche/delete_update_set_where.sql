-- ============================================================
-- File: delete_update_set_where.sql
-- Descrizione: Esempi di DELETE e UPDATE condizionale sulla tabella orders.
--              Elimina gli ordini con id > 4 e riassegna user_id agli ordini
--              rimanenti. Dimostra l'uso combinato di DELETE, UPDATE e WHERE.
-- Tabelle usate: orders
-- Concetti: DELETE, UPDATE, SET, WHERE
-- ============================================================

DELETE FROM orders WHERE id > 4;

UPDATE orders 
SET user_id = 2 WHERE id=1;

UPDATE orders 
SET user_id = 1 WHERE id=2;

UPDATE orders 
SET user_id = 4 WHERE id=3;

UPDATE orders 
SET user_id = 3 WHERE id=4;

SELECT * FROM orders;