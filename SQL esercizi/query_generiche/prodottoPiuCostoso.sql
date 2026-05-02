-- ============================================================
-- File: prodottoPiuCostoso.sql
-- Descrizione: Trova il prodotto più venduto (per quantità totale ordinata)
--              tramite JOIN, GROUP BY, ORDER BY DESC e LIMIT 1.
-- Tabelle usate: products, order_items
-- Concetti: JOIN, SUM, GROUP BY, ORDER BY DESC, LIMIT
-- ============================================================

SELECT products.name, SUM(order_items.quantity) AS prod_quant
FROM products JOIN order_items ON 
products.id = order_items.product_id 
GROUP BY products.name
ORDER BY prod_quant DESC
LIMIT 1;