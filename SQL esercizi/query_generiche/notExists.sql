-- ============================================================
-- File: notExists.sql
-- Descrizione: Query con NOT EXISTS per trovare i prodotti mai ordinati.
--              Dimostra la subquery correlata: per ogni prodotto controlla
--              se esiste almeno un record in order_items associato.
-- Tabelle usate: products, order_items
-- Concetti: NOT EXISTS, subquery correlata
-- ============================================================
/* “Esiste almeno una riga collegata?” 
ritorna tutte le righe non collegate */

SELECT p.name 
FROM products p
WHERE NOT EXISTS(
	SELECT 1
	FROM order_items o
		WHERE p.id = o.product_id
)