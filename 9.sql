# أعلى البائعين تحقيقاً للإيرادات والطلبات.
SELECT 
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(op.payment_value), 2) AS total_seller_revenue
FROM order_items oi
JOIN order_payments op ON oi.order_id = op.order_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY total_seller_revenue DESC
LIMIT 10;

# أداء فئات المنتجات (الإيرادات ومتوسط التقييم).
SELECT 
    COALESCE(pct.product_category_name_english, p.product_category_name) AS category_name,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(op.payment_value), 2) AS category_revenue,
    ROUND(AVG(r.review_score), 2) AS avg_category_rating
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct ON p.product_category_name = pct.product_category_name
JOIN order_payments op ON oi.order_id = op.order_id
JOIN orders o ON oi.order_id = o.order_id
LEFT JOIN order_reviews r ON oi.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY 
    COALESCE(pct.product_category_name_english, p.product_category_name)
ORDER BY category_revenue DESC
LIMIT 10;

# البائعون الأكثر حصولاً على تقييمات سلبية (الضعفاء).
SELECT 
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS avg_seller_rating
FROM order_items oi
JOIN order_reviews r ON oi.order_id = r.order_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
HAVING total_orders >= 10 AND avg_seller_rating < 3.0
ORDER BY avg_seller_rating ASC;

