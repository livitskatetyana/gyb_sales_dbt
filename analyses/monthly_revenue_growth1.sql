SELECT
    DATE_TRUNC('month', order_date_kyiv) AS month,
    SUM(revenue_with_rebills) AS revenue,
    LAG(SUM(revenue_with_rebills)) OVER (ORDER BY DATE_TRUNC('month', order_date_kyiv)) AS prev_month_revenue,
    ROUND(
        (
            SUM(revenue_with_rebills)::numeric - COALESCE(LAG(SUM(revenue_with_rebills)) OVER (ORDER BY DATE_TRUNC('month', order_date_kyiv)), 0)::numeric
        )
        / NULLIF(COALESCE(LAG(SUM(revenue_with_rebills)) OVER (ORDER BY DATE_TRUNC('month', order_date_kyiv)), 0)::numeric, 0)
        * 100
    , 2) AS pct_growth
FROM fct_sales
GROUP BY 1
ORDER BY 1;







