Employee Database Management System

Project Overview
This project demonstrates basic MySQL database operations such as creating databases, creating tables, inserting data, and performing joins.

Database Name
employee

Tables

1. employee_details
Stores employee information.

| Column | Data Type |
|----------|----------|
| emp_id | INT |
| emp_name | VARCHAR(50) |
| dept_id | INT |

2. department
Stores department information.

| Column | Data Type |
|----------|----------|
| dept_id | INT |
| dept_name | VARCHAR(50) |
| location | VARCHAR(50) |

3. salary
Stores employee salary details.

| Column | Data Type |
|----------|----------|
| salary_id | INT |
| emp_id | INT |
| basic_salary | DECIMAL(10,2) |
| bonus | DECIMAL(10,2) |

Features

- Create and manage employee records
- Store department details
- Store salary information
- Perform INNER JOIN operations
- Practice MySQL CRUD operations

Sample INNER JOIN Query

SELECT e.emp_id,
       e.emp_name,
       s.basic_salary,
       s.bonus
FROM employee_details e
INNER JOIN salary s
ON e.emp_id = s.emp_id;
