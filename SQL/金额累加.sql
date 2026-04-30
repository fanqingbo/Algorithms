-- 有一张tmp表，字段分别是 开始时间start_date，结束时间end_date，欠费金额amount
--2015-03-02  2015-03-05 10
--2015-03-04  2015-03-06 20
--输出描述：用户每天需要还的金额


-- 2015-03-02 10
-- 2015-03-03 10
-- 2015-03-04 30
-- 2015-03-05 30

 select
    date,
    sum(amount) as total_amount
from (
    select
        date_add(start_date,id) as date
       , amount
    from tmp
    lateral view posexplode(split(space(datediff(end_date,start_date)),' ')) t as id,t_date
) t
group by date
;




