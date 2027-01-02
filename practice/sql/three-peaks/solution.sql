WITH cte1 AS (
    SELECT
        LOWER(team_name) AS team_name,
        SUM(amount) AS monthly_cost,
        DENSE_RANK() OVER (
            PARTITION BY LOWER(team_name)
            ORDER BY SUM(amount) DESC
        ) AS cost_rank
    FROM cost_allocs
    GROUP BY
        LOWER(team_name),
        TO_DATE(period, 'YYYY-MM')
)

SELECT DISTINCT
    team_name,
    monthly_cost
FROM cte1
WHERE cost_rank <= 3
ORDER BY team_name ASC, monthly_cost DESC;
