use startersql;

------------------------ SUB QUERIES -----------------------------
-- sub query is basically a nested query in another query. it is used to solve complex problems.
-- suppose we want users whose salary is less than avg salary. in this case we have to find out 
-- users avg salary and then we have to compare them with users with lesser salary.

select avg(salary) from users;
select * from users where salary<(select avg(salary) from users);

select name,salary,referred_by_id from users where referred_by_id in 
(select id from users where salary<(select avg(salary) from users));

select name,salary,(select avg(salary) from users) as averagesalary from users;