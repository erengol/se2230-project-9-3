-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;

-- before
EXPLAIN SELECT assignment_id, submission_no, student_id, score
FROM submissions
WHERE score >= 90;

CREATE INDEX idx_submissions_score ON submissions(score);

-- after
EXPLAIN SELECT assignment_id, submission_no, student_id, score
FROM submissions
WHERE score >= 90;
