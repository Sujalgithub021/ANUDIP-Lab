/* Consider a simple database  Demo with one tables: Employee Employee Table:

 ● Columns:emp_id (Primary Key), first_name, last_name, age, email 

Task 1: Insert Data Write an SQL INSERT statement to insert data into the Employee table. 

Task 2: Retrieving Data Write an SQL SELECT statement to retrieve the first_name and last_name of all employees from the Employee table. 

Task 3: Filtering Data Write an SQL SELECT statement to retrieve the first_name, last_name, and age of employees who are older than 30 years. 

Task 4: Updating Data Write an SQL UPDATE statement to increase the age of employees by 1 year for all employees older than 2
 */



mysql> CREATE DEMO;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'DEMO' at line 1
mysql> CREATE DATABASE DEMO;
Query OK, 1 row affected (0.02 sec)

mysql> SHOW DATABASES;
+-------------------------+
| Database                |
+-------------------------+
| demo                    |
| ecommerce               |
| information_schema      |
| mysql                   |
| performance_schema      |
| sakila                  |
| studentmanagementsystem |
| sys                     |
| world                   |
+-------------------------+
9 rows in set (0.01 sec)

mysql> USE DEMO;
Database changed
mysql> CREATE TABLE demo(emp_id int(10) primary key not null, first_name varchar(30) not null, last_name varchar(20) not null, age int(3) not null, email varchar(50) not null);
Query OK, 0 rows affected, 2 warnings (0.05 sec)

mysql> desc demo;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| emp_id     | int         | NO   | PRI | NULL    |       |
| first_name | varchar(30) | NO   |     | NULL    |       |
| last_name  | varchar(20) | NO   |     | NULL    |       |
| age        | int         | NO   |     | NULL    |       |
| email      | varchar(50) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
5 rows in set (0.01 sec)

mysql> insert into demo values(101, 'suresh', 'rai', 45, 'suresh@gamil.com'), (102, 'suraj', 'singh', 29, 'suraj@gmail.com'), (103, 'sunder', 'laal', 55, 'sunder@gmail.com'), (104, 'tarak', 'mehta', 35, 'tarak@gmail.com'), (105, 'popat', 'singh', 30, 'singh@gmail.com');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select *from demo;
+--------+------------+-----------+-----+------------------+
| emp_id | first_name | last_name | age | email            |
+--------+------------+-----------+-----+------------------+
|    101 | suresh     | rai       |  45 | suresh@gamil.com |
|    102 | suraj      | singh     |  29 | suraj@gmail.com  |
|    103 | sunder     | laal      |  55 | sunder@gmail.com |
|    104 | tarak      | mehta     |  35 | tarak@gmail.com  |
|    105 | popat      | singh     |  30 | singh@gmail.com  |
+--------+------------+-----------+-----+------------------+
5 rows in set (0.00 sec)

mysql> select first_name, last_name from demo;
+------------+-----------+
| first_name | last_name |
+------------+-----------+
| suresh     | rai       |
| suraj      | singh     |
| sunder     | laal      |
| tarak      | mehta     |
| popat      | singh     |
+------------+-----------+
5 rows in set (0.00 sec)

mysql> select first_name, last_name, age from demo where age > 30;
+------------+-----------+-----+
| first_name | last_name | age |
+------------+-----------+-----+
| suresh     | rai       |  45 |
| sunder     | laal      |  55 |
| tarak      | mehta     |  35 |
+------------+-----------+-----+
3 rows in set (0.00 sec)

mysql> update demo set age=age+1 where age>25;
Query OK, 5 rows affected (0.01 sec)
Rows matched: 5  Changed: 5  Warnings: 0

mysql> select *from demo;
+--------+------------+-----------+-----+------------------+
| emp_id | first_name | last_name | age | email            |
+--------+------------+-----------+-----+------------------+
|    101 | suresh     | rai       |  46 | suresh@gamil.com |
|    102 | suraj      | singh     |  30 | suraj@gmail.com  |
|    103 | sunder     | laal      |  56 | sunder@gmail.com |
|    104 | tarak      | mehta     |  36 | tarak@gmail.com  |
|    105 | popat      | singh     |  31 | singh@gmail.com  |
+--------+------------+-----------+-----+------------------+
5 rows in set (0.00 sec)

