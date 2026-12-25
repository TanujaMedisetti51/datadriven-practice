-- with cte1 as (select team_name,region,
--   dense_rank() over(partition by team_name order by amount desc limit 3)
--   from cost_allocs
-- )

-- WITH ranked AS (
--     SELECT 
--         team_name,
--         region,
--         amount,
--         DENSE_RANK() OVER (PARTITION BY team_name ORDER BY amount DESC) AS rnk
--     FROM cost_allocs
-- )
-- SELECT 
--     team_name,
--     region,
--     amount
-- FROM ranked
-- WHERE rnk <= 3;

WITH ranked AS (
    SELECT 
        team_name,
        CONCAT(svc_name, ' - ', region) AS entry_label,
        amount,
        DENSE_RANK() OVER (
            PARTITION BY BINARY team_name 
            ORDER BY amount DESC
        ) AS rnk
    FROM cost_allocs
)
SELECT 
    team_name,
    entry_label,
    amount
FROM ranked
WHERE rnk <= 3
ORDER BY BINARY team_name ASC, amount DESC;
