SELECT name,
CASE 
	WHEN price > 1000 THEN 'costoso'
	ELSE 'economico'
END AS cat_prezzo
FROM products