 /*
 * Query 01: Top 10 Best-Selling Products
 * سوال کسب‌وکار: ۱۰ محصول پرفروش فروشگاه بر اساس درآمد قطعی (تحویل‌شده) کدامند؟
 * تکنیک‌های SQL: Multi-table INNER JOIN, WHERE, Aggregation (SUM), GROUP BY, ORDER BY
 */

SELECT
    p.id                AS product_id,
    p.name              AS product_name,
    SUM(oi.quantity)    AS total_units_sold,
    SUM(oi.total_price) AS total_revenue
FROM orders AS o
INNER JOIN order_items AS oi      ON oi.order_id = o.id
INNER JOIN product_variants AS pv ON pv.id = oi.product_variant_id
INNER JOIN products AS p          ON p.id = pv.product_id
WHERE o.status = 'delivered'
GROUP BY p.id, p.name
ORDER BY total_revenue DESC
LIMIT 10;
