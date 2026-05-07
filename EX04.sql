CREATE DATABASE ss07_ex04;
USE ss07_ex04;

-- Cách 1: dùng WHERE course_id IS NOT NULL 
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Loại bỏ giá trị NULL
);

-- Cách 2: Dùng NOT EXISTS
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
); 