------------------------- STORE DPROCEDURE ---------------------------

use startersql;
select * from users;

delimiter $$
create procedure select_user()
begin 
select * from users;
end $$
delimiter ;
call select_user();


delimiter $$
create procedure adduser(
in p_name varchar(100),
in p_email varchar(100),
in p_gender enum('Male','Female','Other'),
in p_dob date,
in p_salary int)
begin
	insert into users(name,email,gender,date_of_birth,salary)
    values(p_name,p_email,p_gender,p_dob,p_salary);
    select * from users;
end $$
delimiter ;
call adduser('john','john@harry.com','Other','1990-07-21',74000);

show procedure status where db='startersql';

drop procedure adduser;