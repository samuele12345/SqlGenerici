-- ============================================================
-- File: dipendenti.sql
-- Descrizione: Esempio di CREATE TABLE con errore di sintassi
--              (manca il nome della tabella). Utile come esercizio
--              per riconoscere errori comuni nella definizione di tabelle.
-- NOTA: questo file contiene un errore intenzionale (nome tabella mancante).
-- ============================================================

CREATE TABLE (Codice int,
						DATA_ASSUNZIONE date, 
						NOME VARCHAR(50),
						COGNOME VARCHAR(50),
						STIPENDIO decimal);

						