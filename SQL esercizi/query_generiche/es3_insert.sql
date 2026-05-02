INSERT INTO users VALUES
(1,'Mario','Roma'),
(2,'Luca','Milano'),
(3,'Anna','Milano'),
(4,'Giulia','Torino'),
(5,'Paolo','Roma'),
(6,'Sara','Bologna'),
(7,'Marco','Genova'),
(8,'Elisa','Napoli');

INSERT INTO categories VALUES
(1,'Laptop'),
(2,'Phone'),
(3,'Gaming'),
(4,'Accessories');

INSERT INTO products VALUES
(1,'MacBook',2000,1),
(2,'ThinkPad',1500,1),
(3,'iPhone',1200,2),
(4,'Samsung S',900,2),
(5,'PlayStation',600,3),
(6,'Xbox',550,3),
(7,'Mouse',50,4),
(8,'Keyboard',120,4),
(9,'Monitor',400,4),
(10,'Headset',180,4);

INSERT INTO orders VALUES
(1,1,'2024-01-10'),
(2,2,'2024-02-01'),
(3,1,'2024-02-15'),
(4,3,'2024-03-01'),
(5,6,'2024-03-10');

INSERT INTO order_items VALUES
(1,1,1,1),
(2,1,7,2),
(3,2,3,1),
(4,2,8,1),
(5,3,5,1),
(6,4,9,2),
(7,5,10,3);

INSERT INTO reviews VALUES
(1,1,1,5),
(2,2,1,4),
(3,3,3,5),
(4,4,5,3),
(5,5,7,4);


