#إجمالي المبيعات وعدد الطلبات:
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM order_payments;

#متوسط قيمة الطلب (Average Order Value - AOV):
SELECT 
    ROUND(SUM(payment_value) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM order_payments;

#أكثر الفئات مبيعاً تحقيقاً للإيرادات (باستخدام الـ JOIN):
SELECT 
    t.product_category_name_english,
    COUNT(i.order_item_id) AS items_sold,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM order_items i
JOIN products prod ON i.product_id = prod.product_id
JOIN product_category_translation t ON prod.product_category_name = t.product_category_name
JOIN order_payments p ON i.order_id = p.order_id
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

#متوسط التقييمات حسب حالة الطلب أو بشكل عام:
SELECT 
    ROUND(AVG(review_score), 2) AS avg_review_score,
    COUNT(review_id) AS total_reviews
FROM order_reviews;
