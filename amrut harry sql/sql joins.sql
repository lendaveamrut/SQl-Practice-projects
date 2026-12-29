use startersql;

select * from users;
select * from addresses;

-------------------- INNER JOIN ---------------------------
select users.name, addresses.city from users inner join
addresses on users.id=addresses.user_id;

------------------ LEFT JOIN ---------------------------
select users.name,addresses.city from users left join
addresses on users.id=addresses.user_id;

------------------ RIGHT JOIN ---------------------------
select users.name,addresses.city from users right join 
addresses on users.id=addresses.user_id;

