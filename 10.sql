#توزيع طرق الدفع وإجمالي المبيعات ومتوسط قيمة الطلب لكل طريقة.
SELECT 
    p.payment_type,
    COUNT(DISTINCT p.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS total_payment_value,
    ROUND(AVG(p.payment_value), 2) AS avg_order_value,
    ROUND((COUNT(DISTINCT p.order_id) * 100.0) / (SELECT COUNT(DISTINCT order_id) FROM orders WHERE order_status = 'delivered'), 2) AS payment_share_percentage
FROM order_payments p
JOIN orders o ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY total_payment_value DESC;

# تأثير التقسيط على قيمة الطلب (Installments Impact).
SELECT 
    p.payment_installments,
    COUNT(DISTINCT p.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS total_revenue,
    ROUND(AVG(p.payment_value), 2) AS avg_order_value
FROM order_payments p
JOIN orders o ON p.order_id = o.order_id
WHERE o.order_status = 'delivered' 
  AND p.payment_type = 'credit_card' -- التقسيط متاح أساساً في كروت الائتمان
GROUP BY p.payment_installments
ORDER BY p.payment_installments ASC;

# متوسط قيمة الطلب الإجمالي للشركة (Overall Average Order Value - AOV).
SELECT 
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    ROUND(SUM(p.payment_value), 2) AS total_revenue,
    ROUND(SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2) AS overall_aov
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered';

