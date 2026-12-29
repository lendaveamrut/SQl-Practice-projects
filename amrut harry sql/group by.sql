use startersql;

---------------------------------- GROUP BY ----------------------------------

select gender,avg(salary),count(*) as 'count' from users group by gender;

----------------------- HAVOING CLAUSE ----------------------
-- we use having clause instead of where clause to filkter data in group by after group by.

select gender,avg(salary) from users group by gender
having avg(salary)>61000;

-- slect groups with more than 1 referrel
select referred_by_id,count(*) as 'total referred'
from users group by referred_by_id
having count(*)>1 and referred_by_id is not null;