-- سؤال: فروش هر ماه چقدر بوده است؟
-- لغوشده‌ها و مرجوعی‌ها حساب نشده‌اند.

SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS sales_month,
    COUNT(*)                         AS order_count,
    SUM(total_amount)                AS total_sales,
    ROUND(AVG(total_amount))         AS avg_order_value
FROM orders
WHERE status NOT IN ('cancelled', 'returned')
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY sales_month;
