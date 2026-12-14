use sql_practice;

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(255)
);

describe student;

INSERT INTO student values( 101, "Yuvraj");

SELECT * FROM student;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    age INT,
    gender CHAR(1),
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10 , 2 ),
    joining_date DATE,
    email VARCHAR(100),
    is_active BOOLEAN
);

INSERT INTO employees
	(emp_id, emp_name, age, gender, department, city, salary, joining_date, email, is_active) VALUES
    (1, 'Rahul Sharma', 25, 'M', 'IT', 'Pune', 45000, '2023-01-15', 'rahul@gmail.com', TRUE),
	(2, 'Priya Patil', 24, 'F', 'HR', 'Mumbai', 35000, '2022-06-10', 'priya@gmail.com', TRUE),
	(3, 'Amit Verma', 28, 'M', 'Finance', 'Pune', 55000, '2021-03-20', 'amit@gmail.com', TRUE),
	(4, 'Sneha Joshi', 26, 'F', 'IT', 'Nashik', 60000, '2020-11-05', 'sneha@gmail.com', TRUE),
	(5, 'Vikas More', 30, 'M', 'Sales', 'Mumbai', 40000, '2022-02-18', 'vikas@gmail.com', TRUE),
	(6, 'Neha Kulkarni', 23, 'F', 'Marketing', 'Pune', 32000, '2024-01-12', 'neha@gmail.com', TRUE),
	(7, 'Rohit Singh', 29, 'M', 'IT', 'Delhi', 75000, '2019-07-25', 'rohit@gmail.com', TRUE),
	(8, 'Pooja Desai', 27, 'F', 'HR', 'Pune', 42000, '2021-09-14', 'pooja@gmail.com', FALSE),
	(9, 'Karan Shah', 32, 'M', 'Finance', 'Mumbai', 80000, '2018-04-30', 'karan@gmail.com', TRUE),
	(10, 'Anjali Rao', 25, 'F', 'Sales', 'Bangalore', 38000, '2023-08-21', 'anjali@gmail.com', TRUE),
	(11, 'Sagar Patil', 26, 'M', 'IT', 'Pune', 52000, '2022-12-01', 'sagar@gmail.com', TRUE),
	(12, 'Meera Nair', 31, 'F', 'Marketing', 'Mumbai', 65000, '2019-05-16', 'meera@gmail.com', TRUE),
	(13, 'Akash Gupta', 24, 'M', 'Sales', 'Delhi', 30000, '2024-02-10', 'akash@gmail.com', FALSE),
	(14, 'Riya Shah', 28, 'F', 'Finance', 'Bangalore', 58000, '2020-08-19', 'riya@gmail.com', TRUE),
	(15, 'Manoj Kumar', 35, 'M', 'IT', 'Hyderabad', 95000, '2017-01-05', 'manoj@gmail.com', TRUE),
	(16, 'Kavita Joshi', 22, 'F', 'HR', 'Nashik', 28000, '2024-06-01', 'kavita@gmail.com', TRUE),
	(17, 'Nikhil Rao', 27, 'M', 'Marketing', 'Pune', 48000, '2021-10-11', 'nikhil@gmail.com', TRUE),
	(18, 'Divya Sharma', 29, 'F', 'Sales', 'Mumbai', 50000, '2020-03-22', 'divya@gmail.com', TRUE),
	(19, 'Arjun Mehta', 33, 'M', 'Finance', 'Delhi', 72000, '2018-09-08', 'arjun@gmail.com', TRUE),
	(20, 'Simran Kaur', 26, 'F', 'IT', 'Bangalore', 62000, '2022-05-17', 'simran@gmail.com', FALSE);

-- display all entries from employee table
SELECT * FROM employees;

-- display specific columns/attributes from table
SELECT emp_name, salary, city FROM employees;

-- we can fetch the current time of server
SELECT NOW();

-- different queries to fetch and filter the data
-- WHERE
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM employees WHERE department = 'IT';

-- BETWEEN
-- salary [50000 to 60000] both are inclusive
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 70000;

-- IN (reduces the OR statements as shown)
-- suppose
SELECT * FROM employees WHERE department = 'IT' OR department = 'Finance' OR department = 'Marketing';
-- for this there is better way using IN 
SELECT * FROM employees WHERE department IN('IT', 'Finance', 'Marketing');

-- NOT (used to exclude the details )
SELECT * FROM employees WHERE department NOT IN('IT', 'Finance', 'Marketing');

-- IS NULL
INSERT INTO employees VALUE(21, 'Raman Zha', 25, 'M', 'IT', NULL, 68000, '2022-05-17', 'raman@gmail.com', FALSE);
SELECT * FROM employees;
SELECT * FROM employees WHERE city IS NULL;

-- WILDCARD (used to fetch the specific data or charcters by using '%'
-- ex - LIKE '%i%'
SELECT * FROM employees WHERE emp_name LIKE '%i%';
-- it will display all names which have 'i' in the names (diplay all characters before and after i)
SELECT * FROM employees WHERE emp_name LIKE '_i%';
-- it display names only which have one character before i 

-- Sorting (ascending & descending)
-- ORDER BY
-- ascending (default)
SELECT * FROM employees ORDER BY salary;
-- descending
SELECT * FROM employees ORDER BY salary DESC;

-- DISTINCT values
-- for exapmle seperation of departments or give unique entries
SELECT DISTINCT department FROM employees;
SELECT DISTINCT age FROM employees;

-- DATA GROUPING
-- GROUP BY (aggregation function)
-- COUNT()
SELECT department, COUNT(emp_name)
FROM employees
GROUP BY department;

-- AVG()
SELECT department, AVG(salary) FROM employees
GROUP BY department;

-- MIN()
SELECT department, MIN(salary) FROM employees
GROUP BY department;

-- MAX()
SELECT department, MAX(salary) FROM employees
GROUP BY department;

-- SUM()
SELECT department, SUM(salary) FROM employees
GROUP BY department;

-- GROUP BY HAVING (having is always works with group by )
-- it used to filter the data with group by
SELECT department, COUNT(department) FROM employees
GROUP BY department
HAVING COUNT(department) > 3;
-- now in this first data will be grouped by and then it filter by having that how much employees are there 


-- DDL
-- Constraints
-- PRIMARY KEY
-- FOREIGN KEY
-- UNIQUE


