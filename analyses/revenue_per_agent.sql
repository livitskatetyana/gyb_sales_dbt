SELECT
    sales_agents,
    SUM(revenue_with_rebills) AS total_revenue,
    AVG(revenue_with_rebills) AS avg_revenue,
    COUNT(*) AS num_sales,
    AVG(discount_amount) AS avg_discount,
    RANK() OVER (ORDER BY SUM(revenue_with_rebills) DESC) AS rank
FROM fct_sales
GROUP BY sales_agents
ORDER BY total_revenue DESC;







