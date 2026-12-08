-- 1. Display employees with department names
SELECT
    employees.first_name,
    employees.last_name,
    employees.salary,
    departments.name AS department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.id;


-- 2. Department salary report
SELECT
    departments.name AS department_name,
    COUNT(employees.id) AS total_employees,
    ROUND(AVG(employees.salary), 2) AS average_salary,
    MAX(employees.salary) AS highest_salary,
    MIN(employees.salary) AS lowest_salary
FROM departments
INNER JOIN employees
ON departments.id = employees.department_id
GROUP BY departments.name
ORDER BY average_salary DESC;


-- 3. Employees earning above average salary
SELECT
    first_name,
    last_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


-- 4. Display the view
SELECT *
FROM department_salary_report;


-- 5. Analyze query performance
EXPLAIN ANALYZE
SELECT *
FROM employees
WHERE department_id = 1;