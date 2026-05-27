Database Security Management Using MySQL

Real-life Scenario
A company has different departments:
•	HR 
•	Finance 
•	Sales 
•	Data Analysts 
•	Interns 
Not every employee should access all data.
Example:
•	HR can see employee salaries. 
•	Sales team can only view customer data. 
•	Interns can only read limited tables. 
•	Finance can update payment details. 
•	Analysts can view reports but cannot delete data. 
This is exactly where DCL commands are used in real companies.
________________________________________
Technologies
•	MySQL Workbench 
•	MySQL Server 
________________________________________
Database Tables
1. Employees Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);
________________________________________
2. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
________________________________________
3. Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);
________________________________________
Step 1: Create Users
CREATE USER 'hr_user'@'localhost' IDENTIFIED BY 'hr123';

CREATE USER 'finance_user'@'localhost' IDENTIFIED BY 'fin123';

CREATE USER 'sales_user'@'localhost' IDENTIFIED BY 'sales123';

CREATE USER 'intern_user'@'localhost' IDENTIFIED BY 'intern123';
________________________________________
Step 2: Grant Permissions
HR Access
HR can:
•	View employees 
•	Update employee details 
GRANT SELECT, UPDATE
ON company.employees
TO 'hr_user'@'localhost';
________________________________________
Finance Access
Finance can:
•	View payments 
•	Insert payment records 
GRANT SELECT, INSERT
ON company.payments
TO 'finance_user'@'localhost';
________________________________________
Sales Access
Sales team can only view customers.
GRANT SELECT
ON company.customers
TO 'sales_user'@'localhost';
________________________________________
Intern Access
Intern can only read customer names.
GRANT SELECT
ON company.customers
TO 'intern_user'@'localhost';
________________________________________
Step 3: Revoke Permissions
Example:
Intern should no longer access customer data.
REVOKE SELECT
ON company.customers
FROM 'intern_user'@'localhost';
________________________________________
Step 4: Show Permissions
SHOW GRANTS FOR 'hr_user'@'localhost';
________________________________________
Step 5: Test Login
Login with different users and test:
•	Which tables can be accessed 
•	Which queries fail 
•	Permission denied errors 
This makes the project look professional.
________________________________________
Advanced Features (Very Good for Resume)
1. Create Roles
CREATE ROLE hr_role;
GRANT SELECT, UPDATE
ON company.employees
TO hr_role;
GRANT hr_role TO 'hr_user'@'localhost';
________________________________________
2. Password Policies
ALTER USER 'intern_user'@'localhost'
PASSWORD EXPIRE INTERVAL 30 DAY;
________________________________________
3. Read-Only Analyst Role
CREATE ROLE analyst_role;

GRANT SELECT
ON company.*
TO analyst_role;
________________________________________
Real-Life Use Cases You Can Mention
•	Banking systems 
•	Hospital management 
•	E-commerce companies 
•	Employee management systems 
•	School/college ERP systems 
________________________________________
Project Flow for GitHub
Your project can contain:
 
SQL-DCL-Project/
│
├── create_tables.sql
├── insert_data.sql
├── create_users.sql
├── grant_permissions.sql
├── revoke_permissions.sql
├── roles.sql
├── screenshots/
└── README.md
________________________________________
What Makes This Project Strong
This project shows:
•	SQL knowledge 
•	Database security concepts 
•	Real-world authorization system 
•	User management 
•	Enterprise database practices 
Most student SQL projects only use SELECT, JOIN, and GROUP BY.
This project will stand out because it demonstrates access control and security.
________________________________________
Good Project Title Ideas
•	Secure Employee Database Using SQL DCL 
•	SQL Role-Based Access Control System 
•	Enterprise Database Permission Management 
•	Database Security Management Using MySQL

complete way to verify your DCL project is working.
________________________________________
1. Check Tables Exist
Run:
SHOW TABLES;
You should see:
 
employees
customers
payments
________________________________________
2. Check Table Structure
Example:
DESC employees;
or
DESCRIBE employees;
You should see columns like:
•	emp_id 
•	emp_name 
•	department 
•	salary 
________________________________________
3. Insert Sample Data
INSERT INTO employees
VALUES
(1,'Rahul','HR',50000),
(2,'Ananya','Finance',65000),
(3,'Kiran','Sales',40000);
________________________________________
4. Verify Data
SELECT * FROM employees;
If records appear → table is working correctly.
________________________________________
5. Check Users Created or Not
Run:
SELECT user, host
FROM mysql.user;
You should see:
•	hr_user 
•	finance_user 
•	sales_user 
•	intern_user 
________________________________________
6. Check Granted Permissions
Example:
SHOW GRANTS FOR 'hr_user'@'localhost';
You should see something like:
 
GRANT SELECT, UPDATE ON company.employees TO 'hr_user'@'localhost'
________________________________________
7. Real Testing (Most Important)
This is the actual proof your DCL project works.
Login as HR User
In MySQL Workbench:
•	Create new connection 
•	Username: hr_user 
•	Password: hr123 
Then test:
SELECT * FROM company.employees;
It should work.
Now test:
DELETE FROM company.employees
WHERE emp_id = 1;
It should FAIL because DELETE permission was not granted.
That failure is actually proof your DCL commands are working correctly.
________________________________________
8. Test Revoke
Run as admin/root:
REVOKE SELECT
ON company.employees
FROM 'hr_user'@'localhost';
Now login again as hr_user and run:
SELECT * FROM company.employees;
You should get:
 
ERROR 1142: SELECT command denied
That confirms REVOKE is working.
________________________________________
9. Best Way to Present Project
Take screenshots of:
•	Table creation 
•	Data insertion 
•	GRANT commands 
•	REVOKE commands 
•	Successful query 
•	Permission denied errors 
Permission denied screenshots make your project look professional because they prove security control is functioning.
________________________________________
10. Bonus Verification Queries
Check Current User
SELECT CURRENT_USER();
________________________________________
Check Current Database
SELECT DATABASE();
________________________________________
Check All Privileges
SHOW GRANTS FOR CURRENT_USER();
________________________________________
Simple Testing Flow
 
1. Create tables
2. Insert data
3. Create users
4. Grant permissions
5. Login with users
6. Test allowed queries
7. Test restricted queries
8. Revoke permissions
9. Test again

