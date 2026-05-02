-- ============================================================
-- File: notIn.sql
-- Descrizione: Query con NOT IN per trovare i prodotti non presenti
--              in nessun ordine. Alternativa a NOT EXISTS.
-- NOTA: NOT IN può dare risultati inattesi in presenza di NULL;
--       preferire NOT EXISTS per maggiore robustezza.
-- Tabelle usate: products, order_items
-- Concetti: NOT IN, subquery
-- ============================================================

SELECT name FROM products
	SELECT order_items.product_id FROM order_items
)