/* Practical Assignment 2 :*/
CREATE DATABASE assignment2;
USE assignment2;

/*Create a table EMPLOYEE with the following schema: 
(Emp_no, E_name, E_address, E_ph_no, Dept_no, Dept_name,Job_id, Designation, Salary) 
Write SQL statements for the following queries. */

CREATE TABLE employee(
		Emp_no INT PRIMARY KEY,
        E_name VARCHAR(20),
        E_address VARCHAR(50),
        E_ph_no INT,
        Dept_no INT,
        Dept_name VARCHAR(50),
        Job_id INT,
        Designation VARCHAR(30),
        Salary INT
);
DESC employee;

INSERT INTO employee
(Emp_no, E_name, E_address, E_ph_no, Dept_no, Dept_name, Job_id, Designation, Salary)
VALUES
(101, 'Smith',  'Pune',    900000001, 20, 'It',         667, 'Clerk',     8000),
(102, 'Allen',  'Mumbai',  900000002, 30, 'Sales',      668, 'Salesman',  16000),
(103, 'Ward',   'Nashik',  900000003, 30, 'Sales',      668, 'Salesman',  12500),
(104, 'Jones',  'Pune',    900000004, 20, 'It',         669, 'Manager',   29750),
(105, 'Martin', 'Nagpur',  900000005, 30, 'Sales',      668, 'Salesman',  12500),
(106, 'Blake',  'Mumbai',  900000006, 30, 'Sales',      669, 'Manager',   28500),
(107, 'Clark',  'Pune',    900000007, 10, 'Accounting', 669, 'Manager',   24500),
(108, 'Scott',  'Satara',  900000008, 20, 'It',         670, 'Analyst',   30000),
(109, 'King',   'Mumbai',  900000009, 10, 'Accounting', 671, 'President', 50000),
(110, 'Turner', 'Nashik',  900000010, 30, 'Sales',      668, 'Salesman',  15000),
(111, 'Adams',  'Pune',    900000011, 20, 'It',         667, 'Clerk',     11000),
(112, 'James',  'Nagpur',  900000012, 30, 'Sales',      667, 'Clerk',     9500),
(113, 'Ford',   'Pune',    900000013, 20, 'It',         670, 'Analyst',   30000),
(114, 'Harry',  'Mumbai',  900000014, 10, 'Accounting', 672, 'Mgr',       14000),
(115, 'Miller', 'Satara',  900000015, 10, 'Accounting', 667, 'Clerk',     13000);
SELECT * FROM employee;

/* 1. List the E_no, E_name, Salary of all employees working for MANAGER. */
SELECT Emp_no, E_name, Salary
FROM employee
WHERE Designation = 'Manager';

/*2. Display all the details of the employee whose salary is more than 10000.*/
SELECT *
FROM employee
WHERE salary>10000;

DROP TABLE EMPLOYEE;


ALTER TABLE employee
ADD Hire_date DATE;
UPDATE employee SET Hire_date = '1980-01-19' WHERE Emp_no = 101;
UPDATE employee SET Hire_date = '1981-02-20' WHERE Emp_no = 102;
UPDATE employee SET Hire_date = '1981-02-22' WHERE Emp_no = 103;
UPDATE employee SET Hire_date = '1981-04-02' WHERE Emp_no = 104;
UPDATE employee SET Hire_date = '1981-09-28' WHERE Emp_no = 105;
UPDATE employee SET Hire_date = '1981-05-01' WHERE Emp_no = 106;
UPDATE employee SET Hire_date = '1981-06-09' WHERE Emp_no = 107;
UPDATE employee SET Hire_date = '1982-12-09' WHERE Emp_no = 108;
UPDATE employee SET Hire_date = '1981-11-17' WHERE Emp_no = 109;
UPDATE employee SET Hire_date = '1982-09-08' WHERE Emp_no = 110;
UPDATE employee SET Hire_date = '1983-01-12' WHERE Emp_no = 111;
UPDATE employee SET Hire_date = '1981-12-03' WHERE Emp_no = 112;
UPDATE employee SET Hire_date = '1981-12-03' WHERE Emp_no = 113;
UPDATE employee SET Hire_date = '1981-12-17' WHERE Emp_no = 114;
UPDATE employee SET Hire_date = '1982-01-23' WHERE Emp_no = 115;
SELECT * FROM employee;

-- 3. List the employees in ascending order of Designations of those who joined after 1981. 
SELECT *
FROM employee
WHERE Hire_date > '1981-12-31'
ORDER BY Designation ASC;


ALTER TABLE employee
ADD experience INT;
UPDATE employee SET experience = 1  WHERE Emp_no = 101;
UPDATE employee SET experience = 2  WHERE Emp_no = 102;
UPDATE employee SET experience = 3  WHERE Emp_no = 103;
UPDATE employee SET experience = 4  WHERE Emp_no = 104;
UPDATE employee SET experience = 5  WHERE Emp_no = 105;
UPDATE employee SET experience = 6  WHERE Emp_no = 106;
UPDATE employee SET experience = 7  WHERE Emp_no = 107;
UPDATE employee SET experience = 8  WHERE Emp_no = 108;
UPDATE employee SET experience = 9  WHERE Emp_no = 109;
UPDATE employee SET experience = 10 WHERE Emp_no = 110;
UPDATE employee SET experience = 11 WHERE Emp_no = 111;
UPDATE employee SET experience = 12 WHERE Emp_no = 112;
UPDATE employee SET experience = 13 WHERE Emp_no = 113;
UPDATE employee SET experience = 14 WHERE Emp_no = 114;
UPDATE employee SET experience = 15 WHERE Emp_no = 115;
SELECT * FROM employee;

-- 4.	List the employees along with their Experience and Daily Salary. 
SELECT E_name,experience,salary/30 AS daily_salary
FROM employee;

-- 5.	List the employees who are either ‘CLERK’ or ‘ANALYST '. 
SELECT *
FROM employee
WHERE Designation ='Clerk' OR  Designation ='Analyst';

--  6.	List the employees who joined on 1-MAY-1981, 3-DEC-1981, 17-DEC-1981, 19-JAN-1980. 
SELECT *
FROM employee
WHERE Hire_date IN ('1981-05-01', '1981-12-03', '1981-12-17', '1980-01-19');

-- 7. List the employees who are working for Deptno 10 or20
SELECT *
FROM employee
WHERE Dept_no IN (10, 20);

--  8.	List the Enames that start with ‘S’. 
SELECT E_name
FROM employee
WHERE E_name LIKE 'S%';

-- 9.	Write a SQL query to find the highest salary. Return the highest salary
SELECT MAX(salary) FROM employee;

-- 10.	Display the name and the first five characters of the name starting with ‘H’. 
-- List all the employees except ‘PRESIDENT’ & ‘MGR” in ascending order of Salaries.
SELECT E_name, SUBSTRING(E_name, 1, 5) AS First_Five_Chars
FROM employee
WHERE E_name LIKE 'H%';

SELECT *
FROM employee
WHERE Designation NOT IN ('President', 'Mgr')
ORDER BY Salary ASC;

-- 11.	Display the minimum and maximum salary and Experience of the employee.
SELECT MIN(Salary) AS Min_Salary,
       MAX(Salary) AS Max_Salary,
       MIN(experience) AS Min_Experience,
       MAX(experience) AS Max_Experience
FROM employee;

-- 12.	Display the total salary of all employees.
SELECT SUM(Salary) AS Total_Salary
FROM employee;

--  13.	Write a query to display the average salary of employees working in IT department.
SELECT AVG(Salary) AS Average_Salary
FROM employee
WHERE Dept_name = 'IT';


-- 14.	Display the Distinct salary of an employee
SELECT DISTINCT Salary
FROM employee;

-- 15.	Drop the database.
DROP DATABASE assignment2;
SHOW DATABASES;
