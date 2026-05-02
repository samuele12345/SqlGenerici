-- ============================================================
-- File: premUsers_udateInJoinHaving.sql
-- Descrizione: Gestione degli utenti premium (premium_users) basata sulla
--              spesa totale (> 1000 euro). Contiene più approcci commentati
--              (NOT IN sconsigliato, reset a FALSE, approccio corretto).
--              La strategia finale: reset a NULL, poi UPDATE con IN e subquery
--              con JOIN e HAVING per identificare i top spender.
-- Tabelle usate: users, orders, order_items, products
-- Concetti: UPDATE, IN con subquery, JOIN multiplo, HAVING, SUM, NULL
-- ============================================================

/* utile a trovare i clienti che hanno speso più di 1000 euro */

/* in alternativa si può impostare tutti a false:
UPDATE users
SET premium_users = FALSE;
e poi impostare su true i premium_users di interesse */

/*
UPDATE users u
SET premium_users = TRUE
WHERE u.id IN(
	SELECT ord.user_id
	FROM orders ord
	JOIN order_items oi
	ON ord.id = oi.order_id
	JOIN products pr
	ON ord.user_id = pr.user_id
	GROUP BY ord.user_id
	HAVING SUM(pr.price * oi.quantity) > 1000
);
*/

/* sconsigliato con not in, usare not exists
UPDATE users u
SET premium_users = FALSE
WHERE u.id NOT IN(
	SELECT ord.user_id
	FROM orders ord
	JOIN order_items oi
	ON ord.id = oi.order_id
	JOIN products pr
	ON ord.user_id = pr.user_id
	GROUP BY ord.user_id
	HAVING SUM(pr.price * oi.quantity) > 1000
);

*/

/* prima setto tutte le celle della colonna premium_users a false
poi setto a true le celle appartenenti alla stessa riga degli id di utenti
che hanno speso più di 1000 euro */

UPDATE users SET premium_users = null 
WHERE premium_users = true OR premium_users = false;


UPDATE users u
SET premium_users = TRUE
WHERE u.id IN(
	SELECT ord.id
	FROM orders ord
	JOIN order_items oi
	ON ord.id = oi.order_id
	JOIN products pr
	ON oi.product_id = pr.id
	GROUP BY ord.id
	HAVING SUM(oi.quantity * pr.price) > 1000
);

SELECT * FROM users



