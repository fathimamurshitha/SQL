use db1;
CREATE TABLE Students (id INT, name VARCHAR(50));
CREATE TABLE Marks (student_id INT, score INT);

INSERT INTO Students VALUES (1, 'Anu'), (2, 'Ravi'), (3, 'Meera');
INSERT INTO Marks VALUES (1, 90), (2, 75), (4, 60);


CREATE DATABASE sales_project;
USE sales_project;


CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    product VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    payment_mode VARCHAR(20),
    sales_rep VARCHAR(50)
);

INSERT INTO sales VALUES
(1, '2026-01-05', 'Arun', 'Kozhikode', 'Laptop', 'Electronics', 1, 55000, 2000, 'UPI', 'Rahul'),
(2, '2026-01-08', 'Meera', 'Kochi', 'Mouse', 'Electronics', 3, 800, 100, 'Card', 'Anjali'),
(3, '2026-01-12', 'Nikhil', 'Kannur', 'Chair', 'Furniture', 2, 4500, 500, 'Cash', 'Rahul'),
(4, '2026-01-15', 'Aisha', 'Kozhikode', 'Keyboard', 'Electronics', 2, 1500, 200, 'UPI', 'Sneha'),
(5, '2026-01-20', 'Rahul', 'Thrissur', 'Desk', 'Furniture', 1, 8500, 1000, 'Card', 'Anjali'),
(6, '2026-02-02', 'Fathima', 'Kochi', 'Laptop', 'Electronics', 2, 60000, 5000, 'UPI', 'Sneha'),
(7, '2026-02-06', 'Akhil', 'Kozhikode', 'Headphones', 'Electronics', 4, 2500, 500, 'Cash', 'Rahul'),
(8, '2026-02-10', 'Diya', 'Kannur', 'Office Chair', 'Furniture', 3, 5000, 1000, 'Card', 'Anjali'),
(9, '2026-02-14', 'Sameer', 'Kochi', 'Monitor', 'Electronics', 2, 12000, 1500, 'UPI', 'Sneha'),
(10, '2026-02-18', 'Neha', 'Thrissur', 'Desk', 'Furniture', 2, 9000, 1500, 'Cash', 'Rahul'),
(11, '2026-03-03', 'Vishnu', 'Kozhikode', 'Mouse', 'Electronics', 5, 750, 250, 'Card', 'Anjali'),
(12, '2026-03-07', 'Sara', 'Kochi', 'Laptop', 'Electronics', 1, 65000, 3000, 'UPI', 'Sneha'),
(13, '2026-03-11', 'Rihan', 'Kannur', 'Keyboard', 'Electronics', 3, 1800, 300, 'Cash', 'Rahul'),
(14, '2026-03-16', 'Amal', 'Thrissur', 'Chair', 'Furniture', 4, 4000, 800, 'Card', 'Anjali'),
(15, '2026-03-22', 'Hiba', 'Kozhikode', 'Monitor', 'Electronics', 1, 15000, 1000, 'UPI', 'Sneha'),
(16, '2026-04-02', 'Kiran', 'Kochi', 'Headphones', 'Electronics', 2, 3000, 400, 'Card', 'Rahul'),
(17, '2026-04-08', 'Maya', 'Kannur', 'Desk', 'Furniture', 1, 9500, 500, 'UPI', 'Anjali'),
(18, '2026-04-13', 'Adil', 'Thrissur', 'Laptop', 'Electronics', 1, 58000, 2500, 'Cash', 'Sneha'),
(19, '2026-04-19', 'Riya', 'Kozhikode', 'Office Chair', 'Furniture', 2, 5200, 700, 'Card', 'Rahul'),
(20, '2026-04-25', 'Joel', 'Kochi', 'Mouse', 'Electronics', 6, 900, 300, 'UPI', 'Anjali');
ALTER TABLE sales
ADD total_sales DECIMAL (10,2);
UPDATE sales
SET total_sales = (unit_price * Quantity) - discount;
SELECT * FROM sales;
SELECT city,SUM(total_sales) FROM sales group by city; 
SELECT SUM(total_sales), monthname(sale_date) AS MONTH FROM sales group by MONTH;
SELECT category, AVG(total_sales) AS average_sales FROM sales group by category;


SELECT sale_id,customer_name,total_sales,
CASE 
WHEN total_sales>= 50000 THEN 'High'
WHEN total_sales>= 10000 THEN 'Medium'
ELSE 'Low' 
END AS sales_level FROM sales;

SELECT sale_id, customer_name, quantity,
CASE
WHEN quantity>=5 THEN 'Bulk order'
ELSE 'Normal order'
END AS Order_category FROM sales;

use sales_project;
CREATE TABLE sales_team (
    rep_id INT PRIMARY KEY,
    sales_rep VARCHAR(50) UNIQUE,
    branch VARCHAR(30),
    salary DECIMAL(10,2),
    monthly_target DECIMAL(12,2)
);
INSERT INTO sales_team VALUES
(101, 'Rahul', 'Kozhikode', 35000, 150000),
(102, 'Anjali', 'Kochi', 40000, 180000),
(103, 'Sneha', 'Kannur', 45000, 200000),
(104, 'Arjun', 'Thrissur', 32000, 120000),
(105, 'Priya', 'Palakkad', 30000, 100000);

SELECT s.customer_name,s.product,s.sales_rep,t.salary
FROM sales s
INNER JOIN sales_team t
ON s.sales_rep=t.sales_rep;

SELECT s.sales_rep,s.product
FROM sales s
RIGHT JOIN sales_team t
ON s.sales_rep=t.sales_rep;