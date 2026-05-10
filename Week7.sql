SELECT VALUE(alias)
FROM THE(
    SELECT column_name
    FROM relational_table
    WHERE column_name =value)alias;


SELECT VALUE(i)
FROM THE(
    SELECT invoice_item
    FROM invoices
    WHERE invoice_number = 10007) i;
 

SELECT SUM(balance), dept
FROM staff
GROUP BY dept;

SELECT SUM(BALANCE), dept
FROM staffs
GROUP BY dept
HAVING AVG(BALANCE)>200;

SELECT  tablename1.columnname,
columnname
FROM tablename1
INNER JOIN tablename2
ON tablename1.pk=tablename2.fk;


SELECT personal_details.first_name,
first_name
FROM personal_details
INNER JOIN staff
ON personal_details.staff_id=staff.staff_id;





SELECT student.first_name,student_assesment
FROM student
RIGHT JOIN student_assesment
ON student.student_id=student_assesment.student_id;



SELECT sa.student_id, a.name, sa.grade
FROM student_assessments sa RIGHT JOIN assessments a
ON sa.assessment_id = a.assessment_id;


SELECT sa.student_id, a.name, sa.grade
FROM assessments a LEFT JOIN student_assessments sa
ON sa.assessment_id = a.assessment_id;



SELECT tablename.attribute, tablename.attribute
FROM tablename1
FULL OUTER JOIN tablename2
ON tablename1.pk = tablename2.fk ;



SELECT l.lecturer_id, l.name
FROM lecturers l
WHERE l.lecturer_id IN (
SELECT cl.lecturer_id
FROM course_lecturers cl);