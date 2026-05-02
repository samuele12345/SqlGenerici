CREATE TABLE users(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50),
	city VARCHAR(50)
);

CREATE TABLE categories(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50)
);

CREATE TABLE products(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50),
	price REAL,
	category_id INTEGER,
	FOREIGN KEY (category_id) REFERENCES categories(id)
	
);

CREATE TABLE orders(
	id SERIAL PRIMARY KEY,
	user_id INTEGER,
	order_date DATE,
	FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE order_items(
	id SERIAL PRIMARY KEY,
	order_id INTEGER,
	product_id INTEGER,
	quantity INTEGER,
	FOREIGN KEY (order_id) REFERENCES orders(id),
	FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE reviews(
	id SERIAL PRIMARY KEY,
	user_id INTEGER,
	product_id INTEGER,
	rating INTEGER,
	CONSTRAINT val_rat CHECK (rating >= 0 AND rating <= 100)
)



