USE PRODUCT;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    city VARCHAR(30),
    salary INT,
    age INT,
    experience INT,
    status VARCHAR(20)
);
INSERT INTO employees VALUES
(101, 'Anu', 'IT', 'Kochi', 45000, 25, 2, 'Active'),
(102, 'Rahul', 'HR', 'Calicut', 35000, 28, 4, 'Active'),
(103, 'Sneha', 'IT', 'Bangalore', 60000, 30, 6, 'Active'),
(104, 'Amal', 'Sales', 'Kochi', 30000, 24, 1, 'Active'),
(105, 'Fathima', 'Finance', 'Calicut', 50000, 29, 5, 'Active'),
(106, 'Arjun', 'IT', 'Chennai', 55000, 27, 3, 'Active'),
(107, 'Neha', 'HR', 'Kochi', 40000, 32, 7, 'Inactive'),
(108, 'Vishnu', 'Sales', 'Bangalore', 32000, 26, 2, 'Active'),
(109, 'Diya', 'Finance', 'Chennai', 65000, 31, 8, 'Active'),
(110, 'Nikhil', 'IT', 'Calicut', 48000, 23, 1, 'Active'),
(111, 'Meera', 'HR', 'Bangalore', 38000, 27, 3, 'Inactive'),
(112, 'Riyas', 'Sales', 'Calicut', 42000, 30, 5, 'Active');
SELECT * FROM employees;
SELECT * FROM employees
WHERE age<"30";
SELECT * FROM employees
WHERE experience>"3";
SELECT * FROM employees
WHERE salary="50000";
SELECT * FROM employees
WHERE SALARY BETWEEN 30000 AND 50000;
SELECT * FROM employees
WHERE age BETWEEN 25 AND 30;
SELECT * FROM employees
WHERE experience BETWEEN 2 AND 5;
SELECT * FROM employees
WHERE city="Kochi" OR city="Calicut";
SELECT * FROM employees
WHERE department="IT" OR "Finance";
SELECT * FROM employees
WHERE department!="HR" OR department!= "Sales";
SELECT * FROM employees
WHERE department not in ("Sales","HR");