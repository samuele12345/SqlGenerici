
/*
Confronto tra IN e EXISTS per filtrare ordini nel 2024.
La prima query usa IN su order_date; in questo caso funziona ma non e' il pattern piu' robusto.
Sotto e' riportata la versione correlata con EXISTS (commentata) per studio.
*/

SELECT u.name, o.order_date FROM
users u JOIN orders o
ON u.id = o.user_id
WHERE o.order_date IN (
	SELECT order_date FROM orders 
	WHERE order_date
	BETWEEN '2024-01-01' AND '2024-12-31' 
)


/*
Per usare EXISTS in modo corretto serve la correlazione: WHERE o2.id = o.id.
Senza correlazione, la sottoquery controlla solo se esiste "qualche" ordine nel 2024,
quindi la condizione rischia di risultare vera per tutte le righe esterne.
Con la correlazione, il controllo viene fatto sull'ordine corrente della query esterna.
*/

/*
SELECT u.name, o.order_date FROM
users u JOIN orders o
ON u.id = o.user_id
WHERE EXISTS(
	SELECT 1
	FROM orders o2
	WHERE o2.id = o.id AND o2.order_date
	BETWEEN '2024-01-01' AND '2024-12-31'
)

*/



