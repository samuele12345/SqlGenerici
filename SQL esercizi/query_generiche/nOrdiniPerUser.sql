SELECT u.name, 
CASE
	WHEN SUM(ord.user_id) IS NULL  THEN 0 
	ELSE SUM(ord.user_id)
END AS n_ordini 
FROM users u
LEFT JOIN orders ord
ON u.id = ord.user_id
GROUP BY u.name