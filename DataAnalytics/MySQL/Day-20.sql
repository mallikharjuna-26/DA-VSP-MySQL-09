Create database index_practice;
use index_practice;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees VALUES
(101, 'Rahul', 'rahul@gmail.com', 'Java', 'Hyderabad', 50000),
(102, 'Priya', 'priya@gmail.com', 'Python', 'Vizag', 60000),
(103, 'Kiran', 'kiran@gmail.com', 'Java', 'Hyderabad', 45000),
(104, 'Sneha', 'sneha@gmail.com', 'Testing', 'Bangalore', 55000),
(105, 'Arjun', 'arjun@gmail.com', 'Java', 'Chennai', 70000),
(106, 'Divya', 'divya@gmail.com', 'Python', 'Hyderabad', 65000),
(107, 'Manoj', 'manoj@gmail.com', 'Testing', 'Vizag', 40000),
(108, 'Anjali', 'anjali@gmail.com', 'Java', 'Bangalore', 75000),
(109, 'Ravi', 'ravi@gmail.com', 'Python', 'Chennai', 52000),
(110, 'Suresh', 'suresh@gmail.com', 'Testing', 'Hyderabad', 48000);
select*from employees;

create index idx_department
on employees(department);


show index from employees;

select*from employees where department='java';


CREATE UNIQUE INDEX idx_email
on employees(email);

select*from employees where email='rahul@gmail.com';

CREATE INDEX idx_dept_city
on employees(department,city);

select*from employees
where department='java' and city='hyderabad';

drop index idx_department on employees;
