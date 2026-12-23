-- select p.category ,count(distinct t.quantity) as products_sold,sum(t.total_amount) as total_revenue
-- from products p
-- join transactions t
-- on p.product_id = t.product_id
-- where lower(p.in_stock) = 'true' 
-- group by p.category
-- order by total_revenue desc

SELECT 
    p.category,
    COUNT(DISTINCT p.product_id) AS products_sold,
    SUM(t.total_amount) AS total_revenue
FROM products p
JOIN transactions t
    ON p.product_id = t.product_id
WHERE p.in_stock = 'True' -- Use TRUE (without quotes) if in_stock is a boolean
GROUP BY p.category
ORDER BY total_revenue DESC;
