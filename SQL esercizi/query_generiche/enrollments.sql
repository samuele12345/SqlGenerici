-- ============================================================
-- File: enrollments.sql
-- Descrizione: Inserimento di studenti nella tabella students.
-- NOTA: la sintassi VALUES multipla è scritta in modo non standard
--       (VALUES ripetuto), potrebbe causare errori a seconda del DBMS.
-- Tabelle usate: students
-- Concetti: INSERT INTO ... VALUES
-- ============================================================

INSERT INTO students(name, city) VALUES('Franco', 'Catania');
								 VALUES('Giovanni', 'Milano');
								 VALUES('Mario', 'Bari');
								 VALUES('Filippo', 'Lecce');
								 VALUES('Carlo', 'Perugia');