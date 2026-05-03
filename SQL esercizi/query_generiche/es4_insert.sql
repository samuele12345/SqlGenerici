/*
ES4 - Popolamento dati di esempio.
Ordine consigliato di esecuzione:
1) products
2) users
3) orders
4) order_items
*/

/* Prodotti di test in due categorie: tech e furniture. */
INSERT INTO products(name, price, category) VALUES
('Mouse',20,'tech'),
('Keyboard',50,'tech'),
('Monitor',200,'tech'),
('Desk',300,'furniture'),
('Chair',150,'furniture'),
('Laptop',1200,'tech'),
('Phone',900,'tech');

/* Utenti di test con data di creazione account. */
INSERT INTO users(name,email,created_at) VALUES
('Mario','mario@mail.com','2023-01-10'),
('Luigi','luigi@mail.com','2023-02-10'),
('Anna','anna@mail.com','2023-03-10'),
('Sara','sara@mail.com','2023-04-10'),
('Paolo','paolo@mail.com','2023-05-10');

/* Ordini associati agli utenti tramite user_id. */
INSERT INTO orders(user_id,order_date) VALUES
(1,'2024-01-10'),
(1,'2024-02-10'),
(2,'2024-01-15'),
(3,'2024-03-01'),
(3,'2024-03-20'),
(4,'2024-04-01');

/*
Dettaglio prodotti acquistati per ciascun ordine.
quantity e' fondamentale per query su ricavi, top prodotti e medie di spesa.
*/
INSERT INTO order_items(order_id,product_id,quantity) VALUES
(1,6,1),
(1,1,2),
(2,2,1),
(2,3,1),
(3,7,1),
(4,1,5),
(5,5,2),
(6,4,1);

