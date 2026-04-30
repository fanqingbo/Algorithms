WITH first_day AS (
    -- 1. 确定每个用户的“新增日” (基准池)
    SELECT
        user_id,
        MIN(login_date) AS first_login
    FROM user_log
    GROUP BY user_id
),
retention_flag AS (
    -- 2. 将基准表与全量登录表关联
    SELECT
        f.user_id,
        f.first_login,
        l.login_date,
        -- 计算日期差：1 表示次日留存，7 表示七日留存
        DATEDIFF(l.login_date, f.first_login) AS diff
    FROM first_day f
    LEFT JOIN user_log l ON f.user_id = l.user_id
)
-- 3. 计算每日的新增留存率
SELECT
    first_login,
    COUNT(DISTINCT user_id) AS new_users,
    -- 如果 diff 为 1，说明该用户次日回来了
    COUNT(DISTINCT CASE WHEN diff = 1 THEN user_id END) AS retained_users,
    -- 留存率 = 留存人数 / 新增人数
    ROUND(COUNT(DISTINCT CASE WHEN diff = 1 THEN user_id END) / COUNT(DISTINCT user_id), 4) AS day1_retention_rate
FROM retention_flag
GROUP BY first_login;