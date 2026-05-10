-- 在 SQL 中寻找股票价格的波峰（Peak）和波谷（Trough），本质上是寻找一个局部最大值或局部最小值。
--
-- 逻辑定义：
--
-- 波峰：当前价格比上一周期高，且比下一周期也高。
--
-- 波谷：当前价格比上一周期低，且比下一周期也低。

WITH price_context AS (
    -- 第一步：利用窗口函数获取前一天和后一天的价格
    SELECT
        trade_date,
        price,
        LAG(price) OVER (ORDER BY trade_date) AS prev_price,
        LEAD(price) OVER (ORDER BY trade_date) AS next_price
    FROM stock_prices
),
peak_trough_detection AS (
    -- 第二步：根据逻辑判断波峰波谷
    SELECT
        trade_date,
        price,
        CASE
            WHEN price > prev_price AND price > next_price THEN '波峰 (Peak)'
            WHEN price < prev_price AND price < next_price THEN '波谷 (Trough)'
            ELSE NULL
        END AS marker
    FROM price_context
)
-- 第三步：过滤掉非拐点数据
SELECT *
FROM peak_trough_detection
WHERE marker IS NOT NULL
ORDER BY trade_date;