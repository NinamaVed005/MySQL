USE coaching_class_db;

SELECT DISTINCT student_name 
FROM class_marks;

SELECT DISTINCT subject, batch
FROM class_marks;


SELECT student_name, subject, marks_out_of_100
FROM  class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC;


SELECT subject, marks_out_of_100
FROM class_marks
WHERE subject = 'Maths'
ORDER BY marks_out_of_100 DESC
LIMIT 5;


SELECT * FROM class_marks
ORDER BY mark_id
LIMIT 5 OFFSET 5;

SELECT attendance_pct
FROM class_marks
ORDER BY attendance_pct ASC 
LIMIT 3;



