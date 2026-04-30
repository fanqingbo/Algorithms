SELECT
    category_id,
    video_id,
    like_count,
    ranking
FROM (
    SELECT
        category_id,
        video_id,
        like_count,
        -- 核心：根据分类分组，按点赞量降序排列
        DENSE_RANK() OVER(PARTITION BY category_id ORDER BY like_count DESC) AS ranking
    FROM video_info
) t
WHERE ranking <= 3;