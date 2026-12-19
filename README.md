# SE 2230 Project 9.3 - Course Management System

Group members:
- Eren Göl - 24070001015
- Melik Burak Özer - 24070001022
- Ersin Güven - 23070006034

MySQL 8.0, Python 3, Flask

## Database

Run the scripts in order as root, in MySQL Workbench or from the command line:

```
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_data.sql
mysql -u root -p < sql/03_queries.sql
mysql -u root -p < sql/04_objects.sql
mysql -u root -p < sql/05_roles.sql
mysql -u root -p < sql/06_app_user.sql
mysql -u root -p < sql/07_index.sql
```

`06_app_user.sql` creates `app_user`, the limited user of the app.
`07_index.sql` adds an index on `submissions(score)` and shows EXPLAIN before and after.

## Application

```
cd app
pip install -r requirements.txt
copy config.example.ini config.ini
python app.py
```

Open http://127.0.0.1:5000

## Documents

- `docs/report.pdf` - final report
- `docs/er_diagram.png` - ER diagram
