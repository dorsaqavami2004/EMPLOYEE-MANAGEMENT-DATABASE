
-- Create departments table
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create employees table
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id)
);

-- Create index
CREATE INDEX idx_employees_department_id
ON employees(department_id);

-- Create department salary report view
CREATE VIEW department_salary_report AS
SELECT
    departments.name AS department_name,
    COUNT(employees.id) AS total_employees,
    ROUND(AVG(employees.salary), 2) AS average_salary
FROM departments
INNER JOIN employees
ON departments.id = employees.department_id
GROUP BY departments.name;
