USE olist_db;

-- 1. إيقاف وضع التحديث الآمن مؤقتاً
SET SQL_SAFE_UPDATES = 0;

-- 2. حذف التقييمات اليتيمة (الـ 8 صفوف)
DELETE FROM order_reviews 
WHERE order_id NOT IN (SELECT order_id FROM orders);

-- 3. إعادة تفعيل وضع التحديث الآمن
SET SQL_SAFE_UPDATES = 1;

-- 4. إضافة الـ Foreign Key
ALTER TABLE order_reviews 
ADD CONSTRAINT fk_reviews_orders 
FOREIGN KEY (order_id) REFERENCES orders(order_id);