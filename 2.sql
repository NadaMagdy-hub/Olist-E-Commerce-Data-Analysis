USE olist_db;

-- 1. ربط الطلبات بالعملاء
ALTER TABLE orders 
ADD CONSTRAINT fk_orders_customers 
FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

-- 2. ربط تفاصيل الطلبات بالطلبات والمنتجات والبائعين
ALTER TABLE order_items 
ADD CONSTRAINT fk_items_orders 
FOREIGN KEY (order_id) REFERENCES orders(order_id),
ADD CONSTRAINT fk_items_products 
FOREIGN KEY (product_id) REFERENCES products(product_id),
ADD CONSTRAINT fk_items_sellers 
FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);

-- 3. ربط المدفوعات بالطلبات
ALTER TABLE order_payments 
ADD CONSTRAINT fk_payments_orders 
FOREIGN KEY (order_id) REFERENCES orders(order_id);

-- 4. ربط التقييمات بالطلبات
ALTER TABLE order_reviews 
ADD CONSTRAINT fk_reviews_orders 
FOREIGN KEY (order_id) REFERENCES orders(order_id);