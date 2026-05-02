-- ============================================================
-- File: markUpgrade.sql
-- Descrizione: Correzione di un voto anomalo (71) nella tabella enrollments,
--              aggiornato al valore corretto 28. Seguito da SELECT di verifica.
-- Tabelle usate: enrollments
-- Concetti: UPDATE, SET, WHERE, correzione dati errati
-- ============================================================

UPDATE enrollments SET grade = 28 WHERE grade = 71;

SELECT * FROM enrollments
