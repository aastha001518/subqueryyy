CREATE DATABASE LMS_DBB;
USE LMS_DBB;
CREATE TABLE Students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR (50),
last_name VARCHAR(50),
email VARCHAR(100),
registration_date DATE,
country VARCHAR(50)
);
CREATE TABLE Instructors(
instructor_id INT PRIMARY KEY AUTO_INCREMENT,
instructor_name VARCHAR(100),
specialization VARCHAR(100),
joining_date DATE
);
CREATE TABLE Courses(
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(100),
category VARCHAR(50),
course_fee DECIMAL(10,2),
instructor_id INT,
FOREIGN KEY(instructor_id)
REFERENCES Instructors(instructor_id)
);
CREATE TABLE Enrollments(
enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
course_id INT,
enrollment_date DATE,
completion_status VARCHAR (20),
FOREIGN KEY (course_id)
REFERENCES Courses(course_id)
);
CREATE TABLE Assignments(
assignment_id INT PRIMARY KEY AUTO_INCREMENT,
course_id INT,
assignment_title VARCHAR(100),
max_marks INT,
due_date DATE,
FOREIGN KEY (course_id)
REFERENCES Courses(course_id)
);
CREATE TABLE Submissions(
submisssion_id INT PRIMARY KEY AUTO_INCREMENT,
assignment_id INT,
student_id INT,
marks_obtained INT,
submission_date DATE,
FOREIGN KEY(assignment_id)
REFERENCES Assignments(assignment_id),
FOREIGN KEY (student_id)
REFERENCES Students(student_id)
);
CREATE TABLE Payments (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
amount_paid DECIMAL(10,2),
payment_date DATE ,
payment_method VARCHAR(20),
FOREIGN KEY (student_id)
REFERENCES Students(student_id)
);
INSERT INTO Students (first_name, last_name, email, registration_date, country) VALUES
('Aastha', 'Bastakoti', 'aastha@gmail.com', '2026-01-10', 'Nepal'),
('Rohan', 'Sharma', 'rohan@gmail.com', '2026-01-15', 'India'),
('Emily', 'Johnson', 'emily@gmail.com', '2026-01-20', 'USA'),
('Sita', 'Karki', 'sita@gmail.com', '2026-01-25', 'Nepal'),
('John', 'Smith', 'john@gmail.com', '2026-02-01', 'UK'),
('Priya', 'Singh', 'priya@gmail.com', '2026-02-05', 'India'),
('Michael', 'Brown', 'michael@gmail.com', '2026-02-10', 'Canada'),
('Sara', 'Wilson', 'sara@gmail.com', '2026-02-15', 'Australia'),
('Ram', 'Thapa', 'ram@gmail.com', '2026-02-20', 'Nepal'),
('David', 'Miller', 'david@gmail.com', '2026-02-25', 'USA');
INSERT INTO Instructors (instructor_name, specialization, joining_date) VALUES
('Dr. Ram Prasad', 'Database Management', '2025-01-10'),
('Anita Sharma', 'Web Development', '2025-02-15'),
('David Lee', 'Data Science', '2025-03-20'),
('Susan Clark', 'Machine Learning', '2025-04-10'),
('James Wilson', 'Cyber Security', '2025-05-12'),
('Rita Koirala', 'Java Programming', '2025-06-18'),
('Alex Brown', 'Cloud Computing', '2025-07-25'),
('Maria Garcia', 'Python Programming', '2025-08-05'),
('Kiran Shrestha', 'Networking', '2025-09-14'),
('John Taylor', 'Artificial Intelligence', '2025-10-01');
INSERT INTO Courses (course_name, category, course_fee, instructor_id) VALUES
('SQL Fundamentals', 'Database', 5000.00, 1),
('Advanced Java', 'Programming', 8000.00, 6),
('Full Stack Web Development', 'Web Development', 12000.00, 2),
('Python for Data Science', 'Data Science', 10000.00, 3),
('Machine Learning Basics', 'Data Science', 15000.00, 4),
('Cyber Security Essentials', 'Security', 9000.00, 5),
('Cloud Computing', 'Cloud', 11000.00, 7),
('Python Programming', 'Programming', 7000.00, 8),
('Computer Networking', 'Networking', 8500.00, 9),
('Artificial Intelligence', 'AI', 18000.00, 10);
INSERT INTO Enrollments (student_id, course_id, enrollment_date, completion_status) VALUES
(1, 1, '2026-03-01', 'Completed'),
(2, 2, '2026-03-02', 'In Progress'),
(3, 3, '2026-03-03', 'Completed'),
(4, 4, '2026-03-04', 'In Progress'),
(5, 5, '2026-03-05', 'Completed'),
(6, 6, '2026-03-06', 'In Progress'),
(7, 7, '2026-03-07', 'Completed'),
(8, 8, '2026-03-08', 'In Progress'),
(9, 9, '2026-03-09', 'Completed'),
(10, 10, '2026-03-10', 'In Progress');
INSERT INTO Assignments (course_id, assignment_title, max_marks, due_date) VALUES
(1, 'SQL Queries Practice', 100, '2026-04-01'),
(2, 'Java OOP Project', 100, '2026-04-02'),
(3, 'Website Design Project', 100, '2026-04-03'),
(4, 'Data Analysis Report', 100, '2026-04-04'),
(5, 'ML Model Implementation', 100, '2026-04-05'),
(6, 'Security Assessment', 100, '2026-04-06'),
(7, 'Cloud Deployment Task', 100, '2026-04-07'),
(8, 'Python Mini Project', 100, '2026-04-08'),
(9, 'Network Configuration', 100, '2026-04-09'),
(10, 'AI Case Study', 100, '2026-04-10');
INSERT INTO Submissions (assignment_id, student_id, marks_obtained, submission_date) VALUES
(1, 1, 90, '2026-03-28'),
(2, 2, 85, '2026-03-29'),
(3, 3, 88, '2026-03-30'),
(4, 4, 92, '2026-03-31'),
(5, 5, 80, '2026-04-01'),
(6, 6, 87, '2026-04-02'),
(7, 7, 95, '2026-04-03'),
(8, 8, 84, '2026-04-04'),
(9, 9, 91, '2026-04-05'),
(10, 10, 89, '2026-04-06');
INSERT INTO Payments (student_id, amount_paid, payment_date, payment_method) VALUES
(1, 5000.00, '2026-03-01', 'eSewa'),
(2, 8000.00, '2026-03-02', 'Khalti'),
(3, 12000.00, '2026-03-03', 'Card'),
(4, 10000.00, '2026-03-04', 'Cash'),
(5, 15000.00, '2026-03-05', 'Bank Transfer'),
(6, 9000.00, '2026-03-06', 'eSewa'),
(7, 11000.00, '2026-03-07', 'Card'),
(8, 7000.00, '2026-03-08', 'Khalti'),
(9, 8500.00, '2026-03-09', 'Cash'),
(10, 18000.00, '2026-03-10', 'Bank Transfer');
SELECT s.student_id,
       s.first_name,
       s.last_name,
       p.amount_paid
FROM Students s
JOIN Payments p
ON s.student_id = p.student_id
WHERE p.amount_paid >
      (SELECT AVG(amount_paid)
       FROM Payments);
       SELECT c.course_id,
       c.course_name,
       c.category,
       c.course_fee
FROM Courses c
JOIN (
      SELECT AVG(course_fee) AS avg_fee
      FROM Courses
     ) a
ON c.course_fee > a.avg_fee;
SELECT i.instructor_id,
       i.instructor_name,
       c.course_name,
       c.course_fee
FROM Instructors i
JOIN Courses c
ON i.instructor_id = c.instructor_id
WHERE c.course_fee = (
    SELECT MAX(course_fee)
    FROM Courses
);
SELECT s.student_id,
       s.first_name,
       s.last_name,
       c.course_name,
       c.course_fee
FROM Students s
JOIN Enrollments e
ON s.student_id = e.student_id
JOIN Courses c
ON e.course_id = c.course_id
WHERE c.course_fee = (
    SELECT MAX(course_fee)
    FROM Courses
);
SELECT assignment_id,
       assignment_title,
       max_marks,
       due_date
FROM Assignments
WHERE max_marks >
      (SELECT AVG(max_marks)
       FROM Assignments);
       SELECT *
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Submissions
);
SELECT *
FROM Students
WHERE student_id NOT IN (
    SELECT student_id
    FROM Submissions
);
SELECT *
FROM Courses
WHERE course_id IN (
    SELECT course_id
    FROM Enrollments
);
SELECT *
FROM Courses
WHERE course_id NOT IN (
    SELECT course_id
    FROM Enrollments
);
SELECT *
FROM Instructors
WHERE instructor_id NOT IN (
    SELECT instructor_id
    FROM Courses
);
SELECT s.student_id,
       s.first_name,
       s.last_name,
       (
           SELECT SUM(p.amount_paid)
           FROM Payments p
           WHERE p.student_id = s.student_id
       ) AS total_payment
FROM Students s
WHERE (
           SELECT SUM(p.amount_paid)
           FROM Payments p
           WHERE p.student_id = s.student_id
      ) >
      (
           SELECT AVG(amount_paid)
           FROM Payments
      );

