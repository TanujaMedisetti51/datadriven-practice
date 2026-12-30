with cte as (select product_id,
SUM(total_amount) OVER (PARTITION BY product_id) / SUM(quantity) OVER (PARTITION BY product_id) AS avg_unit_price
from transactions)
select distinct p.product_id,p.product_name,avg_unit_price
from products p
join cte c 
on p.product_id = c.product_id
where avg_unit_price > 100
order by p.product_id
