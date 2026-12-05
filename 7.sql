#إجمالي العملاء، نسبة العملاء المكررين، ومتوسط إيراد العميل
SELECT 
    COUNT(DISTINCT c.customer_unique_id) AS total_unique_customers,
    ROUND(SUM(p.payment_value) / COUNT(DISTINCT c.customer_unique_id), 2) AS avg_revenue_per_customer,
    ROUND(
        (COUNT(DISTINCT CASE WHEN customer_orders.order_count > 1 THEN c.customer_unique_id END) * 100.0) 
        / COUNT(DISTINCT c.customer_unique_id), 2
    ) AS repeat_buyer_rate_percentage
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_payments p ON o.order_id = p.order_id
JOIN (
    SELECT c2.customer_unique_id, COUNT(o2.order_id) AS order_count
    FROM customers c2
    JOIN orders o2 ON c2.customer_id = o2.customer_id
    WHERE o2.order_status = 'delivered'
    GROUP BY c2.customer_unique_id
) customer_orders ON c.customer_unique_id = customer_orders.customer_unique_id
WHERE o.order_status = 'delivered';

#أعلى المدن حسَب إجمالي مبيعات العملاء.
SELECT 
    c.customer_city,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value), 2) AS city_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_city
ORDER BY city_revenue DESC
LIMIT 10;
# توزيع تكرار الشراء للعملاء
SELECT 
    order_count,
    COUNT(customer_unique_id) AS customer_count
FROM (
    SELECT 
        c.customer_unique_id,
        COUNT(o.order_id) AS order_count
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
) user_orders
GROUP BY order_count
ORDER BY order_count ASC;