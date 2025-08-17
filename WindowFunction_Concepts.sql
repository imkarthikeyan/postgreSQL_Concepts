CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    join_date DATE
);
INSERT INTO employees (employee_name, department, salary, join_date) VALUES
('Alice',   'HR',      5000, '2020-01-10'),
('Bob',     'HR',      6000, '2020-03-15'),
('Charlie', 'IT',      7000, '2019-07-23'),
('David',   'IT',      5500, '2021-04-11'),
('Eva',     'Finance', 8000, '2018-06-01'),
('Frank',   'Finance', 7500, '2019-09-09'),
('Grace',   'IT',      7200, '2020-12-12'),
('Henry',   'HR',      5800, '2021-02-20');
                                     --ROW_NUMBER()---
SELECT employee_name, department, salary, ROW_NUMBER()OVER(PARTITION BY department )FROM employees;
                                     --RANK()/DENSE_RANK()--
SELECT employee_name, department, salary,DENSE_RANK()OVER(PARTITION BY department ORDER BY salary DESC)FROM employees;
SELECT employee_name, department, salary,RANK()OVER(PARTITION BY department ORDER BY salary DESC)FROM employees;
                                     --AVG()/SUM()--
SELECT employee_name, department, salary, AVG(salary)OVER(PARTITION BY department)FROM employees;
SELECT employee_name, department, salary, SUM(salary)OVER(ORDER BY join_date)FROM employees;
                                     --LAG()/LEAD()--
SELECT employee_name, department, salary, LAG(salary)OVER(ORDER BY join_date)FROM employees;
SELECT employee_name, department, salary, LEAD(salary)OVER(ORDER BY join_date)FROM employees;
                                     --NTILE()--
SELECT employee_name, department, salary, NTILE(3)OVER(ORDER BY salary DESC)FROM employees;



