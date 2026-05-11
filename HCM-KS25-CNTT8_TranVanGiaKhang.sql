CREATE DATABASE employee_table;
USE employee_table;

CREATE TABLE departments (
	dept_id VARCHAR(5) PRIMARY KEY NOT NULL,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    dept_location VARCHAR(100) NOT NULL,
    manager_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
	emp_id VARCHAR(5) PRIMARY KEY NOT NULL,
    emp_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15)  NOT NULL UNIQUE,
    dept_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
	project_id VARCHAR(5) PRIMARY KEY NOT NULL,
    project_name VARCHAR(20) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    budget DECIMAL(10, 2) NOT NULL
);

CREATE TABLE assignments (
	assignment_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_id VARCHAR(5) NOT NULL,
    CONSTRAINT FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    project_id VARCHAR(5) NOT NULL,
    CONSTRAINT FOREIGN KEY (project_id) REFERENCES projects(project_id),
    roles VARCHAR(20) NOT NULL,
    hours_worked INT NOT NULL
);

INSERT INTO departments 
VALUE ('D01', 'IT', 'floor 5', 'Nguyen Van A'),
	('D02', 'HR', 'floor 2', 'Tran Thi Binh'),
	('D03', 'SaleS', 'floor 1', 'Le Van Cuong'),
	('D04', 'Marketing', 'floor 3', 'Pham Thi Duong'),
	('D05', 'Finance', 'floor 4', 'Hoang Van Tu');

INSERT INTO employees 
VALUE ('E001', 'Nguyen Van Toan', '1990-01-01', 'toan@mail.com', '0901234567', 'D01'),
	('E002', 'Tran Thi Lan', '1995-05-05', 'lan@mail.com', '0902345678', 'D02'),
	('E003', 'Le Minh Khoi', '1992-10-10', 'khoi@mail.com', '0903456789', 'D01'),
	('E004', 'Pham Hoang Nam', '1998-12-12', 'nam@mail.com', '0904567890', 'D03'),
	('E005', 'Vu Minh Ha', '1996-07-07', 'ha@mail.com', '0905678901', 'D01');
    
INSERT INTO projects
VALUE ('P001', 'Website Redesign', '2025-01-01', '2025-06-01', '50000.00'),
('P002', 'Mobile App Dev', '2025-02-01', '2025-08-01', '80000.00'),
('P003', 'HR System', '2025-03-01', '2025-09-01', '30000.00'),
('P004', 'Marketing Campaign', '2025-04-01', '2025-05-01', '10000.00'),
('P005', 'AI Research', '2025-05-01', '2025-12-31', '100000.00'),
('P006', 'System', '2025-06-01', '2025-11-20', '10000.00');

INSERT INTO assignments
VALUE ('1', 'E001', 'P001', 'Developer', '150'),
('2', 'E003', 'P001', 'Tester', '100'),
('3', 'E001', 'P002', 'Tech Lead', '200'),
('4', 'E005', 'P005', 'Data Scientist', '180'),
('5', 'E004', 'P004', 'Content Creator', '50');

SET SQL_SAFE_UPDATE = '0';

UPDATE projects
SET budget = budget * 0.1
WHERE budget = 'P005';

DELETE hours_worked
FROM assignment
WHERE hourse_worked = '0';

SELECT emp_id, emp_name, email, dept_id
FROM employees
WHERE dept_id = 'D01';

SELECT project_name, start_date, budget
FROM projects
WHERE project_name = 'System';

SELECT project_id, project_name, budget
FROM projects
ORDER BY budget DESC;

SELECT emp_id, emp_name, dob, email
FROM employees
WHERE dob >= 1995;
