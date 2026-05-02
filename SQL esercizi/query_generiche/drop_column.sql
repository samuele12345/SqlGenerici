-- ============================================================
-- File: drop_column.sql
-- Descrizione: Esempio di ALTER TABLE per rimuovere una colonna esistente
--              dalla tabella products, seguito da una SELECT di verifica.
-- Tabelle usate: products
-- Concetti: ALTER TABLE, DROP COLUMN
-- ============================================================

ALTER TABLE products DROP COLUMN categoria;
SELECT * FROM products