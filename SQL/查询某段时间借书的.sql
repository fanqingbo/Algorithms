SELECT uid
FROM borrow_log
WHERE borrow_date >= '2026-03-01'
  AND borrow_date < '2026-04-01'
GROUP BY uid; -- 在大数据场景下，GROUP BY 通常比 DISTINCT 性能更优