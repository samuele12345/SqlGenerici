-- ============================================================
-- File: joinSumGroupByMultiplo.sql
-- Descrizione: JOIN multiplo tra users, products e orders per calcolare
--              la somma dei prezzi dei prodotti per utente e data ordine.
-- Tabelle usate: users, products, orders
-- Concetti: JOIN multiplo, SUM, GROUP BY su più colonne
-- ============================================================

SELECT users.name, SUM(products.price), orders.date 
FROM users JOIN products
ON users.id = products.user_id
JOIN orders ON
users.id = orders.user_id
GROUP BY users.name, orders.date