C:\Users\kusum>mysql -u root  -p
Enter password: *********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 18
Server version: 8.0.42 MySQL Community Server - GPL

Copyright (c) 2000, 2025, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE placement_management;
Query OK, 1 row affected (0.01 sec)

mysql> USE placement_management;
Database changed
mysql> CREATE TABLE departments(
    -> dept_id INT PRIMARY KEY,
    -> dept_name VARCHAR(50) UNIQUE NOT NULL
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO departments VALUES
    -> (101,'CSE'),
    -> (102,'ECE'),
    -> (103,'EEE'),
    -> (104,'Mechanical'),
    -> (105,'Civil');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> CREATE TABLE students(
    -> student_id INT AUTO_INCREMENT PRIMARY KEY,
    -> student_name VARCHAR(50) NOT NULL,
    -> email VARCHAR(100) UNIQUE,
    -> phone VARCHAR(15),
    -> cgpa DECIMAL(3,2),
    -> dept_id INT,
    -> FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> INSERT INTO students(student_id,student_name,email,phone,cgpa,dept_id) VALUES
    -> (1,'Saran','saran@gmail.com','9876543210',8.5,101),
    -> (2,'Priya','priya@gmail.com','9876543211',9.0,102),
    -> (3,'Rahul','rahul@gmail.com','9876543212',7.8,101),
    -> (4,'Deepa','deepa@gmail.com','9876543213',8.9,103),
    -> (5,'Anjali','anjali@gmail.com','9876543214',8.2,102),
    -> (6,'Kumar','kumar@gmail.com','9876543215',7.5,104),
    -> (7,'Sneha','sneha@gmail.com','9876543216',9.1,101),
    -> (8,'Varun','varun@gmail.com','9876543217',8.0,105),
    -> (9,'Charan','charan@gmail.com','9876543218',7.2,104),
    -> (10,'Harsha','harsha@gmail.com','9876543219',8.7,101);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM students;
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          2 | Priya        | priya@gmail.com  | 9876543211 | 9.00 |     102 |
|          3 | Rahul        | rahul@gmail.com  | 9876543212 | 7.80 |     101 |
|          4 | Deepa        | deepa@gmail.com  | 9876543213 | 8.90 |     103 |
|          5 | Anjali       | anjali@gmail.com | 9876543214 | 8.20 |     102 |
|          6 | Kumar        | kumar@gmail.com  | 9876543215 | 7.50 |     104 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|          8 | Varun        | varun@gmail.com  | 9876543217 | 8.00 |     105 |
|          9 | Charan       | charan@gmail.com | 9876543218 | 7.20 |     104 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
10 rows in set (0.00 sec)

mysql> CREATE TABLE companies(
    -> company_id INT PRIMARY KEY,
    -> company_name VARCHAR(50) UNIQUE,
    -> location VARCHAR(50),
    -> package_lpa DECIMAL(4,2)
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> INSERT INTO companies VALUES
    -> (1,'TCS','Hyderabad',4.5),
    -> (2,'Infosys','Bangalore',5.2),
    -> (3,'Accenture','Chennai',6.0),
    -> (4,'Wipro','Pune',4.2),
    -> (5,'Cognizant','Hyderabad',5.8);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM companies;
+------------+--------------+-----------+-------------+
| company_id | company_name | location  | package_lpa |
+------------+--------------+-----------+-------------+
|          1 | TCS          | Hyderabad |        4.50 |
|          2 | Infosys      | Bangalore |        5.20 |
|          3 | Accenture    | Chennai   |        6.00 |
|          4 | Wipro        | Pune      |        4.20 |
|          5 | Cognizant    | Hyderabad |        5.80 |
+------------+--------------+-----------+-------------+
5 rows in set (0.00 sec)

mysql> CREATE TABLE jobs(
    -> job_id INT PRIMARY KEY,
    -> company_id INT,
    -> role_name VARCHAR(50),
    -> min_cgpa DECIMAL(3,2),
    -> FOREIGN KEY(company_id) REFERENCES companies(company_id)
    -> );
Query OK, 0 rows affected (0.12 sec)

mysql> INSERT INTO jobs VALUES
    -> (1,1,'Java Developer',7.5),
    -> (2,2,'Python Developer',8.0),
    -> (3,3,'Full Stack Developer',8.2),
    -> (4,4,'Data Analyst',7.0),
    -> (5,5,'Software Engineer',7.8);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM jobs;
+--------+------------+----------------------+----------+
| job_id | company_id | role_name            | min_cgpa |
+--------+------------+----------------------+----------+
|      1 |          1 | Java Developer       |     7.50 |
|      2 |          2 | Python Developer     |     8.00 |
|      3 |          3 | Full Stack Developer |     8.20 |
|      4 |          4 | Data Analyst         |     7.00 |
|      5 |          5 | Software Engineer    |     7.80 |
+--------+------------+----------------------+----------+
5 rows in set (0.00 sec)

mysql> CREATE TABLE applications(
    -> application_id INT PRIMARY KEY,
    -> student_id INT,
    -> job_id INT,
    -> status VARCHAR(30),
    -> FOREIGN KEY(student_id) REFERENCES students(student_id),
    -> FOREIGN KEY(job_id) REFERENCES jobs(job_id)
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO applications VALUES
    -> (1,1,1,'Applied'),
    -> (2,1,5,'Applied'),
    -> (3,2,3,'Applied'),
    -> (4,3,1,'Applied'),
    -> (5,4,2,'Applied'),
    -> (6,5,3,'Applied'),
    -> (7,6,4,'Applied'),
    -> (8,7,5,'Applied'),
    -> (9,8,2,'Applied'),
    -> (10,10,3,'Applied');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM applications;
+----------------+------------+--------+---------+
| application_id | student_id | job_id | status  |
+----------------+------------+--------+---------+
|              1 |          1 |      1 | Applied |
|              2 |          1 |      5 | Applied |
|              3 |          2 |      3 | Applied |
|              4 |          3 |      1 | Applied |
|              5 |          4 |      2 | Applied |
|              6 |          5 |      3 | Applied |
|              7 |          6 |      4 | Applied |
|              8 |          7 |      5 | Applied |
|              9 |          8 |      2 | Applied |
|             10 |         10 |      3 | Applied |
+----------------+------------+--------+---------+
10 rows in set (0.00 sec)

mysql> CREATE TABLE aptitude_tests(
    -> test_id INT PRIMARY KEY,
    -> student_id INT,
    -> marks INT,
    -> FOREIGN KEY(student_id) REFERENCES students(student_id)
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> INSERT INTO aptitude_tests VALUES
    -> (1,1,85),
    -> (2,2,92),
    -> (3,3,70),
    -> (4,4,95),
    -> (5,5,80),
    -> (6,6,65),
    -> (7,7,98),
    -> (8,8,75),
    -> (9,9,68),
    -> (10,10,88);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM aptitude_tests;
+---------+------------+-------+
| test_id | student_id | marks |
+---------+------------+-------+
|       1 |          1 |    85 |
|       2 |          2 |    92 |
|       3 |          3 |    70 |
|       4 |          4 |    95 |
|       5 |          5 |    80 |
|       6 |          6 |    65 |
|       7 |          7 |    98 |
|       8 |          8 |    75 |
|       9 |          9 |    68 |
|      10 |         10 |    88 |
+---------+------------+-------+
10 rows in set (0.00 sec)

mysql> CREATE TABLE interviews(
    -> interview_id INT PRIMARY KEY,
    -> student_id INT,
    -> company_id INT,
    -> round_name VARCHAR(50),
    -> result VARCHAR(20),
    -> FOREIGN KEY(student_id) REFERENCES students(student_id),
    -> FOREIGN KEY(company_id) REFERENCES companies(company_id)
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> INSERT INTO interviews VALUES
    -> (1,1,1,'Technical','Pass'),
    -> (2,2,3,'Technical','Pass'),
    -> (3,3,1,'Technical','Fail'),
    -> (4,4,2,'Technical','Pass'),
    -> (5,5,5,'Technical','Pass'),
    -> (6,6,4,'Technical','Fail'),
    -> (7,7,5,'Technical','Pass'),
    -> (8,8,2,'Technical','Pass'),
    -> (9,10,3,'Technical','Pass');
Query OK, 9 rows affected (0.01 sec)
Records: 9  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM interviews;
+--------------+------------+------------+------------+--------+
| interview_id | student_id | company_id | round_name | result |
+--------------+------------+------------+------------+--------+
|            1 |          1 |          1 | Technical  | Pass   |
|            2 |          2 |          3 | Technical  | Pass   |
|            3 |          3 |          1 | Technical  | Fail   |
|            4 |          4 |          2 | Technical  | Pass   |
|            5 |          5 |          5 | Technical  | Pass   |
|            6 |          6 |          4 | Technical  | Fail   |
|            7 |          7 |          5 | Technical  | Pass   |
|            8 |          8 |          2 | Technical  | Pass   |
|            9 |         10 |          3 | Technical  | Pass   |
+--------------+------------+------------+------------+--------+
9 rows in set (0.00 sec)

mysql> CREATE TABLE placements(
    -> placement_id INT PRIMARY KEY,
    -> student_id INT,
    -> company_id INT,
    -> package_lpa DECIMAL(4,2),
    -> FOREIGN KEY(student_id) REFERENCES students(student_id),
    -> FOREIGN KEY(company_id) REFERENCES companies(company_id)
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql> INSERT INTO placements VALUES
    -> (1,1,1,4.5),
    -> (2,2,3,6.0),
    -> (3,4,2,5.2),
    -> (4,5,5,5.8),
    -> (5,7,5,5.8),
    -> (6,8,2,5.2),
    -> (7,10,3,6.0);
Query OK, 7 rows affected (0.02 sec)
Records: 7  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM placements;
+--------------+------------+------------+-------------+
| placement_id | student_id | company_id | package_lpa |
+--------------+------------+------------+-------------+
|            1 |          1 |          1 |        4.50 |
|            2 |          2 |          3 |        6.00 |
|            3 |          4 |          2 |        5.20 |
|            4 |          5 |          5 |        5.80 |
|            5 |          7 |          5 |        5.80 |
|            6 |          8 |          2 |        5.20 |
|            7 |         10 |          3 |        6.00 |
+--------------+------------+------------+-------------+
7 rows in set (0.00 sec)

mysql> SELECT s.student_name,d.dept_name
    -> FROM students s
    -> JOIN departments d
    -> ON s.dept_id=d.dept_id;
+--------------+------------+
| student_name | dept_name  |
+--------------+------------+
| Varun        | Civil      |
| Saran        | CSE        |
| Rahul        | CSE        |
| Sneha        | CSE        |
| Harsha       | CSE        |
| Priya        | ECE        |
| Anjali       | ECE        |
| Deepa        | EEE        |
| Kumar        | Mechanical |
| Charan       | Mechanical |
+--------------+------------+
10 rows in set (0.01 sec)

mysql> SELECT s.student_name,c.company_name
    -> FROM students s
    -> JOIN applications a ON s.student_id=a.student_id
    -> JOIN jobs j ON a.job_id=j.job_id
    -> JOIN companies c ON j.company_id=c.company_id;
+--------------+--------------+
| student_name | company_name |
+--------------+--------------+
| Saran        | TCS          |
| Rahul        | TCS          |
| Deepa        | Infosys      |
| Varun        | Infosys      |
| Priya        | Accenture    |
| Anjali       | Accenture    |
| Harsha       | Accenture    |
| Kumar        | Wipro        |
| Saran        | Cognizant    |
| Sneha        | Cognizant    |
+--------------+--------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM students
    -> WHERE cgpa>8;
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          2 | Priya        | priya@gmail.com  | 9876543211 | 9.00 |     102 |
|          4 | Deepa        | deepa@gmail.com  | 9876543213 | 8.90 |     103 |
|          5 | Anjali       | anjali@gmail.com | 9876543214 | 8.20 |     102 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
6 rows in set (0.00 sec)

mysql> SELECT * FROM companies
    -> WHERE package_lpa>5;
+------------+--------------+-----------+-------------+
| company_id | company_name | location  | package_lpa |
+------------+--------------+-----------+-------------+
|          2 | Infosys      | Bangalore |        5.20 |
|          3 | Accenture    | Chennai   |        6.00 |
|          5 | Cognizant    | Hyderabad |        5.80 |
+------------+--------------+-----------+-------------+
3 rows in set (0.00 sec)

mysql> SELECT DISTINCT s.student_name
    -> FROM students s
    -> JOIN interviews i
    -> ON s.student_id=i.student_id;
+--------------+
| student_name |
+--------------+
| Saran        |
| Priya        |
| Rahul        |
| Deepa        |
| Anjali       |
| Kumar        |
| Sneha        |
| Varun        |
| Harsha       |
+--------------+
9 rows in set (0.01 sec)

mysql> SELECT s.student_name,c.company_name,p.package_lpa
    -> FROM placements p
    -> JOIN students s ON p.student_id=s.student_id
    -> JOIN companies c ON p.company_id=c.company_id;
+--------------+--------------+-------------+
| student_name | company_name | package_lpa |
+--------------+--------------+-------------+
| Priya        | Accenture    |        6.00 |
| Harsha       | Accenture    |        6.00 |
| Anjali       | Cognizant    |        5.80 |
| Sneha        | Cognizant    |        5.80 |
| Deepa        | Infosys      |        5.20 |
| Varun        | Infosys      |        5.20 |
| Saran        | TCS          |        4.50 |
+--------------+--------------+-------------+
7 rows in set (0.00 sec)

mysql> SELECT student_name
    -> FROM students
    -> WHERE student_id NOT IN
    -> (SELECT student_id FROM placements);
+--------------+
| student_name |
+--------------+
| Rahul        |
| Kumar        |
| Charan       |
+--------------+
3 rows in set (0.00 sec)

mysql> SELECT COUNT(*) AS total_students
    -> FROM students;
+----------------+
| total_students |
+----------------+
|             10 |
+----------------+
1 row in set (0.00 sec)

mysql> SELECT AVG(cgpa) AS average_cgpa
    -> FROM students;
+--------------+
| average_cgpa |
+--------------+
|     8.290000 |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT MAX(cgpa) AS highest_cgpa
    -> FROM students;
+--------------+
| highest_cgpa |
+--------------+
|         9.10 |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT MIN(cgpa) AS lowest_cgpa
    -> FROM students;
+-------------+
| lowest_cgpa |
+-------------+
|        7.20 |
+-------------+
1 row in set (0.00 sec)

mysql> SELECT d.dept_name,COUNT(*) AS student_count
    -> FROM students s
    -> JOIN departments d
    -> ON s.dept_id=d.dept_id
    -> GROUP BY d.dept_name;
+------------+---------------+
| dept_name  | student_count |
+------------+---------------+
| Civil      |             1 |
| CSE        |             4 |
| ECE        |             2 |
| EEE        |             1 |
| Mechanical |             2 |
+------------+---------------+
5 rows in set (0.00 sec)

mysql> SELECT c.company_name,COUNT(*) AS placed_count
    -> FROM placements p
    -> JOIN companies c
    -> ON p.company_id=c.company_id
    -> GROUP BY c.company_name;
+--------------+--------------+
| company_name | placed_count |
+--------------+--------------+
| Accenture    |            2 |
| Cognizant    |            2 |
| Infosys      |            2 |
| TCS          |            1 |
+--------------+--------------+
4 rows in set (0.00 sec)

mysql> SELECT d.dept_name,COUNT(*) total
    -> FROM students s
    -> JOIN departments d
    -> ON s.dept_id=d.dept_id
    -> GROUP BY d.dept_name
    -> HAVING COUNT(*)>2;
+-----------+-------+
| dept_name | total |
+-----------+-------+
| CSE       |     4 |
+-----------+-------+
1 row in set (0.00 sec)

mysql> SELECT c.company_name,COUNT(*) total
    -> FROM placements p
    -> JOIN companies c
    -> ON p.company_id=c.company_id
    -> GROUP BY c.company_name
    -> HAVING COUNT(*)>1;
+--------------+-------+
| company_name | total |
+--------------+-------+
| Accenture    |     2 |
| Cognizant    |     2 |
| Infosys      |     2 |
+--------------+-------+
3 rows in set (0.00 sec)

mysql> SELECT d.dept_name,AVG(s.cgpa) avg_cgpa
    -> FROM students s
    -> JOIN departments d
    -> ON s.dept_id=d.dept_id
    -> GROUP BY d.dept_name
    -> HAVING AVG(s.cgpa)>8;
+-----------+----------+
| dept_name | avg_cgpa |
+-----------+----------+
| CSE       | 8.525000 |
| ECE       | 8.600000 |
| EEE       | 8.900000 |
+-----------+----------+
3 rows in set (0.00 sec)

mysql> SELECT s.student_name, d.dept_name
    -> FROM students s
    -> INNER JOIN departments d ON s.dept_id = d.dept_id;
+--------------+------------+
| student_name | dept_name  |
+--------------+------------+
| Varun        | Civil      |
| Saran        | CSE        |
| Rahul        | CSE        |
| Sneha        | CSE        |
| Harsha       | CSE        |
| Priya        | ECE        |
| Anjali       | ECE        |
| Deepa        | EEE        |
| Kumar        | Mechanical |
| Charan       | Mechanical |
+--------------+------------+
10 rows in set (0.00 sec)

mysql> SELECT s.student_name, c.company_name
    -> FROM students s
    -> JOIN applications a ON s.student_id = a.student_id
    -> JOIN jobs j ON a.job_id = j.job_id
    -> JOIN companies c ON j.company_id = c.company_id;
+--------------+--------------+
| student_name | company_name |
+--------------+--------------+
| Saran        | TCS          |
| Rahul        | TCS          |
| Deepa        | Infosys      |
| Varun        | Infosys      |
| Priya        | Accenture    |
| Anjali       | Accenture    |
| Harsha       | Accenture    |
| Kumar        | Wipro        |
| Saran        | Cognizant    |
| Sneha        | Cognizant    |
+--------------+--------------+
10 rows in set (0.00 sec)

mysql> SELECT c.company_name, j.role_name
    -> FROM companies c
    -> JOIN jobs j ON c.company_id = j.company_id;
+--------------+----------------------+
| company_name | role_name            |
+--------------+----------------------+
| Accenture    | Full Stack Developer |
| Cognizant    | Software Engineer    |
| Infosys      | Python Developer     |
| TCS          | Java Developer       |
| Wipro        | Data Analyst         |
+--------------+----------------------+
5 rows in set (0.00 sec)

mysql> SELECT s.student_name, a.status
    -> FROM students s
    -> LEFT JOIN applications a ON s.student_id = a.student_id;
+--------------+---------+
| student_name | status  |
+--------------+---------+
| Saran        | Applied |
| Saran        | Applied |
| Priya        | Applied |
| Rahul        | Applied |
| Deepa        | Applied |
| Anjali       | Applied |
| Kumar        | Applied |
| Sneha        | Applied |
| Varun        | Applied |
| Charan       | NULL    |
| Harsha       | Applied |
+--------------+---------+
11 rows in set (0.00 sec)

mysql> SELECT student_name
    -> FROM students
    -> WHERE student_id NOT IN (SELECT student_id FROM applications);
+--------------+
| student_name |
+--------------+
| Charan       |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT *
    -> FROM students
    -> WHERE cgpa = (SELECT MAX(cgpa) FROM students);
+------------+--------------+-----------------+------------+------+---------+
| student_id | student_name | email           | phone      | cgpa | dept_id |
+------------+--------------+-----------------+------------+------+---------+
|          7 | Sneha        | sneha@gmail.com | 9876543216 | 9.10 |     101 |
+------------+--------------+-----------------+------------+------+---------+
1 row in set (0.00 sec)

mysql> SELECT *
    -> FROM students
    -> WHERE cgpa > (SELECT AVG(cgpa) FROM students);
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          2 | Priya        | priya@gmail.com  | 9876543211 | 9.00 |     102 |
|          4 | Deepa        | deepa@gmail.com  | 9876543213 | 8.90 |     103 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
5 rows in set (0.00 sec)

mysql> SELECT *
    -> FROM companies
    -> WHERE package_lpa = (SELECT MAX(package_lpa) FROM companies);
+------------+--------------+----------+-------------+
| company_id | company_name | location | package_lpa |
+------------+--------------+----------+-------------+
|          3 | Accenture    | Chennai  |        6.00 |
+------------+--------------+----------+-------------+
1 row in set (0.00 sec)

mysql> SELECT s.student_name
    -> FROM placements p
    -> JOIN students s ON p.student_id = s.student_id
    -> JOIN companies c ON p.company_id = c.company_id
    -> WHERE c.company_name = 'TCS';
+--------------+
| student_name |
+--------------+
| Saran        |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT s.student_name
    -> FROM students s
    -> JOIN applications a ON s.student_id = a.student_id
    -> WHERE a.status <> 'Selected';
+--------------+
| student_name |
+--------------+
| Saran        |
| Saran        |
| Priya        |
| Rahul        |
| Deepa        |
| Anjali       |
| Kumar        |
| Sneha        |
| Varun        |
| Harsha       |
+--------------+
10 rows in set (0.00 sec)

mysql> CREATE VIEW selected_students AS
    -> SELECT s.student_name, c.company_name, p.package_lpa
    -> FROM placements p
    -> JOIN students s ON p.student_id = s.student_id
    -> JOIN companies c ON p.company_id = c.company_id;
Query OK, 0 rows affected (0.02 sec)

mysql> SELECT * FROM selected_students;
+--------------+--------------+-------------+
| student_name | company_name | package_lpa |
+--------------+--------------+-------------+
| Priya        | Accenture    |        6.00 |
| Harsha       | Accenture    |        6.00 |
| Anjali       | Cognizant    |        5.80 |
| Sneha        | Cognizant    |        5.80 |
| Deepa        | Infosys      |        5.20 |
| Varun        | Infosys      |        5.20 |
| Saran        | TCS          |        4.50 |
+--------------+--------------+-------------+
7 rows in set (0.00 sec)

mysql> CREATE VIEW cgpa_above_8 AS
    -> SELECT * FROM students
    -> WHERE cgpa > 8;
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER //
mysql> CREATE PROCEDURE display_students()
    -> BEGIN
    -> SELECT * FROM students;
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql> DELIMITER ;
mysql>
mysql> CALL display_students();
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          2 | Priya        | priya@gmail.com  | 9876543211 | 9.00 |     102 |
|          3 | Rahul        | rahul@gmail.com  | 9876543212 | 7.80 |     101 |
|          4 | Deepa        | deepa@gmail.com  | 9876543213 | 8.90 |     103 |
|          5 | Anjali       | anjali@gmail.com | 9876543214 | 8.20 |     102 |
|          6 | Kumar        | kumar@gmail.com  | 9876543215 | 7.50 |     104 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|          8 | Varun        | varun@gmail.com  | 9876543217 | 8.00 |     105 |
|          9 | Charan       | charan@gmail.com | 9876543218 | 7.20 |     104 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
10 rows in set (0.00 sec)

Query OK, 0 rows affected (0.03 sec)

mysql> DELIMITER //
mysql> CREATE PROCEDURE students_by_dept(IN deptid INT)
    -> BEGIN
    -> SELECT * FROM students WHERE dept_id = deptid;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER ;
mysql> CALL students_by_dept(101);
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          3 | Rahul        | rahul@gmail.com  | 9876543212 | 7.80 |     101 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
4 rows in set (0.00 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER //
mysql> CREATE PROCEDURE placed_students()
    -> BEGIN
    -> SELECT s.student_name, c.company_name, p.package_lpa
    -> FROM placements p
    -> JOIN students s ON p.student_id = s.student_id
    -> JOIN companies c ON p.company_id = c.company_id;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER ;
mysql> CALL placed_students();
+--------------+--------------+-------------+
| student_name | company_name | package_lpa |
+--------------+--------------+-------------+
| Priya        | Accenture    |        6.00 |
| Harsha       | Accenture    |        6.00 |
| Anjali       | Cognizant    |        5.80 |
| Sneha        | Cognizant    |        5.80 |
| Deepa        | Infosys      |        5.20 |
| Varun        | Infosys      |        5.20 |
| Saran        | TCS          |        4.50 |
+--------------+--------------+-------------+
7 rows in set (0.00 sec)

Query OK, 0 rows affected (0.02 sec)

mysql> DELIMITER //
mysql> CREATE PROCEDURE add_student(
    -> IN sname VARCHAR(50),
    -> IN semail VARCHAR(100),
    -> IN sph VARCHAR(15),
    -> IN scgpa DECIMAL(3,2),
    -> IN did INT
    -> )
    -> BEGIN
    -> INSERT INTO students(student_name,email,phone,cgpa,dept_id)
    -> VALUES(sname,semail,sph,scgpa,did);
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER ;
mysql> DELIMITER //
mysql> CREATE PROCEDURE update_cgpa(
    -> IN sid INT,
    -> IN newcgpa DECIMAL(3,2)
    -> )
    -> BEGIN
    -> UPDATE students
    -> SET cgpa = newcgpa
    -> WHERE student_id = sid;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER ;
mysql> DELIMITER //
mysql> CREATE TRIGGER trg_application
    -> BEFORE INSERT ON applications
    -> FOR EACH ROW
    -> BEGIN
    -> SET NEW.status = 'Applied';
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql> DELIMITER ;
mysql> DELIMITER //
mysql> CREATE TRIGGER trg_cgpa_check
    -> BEFORE INSERT ON students
    -> FOR EACH ROW
    -> BEGIN
    -> IF NEW.cgpa < 6 THEN
    -> SIGNAL SQLSTATE '45000'
    -> SET MESSAGE_TEXT = 'CGPA must be 6 or above';
    -> END IF;
    -> END //
Query OK, 0 rows affected (0.01 sec)

mysql> DELIMITER ;
mysql> CREATE TABLE student_backup(
    -> student_id INT,
    -> student_name VARCHAR(50),
    -> email VARCHAR(100),
    -> phone VARCHAR(15),
    -> cgpa DECIMAL(3,2),
    -> dept_id INT
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> DELIMITER //
mysql> CREATE TRIGGER trg_student_backup
    -> BEFORE DELETE ON students
    -> FOR EACH ROW
    -> BEGIN
    -> INSERT INTO student_backup
    -> VALUES(OLD.student_id, OLD.student_name, OLD.email, OLD.phone, OLD.cgpa, OLD.dept_id);
    -> END //
Query OK, 0 rows affected (0.02 sec)

mysql> DELIMITER ;
mysql> show triggers;
+--------------------+--------+--------------+-----------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
| Trigger            | Event  | Table        | Statement                                                                                                                   | Timing | Created                | sql_mode                                                                                                              | Definer        | character_set_client | collation_connection | Database Collation |
+--------------------+--------+--------------+-----------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
| trg_application    | INSERT | applications | BEGIN
SET NEW.status = 'Applied';
END                                                                                       | BEFORE | 2026-06-17 10:22:20.22 | ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION | root@localhost | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| trg_cgpa_check     | INSERT | students     | BEGIN
IF NEW.cgpa < 6 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT = 'CGPA must be 6 or above';
END IF;
END                | BEFORE | 2026-06-17 10:22:29.22 | ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION | root@localhost | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| trg_student_backup | DELETE | students     | BEGIN
INSERT INTO student_backup
VALUES(OLD.student_id, OLD.student_name, OLD.email, OLD.phone, OLD.cgpa, OLD.dept_id);
END | BEFORE | 2026-06-17 10:22:53.54 | ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION | root@localhost | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
+--------------------+--------+--------------+-----------------------------------------------------------------------------------------------------------------------------+--------+------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------+----------------------+----------------------+--------------------+
3 rows in set (0.01 sec)

mysql> show tables;
+--------------------------------+
| Tables_in_placement_management |
+--------------------------------+
| applications                   |
| aptitude_tests                 |
| cgpa_above_8                   |
| companies                      |
| departments                    |
| interviews                     |
| jobs                           |
| placements                     |
| selected_students              |
| student_backup                 |
| students                       |
+--------------------------------+
11 rows in set (0.00 sec)

mysql> show procedure status
    -> where Db='placement_management';
+----------------------+------------------+-----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| Db                   | Name             | Type      | Definer        | Modified            | Created             | Security_type | Comment | character_set_client | collation_connection | Database Collation |
+----------------------+------------------+-----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
| placement_management | add_student      | PROCEDURE | root@localhost | 2026-06-17 10:22:02 | 2026-06-17 10:22:02 | DEFINER       |         | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| placement_management | display_students | PROCEDURE | root@localhost | 2026-06-17 10:21:01 | 2026-06-17 10:21:01 | DEFINER       |         | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| placement_management | placed_students  | PROCEDURE | root@localhost | 2026-06-17 10:21:44 | 2026-06-17 10:21:44 | DEFINER       |         | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| placement_management | students_by_dept | PROCEDURE | root@localhost | 2026-06-17 10:21:28 | 2026-06-17 10:21:28 | DEFINER       |         | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
| placement_management | update_cgpa      | PROCEDURE | root@localhost | 2026-06-17 10:22:11 | 2026-06-17 10:22:11 | DEFINER       |         | utf8mb4              | utf8mb4_0900_ai_ci   | utf8mb4_0900_ai_ci |
+----------------------+------------------+-----------+----------------+---------------------+---------------------+---------------+---------+----------------------+----------------------+--------------------+
5 rows in set (0.00 sec)

mysql> call display_students;
+------------+--------------+------------------+------------+------+---------+
| student_id | student_name | email            | phone      | cgpa | dept_id |
+------------+--------------+------------------+------------+------+---------+
|          1 | Saran        | saran@gmail.com  | 9876543210 | 8.50 |     101 |
|          2 | Priya        | priya@gmail.com  | 9876543211 | 9.00 |     102 |
|          3 | Rahul        | rahul@gmail.com  | 9876543212 | 7.80 |     101 |
|          4 | Deepa        | deepa@gmail.com  | 9876543213 | 8.90 |     103 |
|          5 | Anjali       | anjali@gmail.com | 9876543214 | 8.20 |     102 |
|          6 | Kumar        | kumar@gmail.com  | 9876543215 | 7.50 |     104 |
|          7 | Sneha        | sneha@gmail.com  | 9876543216 | 9.10 |     101 |
|          8 | Varun        | varun@gmail.com  | 9876543217 | 8.00 |     105 |
|          9 | Charan       | charan@gmail.com | 9876543218 | 7.20 |     104 |
|         10 | Harsha       | harsha@gmail.com | 9876543219 | 8.70 |     101 |
+------------+--------------+------------------+------------+------+---------+
10 rows in set (0.00 sec)

Query OK, 0 rows affected (0.04 sec)

mysql> select*from selected_students;
+--------------+--------------+-------------+
| student_name | company_name | package_lpa |
+--------------+--------------+-------------+
| Priya        | Accenture    |        6.00 |
| Harsha       | Accenture    |        6.00 |
| Anjali       | Cognizant    |        5.80 |
| Sneha        | Cognizant    |        5.80 |
| Deepa        | Infosys      |        5.20 |
| Varun        | Infosys      |        5.20 |
| Saran        | TCS          |        4.50 |
+--------------+--------------+-------------+
7 rows in set (0.00 sec)
