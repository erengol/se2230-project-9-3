-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;

-- Q1
SELECT u.name, a.title AS assignment, s.score
FROM submissions s
JOIN users u ON u.user_id = s.student_id
JOIN assignments a ON a.assignment_id = s.assignment_id
JOIN courses c ON c.course_id = a.course_id
WHERE c.code = 'SE2230' AND s.score IS NOT NULL
ORDER BY a.title, s.score DESC;

-- Q2
SELECT c.code, c.title, u.name AS teacher, t.title AS teacher_title, t.office
FROM courses c
JOIN teachers t ON t.user_id = c.teacher_id
JOIN users u ON u.user_id = t.user_id
ORDER BY c.code;

-- Q3
SELECT a.title AS assignment, cm.submission_no, u.name AS author, u.role_type, cm.text
FROM comments cm
JOIN users u ON u.user_id = cm.author_user_id
JOIN assignments a ON a.assignment_id = cm.assignment_id
ORDER BY cm.posted_at;

-- Q4
SELECT c.code, c.title, COUNT(a.assignment_id) AS assignment_count
FROM courses c
LEFT JOIN assignments a ON a.course_id = c.course_id
GROUP BY c.course_id, c.code, c.title
ORDER BY assignment_count, c.code;

-- Q5
SELECT p.poll_id, p.question, COUNT(v.student_id) AS vote_count
FROM polls p
LEFT JOIN votes v ON v.poll_id = p.poll_id
GROUP BY p.poll_id, p.question
ORDER BY vote_count DESC, p.poll_id;

-- Q6
SELECT c.code, ROUND(AVG(s.score), 2) AS avg_score
FROM submissions s
JOIN assignments a ON a.assignment_id = s.assignment_id
JOIN courses c ON c.course_id = a.course_id
WHERE s.score IS NOT NULL
GROUP BY c.code
HAVING AVG(s.score) > 75
ORDER BY avg_score DESC;

-- Q7
SELECT u.name, COUNT(*) AS course_count
FROM enrolls e
JOIN users u ON u.user_id = e.student_id
GROUP BY e.student_id, u.name
HAVING COUNT(*) > 5
ORDER BY course_count DESC;

-- Q8
SELECT s.assignment_id, u.name, s.score
FROM submissions s
JOIN users u ON u.user_id = s.student_id
WHERE s.score > (SELECT AVG(s2.score)
                 FROM submissions s2
                 WHERE s2.assignment_id = s.assignment_id)
ORDER BY s.assignment_id, s.score DESC;

-- Q9
SELECT u.name, s.score
FROM submissions s
JOIN users u ON u.user_id = s.student_id
WHERE s.assignment_id = 1
  AND s.score = (SELECT MAX(score) FROM submissions WHERE assignment_id = 1);

-- Q10
SELECT u.name, st.student_no
FROM students st
JOIN users u ON u.user_id = st.user_id
WHERE NOT EXISTS (SELECT * FROM votes v WHERE v.student_id = st.user_id);

-- Q11
SELECT u.name, 'teacher' AS role_in_course
FROM courses c JOIN users u ON u.user_id = c.teacher_id
WHERE c.code = 'SE2230'
UNION
SELECT u.name, 'student'
FROM enrolls e
JOIN courses c ON c.course_id = e.course_id
JOIN users u ON u.user_id = e.student_id
WHERE c.code = 'SE2230';

-- Q12
WITH latest AS (
    SELECT assignment_id, student_id, MAX(submission_no) AS last_no
    FROM submissions
    WHERE assignment_id = 1
    GROUP BY assignment_id, student_id
)
SELECT u.name, l.last_no, s.submitted_at, s.score
FROM latest l
JOIN submissions s ON s.assignment_id = l.assignment_id AND s.submission_no = l.last_no
JOIN users u ON u.user_id = l.student_id
ORDER BY s.score DESC;

-- Q13
SELECT u.name, ROUND(AVG(s.score), 2) AS avg_score, COUNT(*) AS graded_count
FROM submissions s
JOIN users u ON u.user_id = s.student_id
WHERE s.score IS NOT NULL
GROUP BY s.student_id, u.name
ORDER BY avg_score DESC
LIMIT 5;

-- Q14
SELECT po.option_text, COUNT(v.student_id) AS votes
FROM poll_options po
LEFT JOIN votes v ON v.poll_id = po.poll_id AND v.selected_option_no = po.option_no
WHERE po.poll_id = 1
GROUP BY po.option_no, po.option_text
ORDER BY po.option_no;

-- Q15
SELECT st.program, ROUND(AVG(s.score), 2) AS avg_score
FROM submissions s
JOIN students st ON st.user_id = s.student_id
WHERE s.score IS NOT NULL
GROUP BY st.program
ORDER BY avg_score DESC;
