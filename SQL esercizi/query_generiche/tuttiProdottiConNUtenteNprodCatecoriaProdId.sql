/*
Elenca, per ogni acquisto, nome utente e dati del prodotto acquistato.
Attenzione: il risultato ha una riga per ogni riga di order_items (non una riga per utente).
*/

SELECT u.name, pr.name, pr.category, pr.id FROM users u
JOIN orders o ON u.id = o.user_id 
JOIN order_items oi ON o.id = oi.order_id
JOIN products pr ON oi.product_id = pr.id

