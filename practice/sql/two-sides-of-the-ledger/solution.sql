WITH combined AS (
    -- Team allocations build the balance up (+)
    SELECT
        region,
        period AS event_date,
        SUM(amount) AS net_amt
    FROM cost_allocs
    GROUP BY region, period

    UNION ALL

    -- Cloud charges draw the balance down (-)
    SELECT
        region,
        SUBSTR(CAST(bill_date AS TEXT), 1, 7) AS event_date,
        -SUM(amount) AS net_amt
    FROM cloud_costs
    GROUP BY region, SUBSTR(CAST(bill_date AS TEXT), 1, 7)
),
monthly_net AS (
    SELECT
        region,
        event_date,
        ROUND(SUM(net_amt), 3) AS amt
    FROM combined
    GROUP BY region, event_date
)
SELECT
    region,
    event_date,
    amt,
    ROUND(
        SUM(amt) OVER (
            PARTITION BY region
            ORDER BY event_date
        ),
        3
    ) AS running_balance
FROM monthly_net
ORDER BY region, event_date;
