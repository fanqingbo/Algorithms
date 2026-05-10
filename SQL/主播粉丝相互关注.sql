-- 字段	说明
-- user_id	关注人 ID
-- follow_user_id	被关注人 ID

-- 假设关注表 follow：

SELECT DISTINCT
    f1.user_id AS user_a,
    f1.follow_user_id AS user_b
FROM follow f1
JOIN follow f2
ON f1.user_id = f2.follow_user_id
AND f1.follow_user_id = f2.user_id
-- 去重：避免出现 (A,B) 和 (B,A) 两条
WHERE f1.user_id < f1.follow_user_id;