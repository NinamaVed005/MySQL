USE coaching_class_db;

SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE student_name LIKE 'A%' AND student_name LIKE '%SH%';

SELECT * FROM class_marks 
WHERE LENGTH(student_name) = 5;  


SELECT mark_id, student_name, marks_out_of_100
FROM class_marks
WHERE marks_out_of_100 BETWEEN 60 AND 80 AND
exam_date BETWEEN '2026-09-01' AND '2026-09-30';

-- 4 rows returned


SELECT subject, batch, marks_out_of_100
FROM class_marks
WHERE subject IN('Maths','Science') AND
batch IN('Morning', 'Weekend') AND
marks_out_of_100 >= 75;