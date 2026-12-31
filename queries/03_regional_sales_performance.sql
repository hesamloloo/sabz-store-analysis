-- ============================================================
-- Business Question : عملکرد فروش به تفکیک استان + میانگین سبد خرید (AOV)
-- Grain              : 1 row = 1 Province
-- Revenue Definition : Realized Revenue (delivered only)
-- Threshold          : حداقل 20 سفارش برای قابل اتکا بودن آمار (HAVING)
-- Note               : استان از address_id مربوط به سفارش گرفته می‌شود،
--                      نه از آدرس فعلی کاربر
-- ===========================================================
SELECT
    a.province                      AS province,
    COUNT(o.id)                     AS total_orders,
    ROUND(SUM(o.total_amount))      AS total_revenue,
    ROUND(AVG(o.total_amount))      AS avg_order_value_aov
FROM orders AS o
INNER JOIN addresses AS a
    ON o.address_id = a.id
WHERE o.status = 'delivered'
GROUP BY a.province
HAVING COUNT(o.id) >= 20
ORDER BY total_revenue DESC;
