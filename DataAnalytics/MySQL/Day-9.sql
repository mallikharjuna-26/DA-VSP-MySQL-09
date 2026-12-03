USE DA9;
DROP TABLE EMPLOYEES;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    age INT
);

INSERT INTO employees VALUES
(101,'Ravi','IT',65000,5,28),
(102,'Priya','HR',45000,2,24),
(103,'Amit','Finance',75000,8,35),
(104,'Sneha','IT',55000,3,27),
(105,'Rahul','Sales',40000,1,22),
(106,'Kiran','Finance',90000,12,40),
(107,'Anjali','HR',52000,4,29),
(108,'Suresh','Sales',68000,7,33);

SELECT*FROM EMPLOYEES;

SELECT EMP_NAME,SALARY,
CASE
WHEN SALARY>=80000 THEN 'HIGH SALARY'
WHEN SALARY>=60000 THEN 'MEDIUM SALARY'
ELSE 'LOW SALARY'
END AS SALARY_CATEGORY
FROM EMPLOYEES;


SELECT EMP_NAME,EXPERIENCE,
CASE 
WHEN EXPERIENCE>=10 THEN 'EXPERT'
WHEN EXPERIENCE>=5 THEN 'SENIOR'
WHEN EXPERIENCE>=2 THEN 'JUNIOR'
ELSE 'FRESHER'
END AS EXPERIENCE_LEVL
FROM EMPLOYEES;

SELECT*FROM EMPLOYEES;

SELECT*FROM EMPLOYEES WHERE EMP_NAME LIKE 'R%';

SELECT*FROM EMPLOYEES WHERE EMP_NAME LIKE '%I';
SELECT*FROM EMPLOYEES WHERE EMP_NAME LIKE 'R%I';
SELECT*FROM EMPLOYEES WHERE EMP_NAME LIKE '_____';
SELECT*FROM EMPLOYEES WHERE EMP_NAME LIKE '%A%';

USE DA9;
SHOW TABLES;

SELECT*FROM EMPLOYEES;


SELECT COUNT(*)AS TOTAL_EMPLOYEES FROM EMPLOYEES;

SELECT MIN(SALARY)AS MINIMUM_SALARY FROM EMPLOYEES;

SELECT MAX(SALARY)AS MAXIMUM_SALARY FROM EMPLOYEES;

SELECT AVG(SALARY)AS AVERAGE_SALARY FROM EMPLOYEES;

SELECT SUM(EXPERIENCE)AS TOTAL_EXPERIENCE FROM EMPLOYEES;

SELECT*FROM EMPLOYEES;

INSERT INTO EMPLOYEES(EMP_ID,DEPARTMENT)VALUES(109,'TRAINING');

-- DIFFERENCES BETWWEEN COUNT(*) AND COUNT(COLUMN-NAME)?
SELECT COUNT(*)FROM EMPLOYEES;
SELECT COUNT(EMP_NAME)FROM EMPLOYEES;

-- CLAUSES
CREATE TABLE STUDENTS (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT,
    City VARCHAR(30)
);


INSERT INTO STUDENTS (Name, Age, Department, Marks, City) VALUES
('Anil', 20, 'CSE', 85, 'Hyderabad'),
('Sneha', 22, 'ECE', 75, 'Mumbai'),
('Ravi', 20, 'CSE', NULL, 'Hyderabad'),
('Divya', 23, 'MECH', 65, NULL),
('Kiran', 22, 'ECE', 75, 'Pune'),
('Varun', 21, 'CSE', 92, 'Chennai'),
('Priya', 20, 'EEE', 88, 'Delhi'),
('John', 22, 'MECH', 55, 'Mumbai'),
('Rekha', 21, 'ECE', 75, 'Pune'),
('Ramesh', 23, 'EEE', NULL, 'Delhi');

select*from students;

-- where clause
-- 1. Display all students who belong to the CSE department.
-- 2. Display all students whose marks are greater than 80.
-- 3. Display all students who are 22 years old.
-- 4. Display all students who belong to Mumbai.
-- 5. Display all students whose marks are less than 70.
-- 6. Display all students whose marks are between 70 and 90.
-- 7. Display all students whose age is not equal to 20.
-- 8. Display all students who belong to CSE and have marks greater than 80.

-- group by
-- 1. Display the total number of students in each department.
SELECT DEPARTMENT,COUNT(*)AS TOTAL_STUDENTS FROM STUDENTS
GROUP BY DEPARTMENT;
-- 2 Display the average marks of students in each department.
SELECT DEPARTMENT,AVG(MARKS)AS AVERAGE_MARKS FROM STUDENTS
GROUP BY DEPARTMENT;
-- 3. Display the highest marks scored in each department.

-- 4. Display the lowest marks scored in each department.
-- 5. Display the total marks obtained by students in each department.
-- 6.Display the number of students in each city.

-- Having
-- Display departments having more than 2 students.
SELECT DEPARTMENT,COUNT(*)AS TOTAL_STUDENTS FROM STUDENTS
GROUP BY DEPARTMENT
HAVING TOTAL_STUDENTS>2;

-- 2. Display departments whose average marks are greater than 75.
-- 3. Display departments whose total marks are greater than 150.
-- 4. Display departments whose highest marks are greater than 90.
-- 5. Display departments having exactly 2 students.

SELECT*FROM STUDENTS;

SELECT*FROM STUDENTS ORDER BY NAME DESC;

-- 2.Display all students ordered by marks in descending order.
-- 3.Display all students ordered by department.




