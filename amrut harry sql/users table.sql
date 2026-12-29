CREATE DATABASE IF NOT EXISTS startersql;
USE startersql;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    salary DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO users (name, email, gender, date_of_birth, salary) VALUES
('Aarav', 'aarav@example.com', 'Male', '1995-05-14', 65000.00),
('Ananya', 'ananya@example.com', 'Female', '1990-11-23', 72000.00),
('Raj', 'raj@example.com', 'Male', '1988-02-17', 58000.00),
('Sneha', 'sneha@example.com', 'Female', '2000-08-09', 50000.00),
('Farhan', 'farhan@example.com', 'Male', '1993-12-30', 61000.00),
('Priyanka', 'priyanka@example.com', 'Female', '1985-07-12', 84000.00),
('Aisha', 'aisha@example.com', 'Female', '1997-03-25', 56000.00),
('Aditya', 'aditya@example.com', 'Male', '1992-06-17', 69000.00),
('Meera', 'meera@example.com', 'Female', '1989-09-05', 77000.00),
('Ishaan', 'ishaan@example.com', 'Male', '2001-10-02', 45000.00),
('Tanvi', 'tanvi@example.com', 'Female', '1994-04-18', 62000.00),
('Rohan', 'rohan@example.com', 'Male', '1986-12-01', 75000.00),
('Zoya', 'zoya@example.com', 'Female', '1998-01-15', 54000.00),
('Karan', 'karan@example.com', 'Male', '1990-08-22', 68000.00),
('Nikita', 'nikita@example.com', 'Female', '1987-03-10', 71000.00),
('Manav', 'manav@example.com', 'Male', '1996-11-29', 61000.00),
('Divya', 'divya@example.com', 'Female', '1991-02-28', 57000.00),
('Harshit', 'harshit@example.com', 'Male', '1993-09-09', 65000.00),
('Ritika', 'ritika@example.com', 'Female', '1999-05-05', 52000.00),
('Imran', 'imran@example.com', 'Male', '1995-07-30', 63000.00),
('Juhi', 'juhi@example.com', 'Female', '1992-10-14', 59000.00),
('Tushar', 'tushar@example.com', 'Male', '1990-01-08', 73000.00),
('Lata', 'lata@example.com', 'Female', '1984-11-11', 78000.00),
('Yash', 'yash@example.com', 'Male', '1997-06-06', 64000.00),
('Fatima', 'fatima@example.com', 'Female', '1993-03-03', 55000.00);

select * from users;

---------------------- selection of data --------------------

select name,gender from users;
select gender,name from users;

select * from users where gender='Male';
select * from users where id>10;
select * from users where date_of_birth between '1990-09-09' and '1999-09-09';

select * from users where gender='Male' and salary>70000;
select * from users where gender='Female' or salary>70000;

select * from users where salary>60000 order by created_at desc limit 5;
select * from users order by salary desc;
select * from users where salary between 50000 and 70000;

--------------- updating the data --------------------------
update users set salary=50000 where id=1;
select * from users;

update users set name='aisha khan' where email='aisha@example.com'; 

-- increase salary of by 10000 here salary is less than 60000
update users set salary=salary+10000 where salary < 60000 and id>0;

------------- deletion of data --------------

-- delete data where salary is less than 65000
delete from users where salary <65000 and id>0;

------------ deleting whole table ------------------
drop table users;
select * from users;

-------------- modifying comnstratints -------------

-- alter table users add constraint unique_mail unique email;

alter table users add constraint check_dob check (date_of_birth>'1920-01-01'); 


------------------- aggregate functions in sql -----------------------------


-- count()
select count(*) as total_count from users;
select count(*) as femalecount from users where gender='Female';

-- min() / max()
select min(salary) as minsalary, max(salary) as maxsalary from users;

-- sum()
select sum(salary) as totalpayout from users;

-- avg()
select avg(salary) as avgpayout from users;

-- groupby()
select gender, count(*) as totalemployees from users group by gender;

------------------- string functions in sql -----------------------------

-- length()
select name,length(name) from users;

-- lower() / upper()
select lower(name) as lowercasename from users;
select upper(name) as uppercasename from users;

-- concat()
select name,email,concat(name,'<',email,'>') as empcontact from users;

------------------- date functions in sql -----------------------------

-- now()
select now();

-- datediff()
select name,datediff(curdate(),date_of_birth) as days from users;

-- timestampdiff()
select name,timestampdiff(year,date_of_birth,curdate()) as age from users;

------------------- date functions in sql -----------------------------

-- round(), florr(), ceil()
select name,
round(salary) as rounded,
floor(salary) as floored,
ceil(salary) as ceiled
from users;

-- mod()
select id,mod(id,2) from users;

------------------- conditional functions in sql -----------------------------

-- if() returns yes/no boolean values
select name,gender,IF(gender='Female','Yes','No') as is_female from users;

INSERT INTO users (name, email, gender)
VALUES ('Test User', 'test@gmail.com', 'Male');
