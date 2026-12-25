WITH cte1 AS (
    SELECT 
        user_id,
        transaction_date,
        DATEDIFF(Lead(transaction_date) OVER (PARTITION BY user_id ORDER BY transaction_date),transaction_date) AS diff
    FROM transactions
)
SELECT user_id,transaction_date
FROM cte1
where diff > 0 and diff < 8;
