CREATE DATABASE company_db;
USE company_db;

CREATE TABLE employees (
	employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    position VARCHAR(50),
    manager_id INT, -- reference the employee_id of the manager
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- Insert sample date representing an organization
INSERT INTO employees (employee_id, employee_name, position, manager_id) VALUES
(1, 'Alice', 'CEO', NULL),
(2, 'Bob', 'Manager', 1),
(3, 'Charlie', 'Manager', 1),
(4, 'David', 'Team Lead', 2),
(5, 'Eva', 'Team Lead', 3),
(6, 'Frank', 'Team Lead', 3),
(7, 'Grace', 'Team Lead', 3);

-- 1. Show only employees who have a manager (excludes employees without a manager)
SELECT e1.employee_name AS 'Employee', e1.position AS 'Employee Position',
	   m.employee_name AS 'Manager',
       m.position AS 'Manager Position'
FROM employees e1
JOIN employees m ON e1.manager_id = m.employee_id;