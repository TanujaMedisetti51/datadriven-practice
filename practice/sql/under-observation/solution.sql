-- my own:
-- with cte1 as (select * from deploy_logs d
-- where exists (select 1 
--               from svc_health s
--               where lower(d.svc_name) = lower(s.svc_name)
--                )),
-- cte2 as (select lower(svc_name) as svc_name,year(deploy_at) ,count(*) as deploy_growth
-- from deploy_logs
-- where year(deploy_at) in (2025,2026)
-- group by lower(svc_name), year(deploy_at)
-- order by lower(svc_name) asc,year(deploy_at) desc),
-- cte3 as (select svc_name,
-- deploy_growth - lead(deploy_growth) over(partition by svc_name order by svc_name) as deploy_growth
-- from cte2)
-- select svc_name, max(deploy_growth) as deploy_growth
-- from cte3

-- another method
WITH cte1 AS (
    SELECT LOWER(d.svc_name) AS svc_name, d.deploy_at
    FROM deploy_logs d
    WHERE YEAR(d.deploy_at) IN (2025, 2026)
      AND EXISTS (
          SELECT 1
          FROM svc_health s
          WHERE LOWER(d.svc_name) = LOWER(s.svc_name)
      )
),
cte2 AS (
    SELECT 
        svc_name,
        SUM(CASE WHEN YEAR(deploy_at) = 2026 THEN 1 ELSE 0 END) -
        SUM(CASE WHEN YEAR(deploy_at) = 2025 THEN 1 ELSE 0 END) AS deploy_growth
    FROM cte1
    GROUP BY svc_name
)
SELECT svc_name, MAX(deploy_growth) AS deploy_growth
FROM cte2;
