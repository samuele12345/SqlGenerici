/*
Schema base per esercizi e-commerce.
Nota: in questo file i primi 3 CREATE TABLE sono lasciati commentati per uso didattico.
Se vuoi eseguire tutto da zero, decommenta prima users, orders e products.
*/

/*
Tabella utenti:
- id: chiave primaria auto-incrementale
- email_check: vincolo minimo per evitare email senza '@'
- premium_users: flag opzionale per esercizi su filtri booleani
*/
/*
CREATE TABLE users(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50),
	email VARCHAR(50) CONSTRAINT email_check CHECK(email LIKE '%@%'),
	created_at DATE,
	premium_users BOOLEAN
)
*/


/*
Tabella ordini:
- ogni ordine appartiene a un utente (FK su users)
- order_date serve per query temporali (BETWEEN, YEAR, ecc.)
*/
/*
CREATE TABLE orders(
	id SERIAL PRIMARY KEY,
	user_id INTEGER,
	order_date DATE,
	FOREIGN KEY (user_id) REFERENCES users(id)
)
*/

/*
Tabella prodotti:
- category permette esercizi su raggruppamenti per categoria
- price e' REAL per semplificare gli esempi (in produzione meglio NUMERIC)
*/
/*
CREATE TABLE products(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50),
	price REAL,
	category VARCHAR(50)
)
*/

/*
Tabella ponte ordine-prodotto:
- un ordine puo' contenere piu' prodotti
- lo stesso prodotto puo' comparire in ordini diversi
- quantity indica quante unita' sono state acquistate
*/
CREATE TABLE order_items(
	id SERIAL PRIMARY KEY,
	order_id INTEGER,
	product_id INTEGER,
	quantity INTEGER,
	FOREIGN KEY (order_id) REFERENCES orders(id),
	FOREIGN KEY (product_id) REFERENCES products(id)
)







