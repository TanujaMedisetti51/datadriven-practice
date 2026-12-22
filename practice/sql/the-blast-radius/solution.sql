SELECT LOWER(TRIM(d.author)) AS author,
       ROUND(AVG(h.latency), 2) AS avg_score
FROM deploy_logs d
JOIN svc_health h
  ON LOWER(TRIM(d.svc_name)) = LOWER(TRIM(h.svc_name))
GROUP BY LOWER(TRIM(d.author))
ORDER BY avg_score DESC;
