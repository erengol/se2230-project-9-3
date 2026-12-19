-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;

CREATE VIEW user_public AS
SELECT user_id, name, role_type
FROM users;

CREATE VIEW gradebook AS
SELECT st.student_no, u.name AS student_name, c.code AS course_code,
       a.title AS assignment, s.submission_no, s.score, s.feedback
FROM submissions s
JOIN students st ON st.user_id = s.student_id
JOIN users u ON u.user_id = st.user_id
JOIN assignments a ON a.assignment_id = s.assignment_id
JOIN courses c ON c.course_id = a.course_id
WHERE s.score IS NOT NULL;

CREATE VIEW poll_results AS
SELECT p.poll_id, p.question, po.option_no, po.option_text,
       COUNT(v.student_id) AS votes
FROM polls p
JOIN poll_options po ON po.poll_id = p.poll_id
LEFT JOIN votes v ON v.poll_id = po.poll_id AND v.selected_option_no = po.option_no
GROUP BY p.poll_id, p.question, po.option_no, po.option_text;

DELIMITER //
CREATE FUNCTION course_average(c INT)
RETURNS DECIMAL(5,2) READS SQL DATA
BEGIN
  DECLARE avg_score DECIMAL(5,2);
  SELECT AVG(s.score) INTO avg_score
  FROM   submissions s
  JOIN   assignments a ON a.assignment_id = s.assignment_id
  WHERE  a.course_id = c AND s.score IS NOT NULL;
  RETURN avg_score;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE submit_assignment(
    IN  a_id   INT,
    IN  st_id  INT,
    IN  f_name VARCHAR(255),
    OUT new_no INT)
BEGIN
  SELECT COALESCE(MAX(submission_no), 0) + 1 INTO new_no
  FROM   submissions
  WHERE  assignment_id = a_id;
  INSERT INTO submissions (assignment_id, submission_no, student_id, file_name)
  VALUES (a_id, new_no, st_id, f_name);
END //
DELIMITER ;

CREATE TABLE grade_log (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  assignment_id INT,
  submission_no INT,
  old_score DECIMAL(5,2),
  new_score DECIMAL(5,2),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER grade_audit
AFTER UPDATE ON submissions
FOR EACH ROW
BEGIN
  IF NOT (NEW.score <=> OLD.score) THEN
    INSERT INTO grade_log (assignment_id, submission_no, old_score, new_score)
    VALUES (OLD.assignment_id, OLD.submission_no, OLD.score, NEW.score);
  END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER score_limit
BEFORE UPDATE ON submissions
FOR EACH ROW
BEGIN
  IF NEW.score > (SELECT max_points FROM assignments
                  WHERE assignment_id = NEW.assignment_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Score cannot be higher than max_points';
  END IF;
END //
DELIMITER ;
