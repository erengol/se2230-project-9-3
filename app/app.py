import configparser
import os

import mysql.connector
from flask import Flask, redirect, render_template, request, url_for

app = Flask(__name__)

config = configparser.ConfigParser()
config.read(os.path.join(os.path.dirname(__file__), "config.ini"))


def get_db():
    db = config["mysql"]
    return mysql.connector.connect(
        host=db["host"],
        user=db["user"],
        password=db["password"],
        database=db["database"],
    )


def query(sql, params=()):
    conn = get_db()
    cur = conn.cursor(dictionary=True)
    cur.execute(sql, params)
    rows = cur.fetchall()
    conn.close()
    return rows


@app.route("/")
def index():
    return render_template("index.html")


# 1) read: grades from the gradebook view
@app.route("/grades")
def grades():
    student_no = request.args.get("student_no", "")
    if student_no:
        rows = query("SELECT * FROM gradebook WHERE student_no = %s "
                     "ORDER BY course_code, assignment", (student_no,))
    else:
        rows = query("SELECT * FROM gradebook ORDER BY student_no, course_code, assignment")
    return render_template("grades.html", rows=rows, student_no=student_no)


# 2) read: poll results from the poll_results view
@app.route("/polls")
def polls():
    rows = query("SELECT * FROM poll_results ORDER BY poll_id, option_no")
    return render_template("polls.html", rows=rows)


# 3) insert: new submission through the submit_assignment procedure
@app.route("/submit", methods=["GET", "POST"])
def submit():
    message = None
    if request.method == "POST":
        conn = get_db()
        cur = conn.cursor()
        try:
            result = cur.callproc("submit_assignment", (
                request.form["assignment_id"],
                request.form["student_id"],
                request.form["file_name"],
                0,
            ))
            conn.commit()
            message = f"Submitted. New submission_no = {result[3]}"
        except mysql.connector.Error as e:
            conn.rollback()
            message = f"Error: {e.msg}"
        conn.close()

    assignments = query("SELECT a.assignment_id, a.title, c.code FROM assignments a "
                        "JOIN courses c ON c.course_id = a.course_id ORDER BY a.assignment_id")
    students = query("SELECT user_id, name FROM user_public WHERE role_type = 'STUDENT' ORDER BY name")
    return render_template("submit.html", assignments=assignments,
                           students=students, message=message)


# 4) update + transaction: grade a submission and add a comment together
@app.route("/grade", methods=["GET", "POST"])
def grade():
    message = None
    if request.method == "POST":
        a_id, s_no = request.form["submission"].split("-")
        teacher_id = request.form["teacher_id"]
        conn = get_db()
        cur = conn.cursor()
        try:
            conn.start_transaction()
            cur.execute("UPDATE submissions SET score = %s, feedback = %s, graded_by_teacher_id = %s "
                        "WHERE assignment_id = %s AND submission_no = %s",
                        (request.form["score"], request.form["feedback"], teacher_id, a_id, s_no))
            if cur.rowcount == 0:
                raise ValueError("submission not found")
            cur.execute("INSERT INTO comments (assignment_id, submission_no, author_user_id, text) "
                        "VALUES (%s, %s, %s, %s)",
                        (a_id, s_no, teacher_id, request.form["comment"]))
            conn.commit()
            message = "COMMIT: score saved and comment added."
        except (mysql.connector.Error, ValueError) as e:
            conn.rollback()
            error = e.msg if isinstance(e, mysql.connector.Error) else str(e)
            message = f"ROLLBACK: {error.rstrip('.')}. Nothing was saved."
        conn.close()

    submissions = query("SELECT s.assignment_id, s.submission_no, a.title, u.name, s.score, "
                        "a.max_points FROM submissions s "
                        "JOIN assignments a ON a.assignment_id = s.assignment_id "
                        "JOIN user_public u ON u.user_id = s.student_id "
                        "WHERE a.course_id = 1 ORDER BY s.assignment_id, s.submission_no")
    teachers = query("SELECT user_id, name FROM user_public WHERE role_type = 'TEACHER' ORDER BY user_id")
    return render_template("grade.html", submissions=submissions,
                           teachers=teachers, message=message)


# 5) delete: remove a comment
@app.route("/comments")
def comments():
    rows = query("SELECT cm.comment_id, cm.assignment_id, cm.submission_no, u.name, cm.text, "
                 "cm.posted_at FROM comments cm "
                 "JOIN user_public u ON u.user_id = cm.author_user_id ORDER BY cm.comment_id DESC")
    return render_template("comments.html", rows=rows)


@app.route("/comments/<int:comment_id>/delete", methods=["POST"])
def delete_comment(comment_id):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM comments WHERE comment_id = %s", (comment_id,))
    conn.commit()
    conn.close()
    return redirect(url_for("comments"))


if __name__ == "__main__":
    app.run(debug=True)
