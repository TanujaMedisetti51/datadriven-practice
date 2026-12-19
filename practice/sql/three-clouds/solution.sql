SELECT amount
FROM cloud_costs
WHERE lower(provider) IN ('gcp','azure')
ORDER BY amount ASC;
