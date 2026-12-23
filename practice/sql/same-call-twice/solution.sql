SELECT 
    a.call_id AS call_id_1,
    a.latency AS latency_1,
    b.call_id AS call_id_2,
    b.latency AS latency_2,
    GREATEST(a.latency, b.latency) AS max_latency
FROM api_calls a
CROSS JOIN api_calls b
WHERE a.latency IS NOT NULL 
  AND b.latency IS NOT NULL
ORDER BY 
    a.latency ASC,
    b.latency ASC,
    b.call_id ASC,
    a.call_id ASC
LIMIT 100;
