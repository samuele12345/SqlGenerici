-- ============================================================
-- File: sommaCostoOrdiniPerUtente.sql
-- Descrizione: Calcolo corretto della spesa totale per utente:
--              SUM(price * quantity) con la moltiplicazione DENTRO SUM.
--              Versione corretta rispetto a selectSumMultJoinGBy.sql.
-- Tabelle usate: users, products, order_items
-- Concetti: JOIN, SUM con espressione, GROUP BY
-- ============================================================

SELECT users.name, SUM(products.price * order_items.quantity) AS spesa_totale
FROM users JOIN products ON users.id = products.user_id
JOIN order_items ON products.id = order_items.product_id
GROUP BY users.name