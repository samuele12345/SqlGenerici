-- ============================================================
-- File: dipenenti1.sql
-- Descrizione: Definizione corretta della tabella dipendenti1.
--              Contiene i campi anagrafici e lo stipendio dei dipendenti.
-- Tabelle: dipendenti1
-- Concetti: CREATE TABLE, tipi di dato (int, date, varchar, decimal)
-- ============================================================

CREATE TABLE dipendenti1 (Codice int,
						DATA_ASSUNZIONE date, 
						NOME VARCHAR(50),
						COGNOME VARCHAR(50),
						STIPENDIO decimal);

						