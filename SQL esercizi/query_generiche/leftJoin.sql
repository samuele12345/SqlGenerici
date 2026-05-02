/* left join serve per mostrare tutti i dati della tabella a sinistra 
del left join, anche se non c'è corrispondenza con alcuni
campi della tabella di destra (che risultano null) */

SELECT courses.title, students.name 
FROM courses LEFT JOIN enrollments
ON courses.id = enrollments.course_id
LEFT JOIN students
ON enrollments.student_id = students.id