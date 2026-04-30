SELECT
    movie_name,
    category
FROM movie_info
LATERAL VIEW explode(split(categories, ',')) tmpTable AS category;

-- 

SELECT
    user_id,
    concat_ws(',', collect_list(order_id)) AS all_orders
FROM orders
GROUP BY user_id;