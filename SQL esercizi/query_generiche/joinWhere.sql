-- ============================================================
-- File: joinWhere.sql
-- Descrizione: JOIN tra students e enrollments filtrato con WHERE
--              per mostrare solo gli studenti con voto maggiore di 27.
-- Tabelle usate: students, enrollments
-- Concetti: JOIN, WHERE con filtro numerico
-- ============================================================

SELECT students.name, enrollments.grade
FROM  students JOIN enrollments
ON students.id = enrollments.student_id
WHERE grade > 27