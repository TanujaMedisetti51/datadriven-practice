select t.user_id, sum(t.quantity) as purchase_count
from transactions t
join products p
on t.product_id = p.product_id
where lower(p.category) = 'electronics'
group by t.user_id
order by purchase_count desc
