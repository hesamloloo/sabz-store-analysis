/*
 * Query 03: Monthly Revenue Trend & Month-over-Month (MoM) Growth
 * سوال کسب‌وکار: روند فروش ماهانه چگونه بوده و درصد رشد/افت فروش نسبت به ماه قبل چقدر است؟
 * تکنیک‌های SQL: CTE (WITH clause), Window Functions (LAG), Date Formatting, Null Handling
 */

WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(created_at, '%Y-%m') AS sales_month,
        COUNT(id)                        AS total_orders,
        ROUND(SUM(total_amount))         AS revenue
    FROM orders
    WHERE status = 'delivered'
    GROUP BY DATE_FORMAT(created_at, '%Y-%m')
)
SELECT 
    sales_month,
    total_orders,
    revenue,
    LAG(revenue) OVER (ORDER BY sales_month) AS prev_month_revenue,
    ROUND(
        ((revenue - LAG(revenue) OVER (ORDER BY sales_month)) 
        / LAG(revenue) OVER (ORDER BY sales_month)) * 100, 
    2) AS mom_growth_percent
FROM monthly_sales
ORDER BY sales_month;
