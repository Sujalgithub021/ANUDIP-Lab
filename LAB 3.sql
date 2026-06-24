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
| studentmanagementsystem |
| sys                     |
| world                   |
+-------------------------+
10 rows in set (0.01 sec)

mysql> USE DEMO;
Database changed
mysql> create table Students(stud_id int(10) primary key not null, FirstName varchar(30) not null, LastName varchar(20) not null, Age int(3) not null, Phoneno int(12) not null, Address varchar(70) not null);
Query OK, 0 rows affected, 3 warnings (0.09 sec)

mysql> desc Students;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| stud_id   | int         | NO   | PRI | NULL    |       |
| FirstName | varchar(30) | NO   |     | NULL    |       |
| LastName  | varchar(20) | NO   |     | NULL    |       |
| Age       | int         | NO   |     | NULL    |       |
| Phoneno   | int         | NO   |     | NULL    |       |
| Address   | varchar(70) | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
6 rows in set (0.01 sec)

mysql> alter table Students modify Phoneno bigint;
Query OK, 0 rows affected (0.06 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> insert into Students values(101, 'sujal', 'rai', 22, 9898989898, 'temghar'), (102, 'Priya', 'Patel', 22, 9876543211, 'Ahmedabad'),(103, 'Amit', 'Verma', 20, 9876543212, 'Delhi'),(104, 'Neha', 'Singh', 23, 9876543213, 'Pune'),(105, 'Rohan', 'Kumar', 21, 9876543214, 'Kolkata');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select *from Students;
+---------+-----------+----------+-----+------------+-----------+
| stud_id | FirstName | LastName | Age | Phoneno    | Address   |
+---------+-----------+----------+-----+------------+-----------+
|     101 | sujal     | rai      |  22 | 9898989898 | temghar   |
|     102 | Priya     | Patel    |  22 | 9876543211 | Ahmedabad |
|     103 | Amit      | Verma    |  20 | 9876543212 | Delhi     |
|     104 | Neha      | Singh    |  23 | 9876543213 | Pune      |
|     105 | Rohan     | Kumar    |  21 | 9876543214 | Kolkata   |
+---------+-----------+----------+-----+------------+-----------+
5 rows in set (0.00 sec)

mysql> select *from students order by LastName ASC;
+---------+-----------+----------+-----+------------+-----------+
| stud_id | FirstName | LastName | Age | Phoneno    | Address   |
+---------+-----------+----------+-----+------------+-----------+
|     105 | Rohan     | Kumar    |  21 | 9876543214 | Kolkata   |
|     102 | Priya     | Patel    |  22 | 9876543211 | Ahmedabad |
|     101 | sujal     | rai      |  22 | 9898989898 | temghar   |
|     104 | Neha      | Singh    |  23 | 9876543213 | Pune      |
|     103 | Amit      | Verma    |  20 | 9876543212 | Delhi     |
+---------+-----------+----------+-----+------------+-----------+
5 rows in set (0.00 sec)