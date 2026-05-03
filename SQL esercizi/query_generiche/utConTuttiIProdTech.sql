/*
Obiettivo: utenti che hanno acquistato tutti i prodotti della categoria tech.
Tecnica: doppio NOT EXISTS (quantificatore universale in SQL).
Lettura logica: "non esiste un prodotto tech per cui non esiste un acquisto dell'utente".
*/

/*
INSERT INTO orders(user_id, order_date) VALUES
(1, '2025-02-07')
*/

/*
INSERT INTO order_items(order_id, product_id, quantity) VALUES
(7, 7, 3)
*/

/*
Le due INSERT sopra servono come esempio per completare i dati di test.
Se un utente non ha comprato anche un solo prodotto tech, viene escluso dal risultato.
*/
SELECT u.id, u.name
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM products p
    WHERE p.category='tech'
    AND NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN order_items oi ON o.id=oi.order_id
        WHERE o.user_id=u.id
        AND oi.product_id=p.id
    )
);



