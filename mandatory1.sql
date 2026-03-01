USE tech_company;

-- Mandatory I - Tech Company
-- Gustav Hammersholt

SELECT * FROM employees;

-- Single table assignments
SELECT employee_number FROM employees WHERE employee_name = 'MARTIN';
SELECT * FROM employees WHERE salary > 1500;
SELECT employee_name FROM employees WHERE job_title = 'SALESMAN' AND salary > 1300;
SELECT employee_name FROM employees WHERE job_title != 'SALESMAN';
SELECT employee_name, salary * 0.9 FROM employees WHERE job_title = 'CLERK';
SELECT employee_name FROM employees WHERE hire_date < '1981-05-01';
SElECT * FROM employees ORDER BY salary DESC;
SELECT * FROM departments ORDER BY office_location;
SELECT department_name FROM departments WHERE office_location = 'NEW YORK';
SELECT employee_name FROM employees WHERE employee_name LIKE 'J%S';
SELECT employee_name FROM employees WHERE job_title = 'MANAGER';
SELECT department_number, COUNT(*) FROM employees GROUP BY department_number;

-- Aggregate functions
SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(salary) FROM employees WHERE department_number = 20;
SELECT DISTINCT(job_title) FROM employees;
SELECT department_number, COUNT(*) FROM employees GROUP BY department_number;
SELECT department_number, MAX(salary) FROM employees GROUP BY department_number ORDER BY MAX(salary) DESC;
SELECT SUM(salary + IFNULL(commission, 0)) FROM employees;

-- JOIN assignments
SELECT * FROM employees INNER JOIN departments ON employees.department_number = departments.department_number;
SELECT employees.employee_name, departments.department_name FROM employees JOIN departments ON employees.department_number = departments.department_number ORDER BY employees.employee_name;
SELECT departments.department_name, COUNT(employees.employee_number) FROM employees JOIN departments ON departments.department_number = employees.department_number GROUP BY department_name;
SELECT departments.department_name, COUNT(employees.employee_number) FROM employees RIGHT JOIN departments ON departments.department_number = employees.department_number GROUP BY department_name;
SELECT employee.employee_name, manager.employee_name AS manager_name FROM employees employee JOIN employees manager ON employee.manager_id = manager.employee_number ORDER BY employee.employee_name;
SELECT department_number, COUNT(department_number) AS number_of_employees FROM employees GROUP BY department_number HAVING COUNT(department_number) > 3;
SELECT employees.employee_name, employees.salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);


-- Join Table (Many-to-many)
CREATE TABLE leaders (leader_number INT PRIMARY KEY, leader_name VARCHAR(50));
CREATE TABLE employees_leaders ( employee_number INT, leader_number INT, PRIMARY KEY (employee_number, leader_number), FOREIGN KEY (employee_number) REFERENCES employees(employee_number), FOREIGN KEY (leader_number) REFERENCES leaders(leader_number));
INSERT INTO leaders VALUES (1, 'ALICE');
INSERT INTO leaders VALUES(2, 'BOB');

INSERT INTO employees_leaders VALUES (7369, 1);
INSERT INTO employees_leaders VALUES (7499, 1);
INSERT INTO employees_leaders VALUES (7521, 2);

SELECT employees.employee_name, leaders.leader_name FROM employees JOIN employees_leaders ON employees.employee_number = employees_leaders.employee_number JOIN leaders ON leaders.leader_number = employees_leaders.leader_number;