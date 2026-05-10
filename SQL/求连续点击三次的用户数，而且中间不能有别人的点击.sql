-- 求连续点击三次的用户数，而且中间不能有别人的点击
--a表记录了点击的流水信息，包括用户id ，和点击时间


--usr_id a a b a a a a
--click_time t1 t2 t3 t4 t5 t6 t7
-- row_number() over(order by click_time) as rank_1 得到rank_1为 1 2 3 4 5 6 7
-- row_number() over(partition by usr_id order by click_time) 得到rank_2 为 1 2 1 3 4 5 6
-- rank_1- rank2 得到diff 为 0 0 2 1 1 1 1
-- 这时我们发现只需要对diff进行分组计数大于3个，就是连续点击大于三且中间没有其他人点击的用户


select distinct usr_id
from
(
   select *, rank_1- rank2  as diff
   from
  (
      select *,
      row_number() over(order by click_time) as  rank_1
      row_number() over(partition by usr_id order by click_time) as rank_2
      from a
   ) b
) c
group by diff,usr_id
having count(diff) >=3

