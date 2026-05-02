/*
SELECT u.name, prod.name, oi.quantity, 
CASE 
	WHEN oi.quantity > 1 THEN 'da ordinare'
	ELSE 'sufficiente'
END AS disponibile, COUNT(ord.user_id) 
FROM users u JOIN orders ord
ON u.id = ord.user_id 
JOIN order_items oi
ON ord.id = oi.order_id
JOIN products prod
ON oi.product_id = prod.id
GROUP BY u.name, prod.name, oi.quantity
ORDER BY oi.quantity;
*/

SELECT 
    u.name AS ut_name,
    prod.name AS prod_name,
    SUM(oi.quantity) AS quantita_ordinata,
    CASE 
        WHEN SUM(oi.quantity) > 1 THEN 'da ordinare'
        ELSE 'sufficiente'
    END AS disponibile,
    COUNT(DISTINCT ord.id) AS numero_ordini
FROM users u
JOIN orders ord ON u.id = ord.user_id 
JOIN order_items oi ON ord.id = oi.order_id
JOIN products prod ON oi.product_id = prod.id
GROUP BY u.name, prod.name
ORDER BY quantita_ordinata DESC;