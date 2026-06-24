/* Create database Studentmanagementsystem contain  "Student" table with the following a columns:StudentId,FirstName,lastName

 and "Course" table with the following a columns: CourseId,CourseName 

and Enrollment table with the following a columns:EnrollmentID,StudentID(Foreign key),CourseID(Foreign Key).

You want to use inner join to generate a list of all possible student-course combinations.*/



mysql> SHOW DATABASES;
+-------------------------+
| Database                |
+-------------------------+
| demo                    |
| ecommerce               |
| information_schema      |
| joins                   |
| mysql                   |
| performance_schema      |
| sakila                  |
| store_procedure         |
| studentmanagementsystem |
| sys                     |
| world                   |
+-------------------------+
11 rows in set (0.01 sec)

mysql> USE studentmanagementsystem;
Database changed
mysql> create table Student(StudentID int(10) not null primary key, FirstName varchar(30) not null, LastName varchar(25) not null);
Query OK, 0 rows affected, 1 warning (0.04 sec)

mysql> desc Student;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| StudentID | int         | NO   | PRI | NULL    |       |
| FirstName | varchar(30) | NO   |     | NULL    |       |
| LastName  | varchar(25) | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
3 rows in set (0.01 sec)

mysql> create table Course(CourseID int(10) not null primary key, CourseName varchar(20) not null);
Query OK, 0 rows affected, 1 warning (0.04 sec)

mysql> desc Course;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| CourseID   | int         | NO   | PRI | NULL    |       |
| CourseName | varchar(20) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
2 rows in set (0.00 sec)

mysql> create table Enrollment(EnrollmentID int(10) not null primary key, StudentID int(10) not null, CourseID int(10) not null, foreign key (StudentID) references Student(StudentID), foreign key (CourseID) references Course(CourseID));
Query OK, 0 rows affected, 3 warnings (0.07 sec)

mysql> desc Enrollment;
+--------------+------+------+-----+---------+-------+
| Field        | Type | Null | Key | Default | Extra |
+--------------+------+------+-----+---------+-------+
| EnrollmentID | int  | NO   | PRI | NULL    |       |
| StudentID    | int  | NO   | MUL | NULL    |       |
| CourseID     | int  | NO   | MUL | NULL    |       |
+--------------+------+------+-----+---------+-------+
3 rows in set (0.00 sec)

mysql> insert into Student values(101,'suja','rai'),(102,'rohit','verma'),(103,'priya','patel');
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> select *from Student;
+-----------+-----------+----------+
| StudentID | FirstName | LastName |
+-----------+-----------+----------+
|       101 | suja      | rai      |
|       102 | rohit     | verma    |
|       103 | priya     | patel    |
+-----------+-----------+----------+
3 rows in set (0.00 sec)

mysql> insert into Course values(1,'java'),(2,'python'),(3,'JS');
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> select *from Course;
+----------+------------+
| CourseID | CourseName |
+----------+------------+
|        1 | java       |
|        2 | python     |
|        3 | JS         |
+----------+------------+
3 rows in set (0.00 sec)

mysql> INSERT INTO Enrollment values(1,101,1),(2,101,2),(3,102,3),(4,103,1);
Query OK, 4 rows affected (0.01 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> select *from Enrollment;
+--------------+-----------+----------+
| EnrollmentID | StudentID | CourseID |
+--------------+-----------+----------+
|            1 |       101 |        1 |
|            2 |       101 |        2 |
|            3 |       102 |        3 |
|            4 |       103 |        1 |
+--------------+-----------+----------+
4 rows in set (0.00 sec)


mysql> select s.StudentID, s.FirstName,s.LastName,c.CourseID,c.CourseName FROM Student s INNER JOIN Enrollment e ON s.StudentID = e.StudentID INNER JOIN Course c ON e.CourseID = c.CourseID;
+-----------+-----------+----------+----------+------------+
| StudentID | FirstName | LastName | CourseID | CourseName |
+-----------+-----------+----------+----------+------------+
|       101 | suja      | rai      |        1 | java       |
|       101 | suja      | rai      |        2 | python     |
|       102 | rohit     | verma    |        3 | JS         |
|       103 | priya     | patel    |        1 | java       |
+-----------+-----------+----------+----------+------------+
4 rows in set (0.00 sec)

mysql>