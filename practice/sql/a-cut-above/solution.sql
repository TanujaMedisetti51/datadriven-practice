with cte1 as (select distinct category,avg(price) as avg_price
from products
group by category)
select distinct p.product_name,p.category, p.price,c.avg_price
from products p
join cte1 c
on p.category = c.category
where p.price >  c.avg_price
