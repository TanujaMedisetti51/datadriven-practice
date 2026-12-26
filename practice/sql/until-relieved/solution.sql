WITH prod_deploys AS (
    SELECT 
        svc_name,
        version,
        deploy_at,
        LEAD(deploy_at) OVER (
            PARTITION BY svc_name 
            ORDER BY deploy_at ASC
        ) AS next_deploy_at
    FROM deploy_logs
    WHERE LOWER(env_name) IN ('prod', 'production')
      AND LOWER(status) = 'success'
)
SELECT 
    svc_name,
    version,
    DATEDIFF(next_deploy_at, deploy_at) AS days_live
FROM prod_deploys
WHERE next_deploy_at IS NOT NULL
ORDER BY days_live DESC;
