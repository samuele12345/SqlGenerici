/*
Elenca i prodotti mai acquistati.
Pattern: anti-join con NOT EXISTS.
Vantaggio didattico: evita JOIN + GROUP BY/HAVING e rende chiara l'assenza di righe correlate.
*/

SELECT p.name, p.id FROM products p
WHERE NOT EXISTS(
	SELECT 1
	FROM order_items oi
	WHERE p.id = oi.product_id
);