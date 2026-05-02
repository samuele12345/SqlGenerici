-- ============================================================
-- File: 2JoinEnrollments.sql
-- Descrizione: Query con doppio JOIN tra students, enrollments e courses
--              per ottenere il nome dello studente e il titolo del corso.
-- Tabelle usate: students, enrollments, courses
-- Concetti: JOIN multiplo a catena
-- ============================================================

SELECT students.name, courses.title 
FROM students JOIN enrollments
ON students.id = enrollments.student_id
JOIN courses 
ON enrollments.course_id = courses.id