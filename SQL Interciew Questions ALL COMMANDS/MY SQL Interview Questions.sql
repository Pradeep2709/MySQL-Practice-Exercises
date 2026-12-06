CREATE DATABASE interview_commands_practice;
USE interview_commands_practice;
SET autocommit = 1;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(60),
    department VARCHAR(30),
    city VARCHAR(40),
    salary DECIMAL(10, 2),
    employment_status VARCHAR(15),
    phone VARCHAR(15)
) ENGINE = InnoDB;
INSERT INTO employees
(employee_id, employee_name, department, city,
 salary, employment_status, phone)
VALUES
(1, 'Rahul Sharma', 'IT', 'Delhi',
 45000.00, 'Active', '9000000001'),
(2, 'Priya Verma', 'HR', 'Mumbai',
 42000.00, 'Active', '9000000002'),
(3, 'Amit Patel', 'Sales', 'Ahmedabad',
 38000.00, 'Inactive', '9000000003'),
(4, 'Anjali Singh', 'IT', 'Kolkata',
 50000.00, 'Active', '9000000004'),
(5, 'Vijay Kumar', 'Finance', 'Bangalore',
 55000.00, 'Active', '9000000005'),
(6, 'Sanjay Reddy', 'Sales', 'Hyderabad',
 36000.00, 'Active', '9000000006'),
(7, 'Megha Iyer', 'IT', 'Chennai',
 48000.00, 'Active', '9000000007'),
(8, 'Neha Gupta', 'HR', 'Delhi',
 32000.00, 'Inactive', '9000000008'),
(9, 'Arjun Mehta', 'Finance', 'Pune',
 52000.00, 'Active', '9000000009'),
(10, 'Pooja Shah', 'Sales', 'Mumbai',
 40000.00, 'Active', '9000000010');
COMMIT;

select * from employees;




-- 1. Insert one employee

INSERT INTO employees(
employee_id,
employee_name,
department,
city,
salary,
employment_status,
phone
)
VALUES(
11,
'Karan Malhotra',
'IT',
'Noida',
41000.00,
'Active',
'9000000011'
);


-- 2. Insert several employees in one statement

INSERT INTO employees(

employee_id,
employee_name,
department,
city,
salary,
employment_status,
phone
)

VALUES (12, 'Simran Kaur', 'HR', 'Delhi', 35000.00, 'Active', '9000000012'),
(13, 'Rohan Das', 'Sales', 'Pune', 33000.00, 'Inactive', '9000000013');

-- 3.Update two values in one row

update employees
set 
city = 'Gurgaon',
salary = '46000.00'
where employee_id = 11;

-- 4.Apply a salary increase

update employees
set
salary = (1.1*salary)
where employee_id in(1,4,7);

-- 5. Delete selected employee records

delete from employees
where employee_id in(3,8,13);


-- 6. Add a new column

ALTER TABLE employees
ADD COLUMN email VARCHAR(100) NULL;

-- 7. Change the size of a column

ALTER TABLE employees
MODIFY COLUMN phone VARCHAR(20) NULL;

-- 8. Rename a column

ALTER TABLE employees
CHANGE COLUMN city work_city VARCHAR(40);

-- 9. Remove an unused column

ALTER TABLE employees
DROP COLUMN email;

-- 10.  Rename the table

RENAME TABLE employees to staff;

-- 11. Save a group of changes with COMMIT

start transaction;

INSERT INTO staff(
employee_id,
employee_name,
department,
work_city,
salary,
employment_status,
phone
)

VALUES(
14,
    'Nisha Rao',
    'IT',
    'Noida',
    44000.00,
    'Active',
    '9000000014'
);

update staff
set salary = 45000.00
where employee_id = 2;

commit;

rollback;

-- Test Queries
SELECT * FROM staff WHERE employee_id IN (2, 14);
select @@autocommit;
set @@autocommit = 1;
describe staff;


-- 12. Undo changes with ROLLBACK

start transaction;

update staff
set salary = 60000.00
where employee_id = 5;

delete from staff
where employee_id =6;

rollback;

-- 13. Undo parts of a transaction with savepoints

start transaction;

update staff
set salary = 47000.00
where employee_id = 14;
savepoint salary_saved;

update staff
set work_city = 'Jaipur'
where employee_id = 14;
savepoint city_saved;

delete from staff
where employee_id = 14;

rollback to salary_saved;
rollback to city_saved;

commit;

-- 14. Remove all rows with TRUNCATE

start transaction;
set sql_safe_updates = 0;
Delete from staff;
rollback;
select * from staff;

truncate table staff;


-- 15. Remove the table and database with DROP

DROP table interview_commands_practice.staff;
Drop database interview_commands_practice;