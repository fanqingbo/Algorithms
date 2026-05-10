SELECT
    t1.buyer_id AS buyer_a,
    t2.buyer_id AS buyer_b,
    COUNT(t1.seller_id) AS common_seller_count
FROM transactions t1
JOIN transactions t2 ON t1.seller_id = t2.seller_id
WHERE t1.buyer_id < t2.buyer_id
GROUP BY t1.buyer_id, t2.buyer_id;