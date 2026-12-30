USE coaching_class_db;

SELECT
    batch,
    COUNT(subject) AS papers,
    ROUND(AVG(marks_out_of_100),2) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY batch
ORDER BY avg_marks DESC; 


SELECT
    subject,
    batch,
    COUNT(subject) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks
FROM class_marks
GROUP BY subject, batch
HAVING AVG(marks_out_of_100) >= 60 AND COUNT(subject) >= 3
ORDER BY subject ASC, batch ASC;

SELECT
    batch,
    COUNT(subject) AS papers,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE exam_date >= '2026-09-01'
GROUP BY batch
HAVING AVG(attendance_pct) > 70
ORDER BY avg_attendance DESC;


SELECT
    student_name,
    COUNT(subject) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY student_name
HAVING AVG(marks_out_of_100) >= 70
ORDER BY avg_marks DESC
LIMIT 5;
