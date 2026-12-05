USE olist_db;

-- 1. إجمالي الإيرادات (Total Revenue)، إجمالي الطلبات المكتملة (Total Orders)، ومتوسط قيمة الطلب (AOV)
SELECT 
    COUNT(DISTINCT o.order_id) AS total_completed_orders,
    ROUND(SUM(p.payment_value), 2) AS total_revenue,
    ROUND(SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered';

-- 3. أعلى 5 فئات منتجات مساهمة في الإيرادات (Top Product Categories)
SELECT 
    COALESCE(pct.product_category_name_english, pr.product_category_name) AS category_name,
    ROUND(SUM(p.payment_value), 2) AS category_revenue,
    ROUND((SUM(p.payment_value) * 100.0 / (SELECT SUM(payment_value) FROM order_payments)), 2) AS revenue_percentage
FROM order_items oi
JOIN products pr ON oi.product_id = pr.product_id
LEFT JOIN product_category_translation pct ON pr.product_category_name = pct.product_category_name
JOIN order_payments p ON oi.order_id = p.order_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY category_name
ORDER BY category_revenue DESC
LIMIT 5;

-- 4. أعلى الولايات تحقيقاً للإيرادات (Top Revenue States)
SELECT 
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS state_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY state_revenue DESC
LIMIT 10;

