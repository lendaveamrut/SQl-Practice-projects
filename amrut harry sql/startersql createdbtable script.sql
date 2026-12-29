-- CRATE DATABASE AND USE DATABASE 
create database startersql;
use startersql;

-- CREATION OF TABLE IN DATABASE
create table user(
id int auto_increment primary key,
name varchar(100) not null,
email varchar(100) unique not null,
gender enum('male','female','other'),
dob date,
created_at timestamp default current_timestamp 
);

-- SELECTION OF DATA  
select * from user;

-- MODIFICATIONS OF TABLE 
alter table user add column is_active boolean;
alter table user drop column is_active;
alter table user modify column name varchar(50);
alter table user modify column name varchar (100) after id;

-- INSERTION OF DATA
insert into user values
(1,'amrut','amrut@gmail.com','male','2004-04-15',default),
(2,'arya','arya@gmail.com','female','2012-04-15',default),
(3,'chaitrali','chaitrali@gmail.com','female','2008-04-15',default);

CREATE DATABASE IF NOT EXISTS startersql;
USE startersql;

