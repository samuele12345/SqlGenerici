-- ============================================================
-- File: queryInsert.sql
-- Descrizione: Esempi di INSERT per le tabelle products e users,
--              parte dello schema generico e-commerce (orders, users, products).
-- Tabelle usate: products, users
-- Concetti: INSERT INTO ... VALUES con più righe
-- ============================================================

INSERT INTO products(name, price) VALUES
('laptop', 1000),
('mouse', 20),
('keyboard', 50),
('monitor', 200);

INSERT INTO users(name, city) VALUES
('Luca', 'Milano'),
('Anna', 'Roma'),
('Marco', 'Milano'),
('Sara', 'Torino');