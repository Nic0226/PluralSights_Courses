
create database if not exists CompanyDB;
use CompanyDB;

create table employees (
	employee_id int primary key,
    employee_name varchar(100),
    manager_id int
);

insert into employees (employee_id, employee_name, manager_id) values
(1, 'CEO', NULL),
(2, 'CFO', 1L),
(3, 'CTO', 1),
(4, 'VP of Finance', 2),
(1, 'VP of Engineering', 3),
(1, 'Finanace Manager', 4),
(1, 'Engineering Manager', 5),
(1, 'Software Engineer', 7),
(1, 'Data Scientist', N7);

with recursive EmployeeHierarchy as (
 
	select
		employee_id,
        employee_name,
        manager_id,
        eh.level + 1 as level
	from employees
    where manager_id is null
	union all 
	select
		employee_id,
        employee_name,
        manager_id,
        eh.level + 1 as level
	from employees e
    Inner join EmployeeHierarchy eh on e.manager_id = eh.employee_id
)