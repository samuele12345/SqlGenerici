/*
ES4 - Script DDL.
Qui sono definiti gli oggetti principali del mini dataset (users, orders, products, order_items).
I primi 3 blocchi sono commentati: decommentali se devi ricreare lo schema completo da zero.
*/

/*
Tabella users con controllo minimo sull'email.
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
Tabella orders con FK verso users.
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
Tabella products: utile per query su prezzo, categoria e aggregazioni.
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
Tabella order_items (dettaglio ordine):
ogni riga rappresenta un prodotto acquistato in un ordine.
*/
CREATE TABLE order_items(
	id SERIAL PRIMARY KEY,
	order_id INTEGER,
	product_id INTEGER,
	quantity INTEGER,
	FOREIGN KEY (order_id) REFERENCES orders(id),
	FOREIGN KEY (product_id) REFERENCES products(id)
)







