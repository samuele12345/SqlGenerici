/*
SELECT u.name FROM users u
WHERE EXISTS(
	SELECT 1
	FROM orders ord
	WHERE u.id = ord.user_id
)
*/


SELECT u.name,
CASE
	WHEN oi.quantity > 0 THEN oi.quantity
	ELSE 0
END AS quant_ordinata, 
CASE 
	WHEN ord.user_id IS NOT NULL
	THEN true ELSE false
END AS ha_ordinato
FROM users u FULL JOIN orders ord
ON u.id = ord.user_id
FULL JOIN order_items oi
ON ord.id = oi.order_id
GROUP BY u.name, oi.quantity, ord.user_id
ORDER BY quant_ordinata DESC


