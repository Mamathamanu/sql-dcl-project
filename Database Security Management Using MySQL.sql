use projects;

show tables;
drop table employees;
drop table customers;
drop table payment;

#Database Tables
create table employees(emp_id int primary key,
						emp_name varchar(30),
                        department varchar(30),
                        salary decimal(10,2));
select * from employees;

create table customers( cust_id int primary key,
						cust_name varchar(30),
                        city varchar(30));
select * from customers;

create table payment(payment_id int primary key,
					customer_id int,
                    amount decimal(10,2));

#Create Users
create user 'hr_user'@'localhost' identified by 'hr123';
create user 'finance_user'@'localhost' identified by 'fin123';
create user 'sales_user'@'localhost' identified by 'sales123';
create user 'intern_user'@'localhost' identified by 'intern123';


#Grant permissions to users
#hr access:-view employees and update emp details

grant select,update
on employees
to 'hr_user'@'localhost';


#finance:-view payments,insert payment

grant select ,insert
on payments
to 'finance_user'@'localhost';

#sales:-view customers

grant select 
on customers
to 'sales_user'@'localhost';

#inter:-only read customername
grant select
on customers
to 'intern_user'@'localhost';

# revoke permissions

#Intern should no longer access customer data

revoke select
on customers
from 'intern_user'@'localhost';


#Show Permissions
show grants for 'hr_user'@'localhost';

select * from employees;

#Advanced Features 
#Create Roles

create role  'hr_role';

grant select ,update
on employees
to 'hr_role';

grant 'hr_role' to 'hr_user'@'localhost';

#Password Policies
alter user 'intern_user'@'localhost'
password expire  interval 30 day;

drop role 'analyst';
create role 'analyst_role';
grant select
on projects.*
to 'analyst_role';

show tables;
desc employees;

insert into employees values(1,'rahul','hr',50000);
insert into employees values(2,'ananya','finance',65000),(3,'kiran','sales',40000);
select * from employees;

select user,host
from mysql.user;

select * from employees;
delete from employees where emp_id=4;

insert into employees values(4,'Nakul','intern',25000);

#taken back the permissions/previlages given to hr_user
revoke select 
on employees
from 'hr_user'@'localhost';

select current_user();
show grants for current_user();