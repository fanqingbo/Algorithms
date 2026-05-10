-- 计算每个城市 当月、半年、累计一年 GMV
--假设您的订单表名为 orders，包含字段：city_id（城市）、order_date（日期）和 gmv（成交额）
WITH daily_city_gmv AS (
    -- 第一步：按城市和月份汇总 GMV，确保数据颗粒度对齐到月
    SELECT
        city_id,
        DATE_TRUNC('month', order_date) AS report_month,
        SUM(gmv) AS month_gmv
    FROM orders
    GROUP BY 1, 2
)
SELECT
    city_id,
    report_month,
    -- 1. 当月 GMV
    month_gmv AS current_month_gmv,

    -- 2. 最近 6 个月累计 GMV (包含当月)
    SUM(month_gmv) OVER (
        PARTITION BY city_id
        ORDER BY report_month
        ROWS BETWEEN 5 PRECEDING AND CURRENT ROW
    ) AS last_6_months_gmv,

    -- 3. 最近 12 个月累计 GMV (包含当月)
    SUM(month_gmv) OVER (
        PARTITION BY city_id
        ORDER BY report_month
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW
    ) AS last_12_months_gmv
FROM daily_city_gmv
ORDER BY city_id, report_month DESC;