-- ============================================================
-- File: min_max_avg.sql
-- Descrizione: Query che calcola la quantità massima ordinata per ogni
--              prodotto tramite JOIN con order_items. Dimostra MAX con GROUP BY.
-- Tabelle usate: products, order_items
-- Concetti: JOIN, MAX, GROUP BY
-- ============================================================

SELECT products.name, MAX(order_items.quantity) 
FROM products JOIN order_items 
ON products.id = order_items.product_id
GROUP BY products.name;

