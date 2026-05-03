/*
Aggiorna la data di due ordini specifici e poi mostra lo stato finale della tabella.
In un contesto reale, valutare una transazione (BEGIN/COMMIT) se gli update devono essere atomici.
*/

UPDATE orders SET order_date = '2025-02-01' 
WHERE id = 2;
UPDATE orders SET order_date = '2025-03-01' 
WHERE id = 4;

SELECT * FROM orders;