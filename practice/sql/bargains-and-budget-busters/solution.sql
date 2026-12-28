with combining_tables as (select c.svc_name as svc_name,c.region as region,c.amount as amount
  from cloud_costs c
  union all
  select a.svc_name as svc_name,a.region as region,a.amount as amount
  from cost_allocs a),
cte2 as (select region, 
       case when max(amount) over(partition by region) = amount then svc_name end as most_expensive,
       case when min(amount) over(partition by region) = amount then svc_name end as cheapest
from combining_tables)
SELECT 
    region,
    max(most_expensive) as most_expensive,
    min(cheapest) as cheapest
FROM cte2
GROUP BY region
ORDER BY region;

       
-- total_amountt as (
-- select region,svc_name,sum(amount) as total_amount
-- from combining_tables 
-- group by region,svc_name
-- max_min  as 
-- select region,svc_name,max(total_amount),min(total_amount)
-- from total_amountt
-- group by region




-- WITH cte1  AS (
--     SELECT 
--         region, 
--         svc_name, 
--         SUM(amount) AS total_amount
--     FROM cost_allocs
--     GROUP BY region, svc_name
-- )
-- SELECT 
--     region,svc_name,
--     MAX(total_amount) AS max_svc_amount,
--     MIN(total_amount) AS min_svc_amount
-- FROM cte1;
