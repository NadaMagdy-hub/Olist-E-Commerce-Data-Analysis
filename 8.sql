#بنقارن تاريخ التوصيل التفعلي مع التاريخ المتوقع (order_estimated_delivery_date) عشان نعرف الشحنة كانت متأخرة ولا لا.
SELECT 
    -- 1. متوسط وقت التوصيل بالأيام للطلبات المسلمة
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)), 1) AS avg_delivery_days,
    
    -- 2. نسبة الطلبات المتأخرة عن الموعد المتوقع %
    ROUND(
        (COUNT(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 END) * 100.0) 
        / COUNT(CASE WHEN order_status = 'delivered' THEN 1 END), 2
    ) AS late_delivery_rate_percentage,

    -- 3. نسبة الطلبات المُلغاة %
    ROUND(
        (COUNT(CASE WHEN order_status = 'canceled' THEN 1 END) * 100.0) 
        / COUNT(*), 2
    ) AS cancellation_rate_percentage
FROM orders;

#تأثير التأخير على تقييمات العملاء
SELECT 
    CASE 
        WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END AS delivery_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY 
    CASE 
        WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END;
    
    #أكثر البائعين تسبباً في تأخير الشحنات.
    SELECT 
    i.seller_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 END) AS delayed_orders,
    ROUND(
        (COUNT(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 END) * 100.0) 
        / COUNT(DISTINCT o.order_id), 2
    ) AS seller_delay_rate_percentage
FROM orders o
JOIN order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY i.seller_id
HAVING total_orders >= 10 -- تصفية البائعين اللي عندهم على الأقل 10 طلبات لضمان دقة الإحصائية
ORDER BY seller_delay_rate_percentage DESC
LIMIT 10;