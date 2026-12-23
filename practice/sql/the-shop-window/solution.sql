with cte1 as(select p.product_name,p.product_id,p.category,avg(t.total_amount ) as product_avg
from products p
join transactions t
on p.product_id = t.product_id
group by p.product_id),
cte2 as (select p.product_id,p.category, avg(t.total_amount) as category_avg
from products p
join transactions t
on p.product_id = t.product_id
group by p.category)
select c.product_name,c.product_avg,c1.category_avg
from cte1 c
join cte2 c1
on c.category = c1.category
where c.product_avg > c1.category_avg
