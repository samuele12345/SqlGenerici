-- ============================================================
-- File: selectSumMultJoinGBy.sql
-- Descrizione: Calcolo della spesa totale per utente con moltiplicazione
--              FUORI da SUM (SUM(price) * quantity). Versione alternativa
--              da confrontare con sommaCostoOrdiniPerUtente.sql dove la
--              moltiplicazione è DENTRO SUM.
-- Tabelle usate: users, products, order_items
-- Concetti: JOIN, SUM, moltiplicazione, GROUP BY
-- ============================================================

SELECT users.name, SUM(products.price) * order_items.quantity AS spesa_totale
FROM users JOIN products ON users.id = products.user_id
JOIN order_items ON products.id = order_items.product_id
GROUP BY users.name, order_items.quantity