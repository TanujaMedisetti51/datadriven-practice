SELECT 
    u.user_id,
    u.username,
    ROUND(SUM(t.total_amount), 2) AS lifetime_spend
FROM users u
JOIN transactions t 
    ON u.user_id = t.user_id
GROUP BY 
    u.user_id, 
    u.username
ORDER BY 
    lifetime_spend DESC
LIMIT 10;
