WITH agent_avg_discount AS (
    SELECT
        sales_agents,
        AVG(discount_amount) AS avg_discount
    FROM fct_sales
    GROUP BY sales_agents
),
overall_avg_discount AS (
    SELECT AVG(discount_amount) AS overall_avg FROM fct_sales
)
SELECT 
    a.sales_agents,
    a.avg_discount,
    o.overall_avg
FROM agent_avg_discount a
CROSS JOIN overall_avg_discount o
WHERE a.avg_discount > o.overall_avg
ORDER BY a.avg_discount DESC;







