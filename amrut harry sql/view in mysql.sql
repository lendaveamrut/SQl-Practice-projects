use startersql;

---------------------- VIEWS IN SQL -------------------------------

create view rich_users as select * from users where salary>70000;

select * from rich_users;
update users set salary=30000 where id=2;

-- DROPPING VIEW
drop view rich_users;