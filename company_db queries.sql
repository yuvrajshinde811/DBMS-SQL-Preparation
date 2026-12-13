-- Step 1: Create database

CREATE DATABASE company_db;

USE company_db;

-- Step 2: Create departments table
CREATE TABLE departments (
	department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) DEFAULT 'Pune'
);

-- Step 3: Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    gender CHAR(1),
    department_id INT,
    joining_date DATE DEFAULT (CURRENT_DATE),

    CONSTRAINT fk_employee_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- Step 4: Create projects table
CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    budget DECIMAL(12,2) CHECK (budget > 0),
    department_id INT,

    CONSTRAINT fk_project_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


-- Step 5: Create employee_projects table
-- This table establishes a many-to-many relationship between employees and projects.
CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    assigned_date DATE DEFAULT (CURRENT_DATE),

    PRIMARY KEY (employee_id, project_id),

    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id),

    FOREIGN KEY (project_id)
    REFERENCES projects(project_id)
);


-- Step 6: Create salaries table
CREATE TABLE salaries (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT UNIQUE,
    basic_salary DECIMAL(10,2) NOT NULL,
    bonus DECIMAL(10,2) DEFAULT 0,

    CHECK (basic_salary > 0),
    CHECK (bonus >= 0),

    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);

-- 4. Insert sample data
INSERT INTO departments (department_name, location)
VALUES
('IT', 'Pune'),
('HR', 'Mumbai'),
('Finance', 'Pune'),
('Marketing', 'Delhi');

INSERT INTO employees
(employee_name, email, age, gender, department_id)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 25, 'M', 1),
('Priya Patil', 'priya@gmail.com', 24, 'F', 2),
('Amit Verma', 'amit@gmail.com', 28, 'M', 3),
('Sneha Joshi', 'sneha@gmail.com', 26, 'F', 1),
('Rohit Singh', 'rohit@gmail.com', 29, 'M', 4);

INSERT INTO projects
(project_name, budget, department_id)
VALUES
('AI Chatbot', 500000, 1),
('Employee Management', 200000, 2),
('Financial Dashboard', 300000, 3),
('Marketing Analytics', 250000, 4);

INSERT INTO employee_projects
(employee_id, project_id)
VALUES
(1, 1),
(1, 4),
(2, 2),
(3, 3),
(4, 1),
(5, 4);

INSERT INTO salaries
(employee_id, basic_salary, bonus)
VALUES
(1, 50000, 5000),
(2, 35000, 3000),
(3, 60000, 6000),
(4, 55000, 4000),
(5, 45000, 3500);



-- Example 1: Display employees with their department names
SELECT
    e.employee_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- Example 2: Display employee names and their projects
SELECT
    e.employee_name,
    p.project_name
FROM employees e
JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
JOIN projects p
    ON ep.project_id = p.project_id;
    
-- Example 3: Display employees with their salary
SELECT
    e.employee_name,
    s.basic_salary,
    s.bonus
FROM employees e
JOIN salaries s
ON e.employee_id = s.employee_id;

