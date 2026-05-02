-- ============================================================
-- File: insertCourses.sql
-- Descrizione: Inserimento di corsi nella tabella courses con nome corso
--              e insegnante. Seguito da una SELECT per verifica.
-- Tabelle usate: courses
-- Concetti: INSERT INTO ... VALUES (multi-riga), SELECT *
-- ============================================================

INSERT INTO courses(title, teacher) VALUES ('storia', 'Mario'),
										   ('matematica', 'Giorgio'),
										   ('filosofia', 'Gregorio'),
										   ('economia', 'Pino'),
										   ('analisi', 'Giovanni');

SELECT * FROM courses