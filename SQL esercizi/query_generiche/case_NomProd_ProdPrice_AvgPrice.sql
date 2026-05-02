SELECT p.name AS nome_prod, p.price AS prod_price,
CASE 
	WHEN p.price > (SELECT AVG(price) FROM products) THEN 'sopra'
	ELSE 'sotto'
END AS average
FROM products p
GROUP BY p.name, p.price