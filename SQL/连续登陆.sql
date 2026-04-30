--假设有一张用户登录的日志表(log_table)，记录了每个用户的登录日期。

--如何计算出每个用户的最大连续登录天数？

-- user_id	login_date
-- 1000	2014-01-10
-- 1000	2014-01-11
-- 1000	2014-02-01
-- 1000	2014-02-02
-- 1001	2014-02-01
-- 1001	2014-02-02
-- 1001	2014-02-03
-- 1001	2014-02-04
-- 1001	2014-02-05
-- 1002	2014-02-01
-- 1002	2014-02-03
-- 1002	2014-02-05

select user_id,max(days) maxday
from
(--计算每个用户不同时间的连续登录天数
    select
    user_id, groupday, count(*) as days
    from
    (--计算groupday
        select
        user_id,login_date,orderday,date_sub(login_date,orderday) groupday
        from
        (--按登录日期升序
            select
            user_id, login_date, row_number() over (partition by user_id order by login_date) as orderday
            from bi_temp.log_table
        ) t1
    ) tt1
    group by user_id, groupday
) ttt1

-- 有连续登陆且有起止时间
WITH unique_logins AS (
    -- 1. 去重：同一天多次登录只算一次
    SELECT DISTINCT user_id, CAST(login_date AS DATE) AS l_date
    FROM user_login
),
grouped_logins AS (
    -- 2. 核心步骤：用日期减去连续行号，得到一个基准日期
    -- 如果日期连续，产生的 base_date 会是同一个值
    SELECT
        user_id,
        l_date,
        DATE_SUB(l_date, INTERVAL ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY l_date) DAY) AS base_date
    FROM unique_logins
),
continuous_stats AS (
    -- 3. 按基准日期分组，统计开始、结束时间和天数
    SELECT
        user_id,
        MIN(l_date) AS start_time,
        MAX(l_date) AS end_time,
        COUNT(*) AS consecutive_days
    FROM grouped_logins
    GROUP BY user_id, base_date
)
-- 4. 取出每个用户的最大连续天数（如果有并列最大，会全部列出）
SELECT user_id, start_time, end_time, consecutive_days
FROM (
    SELECT *,
           RANK() OVER(PARTITION BY user_id ORDER BY consecutive_days DESC) AS rnk
    FROM continuous_stats
) t
WHERE rnk = 1;