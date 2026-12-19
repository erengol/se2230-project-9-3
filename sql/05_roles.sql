-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;

DROP USER IF EXISTS 'teacher1'@'localhost', 'student1'@'localhost';
DROP ROLE IF EXISTS teacher_role, student_role;

CREATE ROLE teacher_role, student_role;

GRANT SELECT ON db_project_9_3.courses      TO teacher_role;
GRANT SELECT ON db_project_9_3.enrolls      TO teacher_role;
GRANT SELECT ON db_project_9_3.assignments  TO teacher_role;
GRANT SELECT ON db_project_9_3.submissions  TO teacher_role;
GRANT SELECT ON db_project_9_3.comments     TO teacher_role;
GRANT SELECT ON db_project_9_3.polls        TO teacher_role;
GRANT SELECT ON db_project_9_3.poll_options TO teacher_role;
GRANT SELECT ON db_project_9_3.user_public  TO teacher_role;
GRANT SELECT ON db_project_9_3.gradebook    TO teacher_role;
GRANT SELECT ON db_project_9_3.poll_results TO teacher_role;
GRANT INSERT ON db_project_9_3.assignments  TO teacher_role;
GRANT INSERT ON db_project_9_3.polls        TO teacher_role;
GRANT INSERT ON db_project_9_3.poll_options TO teacher_role;
GRANT INSERT ON db_project_9_3.comments     TO teacher_role;
GRANT UPDATE (score, feedback, graded_by_teacher_id) ON db_project_9_3.submissions TO teacher_role;
GRANT EXECUTE ON FUNCTION db_project_9_3.course_average TO teacher_role;

GRANT SELECT ON db_project_9_3.courses      TO student_role;
GRANT SELECT ON db_project_9_3.assignments  TO student_role;
GRANT SELECT ON db_project_9_3.polls        TO student_role;
GRANT SELECT ON db_project_9_3.poll_options TO student_role;
GRANT SELECT ON db_project_9_3.user_public  TO student_role;
GRANT SELECT ON db_project_9_3.gradebook    TO student_role;
GRANT SELECT ON db_project_9_3.poll_results TO student_role;
GRANT INSERT ON db_project_9_3.votes        TO student_role;
GRANT INSERT ON db_project_9_3.comments     TO student_role;
GRANT EXECUTE ON PROCEDURE db_project_9_3.submit_assignment TO student_role;

CREATE USER 'teacher1'@'localhost' IDENTIFIED BY 'Teacher1_pass';
CREATE USER 'student1'@'localhost' IDENTIFIED BY 'Student1_pass';

GRANT teacher_role TO 'teacher1'@'localhost';
GRANT student_role TO 'student1'@'localhost';

SET DEFAULT ROLE teacher_role TO 'teacher1'@'localhost';
SET DEFAULT ROLE student_role TO 'student1'@'localhost';

SHOW GRANTS FOR 'teacher1'@'localhost' USING teacher_role;
SHOW GRANTS FOR 'student1'@'localhost' USING student_role;
