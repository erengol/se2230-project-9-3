-- SE 2230 Project 9.3 - Course Management System

DROP DATABASE IF EXISTS db_project_9_3;
CREATE DATABASE db_project_9_3;
USE db_project_9_3;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role_type ENUM('STUDENT', 'TEACHER') NOT NULL
);

CREATE TABLE students (
    user_id INT PRIMARY KEY,
    student_no VARCHAR(20) NOT NULL UNIQUE,
    program VARCHAR(100) NOT NULL,
    CONSTRAINT fk_students_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE teachers (
    user_id INT PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    office VARCHAR(40) NOT NULL,
    CONSTRAINT fk_teachers_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(150) NOT NULL,
    credits INT NOT NULL,
    
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(user_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 10)
);

CREATE TABLE enrolls (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_enrolls_student
        FOREIGN KEY (student_id) REFERENCES students(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enrolls_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    due_date DATETIME NOT NULL,
    max_points INT NOT NULL,
    CONSTRAINT fk_assignments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_assignments_max_points CHECK  (max_points > 0 AND max_points <= 1000)
    
);

CREATE TABLE submissions (
    assignment_id INT NOT NULL,
    submission_no INT NOT NULL,
    student_id INT NOT NULL,
    graded_by_teacher_id INT NULL,
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    file_name VARCHAR(255) NOT NULL,
    score DECIMAL(5,2) NULL,
    feedback TEXT NULL,
    
    PRIMARY KEY (assignment_id, submission_no),
    CONSTRAINT fk_submissions_assignment
        FOREIGN KEY (assignment_id) REFERENCES assignments(assignment_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_submissions_student
        FOREIGN KEY (student_id) REFERENCES students(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_submissions_grader
        FOREIGN KEY (graded_by_teacher_id) REFERENCES teachers(user_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_submissions_attempt CHECK (submission_no >= 1),
    CONSTRAINT chk_submissions_score CHECK (score IS NULL OR score >= 0)
);

CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id INT NOT NULL,
    submission_no INT NOT NULL,
    author_user_id INT NOT NULL,
    text TEXT NOT NULL,
    posted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_submission
        FOREIGN KEY (assignment_id, submission_no) REFERENCES submissions(assignment_id, submission_no)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_comments_author
        FOREIGN KEY (author_user_id) REFERENCES users(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_comments_text_nonempty CHECK (CHAR_LENGTH(TRIM(text)) > 0)
);

CREATE TABLE polls (
    poll_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    question VARCHAR(255) NOT NULL,
    closes_at DATETIME NOT NULL,
    
    CONSTRAINT fk_polls_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE poll_options (
    poll_id INT NOT NULL,
    option_no INT NOT NULL,
    option_text VARCHAR(200) NOT NULL,
    PRIMARY KEY (poll_id, option_no),
    UNIQUE (poll_id, option_text),
    CONSTRAINT fk_poll_options_poll
        FOREIGN KEY (poll_id) REFERENCES polls(poll_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_poll_options_no CHECK (option_no >= 1)
);

CREATE TABLE votes (
    student_id INT NOT NULL,
    poll_id INT NOT NULL,
    selected_option_no INT NOT NULL,
    voted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (student_id, poll_id),
    CONSTRAINT fk_votes_student
        FOREIGN KEY (student_id) REFERENCES students(user_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_votes_poll
        FOREIGN KEY (poll_id) REFERENCES polls(poll_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_votes_option
        FOREIGN KEY (poll_id, selected_option_no) REFERENCES poll_options(poll_id, option_no)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE flat_grade_report (
    student_no VARCHAR(20) NOT NULL,
    student_name VARCHAR(120) NOT NULL,
    program VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    course_title VARCHAR(150) NOT NULL,
    teacher_name VARCHAR(120) NOT NULL,
    assignment_id INT NOT NULL,
    assignment_title VARCHAR(150) NOT NULL,
    submission_no INT NOT NULL,
    score DECIMAL(5,2) NOT NULL
    
);

CREATE TABLE bcnf_r1_students (
    student_no VARCHAR(20) PRIMARY KEY,
    student_name VARCHAR(120) NOT NULL,
    program VARCHAR(100) NOT NULL
);


CREATE TABLE bcnf_r2_courses (
    course_code VARCHAR(20) PRIMARY KEY,
    course_title VARCHAR(150) NOT NULL,
    teacher_name VARCHAR(120) NOT NULL
);

CREATE TABLE bcnf_r3_assignments (
    assignment_id INT PRIMARY KEY,
    assignment_title VARCHAR(150) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    FOREIGN KEY (course_code) REFERENCES bcnf_r2_courses(course_code)
);


CREATE TABLE bcnf_r4_submissions (
    assignment_id INT NOT NULL,
    submission_no INT NOT NULL,
    student_no VARCHAR(20) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (assignment_id, submission_no),
    FOREIGN KEY (assignment_id) REFERENCES bcnf_r3_assignments(assignment_id),
    FOREIGN KEY (student_no) REFERENCES bcnf_r1_students(student_no)
    
);

