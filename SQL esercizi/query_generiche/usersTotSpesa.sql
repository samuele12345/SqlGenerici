-- ============================================================
-- File: usersTotSpesa.sql
-- Descrizione: Calcolo della spesa totale per utente tramite JOIN a 4 tabelle
--              (users → orders → order_items → products). Include una colonna
--              commentata per aggiungere premium_users.
-- Tabelle usate: users, orders, order_items, products
-- Concetti: JOIN multiplo, SUM, GROUP BY
-- ============================================================

/* ALTER TABLE users ADD COLUMN premium_users BOOLEAN; */
/*UPDATE users 
SET premium_users = CASE (
	
	
) */

SELECT users.name, SUM(products.price * order_items.quantity) 
FROM users JOIN orders 
ON users.id = orders.user_id
JOIN order_items 
ON orders.id = order_items.order_id
JOIN products 
ON users.id = products.user_id
GROUP BY users.name

