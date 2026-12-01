use product;
alter table employees add email varchar(50);
select * from employees;
alter table employees modify city varchar(100);
alter table employees rename column experience to exp;
alter table employees drop status;
rename table employees to emp;
select * from emp;
truncate table emp;
INSERT INTO emp VALUES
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
CREATE DATABASE DB1;
USE DB1;
CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    City VARCHAR(30),
    Salary INT,
    Age INT
);
INSERT INTO Employees VALUES
(101, 'Arun', 'IT', 'Kochi', 35000, 25),
(102, 'Meera', 'HR', 'Calicut', 28000, 24),
(103, 'Rahul', 'Finance', 'Chennai', 40000, 28),
(104, 'Anjali', 'Sales', 'Kochi', 30000, 26),
(105, 'Nikhil', 'IT', 'Calicut', 45000, 29),
(106, 'Sneha', 'HR', 'Bangalore', 32000, 27),
(107, 'Vishnu', 'Sales', 'Chennai', 25000, 23),
(108, 'Diya', 'Finance', 'Kochi', 38000, 30);
SELECT * FROM Employees;
UPDATE Employees
SET Salary=40000,City='Kochi'
WHERE Emp_ID=102;
DELETE FROM Employees
WHERE Department="IT";
USE DB1;
SELECT Department,SUM(Salary) FROM Employees GROUP BY Department;
SELECT Department,COUNT(Emp_ID) FROM Employees GROUP BY Department;
SELECT City,SUM(Salary) as Total_Salary FROM Employees GROUP BY City;
USE DB1;
CREATE TABLE emp (
    emp_id      INT PRIMARY KEY,
    emp_name    VARCHAR(50),
    department  VARCHAR(30),
    city        VARCHAR(30),
    salary      DECIMAL(10,2),
    join_date   DATE
);
INSERT INTO emp VALUES
(1,  'Arun',   'IT',        'Bangalore', 60000, '2020-01-15'),
(2,  'Priya',  'IT',        'Hyderabad', 75000, '2019-03-10'),
(3,  'Rahul',  'HR',        'Mumbai',    45000, '2021-07-01'),
(4,  'Sneha',  'HR',        'Pune',      50000, '2018-11-20'),
(5,  'Kiran',  'Sales',     'Chennai',   40000, '2022-02-14'),
(6,  'Meena',  'Sales',     'Bangalore', 55000, '2020-09-05'),
(7,  'Vikram', 'Sales',     'Mumbai',    38000, '2023-01-10'),
(8,  'Divya',  'Finance',   'Hyderabad', 65000, '2017-06-25'),
(9,  'Anil',   'Finance',   'Pune',      70000, '2016-12-01'),
(10, 'Neha',   'IT',        'Chennai',   82000, '2018-04-18'),
(11, 'Ravi',   'IT',        'Bangalore', 58000, '2021-10-12'),
(12, 'Pooja',  'Marketing', 'Mumbai',    48000, '2022-08-30');
SELECT DEPARTMENT,SUM(SALARY) AS TOTAL_SALARY,ROUND (AVG(SALARY),2) AS AVERAGE_SALARY FROM emp
GROUP BY DEPARTMENT;
SELECT DEPARTMENT,COUNT(*) AS TOTAL_EMP FROM emp
GROUP BY DEPARTMENT
HAVING COUNT(*) >= 3;
SELECT DEPARTMENT,AVG(SALARY) FROM emp
GROUP BY DEPARTMENT
HAVING AVG(SALARY) > 50000; 
USE DB1;
SELECT emp_name,department,emp_id FROM emp
ORDER BY emp_name;
SELECT DISTINCT department FROM emp;
SELECT emp_name,salary FROM emp
ORDER BY salary DESC LIMIT 3;
CREATE TABLE dept_summary(
department VARCHAR(30),
emp_count INT,
avg_salary DECIMAL(10,2)
);
INSERT INTO dept_summary (department,emp_count,avg_salary)
SELECT department, COUNT(*), avg(salary)
FROM emp GROUP BY department HAVING COUNT(*)>=2;
SELECT * FROM dept_summary;

CREATE DATABASE SubqueryPracticeDB;

USE SubqueryPracticeDB;



CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    JobRole VARCHAR(50),
    City VARCHAR(50)
);



INSERT INTO Employees
(EmployeeID, EmployeeName, DepartmentID, Salary, JobRole, City)
VALUES
(1, 'Arun', 101, 55000, 'Manager', 'New York'),
(2, 'Rahul', 102, 35000, 'Developer', 'Chicago'),
(3, 'Anjali', 101, 45000, 'Analyst', 'New York'),
(4, 'Priya', 103, 60000, 'Manager', 'Boston'),
(5, 'Vishnu', 102, 30000, 'Developer', 'Chicago'),
(6, 'Sneha', 101, 75000, 'Team Lead', 'New York'),
(7, 'Akhil', 104, 40000, 'Analyst', 'Dallas'),
(8, 'Meera', 103, 50000, 'Developer', 'Boston'),
(9, 'Kiran', 102, 25000, 'Intern', 'Chicago'),
(10, 'Divya', 104, 65000, 'Manager', 'Dallas');



CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Location VARCHAR(50)
);



INSERT INTO Departments
(DepartmentID, DepartmentName, Location)
VALUES
(101, 'HR', 'New York'),
(102, 'IT', 'Chicago'),
(103, 'Finance', 'Boston'),
(104, 'Marketing', 'Dallas'),
(105, 'Sales', 'New York');



SELECT * FROM Employees;
SELECT * FROM Departments;
#Sub query single row
SELECT EmployeeName FROM Employees WHERE Salary>(SELECT AVG(Salary) FROM Employees);
#Sub query Multirow
SELECT EmployeeName FROM Employees WHERE DepartmentID IN (SELECT DepartmentID FROM Departments WHERE Location='New York');

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 55000, 10),
(2, 'Mobile', 'Electronics', 25000, 20),
(3, 'Keyboard', 'Accessories', 1500, 50),
(4, 'Mouse', 'Accessories', 800, 40),
(5, 'Monitor', 'Electronics', 18000, 15),
(6, 'Printer', 'Electronics', 12000, 8),
(7, 'Headphones', 'Accessories', 3000, 25),
(8, 'Tablet', 'Electronics', 30000, 12);
SELECT * FROM Products;
#Single Sub query
SELECT ProductName,Price FROM Products WHERE Price= (SELECT MAX(Price) FROM Products);
SELECT ProductName FROM Products WHERE Price<(SELECT Price FROM Products WHERE ProductName='Laptop');
SELECT ProductName FROM Products WHERE Stock>(SELECT AVG(Stock) FROM Products);
SELECT ProductName,Price FROM Products WHERE Price=(SELECT MIN(Price) FROM Products);
SELECT ProductName FROM Products WHERE Price>(SELECT Price FROM Products WHERE ProductName='Mobile');
#Multi Sub query
SELECT ProductName,Category FROM Products WHERE Category IN (SELECT Category FROM Products WHERE Stock>30);
SELECT * FROM Products WHERE Category IN (SELECT Category FROM Products WHERE Price<2000);
SELECT * FROM Products WHERE Category NOT IN (SELECT Category FROM Products WHERE Price>40000);