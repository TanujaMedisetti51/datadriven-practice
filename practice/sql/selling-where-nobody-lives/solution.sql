SELECT distinct region
FROM orders
WHERE (LOWER(status) = 'shipped' OR LOWER(status) = 'completed')
  AND profit > 1200 and region is not null;
