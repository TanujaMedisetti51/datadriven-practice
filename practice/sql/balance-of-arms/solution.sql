with cte_all as (select exp_name,
count(distinct case when lower(variant) = 'control' then user_id end) as control_users,
count(distinct case when lower(variant) <> 'control' then user_id end) as treatment_users,
COUNT(DISTINCT CASE WHEN LOWER(variant) = 'holdout' THEN user_id END) AS holdout_users
from experiments
group by exp_name)
select exp_name,control_users,treatment_users,
CAST(
        treatment_users * 1.0 / NULLIF(NULLIF(control_users, holdout_users), 0)
        AS DECIMAL(10, 3)
    ) AS treatment_to_control_ratio
from cte_all
