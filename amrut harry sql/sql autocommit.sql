use startersql;
--------------------- auto commit and transactions ----------------------------
select * from users;

-- set autocommit is used to turn on or off the autocommit
set autocommit=0;

-- suppose we want top delete user whos id is 5 but by mistake we deleted user ehose id is 6
delete from users where id=6;

-- we can roolback and by rollback we go back to the last commited changes
rollback;

set autocommit=1
