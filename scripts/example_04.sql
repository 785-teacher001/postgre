-- select * from employee;
-- select emp_name, birthday, sal from employee;
-- select emp_name as ]‹Æˆõ–¼, birthday as ¶”NŒ“ú, sal as ‹‹—^, cast(sal * 12 as int) as ”Nû from employee;
-- select emp_name as ]‹Æˆõ–¼, birthday as ¶”NŒ“ú, sal as ‹‹—^, ((sal * 12) :: int) as ”Nû from employee;
-- select '’S“–Ò@' || emp_name || '@‚Ì’a¶“ú‚Í@' || birthday || '@‚Å‚·' from employee;
-- select emp_name, to_char(birthday, 'Day, month, DD, YYYY') from employee;
-- select emp_name, to_char(sal, '9G999G999D99') from employee;
-- select emp_name, sal, comm, sal + coalesce(comm, 0) from employee;
-- select emp_name, 
--     case
--         when gender = 1 then '’j«'
--                         else '—«'    
--     end
-- from employee;
-- select emp_name, 
--     case gender
--         when 1 then '’j«'
--                else '—«'    
--     end
-- from employee;
-- select
--     emp_name, 
--     birthday, 
--     sal, 
--     comm, 
--     sal + 
--     case 
--         when comm is null then 0
--                           else comm
--     end
-- from employee;
-- select * from employee order by hiredate;
-- select * from employee order by sal desc;
-- select * from employee order by gender desc, sal;
-- select
--     emp_name, 
--     birthday, 
--     sal, 
--     comm, 
--     sal + 
--         case 
--             when comm is null then 0
--                               else comm
--         end as Œû
-- from employee
-- order by 2 desc;
-- select * 
-- from employee
-- order by sal desc
-- limit 3 offset 1;

-- ÀKip.49j
-- ÀK-1.
-- select ....

-- ÀK-2.
-- select ....

-- ÀK-3.
-- select ....

-- ÀK-4.
-- select ....

-- select
--     emp_name, 
--     sal 
-- from employee
-- where sal >= 2000; -- ’ŠoğŒI

-- select
--     emp_name,
--     sal,
--     gender
-- from employee
-- where gender = 2
-- ;

-- select
--     emp_name,
--     sal
-- from employee
-- where emp_name = 'ˆÀ•”@O]';

-- select
--     emp_name,
--     sal,
--     birthday
-- from employee
-- where birthday >= '1980-01-01'
-- ;

-- select
--     emp_name,
--     sal
-- from employee
-- where between sal 2000 and 3000 -- “™†‚ğŠÜ‚ñ‚¾”ÍˆÍ‚Æ‚È‚é
-- --    sal >= 2000 and sal <= 3000
-- --    between sal 2000 and 3000
-- ;

-- select
--     emp_name, 
--     sal,
--     gender
-- from employee
-- where sal >= 2000 or gender = 2
-- ;

-- select
--     emp_name,
--     sal,
--     gender
-- from employee
-- where
--     (sal >= 2000 and sal <= 3000) or gender = 2
-- ;

-- select * from customer
-- where address like '%‘åãs%';

-- select * from customer
-- where address not like '“Œ‹“s%';

-- select cust_id, cust_name from customer
-- where 
--     cust_name like '_“c%q'
-- ;

-- select * from employee
-- where comm is not null;

-- select
--     count(*), -- WŒv
--     sum(sal) --- WŒvF‚ ‚éW’c‚ğİ’è‚·‚é•K—v‚ª‚ ‚é
-- from employee;

-- select
--     count(*) - count(comm)
-- from employee;

-- select
--     dept_id,
--     count(*),
--     sum(sal),
--     avg(sal),
--     min(sal),
--     max(sal)
-- from employee
-- group by dept_id
-- order by dept_id
-- ;
-- select
--     gender,
--     count(*)
-- from employee
-- group by gender
-- order by gender
-- ;
-- select
--     dept_id,
--     gender,
--     count(*),
--     avg(sal)
-- from employee
-- group by dept_id, gender
-- order by dept_id, gender
-- ;
select
    dept_id, 
    sum(sal),
    avg(sal),
    min(sal),
    max(sal)
from employee
group by dept_id
    having sum(sal) <= 5000
order by dept_id
;

