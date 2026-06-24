/* ● Create a database with the name StudentManagementSystem. 

Create a table with named Student with attributes

: ● StudentID (Primary Key) ● FirstName ● LastName ● DateOfBirth ● Gender ● Email ● Phone

Insert 5 Records in students table
mysql> create database StudentManagementSystem;
Query OK, 1 row affected (0.02 sec) */


mysql> show databases;
+-------------------------+
| Database                |
+-------------------------+
| ecommerce               |
| information_schema      |
| mysql                   |
| performance_schema      |
| sakila                  |
| studentmanagementsystem |
| sys                     |
| world                   |
+-------------------------+
8 rows in set (0.00 sec)

mysql> use StudentManagementSystem;
Database changed

mysql> create table studentDetail(StudentID int not null primary key, FirstName varchar(30) not null,LastName varchar(20) not null,DateOfBirth date, Gender varchar(5) not null, Email varchar(25) not null, Phone int(10) not null);
Query OK, 0 rows affected, 1 warning (0.07 sec)

mysql> desc studentDetail;
+-------------+-------------+------+-----+---------+-------+
| Field       | Type        | Null | Key | Default | Extra |
+-------------+-------------+------+-----+---------+-------+
| StudentID   | int         | NO   | PRI | NULL    |       |
| FirstName   | varchar(30) | NO   |     | NULL    |       |
| LastName    | varchar(20) | NO   |     | NULL    |       |
| DateOfBirth | date        | YES  |     | NULL    |       |
| Gender      | varchar(5)  | NO   |     | NULL    |       |
| Email       | varchar(25) | NO   |     | NULL    |       |
| Phone       | int         | NO   |     | NULL    |       |
+-------------+-------------+------+-----+---------+-------+
7 rows in set (0.01 sec)

mysql> insert into studentDetail values(1, "Raj", "singh", "2003-12-13", "male", "raj021@gmail.com", 911111111), (2, "akash", "sahu", "2004-06-07", "male", "akash@gmail.com", 677777777), (3, "surya", "rathod", "2002-5-14", "male", "surya@gmail.com", 988888888), (4, "priya", "roy", "2005-04-05", "male", "priya@gmail.com", 788888888), (5, "rohan", "varun", "2002-09-03", "male", "rohan@gmail.com", 788888888);
Query OK, 5 rows affected (0.00 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select *from studentDetails;
ERROR 1146 (42S02): Table 'studentmanagementsystem.studentdetails' doesn't exist
mysql> select *from studentDetail;
+-----------+-----------+----------+-------------+--------+------------------+-----------+
| StudentID | FirstName | LastName | DateOfBirth | Gender | Email            | Phone     |
+-----------+-----------+----------+-------------+--------+------------------+-----------+
|         1 | Raj       | singh    | 2003-12-13  | male   | raj021@gmail.com | 911111111 |
|         2 | akash     | sahu     | 2004-06-07  | male   | akash@gmail.com  | 677777777 |
|         3 | surya     | rathod   | 2002-05-14  | male   | surya@gmail.com  | 988888888 |
|         4 | priya     | roy      | 2005-04-05  | male   | priya@gmail.com  | 788888888 |
|         5 | rohan     | varun    | 2002-09-03  | male   | rohan@gmail.com  | 788888888 |
+-----------+-----------+----------+-------------+--------+------------------+-----------+
5 rows in set (0.00 sec)