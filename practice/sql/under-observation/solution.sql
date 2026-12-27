with cte1 as (select * from deploy_logs d
where exists (select 1 
              from svc_health s
              where d.svc_name = s.svc_name)),
cte2 as (select lower(svc_name) as svc_name,year(deploy_at) ,count(*) as deploy_growth
from deploy_logs
where year(deploy_at) in (2025,2026)
group by lower(svc_name), year(deploy_at)
order by lower(svc_name) asc,year(deploy_at) desc),
cte3 as (select svc_name,
deploy_growth - lead(deploy_growth) over(partition by svc_name order by svc_name) as deploy_growth
from cte2)
select svc_name, max(deploy_growth) as deploy_growth
from cte3
