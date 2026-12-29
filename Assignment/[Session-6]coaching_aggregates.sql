USE coaching_class_db;

SELECT 
COUNT(subject) AS paper_count,
ROUND(AVG(marks_out_of_100),2) AS avg_marks,
SUM(marks_out_of_100) AS total_marks,
MIN(marks_out_of_100) AS min_marks,
MAX(marks_out_of_100) AS MAX_marks
FROM class_marks;


SELECT MIN(attendance_pct) AS lowest_attendance, MAX(attendance_pct) AS highest_attendance, ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE batch = 'Evening';


SELECT COUNT(subject) AS papers_below_35
FROM class_marks
WHERE marks_out_of_100 < 35;

SELECT
ROUND(
(SELECT COUNT(marks_out_of_100) FROM class_marks WHERE marks_out_of_100 >= 75) * 100.0 / COUNT(marks_out_of_100), 2) AS distinction_pct
FROM class_marks;







