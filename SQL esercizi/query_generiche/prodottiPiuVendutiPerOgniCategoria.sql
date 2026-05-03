/*
Obiettivo: trovare il/i prodotto/i piu' venduto/i per ogni categoria.
Nota: la query restituisce anche eventuali ex aequo (stesso totale venduto nella categoria).
*/

/*
SELECT pr.id, pr.name, pr.category, 
SUM(oi.quantity) AS tot
FROM products pr
JOIN order_items oi 
ON pr.id = oi.product_id
GROUP BY pr.id
*/

/*
SELECT * FROM order_items
*/

/* Qui sales è la CTE: esiste solo durante questa query.  
CTE sta per Common Table Expression: sottoquery nominata che 
si definisce con WITH all’inizio della query, per rendere l'SQL più leggibile 
e riusabile dentro quella singola istruzione.*/

WITH sales AS (
	SELECT pr.id, pr.name, pr.category,
	SUM(oi.quantity) AS tot
	FROM products pr
	JOIN order_items oi 
	ON pr.id = oi.product_id
	GROUP BY pr.id
)
SELECT * FROM sales s1
WHERE tot = (
	SELECT MAX(tot)
	FROM sales s2
	WHERE s1.category = s2.category
)






















