-- tim sv trẻ hơn sv001
SELECT *
FROM students
WHERE birth_date > (
    SELECT birth_date
    FROM students
    WHERE student_id = 'SV001'
);
-- tìm thủ khoa 
SELECT s.student_id, s.name, e.score
FROM students s, enrollments e, courses c
WHERE s.student_id = e.student_id
AND e.course_id = c.course_id
AND c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(score)
    FROM enrollments
);
-- tìm sv chưa đki
SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);
-- xoá khoá học 
DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id
    FROM courses
    WHERE course_name = 'Triết học'
);
DELETE FROM courses
WHERE course_name = 'Triết học';