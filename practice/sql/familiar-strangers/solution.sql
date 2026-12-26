WITH raw_endpoints AS (
    SELECT DISTINCT endpoint FROM api_calls
    UNION
    SELECT DISTINCT endpoint FROM rate_limits
),
cleaned_endpoints AS (
    SELECT 
        RTRIM(LOWER(TRIM(endpoint)), '/') AS clean_path
    FROM raw_endpoints
    WHERE endpoint IS NOT NULL
)
SELECT DISTINCT
    CASE 
        WHEN clean_path LIKE '/api/v1/auth%' THEN '/api/v1/auth'
        ELSE clean_path
    END AS endpoint
FROM cleaned_endpoints
ORDER BY endpoint;
