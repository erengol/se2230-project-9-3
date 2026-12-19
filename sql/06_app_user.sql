-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;

DROP USER IF EXISTS 'app_user'@'localhost';
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'App_pass_93';

GRANT SELECT ON db_project_9_3.gradebook    TO 'app_user'@'localhost';
GRANT SELECT ON db_project_9_3.poll_results TO 'app_user'@'localhost';
GRANT SELECT ON db_project_9_3.user_public  TO 'app_user'@'localhost';
GRANT SELECT ON db_project_9_3.courses      TO 'app_user'@'localhost';
GRANT SELECT ON db_project_9_3.assignments  TO 'app_user'@'localhost';
GRANT SELECT ON db_project_9_3.submissions  TO 'app_user'@'localhost';
GRANT SELECT, INSERT, DELETE ON db_project_9_3.comments TO 'app_user'@'localhost';
GRANT UPDATE (score, feedback, graded_by_teacher_id) ON db_project_9_3.submissions TO 'app_user'@'localhost';
GRANT EXECUTE ON PROCEDURE db_project_9_3.submit_assignment TO 'app_user'@'localhost';

SHOW GRANTS FOR 'app_user'@'localhost';
