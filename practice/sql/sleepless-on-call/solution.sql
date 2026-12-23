-- WITH cte_all AS (
--     SELECT 
--         svc_name,
--         COUNT(alert_id) AS total_alerts,
--         CAST(COUNT(alert_id) * 1.0 / NULLIF(COUNT(DISTINCT status), 0) AS DECIMAL(10, 2)) AS avg_per_status
--     FROM alert_events
--     GROUP BY svc_name
-- ),
-- cte1 AS (
--     SELECT 
--         svc_name,
--         COUNT(alert_id) AS critical_count
--     FROM alert_events
--     WHERE LOWER(severity) = 'critical'
--     GROUP BY svc_name
-- ),
-- cte2 AS (
--     SELECT 
--         svc_name,
--         COUNT(alert_id) AS high_count
--     FROM alert_events
--     WHERE LOWER(severity) = 'high'
--     GROUP BY svc_name
-- ),
-- cte3 AS (
--     SELECT 
--         svc_name,
--         COUNT(alert_id) AS unacked_count
--     FROM alert_events
--     WHERE ack_by IS NULL OR ack_by = ''
--     GROUP BY svc_name
-- )
-- SELECT 
--     a.svc_name,
--     a.total_alerts,
--     COALESCE(cte1.critical_count, 0) AS critical_count,
--     COALESCE(cte2.high_count, 0) AS high_count,
--     COALESCE(cte3.unacked_count, 0) AS unacked_count,
--     a.avg_per_status
-- FROM cte_all a
-- LEFT JOIN cte1 ON a.svc_name = cte1.svc_name
-- LEFT JOIN cte2 ON a.svc_name = cte2.svc_name
-- LEFT JOIN cte3 ON a.svc_name = cte3.svc_name
-- ORDER BY a.total_alerts DESC;


SELECT 
    svc_name,
    COUNT(alert_id) AS total_alerts,
    SUM(CASE WHEN LOWER(severity) = 'critical' THEN 1 ELSE 0 END) AS critical_count,
    SUM(CASE WHEN LOWER(severity) = 'high' THEN 1 ELSE 0 END) AS high_count,
    SUM(CASE WHEN ack_by IS NULL OR ack_by = '' THEN 1 ELSE 0 END) AS unacked_count,
    CAST(COUNT(alert_id) * 1.0 / NULLIF(COUNT(DISTINCT status), 0) AS DECIMAL(10, 2)) AS avg_per_status
FROM alert_events
GROUP BY svc_name
ORDER BY total_alerts DESC;
