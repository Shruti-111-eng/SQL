Microsoft Windows [Version 10.0.26200.8524]
(c) Microsoft Corporation. All rights reserved.

C:\Users\91821>mysql -u root -p
Enter password: **********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 16
Server version: 8.0.22 MySQL Community Server - GPL

Copyright (c) 2000, 2020, Oracle and/or its affiliates. All rights reserved.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> show database;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'database' at line 1
mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
4 rows in set (0.00 sec)

mysql> create database employee;
Query OK, 1 row affected (0.01 sec)

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| employee           |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+
5 rows in set (0.00 sec)

mysql> create table employee;
ERROR 1046 (3D000): No database selected
mysql> use employee;
Database changed
mysql> create table Employee (
    ->     Emp_ID INT PRIMARY KEY,
    ->     Emp_Name VARCHAR(50),
    ->     Department VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> insert INTO Employee (Emp_ID, Emp_Name, Department)
    -> VALUES
    -> (101, 'Amit Sharma', 'IT'),
    -> (102, 'Priya Singh', 'HR'),
    -> (103, 'Rahul Verma', 'Finance'),
    -> (104, 'Neha Patel', 'Marketing'),
    -> (105, 'Rohan Gupta', 'IT'),
    -> (106, 'Sneha Joshi', 'Sales'),
    -> (107, 'Vikram Rao', 'Finance'),
    -> (108, 'Anjali Mehta', 'HR'),
    -> (109, 'Karan Malhotra', 'Marketing'),
    -> (110, 'Pooja Kulkarni', 'Sales');
Query OK, 10 rows affected (0.03 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select * from employee;
+--------+----------------+------------+
| Emp_ID | Emp_Name       | Department |
+--------+----------------+------------+
|    101 | Amit Sharma    | IT         |
|    102 | Priya Singh    | HR         |
|    103 | Rahul Verma    | Finance    |
|    104 | Neha Patel     | Marketing  |
|    105 | Rohan Gupta    | IT         |
|    106 | Sneha Joshi    | Sales      |
|    107 | Vikram Rao     | Finance    |
|    108 | Anjali Mehta   | HR         |
|    109 | Karan Malhotra | Marketing  |
|    110 | Pooja Kulkarni | Sales      |
+--------+----------------+------------+
10 rows in set (0.00 sec)

mysql> use employee;
Database changed
mysql> create table Salary (
    ->     Emp_ID INT,
    ->     Total_Salary DECIMAL(10,2),
    ->     Financial_Year VARCHAR(9)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql>
mysql> show tables;
+--------------------+
| Tables_in_employee |
+--------------------+
| employee           |
| salary             |
+--------------------+
2 rows in set (0.01 sec)

mysql> insert INTO Salary (Emp_ID, Total_Salary, Financial_Year)
    -> VALUES
    -> (101, 780000.00, '2023-24'),
    -> (102, 660000.00, '2023-24'),
    -> (103, 840000.00, '2023-24'),
    -> (104, 576000.00, '2023-24'),
    -> (105, 720000.00, '2023-24'),
    -> (106, 624000.00, '2023-24'),
    -> (107, 900000.00, '2023-24'),
    -> (108, 696000.00, '2023-24'),
    -> (109, 600000.00, '2023-24'),
    -> (110, 744000.00, '2023-24');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql>
mysql> select * from Salary;
+--------+--------------+----------------+
| Emp_ID | Total_Salary | Financial_Year |
+--------+--------------+----------------+
|    101 |    780000.00 | 2023-24        |
|    102 |    660000.00 | 2023-24        |
|    103 |    840000.00 | 2023-24        |
|    104 |    576000.00 | 2023-24        |
|    105 |    720000.00 | 2023-24        |
|    106 |    624000.00 | 2023-24        |
|    107 |    900000.00 | 2023-24        |
|    108 |    696000.00 | 2023-24        |
|    109 |    600000.00 | 2023-24        |
|    110 |    744000.00 | 2023-24        |
+--------+--------------+----------------+
10 rows in set (0.00 sec)

mysql> use databases;
ERROR 1049 (42000): Unknown database 'databases'
mysql> use employee;
Database changed
mysql> create table Performance (
    ->     Emp_ID INT,
    ->     Rating INT,
    ->     DAX_Category VARCHAR(20)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> insert INTO Performance (Emp_ID, Rating, DAX_Category)
    -> VALUES
    -> (101, 5, 'Excellent'),
    -> (102, 4, 'Very Good'),
    -> (103, 5, 'Excellent'),
    -> (104, 3, 'Good'),
    -> (105, 4, 'Very Good'),
    -> (106, 2, 'Average'),
    -> (107, 5, 'Excellent'),
    -> (108, 4, 'Very Good'),
    -> (109, 1, 'Poor'),
    -> (110, 5, 'Excellent');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select * from Performance;
+--------+--------+--------------+
| Emp_ID | Rating | DAX_Category |
+--------+--------+--------------+
|    101 |      5 | Excellent    |
|    102 |      4 | Very Good    |
|    103 |      5 | Excellent    |
|    104 |      3 | Good         |
|    105 |      4 | Very Good    |
|    106 |      2 | Average      |
|    107 |      5 | Excellent    |
|    108 |      4 | Very Good    |
|    109 |      1 | Poor         |
|    110 |      5 | Excellent    |
+--------+--------+--------------+
10 rows in set (0.00 sec)

mysql> select * from Salary
    -> order by Total_Salary DESC
    -> limit 3;
+--------+--------------+----------------+
| Emp_ID | Total_Salary | Financial_Year |
+--------+--------------+----------------+
|    107 |    900000.00 | 2023-24        |
|    103 |    840000.00 | 2023-24        |
|    101 |    780000.00 | 2023-24        |
+--------+--------------+----------------+
3 rows in set (0.00 sec)

mysql> select * from Performance
    -> where DAX_Category = 'Excellent';
+--------+--------+--------------+
| Emp_ID | Rating | DAX_Category |
+--------+--------+--------------+
|    101 |      5 | Excellent    |
|    103 |      5 | Excellent    |
|    107 |      5 | Excellent    |
|    110 |      5 | Excellent    |
+--------+--------+--------------+
4 rows in set (0.00 sec)

mysql> select s.Emp_ID,s.Total_Salary,s.Financial_Year,p.Rating,p.DAX_Category
    -> from Salary s
    -> inner join Performance p
    -> on s.Emp_ID = p.Emp_ID;
+--------+--------------+----------------+--------+--------------+
| Emp_ID | Total_Salary | Financial_Year | Rating | DAX_Category |
+--------+--------------+----------------+--------+--------------+
|    101 |    780000.00 | 2023-24        |      5 | Excellent    |
|    102 |    660000.00 | 2023-24        |      4 | Very Good    |
|    103 |    840000.00 | 2023-24        |      5 | Excellent    |
|    104 |    576000.00 | 2023-24        |      3 | Good         |
|    105 |    720000.00 | 2023-24        |      4 | Very Good    |
|    106 |    624000.00 | 2023-24        |      2 | Average      |
|    107 |    900000.00 | 2023-24        |      5 | Excellent    |
|    108 |    696000.00 | 2023-24        |      4 | Very Good    |
|    109 |    600000.00 | 2023-24        |      1 | Poor         |
|    110 |    744000.00 | 2023-24        |      5 | Excellent    |
+--------+--------------+----------------+--------+--------------+
10 rows in set (0.00 sec)

mysql> select e.Emp_ID,e.Emp_Name,e.Department,s.Emp_ID,s.Total_Salary
    -> from employee e
    -> inner join Salary s
    -> on e.Emp_ID = s.Emp_ID;
+--------+----------------+------------+--------+--------------+
| Emp_ID | Emp_Name       | Department | Emp_ID | Total_Salary |
+--------+----------------+------------+--------+--------------+
|    101 | Amit Sharma    | IT         |    101 |    780000.00 |
|    102 | Priya Singh    | HR         |    102 |    660000.00 |
|    103 | Rahul Verma    | Finance    |    103 |    840000.00 |
|    104 | Neha Patel     | Marketing  |    104 |    576000.00 |
|    105 | Rohan Gupta    | IT         |    105 |    720000.00 |
|    106 | Sneha Joshi    | Sales      |    106 |    624000.00 |
|    107 | Vikram Rao     | Finance    |    107 |    900000.00 |
|    108 | Anjali Mehta   | HR         |    108 |    696000.00 |
|    109 | Karan Malhotra | Marketing  |    109 |    600000.00 |
|    110 | Pooja Kulkarni | Sales      |    110 |    744000.00 |
+--------+----------------+------------+--------+--------------+
10 rows in set (0.00 sec)

mysql> select e.Emp_ID,e.Emp_Name,e.Department,s.Total_Salary,s.Financial_Year,p.Rating,p.DAX_Category
    -> from Employee e
    -> inner join Salary s
    -> on e.Emp_ID = s.Emp_ID
    -> inner join Performance p
    -> on e.Emp_ID = p.Emp_ID;
+--------+----------------+------------+--------------+----------------+--------+--------------+
| Emp_ID | Emp_Name       | Department | Total_Salary | Financial_Year | Rating | DAX_Category |
+--------+----------------+------------+--------------+----------------+--------+--------------+
|    101 | Amit Sharma    | IT         |    780000.00 | 2023-24        |      5 | Excellent    |
|    102 | Priya Singh    | HR         |    660000.00 | 2023-24        |      4 | Very Good    |
|    103 | Rahul Verma    | Finance    |    840000.00 | 2023-24        |      5 | Excellent    |
|    104 | Neha Patel     | Marketing  |    576000.00 | 2023-24        |      3 | Good         |
|    105 | Rohan Gupta    | IT         |    720000.00 | 2023-24        |      4 | Very Good    |
|    106 | Sneha Joshi    | Sales      |    624000.00 | 2023-24        |      2 | Average      |
|    107 | Vikram Rao     | Finance    |    900000.00 | 2023-24        |      5 | Excellent    |
|    108 | Anjali Mehta   | HR         |    696000.00 | 2023-24        |      4 | Very Good    |
|    109 | Karan Malhotra | Marketing  |    600000.00 | 2023-24        |      1 | Poor         |
|    110 | Pooja Kulkarni | Sales      |    744000.00 | 2023-24        |      5 | Excellent    |
+--------+----------------+------------+--------------+----------------+--------+--------------+
10 rows in set (0.00 sec)