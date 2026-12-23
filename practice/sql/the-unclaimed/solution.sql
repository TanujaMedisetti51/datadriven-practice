WITH RECURSIVE all_ids AS (
    SELECT MIN(user_id) AS id 
    FROM employees
    
    UNION ALL
    
    -- 2. Add 1 repeatedly until reaching the highest user_id
    SELECT id + 1 
    FROM all_ids 
    WHERE id < (SELECT MAX(user_id) FROM employees)
)
-- 3. Keep only the IDs that no employee currently holds
SELECT a.id AS missing_user_id
FROM all_ids a
LEFT JOIN employees e 
    ON a.id = e.user_id
WHERE e.user_id IS NULL;
