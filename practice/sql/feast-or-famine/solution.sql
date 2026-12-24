with cte1 as (select datediff(lead(issued) over(order by issued),issued) as max_issue_gap_days,
datediff(lead(expires) over(order by expires),expires) as max_expire_gap_days
from api_tokens
where expires is not null)
select max(max_issue_gap_days) as max_issue_gap_days,max(max_expire_gap_days) as max_expire_gap_days
from cte1
