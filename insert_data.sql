-- Insert departments
INSERT INTO departments (name, location)
VALUES
    ('Engineering', 'London'),
    ('Human Resources', 'Manchester'),
    ('Finance', 'Birmingham'),
    ('Marketing', 'London'),
    ('IT', 'Leeds');

-- Insert employees
INSERT INTO employees
(first_name, last_name, email, salary, hire_date, department_id)
VALUES
('Ali', 'Ahmadi', 'ali@gmail.com', 4500, '2024-01-15', 1),
('Sara', 'Mohammadi', 'sara@gmail.com', 5200, '2023-06-10', 1),
('Reza', 'Karimi', 'reza@gmail.com', 3800, '2024-03-20', 2),
('Mina', 'Hosseini', 'mina@gmail.com', 4100, '2022-11-05', 3),
('Arman', 'Rahimi', 'arman@gmail.com', 6000, '2021-08-12', 1),
('Neda', 'Moradi', 'neda@gmail.com', 3500, '2025-02-01', 4),
('Amir', 'Jafari', 'amir@gmail.com', 4800, '2023-09-18', 5),
('Zahra', 'Karimi', 'zahra@gmail.com', 3900, '2024-05-22', 2),
('Sina', 'Ahmadi', 'sina@gmail.com', 5500, '2022-04-14', 5),
('Parisa', 'Ebrahimi', 'parisa@gmail.com', 4300, '2023-12-01', 4);