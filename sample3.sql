CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    date_of_birth DATE,
    enrollment_date DATE
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students (first_name, last_name, email, date_of_birth, enrollment_date)
VALUES 
('Amit', 'Sharma', 'amit@email.com', '2002-05-10', '2024-06-01'),
('Priya', 'Verma', 'priya@email.com', '2001-08-15', '2024-06-01'),
('Rahul', 'Mehta', 'rahul@email.com', '2003-01-20', '2024-06-01');

INSERT INTO Courses (course_name, credits)
VALUES
('SQL Basics', 3),
('Data Analytics', 4),
('Database Design', 3);

INSERT INTO Enrollments (student_id, course_id, grade)
VALUES
(1, 1, 85.5),
(1, 2, 78.0),
(2, 1, 90.0),
(3, 3, 88.5);

SELECT * FROM Students;

SELECT * FROM Students
ORDER BY last_name ASC;

SELECT * FROM Students
WHERE enrollment_date >= '2024-01-01';

SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

SELECT 
    c.course_name,
    AVG(e.grade) AS average_grade
FROM Enrollments e
JOIN Courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT MAX(grade) AS highest_grade
FROM Enrollments;

UPDATE Enrollments
SET grade = 92
WHERE enrollment_id = 3;

DELETE FROM Students
WHERE student_id = 3;

CREATE VIEW Student_Report AS
SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

SELECT * FROM Student_Report;
