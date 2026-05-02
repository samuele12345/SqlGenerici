-- ============================================================
-- File: nutExistUsers.sql
-- Descrizione: Query con NOT EXISTS per trovare gli utenti che non
--              hanno mai effettuato un ordine. Subquery correlata tra
--              users e orders.
-- Tabelle usate: users, orders
-- Concetti: NOT EXISTS, subquery correlata
-- ============================================================

/* non c'è correlazione tra i campi delle due tabelle */

SELECT u.name
FROM users u
WHERE NOT EXISTS(
	SELECT 1
	FROM orders ord
	WHERE u.id = ord.user_id
)