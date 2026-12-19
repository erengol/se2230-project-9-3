-- SE 2230 Project 9.3 - Course Management System

USE db_project_9_3;
INSERT INTO users (user_id, name, email, password, role_type) VALUES
(1, 'Ahmet Kaya', 'ahmet.kaya@yasar.edu.tr', 'hash_t1', 'TEACHER'),
(2, 'Elif Demir', 'elif.demir@yasar.edu.tr', 'hash_t2', 'TEACHER'),
(3, 'Hakan Yıldız', 'hakan.yildiz@yasar.edu.tr', 'hash_t3', 'TEACHER'),
(4, 'Selin Aydın', 'selin.aydin@yasar.edu.tr', 'hash_t4', 'TEACHER'),
(5, 'Burak Şahin', 'burak.sahin@yasar.edu.tr', 'hash_t5', 'TEACHER'),
(6, 'Merve Koç', 'merve.koc@yasar.edu.tr', 'hash_t6', 'TEACHER'),
(7, 'Emre Özkan', 'emre.ozkan@yasar.edu.tr', 'hash_t7', 'TEACHER'),
(8, 'Deniz Çelik', 'deniz.celik@yasar.edu.tr', 'hash_t8', 'TEACHER'),
(9, 'Ceren Arslan', 'ceren.arslan@yasar.edu.tr', 'hash_t9', 'TEACHER'),
(10, 'Kaan Doğan', 'kaan.dogan@yasar.edu.tr', 'hash_t10', 'TEACHER'),
(11, 'İrem Korkmaz', 'irem.korkmaz@yasar.edu.tr', 'hash_t11', 'TEACHER'),
(12, 'Tarık Güneş', 'tarik.gunes@yasar.edu.tr', 'hash_t12', 'TEACHER'),
(13, 'Seda Polat', 'seda.polat@yasar.edu.tr', 'hash_t13', 'TEACHER'),
(14, 'Oğuzhan Kurt', 'oguzhan.kurt@yasar.edu.tr', 'hash_t14', 'TEACHER'),
(15, 'Gizem Aksoy', 'gizem.aksoy@yasar.edu.tr', 'hash_t15', 'TEACHER'),
(16, 'Mert Yalçın', 'mert.yalcin@yasar.edu.tr', 'hash_t16', 'TEACHER'),
(17, 'Nazlı Bulut', 'nazli.bulut@yasar.edu.tr', 'hash_t17', 'TEACHER'),
(18, 'Kerem Taş', 'kerem.tas@yasar.edu.tr', 'hash_t18', 'TEACHER'),
(19, 'Ece Sarı', 'ece.sari@yasar.edu.tr', 'hash_t19', 'TEACHER'),
(20, 'Volkan Eren', 'volkan.eren@yasar.edu.tr', 'hash_t20', 'TEACHER');


INSERT INTO teachers (user_id, title, office)
SELECT user_id,
       CASE WHEN user_id = 2 THEN 'Prof. Dr.' ELSE 'Dr.' END,
       CONCAT('B-', 200 + user_id)
FROM users WHERE role_type = 'TEACHER';

INSERT INTO users (user_id, name, email, password, role_type) VALUES
(21, 'Melik Burak Özer', '24070001022@stu.yasar.edu.tr', 'hash_s21', 'STUDENT'),
(22, 'Eren Göl', '24070001015@stu.yasar.edu.tr', 'hash_s22', 'STUDENT'),
(23, 'Ersin Güven', '23070006034@stu.yasar.edu.tr', 'hash_s23', 'STUDENT'),
(24, 'Zeynep Arslan', '24070001024@stu.yasar.edu.tr', 'hash_s24', 'STUDENT'),
(25, 'Can Yılmaz', '24070001025@stu.yasar.edu.tr', 'hash_s25', 'STUDENT'),
(26, 'Deniz Kara', '24070001026@stu.yasar.edu.tr', 'hash_s26', 'STUDENT'),
(27, 'Buse Demirci', '24070001027@stu.yasar.edu.tr', 'hash_s27', 'STUDENT'),
(28, 'Kaan Öztürk', '24070001028@stu.yasar.edu.tr', 'hash_s28', 'STUDENT'),
(29, 'İpek Aydın', '24070001029@stu.yasar.edu.tr', 'hash_s29', 'STUDENT'),
(30, 'Arda Yıldırım', '24070001030@stu.yasar.edu.tr', 'hash_s30', 'STUDENT'),
(31, 'Elif Keskin', '24070001031@stu.yasar.edu.tr', 'hash_s31', 'STUDENT'),
(32, 'Emre Çakır', '24070001032@stu.yasar.edu.tr', 'hash_s32', 'STUDENT'),
(33, 'Merve Kaplan', '24070001033@stu.yasar.edu.tr', 'hash_s33', 'STUDENT'),
(34, 'Baran Kılıç', '24070001034@stu.yasar.edu.tr', 'hash_s34', 'STUDENT'),
(35, 'Dilara Tunç', '24070001035@stu.yasar.edu.tr', 'hash_s35', 'STUDENT'),
(36, 'Yusuf Aslan', '24070001036@stu.yasar.edu.tr', 'hash_s36', 'STUDENT'),
(37, 'Cansu Bozkurt', '24070001037@stu.yasar.edu.tr', 'hash_s37', 'STUDENT'),
(38, 'Onur Yalın', '24070001038@stu.yasar.edu.tr', 'hash_s38', 'STUDENT'),
(39, 'Pınar Soylu', '24070001039@stu.yasar.edu.tr', 'hash_s39', 'STUDENT'),
(40, 'Berkay Uçar', '24070001040@stu.yasar.edu.tr', 'hash_s40', 'STUDENT');

INSERT INTO students (user_id, student_no, program) VALUES
(21, '24070001022', 'Computer Engineering'),
(22, '24070001015', 'Computer Engineering'),
(23, '23070006034', 'Software Engineering'),
(24, '24070001024', 'Computer Engineering'),
(25, '24070001025', 'Computer Engineering'),
(26, '24070001026', 'Software Engineering'),
(27, '24070001027', 'Computer Engineering'),
(28, '24070001028', 'Computer Engineering'),
(29, '24070001029', 'Information Systems'),
(30, '24070001030', 'Computer Engineering'),
(31, '24070001031', 'Software Engineering'),
(32, '24070001032', 'Computer Engineering'),
(33, '24070001033', 'Computer Engineering'),
(34, '24070001034', 'Information Systems'),
(35, '24070001035', 'Computer Engineering'),
(36, '24070001036', 'Software Engineering'),
(37, '24070001037', 'Computer Engineering'),
(38, '24070001038', 'Computer Engineering'),
(39, '24070001039', 'Information Systems'),
(40, '24070001040', 'Software Engineering');

INSERT INTO courses (course_id, teacher_id, code, title, credits) VALUES
(1, 1, 'SE2230', 'Database Systems', 4),
(2, 2, 'SE2228', 'Algorithm Analysis', 4),
(3, 3, 'COMP3327', 'Computer Networks', 3),
(4, 4, 'COMP2215', 'Object Oriented Paradigms', 4),
(5, 5, 'MATH2261', 'Differential Equations', 3),
(6, 6, 'SE2206', 'Software Engineering', 3),
(7, 7, 'SE2207', 'Operating Systems', 4),
(8, 8, 'SE2208', 'Data Structures', 4),
(9, 9, 'SE2209', 'Computer Architecture', 3),
(10, 10, 'SE2210', 'Web Programming', 3),
(11, 11, 'SE2211', 'Mobile App Development', 3),
(12, 12, 'SE2212', 'Discrete Mathematics', 4),
(13, 13, 'SE2213', 'Artificial Intelligence', 3),
(14, 14, 'SE2214', 'Machine Learning', 3),
(15, 15, 'SE2215', 'Cyber Security', 3),
(16, 16, 'SE2216', 'Cloud Computing', 3),
(17, 17, 'SE2217', 'Software Testing', 3),
(18, 18, 'SE2218', 'Human Computer Interaction', 3),
(19, 19, 'SE2219', 'Distributed Systems', 4),
(20, 20, 'SE2220', 'Compiler Design', 4);

INSERT INTO enrolls (student_id, course_id) VALUES
(21, 1), (21, 2), (21, 3),
(22, 1), (22, 2), (22, 3),
(23, 1), (23, 2), (23, 3),
(24, 4), (25, 5), (26, 6),
(27, 7), (28, 8), (29, 9),
(30, 10), (31, 11), (32, 12),
(33, 13), (34, 14), (35, 15),
(36, 16), (37, 17), (38, 18),
(39, 19), (40, 20);

INSERT INTO enrolls (student_id, course_id)
SELECT s.user_id, c.course_id
FROM students s JOIN courses c ON (s.user_id - 21) % 4 = (c.course_id - 1) % 4
WHERE NOT EXISTS (SELECT * FROM enrolls e
                  WHERE e.student_id = s.user_id AND e.course_id = c.course_id);

INSERT INTO assignments (assignment_id, course_id, title, description, due_date, max_points) VALUES
(1, 1, 'ER Diagram Design', 'Draw Chen ER diagram for project', '2026-11-28 23:59:00', 100),
(2, 1, 'BCNF Normalization', 'Decompose flat table and prove lossless join', '2026-11-21 23:59:00', 100),
(3, 2, 'Sorting Benchmark', 'Compare MergeSort and QuickSort', '2026-10-05 23:59:00', 100),
(4, 3, 'Subnetting Lab', 'Configure IPv4 subnets in Packet Tracer', '2026-10-07 23:59:00', 100),
(5, 4, 'Java Swing GUI', 'Build event ticketing desktop app', '2026-10-09 23:59:00', 100),
(6, 5, 'ODE Problem Set', 'Solve first-order differential equations', '2026-10-11 23:59:00', 100),
(7, 6, 'SRS Document', 'Write software requirements specification', '2026-10-13 23:59:00', 100),
(8, 7, 'CPU Scheduling', 'Simulate Round Robin in C', '2026-10-15 23:59:00', 100),
(9, 8, 'AVL Tree Implementation', 'Implement balanced binary search tree', '2026-10-17 23:59:00', 100),
(10, 9, 'MIPS Datapath', 'Build single-cycle PC in Logisim', '2026-10-19 23:59:00', 100),
(11, 10, 'HTML5 Form Validation', 'Create responsive registration page', '2026-10-21 23:59:00', 100),
(12, 11, 'REST API Client', 'Fetch JSON data in mobile screen', '2026-10-23 23:59:00', 100),
(13, 12, 'Graph Theory Proofs', 'Prove Eulerian path conditions', '2026-10-25 23:59:00', 100),
(14, 13, 'A* Pathfinding', 'Implement heuristic grid search', '2026-10-27 23:59:00', 100),
(15, 14, 'Linear Regression', 'Train model on housing dataset', '2026-10-29 23:59:00', 100),
(16, 15, 'SQL Injection Defense', 'Fix vulnerable login query', '2026-10-31 23:59:00', 100),
(17, 16, 'Docker Compose Setup', 'Containerize web app and database', '2026-11-02 23:59:00', 100),
(18, 17, 'JUnit Test Suite', 'Write unit tests with 80% coverage', '2026-11-04 23:59:00', 100),
(19, 18, 'Wireframe Prototype', 'Design low-fidelity UI screens', '2026-11-06 23:59:00', 100),
(20, 19, 'Socket Chat Server', 'Build multi-threaded TCP server', '2026-11-08 23:59:00', 100);


INSERT INTO submissions (assignment_id, submission_no, student_id, graded_by_teacher_id, submitted_at, file_name, score, feedback)
WITH RECURSIVE numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 200
)
SELECT
    a.assignment_id,
    ((n - 1) DIV 20) + 1,
    21 + (a.course_id - 1) % 4 + 4 * (((n - 1) DIV 20) % 5),
    CASE WHEN (n - 1) DIV 100 = 1 THEN c.teacher_id ELSE NULL END,
    CASE WHEN (n - 1) DIV 100 = 0
         THEN DATE_SUB(a.due_date, INTERVAL 72 - ((n - 1) DIV 20) HOUR)
         ELSE DATE_SUB(a.due_date, INTERVAL 24 - ((n - 1) DIV 20) HOUR) END,
    CONCAT('a', a.assignment_id, '_s', 21 + (a.course_id - 1) % 4 + 4 * (((n - 1) DIV 20) % 5),
           '_v', ((n - 1) DIV 100) + 1, '.pdf'),
    CASE WHEN (n - 1) DIV 100 = 1 THEN 55 + (n * n * 7 + n * 13) % 46 ELSE NULL END,
    CASE WHEN (n - 1) DIV 100 = 0 THEN NULL
         WHEN 55 + (n * n * 7 + n * 13) % 46 >= 85 THEN 'Very good work.'
         WHEN 55 + (n * n * 7 + n * 13) % 46 >= 70 THEN 'Good, but check the details again.'
         ELSE 'Needs improvement, see the comments.' END
FROM numbers
JOIN assignments a ON a.assignment_id = ((n - 1) % 20) + 1
JOIN courses c ON c.course_id = a.course_id;


INSERT INTO comments (comment_id, assignment_id, submission_no, author_user_id, text, posted_at) VALUES
(1, 1, 6, 21, 'Could you clarify why 2 points were deducted?', '2026-11-30 10:59:00'),
(2, 1, 6, 1, 'The participation line on teaches was single instead of double.', '2026-11-30 11:29:00'),
(3, 2, 7, 25, 'Thank you for the detailed feedback on BCNF.', '2026-11-23 10:59:00'),
(4, 2, 7, 1, 'You are welcome, keep up the good work.', '2026-11-23 11:29:00'),
(5, 3, 8, 30, 'I uploaded the revised complexity table.', '2026-10-07 10:59:00'),
(6, 3, 8, 2, 'Checked and updated your score accordingly.', '2026-10-07 11:29:00'),
(7, 4, 9, 35, 'Is VLAN configuration included in this rubric?', '2026-10-09 10:59:00'),
(8, 4, 9, 3, 'Yes, it accounts for 15 points.', '2026-10-09 11:29:00'),
(9, 6, 10, 37, 'Step 3 integration limit had a typo, please recheck.', '2026-10-13 10:59:00'),
(10, 6, 10, 5, 'Reviewed again and added 4 points.', '2026-10-13 11:29:00'),
(11, 7, 6, 22, 'Should use-case diagrams be in PDF or PNG?', '2026-10-15 10:59:00'),
(12, 7, 6, 6, 'Embedded inside the report PDF is fine.', '2026-10-15 11:29:00'),
(13, 8, 7, 27, 'My context switch calculation matches the sample output.', '2026-10-17 10:59:00'),
(14, 8, 7, 7, 'Agreed, score corrected.', '2026-10-17 11:29:00'),
(15, 9, 8, 32, 'Forgot to include rotation screenshots in the zip.', '2026-10-19 10:59:00'),
(16, 9, 8, 8, 'Graded based on source code tests.', '2026-10-19 11:29:00'),
(17, 11, 9, 34, 'Tested on mobile viewport as well.', '2026-10-23 10:59:00'),
(18, 11, 9, 10, 'Layout looks clean and responsive.', '2026-10-23 11:29:00'),
(19, 12, 10, 39, 'Handled timeout exceptions cleanly.', '2026-10-25 10:59:00'),
(20, 12, 10, 11, 'Full marks for error handling.', '2026-10-25 11:29:00');


INSERT INTO polls (poll_id, course_id, question, closes_at) VALUES
(1, 1, 'Which day works best for extra SQL lab?', '2026-12-10 18:00:00'),
(2, 2, 'Prefer quiz format for next week?', '2026-12-11 18:00:00'),
(3, 3, 'Should we hold a Wireshark review session?', '2026-12-12 18:00:00'),
(4, 4, 'Project demo slot preference?', '2026-12-13 18:00:00'),
(5, 5, 'Extra office hour day?', '2026-12-14 18:00:00'),
(6, 6, 'Team presentation order preference?', '2026-12-15 18:00:00'),
(7, 7, 'Linux kernel lab environment choice?', '2026-12-16 18:00:00'),
(8, 8, 'Bonus graph assignment topic?', '2026-12-17 18:00:00'),
(9, 9, 'Logisim version for final project?', '2026-12-18 18:00:00'),
(10, 10, 'Backend framework for demo?', '2026-12-19 18:00:00'),
(11, 11, 'Android emulator or physical device?', '2026-12-20 18:00:00'),
(12, 12, 'Midterm solution walkthrough time?', '2026-12-21 18:00:00'),
(13, 13, 'Dataset size for search benchmark?', '2026-12-22 18:00:00'),
(14, 14, 'Notebook submission format?', '2026-12-23 18:00:00'),
(15, 15, 'CTF practice session day?', '2026-12-24 18:00:00'),
(16, 16, 'Cloud provider lab preference?', '2026-12-25 18:00:00'),
(17, 17, 'Code coverage tool choice?', '2026-12-26 18:00:00'),
(18, 18, 'Usability testing group size?', '2026-12-27 18:00:00'),
(19, 19, 'Consensus algorithm case study?', '2026-12-28 18:00:00'),
(20, 20, 'Parser generator tool preference?', '2026-12-29 18:00:00');

INSERT INTO poll_options (poll_id, option_no, option_text) VALUES
(1, 1, 'Wednesday 15:00'), (1, 2, 'Friday 14:00'),
(2, 1, 'Online Quiz'), (2, 2, 'In-Class Quiz'),
(3, 1, 'Yes, Monday'), (3, 2, 'No, regular lab is enough'),
(4, 1, 'Morning Slot'), (4, 2, 'Afternoon Slot'),
(5, 1, 'Tuesday'), (5, 2, 'Thursday'),
(6, 1, 'Alphabetical'), (6, 2, 'Random Draw'),
(7, 1, 'Ubuntu VM'), (7, 2, 'WSL2'),
(8, 1, 'Shortest Path'), (8, 2, 'Network Flow'),
(9, 1, 'Logisim Evolution'), (9, 2, 'Classic Logisim'),
(10, 1, 'Python Flask'), (10, 2, 'Node.js Express'),
(11, 1, 'Emulator'), (11, 2, 'Physical Phone'),
(12, 1, 'Wednesday'), (12, 2, 'Friday'),
(13, 1, '100x100 Grid'), (13, 2, '500x500 Grid'),
(14, 1, 'Jupyter .ipynb'), (14, 2, 'Python .py'),
(15, 1, 'Thursday Evening'), (15, 2, 'Saturday Morning'),
(16, 1, 'AWS'), (16, 2, 'Local Docker'),
(17, 1, 'JaCoCo'), (17, 2, 'Coverage.py'),
(18, 1, '3 Students'), (18, 2, '4 Students'),
(19, 1, 'Raft'), (19, 2, 'Paxos'),
(20, 1, 'ANTLR'), (20, 2, 'Flex & Bison');

INSERT INTO votes (student_id, poll_id, selected_option_no, voted_at) VALUES
(21, 1, 1, '2026-12-02 09:00:00'),
(22, 1, 1, '2026-12-02 09:05:00'),
(23, 1, 2, '2026-12-02 09:10:00'),
(21, 2, 2, '2026-12-02 09:15:00'),
(22, 2, 1, '2026-12-02 09:20:00'),
(23, 3, 1, '2026-12-02 09:25:00'),
(24, 4, 1, '2026-12-02 09:30:00'),
(25, 5, 2, '2026-12-02 09:35:00'),
(26, 6, 1, '2026-12-02 09:40:00'),
(27, 7, 2, '2026-12-02 09:45:00'),
(28, 8, 1, '2026-12-02 09:50:00'),
(29, 9, 1, '2026-12-02 09:55:00'),
(30, 10, 1, '2026-12-02 10:00:00'),
(31, 11, 2, '2026-12-02 10:05:00'),
(32, 12, 1, '2026-12-02 10:10:00'),
(33, 13, 2, '2026-12-02 10:15:00'),
(34, 14, 1, '2026-12-02 10:20:00'),
(35, 15, 2, '2026-12-02 10:25:00'),
(36, 16, 1, '2026-12-02 10:30:00'),
(37, 17, 1, '2026-12-02 10:35:00');

INSERT INTO flat_grade_report
SELECT st.student_no, su.name, st.program,
       c.code, c.title, tu.name,
       a.assignment_id, a.title,
       s.submission_no, s.score
FROM submissions s
JOIN students st ON st.user_id = s.student_id
JOIN users su ON su.user_id = st.user_id
JOIN assignments a ON a.assignment_id = s.assignment_id
JOIN courses c ON c.course_id = a.course_id
JOIN users tu ON tu.user_id = c.teacher_id
WHERE s.score IS NOT NULL
  AND c.code IN ('SE2230', 'SE2228', 'COMP3327');

SELECT student_no FROM flat_grade_report
GROUP BY student_no HAVING COUNT(DISTINCT student_name, program) > 1;

SELECT course_code FROM flat_grade_report
GROUP BY course_code HAVING COUNT(DISTINCT course_title, teacher_name) > 1;

SELECT assignment_id FROM flat_grade_report
GROUP BY assignment_id HAVING COUNT(DISTINCT assignment_title, course_code) > 1;

INSERT INTO bcnf_r1_students
SELECT DISTINCT student_no, student_name, program FROM flat_grade_report;

INSERT INTO bcnf_r2_courses
SELECT DISTINCT course_code, course_title, teacher_name FROM flat_grade_report;

INSERT INTO bcnf_r3_assignments
SELECT DISTINCT assignment_id, assignment_title, course_code FROM flat_grade_report;

INSERT INTO bcnf_r4_submissions
SELECT assignment_id, submission_no, student_no, score FROM flat_grade_report;

CREATE VIEW flat_grade_report_v AS
SELECT r1.student_no, r1.student_name, r1.program,
       r2.course_code, r2.course_title, r2.teacher_name,
       r3.assignment_id, r3.assignment_title,
       r4.submission_no, r4.score
FROM bcnf_r4_submissions r4
JOIN bcnf_r1_students r1 USING (student_no)
JOIN bcnf_r3_assignments r3 USING (assignment_id)
JOIN bcnf_r2_courses r2 USING (course_code);

SELECT (SELECT COUNT(*) FROM flat_grade_report) AS flat_rows,
       (SELECT COUNT(*) FROM flat_grade_report_v) AS joined_rows;
