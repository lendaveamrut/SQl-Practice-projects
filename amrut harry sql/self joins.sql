use startersql;

alter table users add column referred_by_id int;
select * from users;

update users set referred_by_id=1 where id in (2,3,13,14,15,16,18,20);
update users set referred_by_id=2 where id=4;

select a.id, a.name as user_name, b.name as referred_by from users a inner join users b 
on a.referred_by_id=b.id;