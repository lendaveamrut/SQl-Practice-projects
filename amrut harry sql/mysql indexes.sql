use startersql;

-- to check what indexes are there in index
show indexes from users;

select * from users where email='aarav@example.com';

----------------------- CREATE INDEXES -----------------------
create index idx_email on users(email);

-- multicolumn indexes 
create index idx_email_gender on users(email,gender);

-------------------- DROP INDEX ------------------------
drop index idx_email on users;
drop index idx_emaildept on users;
