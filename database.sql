-- ============================================================
--  Smart Academic System — Database Setup Script
--  Run this in MySQL before starting the backend server.
--  Command: mysql -u root -p < database.sql
-- ============================================================

-- 1. Create & Select Database
CREATE DATABASE IF NOT EXISTS smart_academic_db;
USE smart_academic_db;

-- ============================================================
-- 2. USERS TABLE  (login credentials + role)
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50)  NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  role     ENUM('student', 'teacher', 'parent') NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 3. STUDENTS TABLE  (academic profile)
-- ============================================================
CREATE TABLE IF NOT EXISTS students (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  username        VARCHAR(50)  NOT NULL UNIQUE,
  name            VARCHAR(100) NOT NULL,
  register_number VARCHAR(20)  NOT NULL UNIQUE,
  course          VARCHAR(100) NOT NULL,
  FOREIGN KEY (username) REFERENCES users(username) ON DELETE CASCADE
);

-- ============================================================
-- 4. MARKS TABLE  (subject marks per student)
-- ============================================================
CREATE TABLE IF NOT EXISTS marks (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL,
  subject  VARCHAR(100) NOT NULL,
  mark     INT NOT NULL CHECK (mark >= 0 AND mark <= 100),
  UNIQUE KEY uq_student_subject (username, subject),
  FOREIGN KEY (username) REFERENCES users(username) ON DELETE CASCADE
);

-- ============================================================
-- 5. SEED DATA — Demo Users
-- ============================================================

-- Students
INSERT IGNORE INTO users (username, password, role) VALUES
  ('student1', 'pass123', 'student'),
  ('student2', 'pass123', 'student'),
  ('student3', 'pass123', 'student');

-- Teachers
INSERT IGNORE INTO users (username, password, role) VALUES
  ('teacher1', 'pass123', 'teacher'),
  ('teacher2', 'pass123', 'teacher');

-- Parents
INSERT IGNORE INTO users (username, password, role) VALUES
  ('parent1', 'pass123', 'parent'),
  ('parent2', 'pass123', 'parent');

-- ============================================================
-- 6. SEED DATA — Student Profiles
-- ============================================================
INSERT IGNORE INTO students (username, name, register_number, course) VALUES
  ('student1', 'Arjun Mehta',     'REG2024001', 'B.Sc. Computer Science'),
  ('student2', 'Priya Sundaram',  'REG2024002', 'B.Tech Information Technology'),
  ('student3', 'Rahul Krishnan',  'REG2024003', 'B.E. Electronics');

-- ============================================================
-- 7. SEED DATA — Marks
-- ============================================================
INSERT IGNORE INTO marks (username, subject, mark) VALUES
  ('student1', 'Mathematics',         88),
  ('student1', 'Physics',             76),
  ('student1', 'Data Structures',     92),
  ('student1', 'Database Management', 85),
  ('student1', 'Operating Systems',   79),

  ('student2', 'Mathematics',         70),
  ('student2', 'Web Technologies',    91),
  ('student2', 'Networking',          65),
  ('student2', 'Software Engineering',83),
  ('student2', 'Python Programming',  94),

  ('student3', 'Mathematics',         55),
  ('student3', 'Circuit Theory',      78),
  ('student3', 'Digital Electronics', 82),
  ('student3', 'Signal Processing',   60),
  ('student3', 'Microprocessors',     73);

-- ============================================================
-- 8. Verification
-- ============================================================
SELECT 'Users'    AS TableName, COUNT(*) AS Records FROM users
UNION ALL
SELECT 'Students', COUNT(*) FROM students
UNION ALL
SELECT 'Marks',    COUNT(*) FROM marks;
