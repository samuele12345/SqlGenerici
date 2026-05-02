-- ============================================================
-- File: insertEnrollments.sql
-- Descrizione: Inserimento di iscrizioni ai corsi con voto nella tabella
--              enrollments, seguita da una SELECT di verifica.
-- Tabelle usate: enrollments
-- Concetti: INSERT INTO ... VALUES (multi-riga), chiavi esterne implicite
-- ============================================================

INSERT INTO enrollments(student_id, course_id, grade) VALUES (1, 3, 21),
													         (2, 2, 18),
															 (3, 4, 27),
															 (4, 5, 25),
															 (5, 2, 22),
															 (6, 1, 27),
															 (7, 4, 71),
															 (8, 2, 23),
															 (9, 1, 19);
															 

SELECT * FROM enrollments