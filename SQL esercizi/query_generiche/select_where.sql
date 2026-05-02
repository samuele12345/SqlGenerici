-- ============================================================
-- File: select_where.sql
-- Descrizione: Query SELECT base con filtro WHERE su valore stringa.
--              Restituisce i nomi degli utenti che abitano a Milano.
-- Tabelle usate: users
-- Concetti: SELECT, WHERE, confronto stringa
-- ============================================================

SELECT name FROM users WHERE city = 'Milano';