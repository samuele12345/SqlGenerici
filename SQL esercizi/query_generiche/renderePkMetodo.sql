-- ============================================================
-- File: renderePkMetodo.sql
-- Descrizione: Aggiunta di una FOREIGN KEY tramite ALTER TABLE ADD CONSTRAINT.
--              Collega la colonna id_cat della tabella products alla tabella
--              category. Utile per aggiungere vincoli a tabelle già esistenti.
-- Tabelle usate: products, category
-- Concetti: ALTER TABLE, ADD CONSTRAINT, FOREIGN KEY
-- ============================================================

ALTER TABLE products
FOREIGN KEY (id_cat)
REFERENCES category(id)