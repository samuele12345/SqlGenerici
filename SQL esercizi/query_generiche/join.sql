-- ============================================================
-- File: join.sql
-- Descrizione: Query base con INNER JOIN tra orders e users per
--              ottenere i dettagli dell'ordine insieme al nome utente.
--              Dimostra l'uso di alias di colonna con AS.
-- Tabelle usate: orders, users
-- Concetti: JOIN, ON, alias di colonna (AS)
-- ============================================================

SELECT orders.id, orders.user_id AS us_id, orders.date, users.name
FROM orders JOIN users
ON orders.user_id = users.id;