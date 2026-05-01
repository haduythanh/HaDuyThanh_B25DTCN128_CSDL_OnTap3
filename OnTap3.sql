CREATE DATABASE EDU_PRO;
USE EDU_PRO;

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL CHECK (salary >= 0)
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL CHECK (credits > 0),
    tuition_fee DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE SET NULL
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other')
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    score DECIMAL(4, 2) DEFAULT NULL CHECK (score >= 0 AND score <= 10),
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

INSERT INTO teachers (full_name, salary) VALUES 
('Nguyen Van A', 15000000),
('Tran Thi B', 18000000),
('Le Van C', 20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES 
('Lập trình IT cơ bản', 1, 3, 3000000),
('Cấu trúc dữ liệu IT', 1, 4, 4000000),
('Cơ sở dữ liệu', 2, 3, 3000000),
('Mạng máy tính IT', 2, 3, 3000000),
('Tiếng Anh chuyên ngành', 3, 2, 2000000),
('Kỹ năng mềm', NULL, 2, 1500000); 

INSERT INTO students (full_name, date_of_birth, gender) VALUES 
('SV 01', '2005-01-01', 'Male'), ('SV 02', '2005-02-15', 'Female'),
('SV 03', '2005-03-20', 'Male'), ('SV 04', '2005-04-10', 'Female'),
('SV 05', '2005-05-05', 'Male'), ('SV 06', '2005-06-12', 'Other'),
('SV 07', '2005-07-25', 'Female'), ('SV 08', '2005-08-30', 'Male'),
('SV 09', '2005-09-14', 'Female'), ('SV 10', '2005-10-01', 'Male');

INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES 
(1, 1, '2026-01-10', 8.5), (2, 1, '2026-01-10', 7.0),
(3, 2, '2026-01-11', 9.0), (4, 2, '2026-01-11', 6.5),
(5, 3, '2026-01-12', 8.0), (6, 3, '2026-01-12', 7.5),
(7, 4, '2026-01-13', 9.5), (8, 4, '2026-01-13', 5.0),
(9, 5, '2026-01-14', 8.0), (10, 5, '2026-01-14', 7.0),
(1, 6, '2026-01-15', 8.0), (2, 6, '2026-01-15', 9.0),
(3, 3, '2026-01-16', 6.0),
(4, 1, '2026-01-17', NULL), 
(5, 2, '2026-01-17', NULL); 

-- BTTH 1:
UPDATE teachers
SET salary = salary * 1.1
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%' 
    AND teacher_id IS NOT NULL
);
