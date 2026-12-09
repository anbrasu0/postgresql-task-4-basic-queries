DROP TABLE IF EXISTS students CASCADE;
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(50),
    age INT,
    marks INT,
    city VARCHAR(50)
);


INSERT INTO students (student_name, department, age, marks, city)
VALUES
('Arun', 'CSE', 19, 85, 'Erode'),
('Bala', 'ECE', 20, 78, 'Salem'),
('Kumar', 'CSE', 19, 92, 'Chennai'),
('Divya', 'IT', 20, 88, 'Erode'),
('Priya', 'IT', 21, 95, 'Coimbatore'),
('Rahul', 'ECE', 19, 72, 'Salem'),
('Sneha', 'CSE', 20, 90, 'Chennai'),
('Vijay', 'MECH', 21, 65, 'Erode'),
('Kaviya', 'IT', 19, 82, 'Madurai'),
('Manoj', 'CSE', 22, 75, 'Coimbatore');

SELECT * FROM students;

SELECT * FROM students
WHERE department = 'CSE';

SELECT * FROM students
ORDER BY marks DESC;

SELECT * FROM students
LIMIT 5;

SELECT * FROM students
WHERE student_name LIKE 'A%';

SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(marks) AS average_marks
FROM students;

SELECT MAX(marks) AS highest_marks
FROM students;

SELECT MIN(marks) AS lowest_marks
FROM students;

SELECT department, SUM(marks) AS total_marks
FROM students
GROUP BY department
ORDER BY department;



