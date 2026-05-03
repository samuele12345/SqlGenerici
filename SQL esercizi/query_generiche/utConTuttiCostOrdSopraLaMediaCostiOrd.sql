/*
Query avanzata su medie di costo ordine.
Interpretazione della versione finale:
- calcola la media costo-riga (quantity * price) per utente (CTE av)
- mantiene gli utenti con media personale sopra la media globale
- richiede anche che esista almeno una riga d'ordine dell'utente sopra la media globale
*/

/*
WITH avgtab AS (
	
)
*/

/*
SELECT u.name, AVG(pr.price) AS avg_cost_p_aq
FROM users u JOIN orders ord
ON u.id = ord.user_id
JOIN order_items oi ON
ord.id = oi.order_id
JOIN products pr
ON oi.product_id = pr.id
GROUP BY u.name
*/

/* utenti le cui spese totali sono sopra la media delle spese generiche
WITH av AS (
	SELECT u.id, u.name, AVG(oi.quantity*pr.price) AS avgRel
	FROM order_items oi
	JOIN products pr ON
	oi.product_id = pr.id
	JOIN orders ord
	ON oi.order_id = ord.id
	JOIN users u
	ON ord.user_id = u.id
	GROUP BY u.id
)
SELECT * FROM av
WHERE avgREl > (
	SELECT AVG(oi1.quantity * pr1.price)
	FROM order_items oi1 JOIN
	products pr1 ON oi1.product_id = pr1.id
)
*/

/*
Trova id utente, nome utente e media dei costi-riga degli utenti che:
1) hanno media personale sopra la media globale
2) hanno almeno un costo-riga sopra la media globale
Nota: la condizione 2 usa EXISTS, quindi significa "almeno uno", non "tutti".
*/

WITH av AS (
	SELECT u.id, u.name, AVG(oi.quantity*pr.price) AS avgRel
	FROM order_items oi
	JOIN products pr ON
	oi.product_id = pr.id
	JOIN orders ord
	ON oi.order_id = ord.id
	JOIN users u
	ON ord.user_id = u.id
	GROUP BY u.id, u.name
)
SELECT * FROM av
WHERE avgREl > (
	SELECT AVG(oi1.quantity * pr1.price) AS avgTot
	FROM order_items oi1 JOIN
	products pr1 ON oi1.product_id = pr1.id
) AND EXISTS(
	SELECT 1
	FROM order_items oi3 
	JOIN products pr3 
	ON oi3.product_id = pr3.id
	JOIN orders o 
	ON oi3.order_id = o.id
	WHERE o.user_id = av.id
	AND (oi3.quantity * pr3.price) > (
		SELECT AVG(oi4.quantity * pr4.price) 
		FROM order_items oi4 JOIN
		products pr4 ON
		oi4.product_id = pr4.id
	)
) 





