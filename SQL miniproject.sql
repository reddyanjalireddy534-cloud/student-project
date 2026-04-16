CREATE DATABASE student_project;
USE student_project;
CREATE TABLE students (
 student_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100),
 age INT,
 gender VARCHAR(10)
);
CREATE TABLE courses (
 course_id INT AUTO_INCREMENT PRIMARY KEY,
 course_name VARCHAR(100),
 credits INT
);
CREATE TABLE enrollment (
 enroll_id INT AUTO_INCREMENT PRIMARY KEY,
 student_id INT,
 course_id INT,
 enroll_date DATE,
 UNIQUE(student_id, course_id),
 FOREIGN KEY(student_id) REFERENCES students(student_id),
 FOREIGN KEY(course_id) REFERENCES courses(course_id)
);
CREATE TABLE exams (
 exam_id INT AUTO_INCREMENT PRIMARY KEY,
 student_id INT,
 course_id INT,
 exam_date DATE,
 FOREIGN KEY(student_id) REFERENCES students(student_id),
 FOREIGN KEY(course_id) REFERENCES courses(course_id)
);
CREATE TABLE results (
 result_id INT AUTO_INCREMENT PRIMARY KEY,
 exam_id INT UNIQUE,
 marks INT,
 grade CHAR(2),
 FOREIGN KEY(exam_id) REFERENCES exams(exam_id)
);
INSERT INTO students(name, age, gender) VALUES 
('Arjun', 20, 'Male'),
('Nayana', 21, 'Female'),
('Ravi', 22, 'Male'),
('Divya', 20, 'Female');
INSERT INTO courses(course_name, credits) VALUES 
('Database Systems', 4),
('Python Programming', 3),
('Statistics', 4),
('Machine Learning', 5);
INSERT INTO enrollment(student_id, course_id, enroll_date) VALUES 
(1,1,'2024-01-15'),
(1,2,'2024-01-16'),
(2,1,'2024-01-15'),
(3,3,'2024-01-20'),
(4,4,'2024-01-22');
INSERT INTO exams(student_id, course_id, exam_date) VALUES 
(1,1,'2024-02-20'),
(1,2,'2024-02-21'),
(2,1,'2024-02-20'),
(4,4,'2024-02-25');
INSERT INTO results(exam_id, marks, grade) VALUES 
(1,85,'A'),
(2,78,'B'),
(3,92,'A'),
(4,65,'C');
INSERT INTO results(exam_id, marks, grade) VALUES 
(1,85,'A'),
(2,78,'B'),
(3,92,'A'),
(4,65,'C');
INSERT INTO results(exam_id, marks, grade) VALUES 
(1,85,'A'),
(2,78,'B'),
(3,92,'A'),
(4,65,'C');
-- 1. List all students
SELECT * FROM students;
-- 2. Show all courses
SELECT * FROM courses;
-- 3. Students in Database Systems
SELECT s.name
FROM students s
JOIN enrollment e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Database Systems';
-- 4. Count students per course
SELECT c.course_name, COUNT(e.student_id)
FROM courses c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_name;
-- 5. Exam marks with student & course
SELECT s.name, c.course_name, r.marks
FROM students s
JOIN exams e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN results r ON e.exam_id = r.exam_id;
-- 6. Highest scoring student
SELECT s.name, r.marks
FROM students s
JOIN exams e ON s.student_id = e.student_id
JOIN results r ON e.exam_id = r.exam_id
ORDER BY r.marks DESC
LIMIT 1;
-- 7. Students not enrolled
SELECT name FROM students
WHERE student_id NOT IN (SELECT student_id FROM enrollment); 
-- 8. Courses with no exams
SELECT course_name FROM courses
WHERE course_id NOT IN (SELECT course_id FROM exams);
-- 9. Average marks per course
SELECT c.course_name, AVG(r.marks)
FROM courses c
JOIN exams e ON c.course_id = e.course_id
JOIN results r ON e.exam_id = r.exam_id
GROUP BY c.course_name;
-- 10. Students with grade A
SELECT s.name
FROM students s
JOIN exams e ON s.student_id = e.student_id
JOIN results r ON e.exam_id = r.exam_id
WHERE r.grade = 'A';
-- 11. Exams in February
SELECT * FROM exams
WHERE MONTH(exam_date) = 2;
-- 12. Auto grade
SELECT marks,
CASE
 WHEN marks >= 85 THEN 'A'
 WHEN marks >= 70 THEN 'B'
 WHEN marks >= 50 THEN 'C'
 ELSE 'D'
END AS grade
FROM results;
-- 13. Student with most enrollments
SELECT s.name, COUNT(e.course_id) AS total
FROM students s
JOIN enrollment e ON s.student_id = e.student_id
GROUP BY s.name
ORDER BY total DESC
LIMIT 1;